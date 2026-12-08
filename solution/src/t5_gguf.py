# %% [markdown]
# # Part B — Inside an LLM Runtime With llama.cpp (SESSION = 'llamacpp')
# ## Setup: build llama.cpp `b12223` from source (CPU, native)
# Exact commands (also in `scripts/build_llamacpp.sh`):
# ```
# git clone --depth 1 --branch b12223 https://github.com/ggml-org/llama.cpp
# cmake -S llama.cpp -B llama.cpp/build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF
# cmake --build llama.cpp/build --config Release -j $(nproc) --target llama-simple llama-bench \
#       llama-quantize llama-perplexity llama-imatrix llama-eval-callback
# pip install -e llama.cpp/gguf-py
# ```
# `GGML_NATIVE=ON` = `-march=native` (all SIMD extensions of this CPU). The one-line patch to
# `conversion/gpt2.py` is the tutorial's fix for "Can not map tensor 'h.0.attn.bias'".

# %%
if SESSION == 'llamacpp':
    LLAMA = SCRATCH / 'llama.cpp'
    BIN = LLAMA / 'build' / 'bin'
    TOOLS = ['llama-simple', 'llama-bench', 'llama-quantize', 'llama-perplexity',
             'llama-imatrix', 'llama-eval-callback']
    CMAKE = pathlib.Path(sys.executable).parent / 'cmake'
    CMAKE = str(CMAKE) if CMAKE.exists() else 'cmake'
    if not LLAMA.exists():
        sh('git clone -q --depth 1 --branch {} https://github.com/ggml-org/llama.cpp {}'.format(LLAMA_CPP_TAG, LLAMA))
    gpt2_conv = LLAMA / 'conversion' / 'gpt2.py'
    buggy = ('if name.endswith((".attn.bias", ".attn.masked_bias")):\n'
             '            yield from super().modify_tensors(data_torch, name, bid)\n'
             '            return')
    src = gpt2_conv.read_text()
    if buggy in src:
        gpt2_conv.write_text(src.replace(buggy, 'if name.endswith((".attn.bias", ".attn.masked_bias")):\n            return'))
    if not all((BIN / t).exists() for t in TOOLS):
        sh('{0} -S {1} -B {1}/build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF'.format(CMAKE, LLAMA), tail=5)
        sh('{} --build {}/build --config Release -j {} --target {}'.format(CMAKE, LLAMA, os.cpu_count(), ' '.join(TOOLS)), tail=3)
    COMMIT = sh('cd {} && git rev-parse --short HEAD'.format(LLAMA), quiet=True).strip()
    SYSINFO = re.search(r'system_info:.*', sh('{}/llama-bench --help 2>&1; {}/llama-perplexity --version 2>&1'.format(BIN, BIN), quiet=True, check=False) or '')
    pip_install('-e {}/gguf-py'.format(LLAMA))
    sys.path.insert(0, str(LLAMA / 'gguf-py'))
    import gguf
    from gguf import GGUFReader
    from gguf.quants import dequantize as reference_dequantize
    save_result('partB_env', {'tag': LLAMA_CPP_TAG, 'commit': COMMIT,
                              'build_flags': '-DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF'})
    print('llama.cpp', LLAMA_CPP_TAG, 'commit', COMMIT)
    T = '-t {}'.format(NUM_THREADS)
    NPROC = os.cpu_count()

# %% [markdown]
# ## Task 5: GGUF and Block Quantization
# ### T5.1 Convert and inspect
# `convert_hf_to_gguf.py openai-community/gpt2 --outtype f32` writes `gpt2-f32.gguf`. We list every metadata
# key, every tensor (name, ggml shape `ne`, NumPy shape, type), then map the Hugging Face names onto GGUF names
# with gguf-py's own `TensorNameMap` and compare shapes to find transposed tensors.
#
# Remember: GGUF lists dimensions **fastest-varying first** (`ne[0]` = row length), the reverse of NumPy /
# PyTorch order. A tensor is *transposed* only if its NumPy shape is the reverse of the HF shape **and** its
# data was actually transposed — `c_attn`, `c_proj`, `c_fc` are `Conv1D` layers stored as (in, out) in HF,
# which the converter transposes to the usual (out, in) of `nn.Linear`.

