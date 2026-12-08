"""
AI624 PA5 - Part B analysis helpers (Tasks 5.3, 7, 8, 9). Pure Python + NumPy.

Everything here is *calculation*, not measurement:
  * bits per weight of each ggml block format (from ggml-common.h)
  * predicted file sizes and tensor-type histograms (from tensor shapes + types)
  * bytes read per generated token, arithmetic intensity, roofline bounds
  * KV-cache size and the T9 memory budget

Functions that take a GGUF path read the *actual* tensor types with gguf-py,
as T7.1 requires ("use the tensor types actually stored in each file").
"""
import collections
import re

# ---------------------------------------------------------------------------
# 1. Block formats: (weights per block, bytes per block) from ggml-common.h
# ---------------------------------------------------------------------------
QK_K = 256
BLOCKS = {
    #  type    weights  bytes   layout (bytes)
    'F32':    (1,   4),        # plain float
    'F16':    (1,   2),        # plain half
    'BF16':   (1,   2),
    'Q8_0':   (32,  2 + 32),                       # d(f16) + 32 x int8
    'Q4_0':   (32,  2 + 16),                       # d(f16) + 32 x 4-bit
    'Q4_1':   (32,  2 + 2 + 16),                   # d, m(f16) + 32 x 4-bit
    'Q5_0':   (32,  2 + 4 + 16),                   # d + 32 high bits + 32 x 4-bit
    'Q5_1':   (32,  2 + 2 + 4 + 16),
    'Q2_K':   (QK_K, 16 + 64 + 2 + 2),             # scales[16] + qs[64] + d + dmin = 84
    'Q3_K':   (QK_K, 32 + 64 + 12 + 2),            # hmask[32] + qs[64] + scales[12] + d = 110
    'Q4_K':   (QK_K, 2 + 2 + 12 + 128),            # d + dmin + scales[12] + qs[128] = 144
    'Q5_K':   (QK_K, 2 + 2 + 12 + 32 + 128),       # + qh[32] = 176
    'Q6_K':   (QK_K, 128 + 64 + 16 + 2),           # ql[128] + qh[64] + scales[16] + d = 210
    'IQ4_XS': (QK_K, 2 + 2 + 4 + 128),             # 136
}


def bits_per_weight(t):
    n, b = BLOCKS[t]
    return 8.0 * b / n


def tensor_bytes(n_elements, t):
    n, b = BLOCKS[t]
    assert n_elements % n == 0, (n_elements, t)
    return n_elements // n * b


# ---------------------------------------------------------------------------
# 2. Reading real files
# ---------------------------------------------------------------------------
def gguf_tensors(path):
    """[(name, type_name, n_elements, n_bytes, shape_in_ggml_order)] from a GGUF file."""
    from gguf import GGUFReader
    r = GGUFReader(str(path))
    return [(t.name, t.tensor_type.name, int(t.n_elements), int(t.n_bytes),
             [int(s) for s in t.shape]) for t in r.tensors]


def type_histogram(tensors):
    """{type: (tensor count, weights, bytes)} - the 'tensor-type histogram' of T5.3."""
    h = collections.defaultdict(lambda: [0, 0, 0])
    for _, t, n, b, _ in tensors:
        h[t][0] += 1
        h[t][1] += n
        h[t][2] += b
    return {k: tuple(v) for k, v in sorted(h.items(), key=lambda kv: -kv[1][2])}


def effective_bpw(tensors, only_matrices=True):
    """Average bits per weight actually stored (optionally only 2-D tensors)."""
    sel = [x for x in tensors if (len(x[4]) >= 2) or not only_matrices]
    return 8.0 * sum(x[3] for x in sel) / sum(x[2] for x in sel)


# ---------------------------------------------------------------------------
# 3. Bytes read per generated token (decode) - T7.1
# ---------------------------------------------------------------------------
def bytes_per_token(tensors, n_ctx=0, kv_bytes_per_token=0):
    """
    Bytes that must stream from memory for ONE decode step.

    * Every 2-D weight inside a block (attn_q/k/v/output, ffn_gate/up/down,
      attn_qkv, ...) is read completely by a matrix-vector product.
    * The output projection (LM head) is read completely. If the file has no
      output.weight, the embeddings are tied and token_embd.weight IS the LM head,
      so it is read completely as well.
    * If output.weight exists, token_embd.weight is only *gathered*: GET_ROWS reads
      one row (n_embd values) per token, which is negligible.
    * position_embd (GPT-2) is also gathered one row at a time.
    * 1-D tensors (norms, biases) are tiny and included for completeness.
    * The KV cache read grows with context: n_ctx * kv_bytes_per_token.
    """
    names = {x[0] for x in tensors}
    tied = 'output.weight' not in names
    total, gathered = 0, 0
    for name, t, n, b, shape in tensors:
        if name == 'token_embd.weight' and not tied:
            gathered += b // shape[1]          # one row
            continue
        if name == 'position_embd.weight':
            gathered += b // shape[1]
            continue
        total += b
    return {'weights_bytes': total, 'gathered_bytes': gathered, 'tied_embeddings': tied,
            'kv_bytes': n_ctx * kv_bytes_per_token,
            'total_bytes': total + gathered + n_ctx * kv_bytes_per_token}


