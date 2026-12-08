"""
AI624 PA5 - Task 5.2: hand-written Q8_0 / Q4_0 dequantizers (vectorized NumPy).

Block layouts, copied from ggml/src/ggml-common.h (llama.cpp b12223):

    #define QK8_0 32
    typedef struct {
        ggml_half d;        // 2 bytes: FP16 scale ("delta")
        int8_t  qs[QK8_0];  // 32 bytes: signed 8-bit quants
    } block_q8_0;           // 34 bytes per 32 weights  -> 8.5 bits/weight
    x[i] = d * qs[i]

    #define QK4_0 32
    typedef struct {
        ggml_half d;           // 2 bytes: FP16 scale
        uint8_t qs[QK4_0 / 2]; // 16 bytes: 32 x 4-bit quants, two per byte
    } block_q4_0;              // 18 bytes per 32 weights -> 4.5 bits/weight
    byte j (0..15) holds weight j      in its LOW  nibble (qs[j] & 0x0F)
                   and   weight j + 16 in its HIGH nibble (qs[j] >> 4)
    x[i] = d * (q[i] - 8)      (q in 0..15, so q - 8 is in -8..7)

GGUFReader returns a quantized tensor as raw bytes: a uint8 array of shape
(rows, bytes_per_row), where bytes_per_row = (cols / 32) * block_size.
Blocks never cross a row, because every row length is a multiple of 32.

Usage as a script (verifies against gguf-py's reference dequantizer):
    python pa5_dequant.py model-q8_0.gguf model-q4_0.gguf
"""
import sys
import numpy as np

QK = 32                       # weights per block for Q8_0 and Q4_0
Q8_0_BLOCK = 2 + QK           # 34 bytes
Q4_0_BLOCK = 2 + QK // 2      # 18 bytes


def _as_blocks(raw_bytes, block_bytes):
    """View raw bytes as (n_blocks, block_bytes) uint8 and remember the row count."""
    raw = np.ascontiguousarray(raw_bytes, dtype=np.uint8)
    rows = raw.shape[0] if raw.ndim == 2 else 1
    assert raw.size % block_bytes == 0, 'byte count is not a whole number of blocks'
    return raw.reshape(-1, block_bytes), rows


def _fp16_scales(blocks):
    """First two bytes of every block are a little-endian IEEE FP16 scale."""
    # .copy() makes the 2-byte slice contiguous so it can be re-viewed as float16
    return blocks[:, :2].copy().view('<f2').astype(np.float32)        # (n_blocks, 1)


def dequant_q8_0(raw_bytes):
    """uint8 (rows, bytes_per_row) -> float32 (rows, cols) for GGML_TYPE_Q8_0."""
    blocks, rows = _as_blocks(raw_bytes, Q8_0_BLOCK)
    d = _fp16_scales(blocks)                                           # (nb, 1)
    q = blocks[:, 2:].view(np.int8).astype(np.float32)                 # (nb, 32) signed
    return (d * q).reshape(rows, -1)                                   # broadcast d over 32


def dequant_q4_0(raw_bytes):
    """uint8 (rows, bytes_per_row) -> float32 (rows, cols) for GGML_TYPE_Q4_0."""
    blocks, rows = _as_blocks(raw_bytes, Q4_0_BLOCK)
    d = _fp16_scales(blocks)                                           # (nb, 1)
    qs = blocks[:, 2:]                                                 # (nb, 16) packed nibbles
    lo = (qs & 0x0F).astype(np.int8) - 8                               # weights 0..15
    hi = (qs >> 4).astype(np.int8) - 8                                 # weights 16..31
    q = np.concatenate([lo, hi], axis=1).astype(np.float32)            # (nb, 32) in file order
    return (d * q).reshape(rows, -1)


DEQUANT = {'Q8_0': dequant_q8_0, 'Q4_0': dequant_q4_0}


def error_stats(w_ref, w_hat):
    """Max |error|, RMSE, and relative (Frobenius) error ||W - W_hat|| / ||W||."""
    w_ref = np.asarray(w_ref, np.float64)
    e = np.asarray(w_hat, np.float64) - w_ref
    return {'max_abs': float(np.abs(e).max()),
            'rmse': float(np.sqrt(np.mean(e * e))),
            'rel': float(np.linalg.norm(e) / np.linalg.norm(w_ref))}


def tensor_class(name):
    """Group GGUF tensor names into the classes asked for in T5.2."""
    if 'attn_' in name and name.endswith('.weight') and 'norm' not in name:
        return 'attention'
    if 'ffn_' in name and name.endswith('.weight') and 'norm' not in name:
        return 'mlp'
    if 'embd' in name:
        return 'embeddings'
    return 'other'


def verify_file(path):
    """Dequantize every Q8_0/Q4_0 tensor of a GGUF file with our code and with gguf-py."""
    from gguf import GGUFReader
    from gguf.quants import dequantize as reference
    worst = 0.0
    n = 0
    for t in GGUFReader(path).tensors:
        kind = t.tensor_type.name
        if kind not in DEQUANT:
            continue
        ours = DEQUANT[kind](t.data)
        ref = reference(t.data, t.tensor_type).reshape(ours.shape)
        worst = max(worst, float(np.abs(ours - ref).max()))
        n += 1
    print('{}: {} tensors checked, max |ours - reference| = {:.3g}'.format(path, n, worst))
    return worst


if __name__ == '__main__':
    for p in sys.argv[1:]:
        verify_file(p)