# %%
if SESSION == 'llamacpp':
    from huggingface_hub import snapshot_download
    gpt2_dir = snapshot_download('openai-community/gpt2', allow_patterns=['*.json', '*.safetensors', '*.txt'])
    F32 = WORK / 'models' / 'gpt2-f32.gguf'
    if not F32.exists():
        t0 = time.perf_counter()
        sh('{} {}/convert_hf_to_gguf.py {} --outtype f32 --outfile {}'.format(sys.executable, LLAMA, gpt2_dir, F32), tail=3)
        print('converted in {:.0f}s'.format(time.perf_counter() - t0))
    r = GGUFReader(str(F32))

    def field_summary(f):
        try:
            v = f.contents()
        except Exception:
            return '?'
        if isinstance(v, list):
            return '[{} items] {}'.format(len(v), str(v[:3])[:60])
        return str(v)[:80]

    meta_rows = [[k, field_summary(f)] for k, f in r.fields.items()]
    save_table('T5_1_metadata', ['metadata key', 'value'], meta_rows)
    tensor_rows = [[t.name, t.tensor_type.name, list(map(int, t.shape)), list(t.data.shape)] for t in r.tensors]
    save_table('T5_1_tensors', ['GGUF tensor', 'type', 'ggml ne (fastest first)', 'NumPy shape'], tensor_rows, show=False)
    print('{} tensors, {} metadata keys, file {:.1f} MB'.format(len(r.tensors), len(r.fields), F32.stat().st_size / 1e6))

    # HF -> GGUF name map and transposition check
    from safetensors import safe_open
    tmap = gguf.get_tensor_name_map(gguf.MODEL_ARCH.GPT2, 12)
    gg = {t.name: np.asarray(t.data) for t in r.tensors}
    map_rows = []
    with safe_open(str(pathlib.Path(gpt2_dir) / 'model.safetensors'), 'np') as f:
        for k in f.keys():
            hf = f.get_tensor(k)
            new = tmap.get_name(k, try_suffixes=('.weight', '.bias'))
            if new is None or new not in gg:
                map_rows.append([k, '— (dropped: causal-mask buffer, rebuilt at run time)', hf.shape, '-', '-'])
                continue
            g_ = gg[new]
            # compare VALUES, not only shapes: a square 768x768 matrix can be transposed without changing shape
            if g_.shape == hf.shape and np.array_equal(g_, hf):
                note = 'same'
            elif hf.ndim == 2 and g_.shape == hf.T.shape and np.array_equal(g_, hf.T):
                note = 'transposed'
            elif g_.size == hf.size and np.array_equal(g_.ravel(), hf.ravel()):
                note = 'reshaped'
            else:
                note = 'converted'
            map_rows.append([k, new, hf.shape, g_.shape, note])
    blk0 = [r_ for r_ in map_rows if '.0.' in r_[0] or not re.search(r'\.\d+\.', r_[0])]
    save_table('T5_1_hf_to_gguf_block0', ['Hugging Face name', 'GGUF name', 'HF shape', 'GGUF NumPy shape', 'change'], blk0)
    save_table('T5_1_hf_to_gguf_all', ['Hugging Face name', 'GGUF name', 'HF shape', 'GGUF NumPy shape', 'change'], map_rows, show=False)
    save_result('task5', {'T5_1': {'n_tensors': len(r.tensors), 'n_keys': len(r.fields),
                                   'transposed': sorted({re.sub(r'\.\d+\.', '.N.', x[0]) for x in map_rows if x[4] == 'transposed'})}})