# ---------------------------------------------------------------------------
# 4. KV cache (Background formula) and roofline
# ---------------------------------------------------------------------------
KV_BYTES_PER_ELEM = {'f32': 4.0, 'f16': 2.0, 'bf16': 2.0, 'q8_0': 34 / 32, 'q5_0': 22 / 32,
                     'q5_1': 24 / 32, 'q4_0': 18 / 32, 'q4_1': 20 / 32}


def kv_cache_bytes(n_layer, n_ctx, n_kv_head, d_head, k_type='f16', v_type='f16'):
    """2 x n_layer x n_ctx x n_kv_head x d_head x bytes/elem (K and V may differ)."""
    per = n_layer * n_ctx * n_kv_head * d_head
    return per * KV_BYTES_PER_ELEM[k_type] + per * KV_BYTES_PER_ELEM[v_type]


def decode_bound_tps(bandwidth_gbs, bytes_per_tok):
    """Upper bound on decode speed: bandwidth / bytes read per token."""
    return bandwidth_gbs * 1e9 / bytes_per_tok


def arithmetic_intensity(n_params_matmul, bytes_weights, n_tokens):
    """FLOPs per byte for a pass that multiplies n_tokens activations by every weight once.
    FLOPs = 2 * params * n_tokens ; bytes = weight bytes (read once per batch)."""
    return 2.0 * n_params_matmul * n_tokens / bytes_weights


# ---------------------------------------------------------------------------
# 5. Predicting llama-quantize's tensor types (mix rules of src/llama-quant.cpp)
# ---------------------------------------------------------------------------
def _use_more_bits(i, n):
    return i < n // 8 or i >= 7 * n // 8 or (i - n // 8) % 3 == 2


def predict_types(tensors, ftype, n_layer, n_gqa=1, pure=False):
    """
    Predict the type llama-quantize (b12223) gives every tensor, for the
    formats used in the assignment. `tensors` = [(name, n_elements, shape)].
    Rules reproduced from llama_tensor_get_type_impl (only the branches that
    apply to GPT-2 / Qwen2 and to Q8_0, Q6_K, Q4_0, Q4_K_M, Q3_K_M, Q2_K).
    """
    base = {'Q8_0': 'Q8_0', 'Q6_K': 'Q6_K', 'Q4_0': 'Q4_0', 'Q4_K_M': 'Q4_K',
            'Q3_K_M': 'Q3_K', 'Q2_K': 'Q2_K', 'F16': 'F16', 'F32': 'F32'}[ftype]
    names = {t[0] for t in tensors}
    tied = 'output.weight' not in names
    i_v = i_down = 0
    out = []
    for name, n, shape in tensors:
        # never quantized: 1-D tensors (norms, biases), positional embeddings
        if len(shape) < 2 or name == 'position_embd.weight' or ftype in ('F16', 'F32'):
            t = 'F32' if len(shape) < 2 else (ftype if ftype in ('F16', 'F32') else 'F32')
            out.append((name, t)); continue
        t = base
        if not pure:
            blck = BLOCKS[base][0]
            if name == 'output.weight' or (tied and name == 'token_embd.weight'):
                if shape[0] % blck != 0:
                    t = 'Q8_0'
                elif base != 'Q8_0':
                    t = 'Q6_K'
            # category_is_attn_v() also covers the fused attn_qkv tensor (GPT-2), so it follows the
            # attn_v rule; the separate ATTENTION_QKV branch further down in llama-quant.cpp is never reached.
            elif '.attn_v.' in name or '.attn_qkv.' in name:
                if ftype == 'Q2_K':
                    t = 'Q4_K' if n_gqa >= 4 else 'Q3_K'
                elif ftype == 'Q3_K_M':
                    t = 'Q5_K' if i_v < 2 else 'Q4_K'
                elif ftype == 'Q4_K_M' and _use_more_bits(i_v, n_layer):
                    t = 'Q6_K'
                i_v += 1
            elif '.ffn_down.' in name:
                i = i_down
                if ftype == 'Q2_K':
                    t = 'Q3_K'
                elif ftype == 'Q3_K_M':
                    t = 'Q5_K' if i < n_layer // 16 else 'Q4_K'
                elif ftype == 'Q4_K_M' and _use_more_bits(i, n_layer):
                    t = 'Q6_K'
                i_down += 1
            elif '.attn_output.' in name:
                if ftype == 'Q2_K':
                    t = 'Q3_K'
                elif ftype == 'Q3_K_M':
                    t = 'Q4_K'
        # K-quants need rows (ne[0]) that are a multiple of 256; llama-quantize falls back otherwise
        if BLOCKS[t][0] == QK_K and shape[0] % QK_K != 0:
            t = 'Q8_0' if t in ('Q6_K',) else ('Q5_0' if t == 'Q5_K' else 'Q4_0' if t == 'Q4_K' else 'Q4_0')
        out.append((name, t))
    return out