# %% [markdown]
# ### T5.2 Implement a dequantizer
# `llama-quantize --pure` from the F32 file to `Q8_0` and `Q4_0`, read raw bytes with gguf-py, dequantize with our
# own vectorized NumPy code (below; also in `src/pa5_dequant.py`), and compare (i) with the original F32 weights,
# per tensor class, and (ii) with gguf-py's reference dequantizer (used only for verification).

# %%
if SESSION == 'llamacpp':
    QK = 32
    Q8_0_BLOCK, Q4_0_BLOCK = 2 + QK, 2 + QK // 2      # bytes per 32-weight block

    def _as_blocks(raw_bytes, block_bytes):
        raw = np.ascontiguousarray(raw_bytes, dtype=np.uint8)
        rows = raw.shape[0] if raw.ndim == 2 else 1
        return raw.reshape(-1, block_bytes), rows

    def _fp16_scales(blocks):
        return blocks[:, :2].copy().view('<f2').astype(np.float32)          # (n_blocks, 1)

    def dequant_q8_0(raw_bytes):
        """block_q8_0 = {f16 d; int8 qs[32]}  ->  x = d * qs"""
        blocks, rows = _as_blocks(raw_bytes, Q8_0_BLOCK)
        d = _fp16_scales(blocks)
        q = blocks[:, 2:].view(np.int8).astype(np.float32)
        return (d * q).reshape(rows, -1)

    def dequant_q4_0(raw_bytes):
        """block_q4_0 = {f16 d; uint8 qs[16]}: byte j = weight j (low nibble) | weight j+16 (high nibble);
        x = d * (nibble - 8)"""
        blocks, rows = _as_blocks(raw_bytes, Q4_0_BLOCK)
        d = _fp16_scales(blocks)
        qs = blocks[:, 2:]
        lo = (qs & 0x0F).astype(np.int8) - 8
        hi = (qs >> 4).astype(np.int8) - 8
        return (d * np.concatenate([lo, hi], axis=1).astype(np.float32)).reshape(rows, -1)

    DEQUANT = {'Q8_0': dequant_q8_0, 'Q4_0': dequant_q4_0}

    def tensor_class(name):
        if 'norm' in name or name.endswith('.bias'):
            return 'other'
        if 'attn_' in name:
            return 'attention'
        if 'ffn_' in name:
            return 'mlp'
        if 'embd' in name:
            return 'embeddings'
        return 'other'

    PURE = {}
    for qt in ['Q8_0', 'Q4_0']:
        PURE[qt] = WORK / 'models' / 'gpt2-{}-pure.gguf'.format(qt.lower())
        if not PURE[qt].exists():
            sh('{}/llama-quantize --pure {} {} {}'.format(BIN, F32, PURE[qt], qt), tail=2)

    orig = {t.name: np.asarray(t.data, np.float32) for t in GGUFReader(str(F32)).tensors}
    T5_2 = {}
    for qt, path in PURE.items():
        acc = collections.defaultdict(lambda: {'max_abs': 0.0, 'sse': 0.0, 'ssw': 0.0, 'n': 0, 'tensors': 0})
        worst_ref, bit_exact = 0.0, True
        for t in GGUFReader(str(path)).tensors:
            if t.tensor_type.name != qt:
                continue                                   # F32 tensors (norms, biases, position_embd)
            ours = DEQUANT[qt](t.data)
            ref = reference_dequantize(t.data, t.tensor_type).reshape(ours.shape)
            worst_ref = max(worst_ref, float(np.abs(ours - ref).max()))
            bit_exact &= bool(np.array_equal(ours, ref))
            w = orig[t.name].reshape(ours.shape)
            e = ours.astype(np.float64) - w
            a = acc[tensor_class(t.name)]
            a['max_abs'] = max(a['max_abs'], float(np.abs(e).max()))
            a['sse'] += float((e * e).sum()); a['ssw'] += float((w.astype(np.float64) ** 2).sum())
            a['n'] += e.size; a['tensors'] += 1
        T5_2[qt] = {'max_abs_vs_reference': worst_ref, 'bit_exact': bit_exact,
                    'by_class': {c: {'tensors': a['tensors'], 'max_abs': a['max_abs'], 'rmse': (a['sse'] / a['n']) ** 0.5,
                                     'rel': (a['sse'] / a['ssw']) ** 0.5} for c, a in acc.items()}}
        print('{}: our dequantizer vs gguf-py reference: max |diff| = {:.3g}, bit-exact = {}'.format(qt, worst_ref, bit_exact))
    rows = [[qt, c, v['tensors'], v['max_abs'], v['rmse'], 100 * v['rel']]
            for qt in T5_2 for c, v in sorted(T5_2[qt]['by_class'].items())]
    save_table('T5_2_errors', ['format', 'tensor class', 'tensors', 'max |error|', 'RMSE', 'relative error (%)'], rows)
    check('T5.2 dequantizer agrees with reference', all(v['bit_exact'] for v in T5_2.values()),
          {k: v['max_abs_vs_reference'] for k, v in T5_2.items()})
    save_result('task5', {'T5_2': T5_2})

# %% [markdown]
# ### T5.3 Bits per weight and file size
# Hand calculation from the block structs (bytes per block × 8 / weights per block):
#
# | format | block | bytes | bits/weight |
# |---|---|---|---|
# | Q8_0 | 32 weights: f16 `d` (2 B) + 32 × int8 (32 B) | 34 | 34·8/32 = **8.5** |
# | Q4_0 | 32 weights: f16 `d` (2 B) + 32 × 4 bit (16 B) | 18 | 18·8/32 = **4.5** |
# | Q4_K | 256 weights: f16 `d` + f16 `dmin` (4 B) + 8 sub-blocks × (6-bit scale + 6-bit min) packed in 12 B + 256 × 4 bit (128 B) | 144 | 144·8/256 = **4.5** |
#
# Prediction: sum over tensors of (elements × bits of the type that tensor will get) / 8, using the mix rules of
# `llama-quantize` (non-pure), plus the metadata (tokenizer ≈ 1.8 MB, measured from the F32 file).

# %%
if SESSION == 'llamacpp':
    DEFAULT = {}
    for ft in ['Q8_0', 'Q4_0', 'Q4_K_M']:
        DEFAULT[ft] = WORK / 'models' / 'gpt2-{}.gguf'.format(ft.lower())
        if not DEFAULT[ft].exists():
            sh('{}/llama-quantize {} {} {}'.format(BIN, F32, DEFAULT[ft], ft), tail=2)
    f32_tensors = gguf_tensors(F32)
    META = F32.stat().st_size - sum(x[3] for x in f32_tensors)       # header + tokenizer + alignment
    shapes = [(n, ne, shp) for n, _, ne, _, shp in f32_tensors]
    rows, hist_rows = [], []
    for ft, path in DEFAULT.items():
        naive = sum(x[2] for x in f32_tensors) * bits_per_weight({'Q4_K_M': 'Q4_K'}.get(ft, ft)) / 8
        types = predict_types(shapes, ft, n_layer=12)
        pred = predicted_size(shapes, types, META)
        actual = path.stat().st_size
        act_t = gguf_tensors(path)
        rows.append([ft, naive / 1e6, pred / 1e6, actual / 1e6, 100 * (actual - pred) / actual, effective_bpw(act_t)])
        for ty, (cnt, n, b) in type_histogram(act_t).items():
            hist_rows.append([ft, ty, cnt, n, b / 1e6])
    save_table('T5_3_sizes', ['format', 'naive all-tensors × nominal bpw (MB)', 'predicted with mix rules + metadata (MB)',
                              'actual file (MB)', 'error (%)', 'effective bpw of 2-D tensors'], rows)
    save_table('T5_3_type_histograms', ['file', 'tensor type', 'tensors', 'weights', 'MB'], hist_rows)
    save_result('task5', {'T5_3': {'sizes': rows, 'hist': hist_rows, 'metadata_bytes': META}})