def predicted_size(tensors, types, metadata_bytes=0):
    """Sum of tensor bytes for predicted types (+ optional metadata such as the tokenizer)."""
    tmap = dict(types)
    return sum(tensor_bytes(n, tmap[name]) for name, n, _ in tensors) + metadata_bytes


# ---------------------------------------------------------------------------
# 6. Model shapes (from the Hugging Face configs) for predictions without files
# ---------------------------------------------------------------------------
def gpt2_small_tensors():
    """GGUF tensor list of GPT-2 small as written by convert_hf_to_gguf.py (ne order)."""
    E, F, V, P, L = 768, 3072, 50257, 1024, 12
    t = [('token_embd.weight', E * V, [E, V]), ('position_embd.weight', E * P, [E, P])]
    for i in range(L):
        b = 'blk.{}.'.format(i)
        t += [(b + 'attn_norm.weight', E, [E]), (b + 'attn_norm.bias', E, [E]),
              (b + 'attn_qkv.weight', E * 3 * E, [E, 3 * E]), (b + 'attn_qkv.bias', 3 * E, [3 * E]),
              (b + 'attn_output.weight', E * E, [E, E]), (b + 'attn_output.bias', E, [E]),
              (b + 'ffn_norm.weight', E, [E]), (b + 'ffn_norm.bias', E, [E]),
              (b + 'ffn_up.weight', E * F, [E, F]), (b + 'ffn_up.bias', F, [F]),
              (b + 'ffn_down.weight', F * E, [F, E]), (b + 'ffn_down.bias', E, [E])]
    t += [('output_norm.weight', E, [E]), ('output_norm.bias', E, [E])]
    return t


def qwen2_tensors(E=1536, F=8960, V=151936, L=28, n_head=12, n_kv=2, tied=True):
    """GGUF tensor list of a Qwen2.5 model (default: 1.5B). tied=True: no output.weight."""
    d = E // n_head
    kv = n_kv * d
    t = [('token_embd.weight', E * V, [E, V])]
    for i in range(L):
        b = 'blk.{}.'.format(i)
        t += [(b + 'attn_norm.weight', E, [E]),
              (b + 'attn_q.weight', E * E, [E, E]), (b + 'attn_q.bias', E, [E]),
              (b + 'attn_k.weight', E * kv, [E, kv]), (b + 'attn_k.bias', kv, [kv]),
              (b + 'attn_v.weight', E * kv, [E, kv]), (b + 'attn_v.bias', kv, [kv]),
              (b + 'attn_output.weight', E * E, [E, E]),
              (b + 'ffn_norm.weight', E, [E]),
              (b + 'ffn_gate.weight', E * F, [E, F]), (b + 'ffn_up.weight', E * F, [E, F]),
              (b + 'ffn_down.weight', F * E, [F, E])]
    t += [('output_norm.weight', E, [E])]
    if not tied:
        t += [('output.weight', E * V, [E, V])]
    return t


QWEN25_1P5B = dict(n_layer=28, n_kv_head=2, d_head=128, n_embd=1536, n_vocab=151936)
QWEN25_0P5B = dict(n_layer=24, n_kv_head=2, d_head=64, n_embd=896, n_vocab=151936)


def as_rows(tensors, types):
    """Join tensors with predicted types into gguf_tensors()-style rows."""
    tmap = dict(types)
    return [(name, tmap[name], n, tensor_bytes(n, tmap[name]), shape) for name, n, shape in tensors]


if __name__ == '__main__':
    print('bits per weight:', {k: round(bits_per_weight(k), 4) for k in BLOCKS})
    g = gpt2_small_tensors()
    for f, pure in [('F32', False), ('Q8_0', True), ('Q4_0', True), ('Q8_0', False), ('Q4_0', False), ('Q4_K_M', False)]:
        ty = predict_types(g, f, 12, pure=pure)
        print('GPT-2 {:7s} pure={!s:5s} {:8.2f} MB  {}'.format(
            f, pure, predicted_size(g, ty) / 1e6, type_histogram(as_rows(g, ty))))
    q = qwen2_tensors()
    for f in ['F16', 'Q8_0', 'Q6_K', 'Q4_K_M', 'Q3_K_M', 'Q2_K']:
        ty = predict_types(q, f, 28, n_gqa=6)
        rows = as_rows(q, ty)
        bpt = bytes_per_token(rows)
        print('Qwen2.5-1.5B {:7s} {:8.1f} MB  bpw(matrices) {:.3f}  bytes/token {:.1f} MB'.format(
            f, predicted_size(q, ty) / 1e6, effective_bpw(rows), bpt['total_bytes'] / 1e6))
