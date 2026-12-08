# %% [markdown]
# ## Task 3: Converting and Running With LiteRT (SESSION = 'litert')
# `nn.Module` → `litert_torch.convert` (torch.export → decompositions → FX passes → **StableHLO (MLIR)** →
# **TFLite MLIR dialect** → converter passes) → `.tflite` **FlatBuffer** (operator graph + weights, no code)
# → **Interpreter** (built-in kernels) or **XNNPACK delegate** (hand-optimised microkernels).
#
# Helpers: the tutorial's `make_interp`, `run_interp`, `tflite_ops`, plus
# * `capture_output(path)` — records everything printed during a call (Python *and* C++/absl logs, at the
#   file-descriptor level) so the converter's stage log and the delegate's partition message are saved;
# * `tflite_graph(path)` — parses the FlatBuffer with the `tflite` schema package to read each operator's
#   options (e.g. `fused_activation_function`), which the Python interpreter does not expose.

# %%
if SESSION == 'litert':
    import importlib.metadata as md
    import contextlib, io
    import litert_torch
    from ai_edge_litert import interpreter as litert_interp
    Interpreter = litert_interp.Interpreter
    OpResolverType = litert_interp.OpResolverType
    versions = {p: md.version(p) for p in ['ai-edge-litert', 'litert-torch', 'ai-edge-quantizer']}
    print(versions)
    save_result('task3', {'versions': versions})

    def make_interp(path, xnnpack=True, threads=NUM_THREADS):
        kw = {'model_path': str(path), 'num_threads': threads}
        if not xnnpack:   # built-in kernels only (no default XNNPACK delegate)
            kw['experimental_op_resolver_type'] = OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES
        it = Interpreter(**kw)
        it.allocate_tensors()
        return it

    def run_interp(it, *arrays):
        for d, a in zip(it.get_input_details(), arrays):
            it.set_tensor(d['index'], np.ascontiguousarray(a, dtype=d['dtype']))
        it.invoke()
        return [it.get_tensor(d['index']) for d in it.get_output_details()]

    def tflite_ops(path):
        it = make_interp(path, xnnpack=False)       # undelegated, so delegate nodes do not hide ops
        return collections.Counter(op['op_name'] for op in it._get_ops_details())

    @contextlib.contextmanager
    def capture_output(path):
        """Send Python prints AND C/C++ writes to fd 1/2 into `path` while the block runs."""
        sys.stdout.flush(); sys.stderr.flush()
        saved = os.dup(1), os.dup(2)
        with open(path, 'w', buffering=1) as f:
            os.dup2(f.fileno(), 1); os.dup2(f.fileno(), 2)
            try:
                with contextlib.redirect_stdout(f), contextlib.redirect_stderr(f):
                    yield
            finally:
                sys.stdout.flush(); sys.stderr.flush()
                os.dup2(saved[0], 1); os.dup2(saved[1], 2)
                os.close(saved[0]); os.close(saved[1])

    def tflite_graph(path):
        """[(index, op_name, options dict, input shapes, output shapes)] read from the FlatBuffer."""
        import tflite
        buf = pathlib.Path(path).read_bytes()
        m = tflite.Model.GetRootAsModel(buf, 0)
        g = m.Subgraphs(0)
        code_name = {v: k for k, v in tflite.BuiltinOperator.__dict__.items() if not k.startswith('_')}
        act_name = {v: k for k, v in tflite.ActivationFunctionType.__dict__.items() if not k.startswith('_')}
        shape = lambda i: tuple(g.Tensors(i).ShapeAsNumpy()) if i >= 0 and g.Tensors(i).ShapeLength() else ()
        ops = []
        for i in range(g.OperatorsLength()):
            op = g.Operators(i)
            oc = m.OperatorCodes(op.OpcodeIndex())
            code = max(oc.BuiltinCode(), oc.DeprecatedBuiltinCode())
            name = code_name.get(code, str(code))
            opts = {}
            # Ops whose options carry a fused activation (CONV_2D, ADD, FULLY_CONNECTED, ...)
            for cls_name in ['Conv2DOptions', 'AddOptions', 'FullyConnectedOptions', 'MulOptions',
                             'SubOptions', 'DepthwiseConv2DOptions', 'Pool2DOptions']:
                if name.replace('_', '').lower().startswith(cls_name.replace('Options', '').lower()[:6]) or \
                        (cls_name == 'Pool2DOptions' and 'POOL' in name):
                    try:
                        o = getattr(tflite, cls_name)()
                        o.Init(op.BuiltinOptions().Bytes, op.BuiltinOptions().Pos)
                        if hasattr(o, 'FusedActivationFunction'):
                            opts['fused_activation'] = act_name.get(o.FusedActivationFunction())
                        if hasattr(o, 'Padding'):
                            opts['padding'] = {0: 'SAME', 1: 'VALID'}.get(o.Padding())
                        if hasattr(o, 'StrideW'):
                            opts['stride'] = (o.StrideH(), o.StrideW())
                    except Exception:
                        pass
                    break
            ins = [shape(op.Inputs(j)) for j in range(op.InputsLength())]
            outs = [shape(op.Outputs(j)) for j in range(op.OutputsLength())]
            ops.append((i, name, opts, ins, outs))
        return ops

# %% [markdown]
# ### T3.1 Convert, verify, compare graphs
# GPT-2 is converted first (the converter needs the most memory for it). Conversion time is measured
# separately (it is excluded from inference timing) and the converter's stage log is saved.

# %%
if SESSION == 'litert':
    T3 = {'convert': {}, 'verify': {}}
    TFL = {}
    for name, model, x in [('gpt2', gpt2, x_ids), ('resnet18', resnet, x_img)]:
        path = WORK / 'models' / '{}_fp32.tflite'.format(name)
        log = WORK / 'logs' / 'T3_1_convert_{}.txt'.format(name)
        t0 = time.perf_counter()
        with capture_output(log):
            litert_torch.convert(model, (x,)).export(str(path))
        dt = time.perf_counter() - t0
        TFL[name] = path
        text = log.read_text()
        stages = list(dict.fromkeys(re.findall(r'\[ ?DONE\] (.+?) \(\+', text)))
        T3['convert'][name] = {'seconds': dt, 'MB': path.stat().st_size / 1e6, 'stages': stages}
        print('{}: converted in {:.0f}s -> {:.1f} MB; stages:\n  - {}'.format(
            name, dt, path.stat().st_size / 1e6, '\n  - '.join(stages)))

    # correctness: same metrics as T2.4
    with torch.no_grad():
        ref_r = resnet(torch.from_numpy(images[:20])).numpy()
        ref_g = gpt2(x_ids).numpy()
    it = make_interp(TFL['resnet18'])
    out_r = np.concatenate([run_interp(it, images[i:i + 1])[0] for i in range(20)])
    it = make_interp(TFL['gpt2'])
    out_g = run_interp(it, windows[:1])[0]
    T3['verify'] = {'resnet18': {'max_abs_logit_err': float(np.abs(out_r - ref_r).max()),
                                 'top1_agreement': float((out_r.argmax(1) == ref_r.argmax(1)).mean())},
                    'gpt2': {'max_abs_logit_err': float(np.abs(out_g - ref_g).max()),
                             'argmax_agreement': float((out_g.argmax(-1) == ref_g.argmax(-1)).mean())}}
    print(json.dumps(T3['verify'], indent=1))
    check('T3.1 ResNet-18 LiteRT correctness', T3['verify']['resnet18']['top1_agreement'] == 1.0, T3['verify']['resnet18'])
    check('T3.1 GPT-2 LiteRT correctness', T3['verify']['gpt2']['argmax_agreement'] >= 0.99, T3['verify']['gpt2'])

    # operator histograms
    for name in ['resnet18', 'gpt2']:
        h = tflite_ops(TFL[name])
        T3.setdefault('hist', {})[name] = dict(h.most_common())
        print('\n{}: {} LiteRT operators'.format(name, sum(h.values())))
        save_table('T3_1_hist_{}'.format(name), ['LiteRT built-in operator', 'count'], [[k, v] for k, v in h.most_common()])
    save_result('task3', {'T3_1': T3})

# %% [markdown]
# **Finding the three requested examples automatically** (then confirm them in Model Explorer):
# * *fused*: `CONV_2D` / `ADD` / `FULLY_CONNECTED` whose `fused_activation_function` is `RELU` — the
#   ATen `relu` and the `batch_norm` (folded into the conv's weights and bias) have no op of their own;
#   `addmm` → one `FULLY_CONNECTED` that carries its bias.
# * *decomposed*: one ATen op that became several LiteRT ops, e.g. a stride-2 `convolution` with
#   symmetric padding → `PAD` + `CONV_2D(padding=VALID)`, `max_pool2d(padding=1)` → `PADV2` + `MAX_POOL_2D`,
#   and GPT-2's `native_layer_norm` → a chain of `MEAN`/`SQUARED_DIFFERENCE`/`RSQRT`/`MUL`/`ADD` ops (if not
#   kept as a composite).
# * *layout change*: `TRANSPOSE` ops — in ResNet-18 the NCHW input is transposed once to NHWC, which the
#   whole convolution stack then uses.

# %%
if SESSION == 'litert':
    G = {name: tflite_graph(TFL[name]) for name in TFL}
    for name in ['resnet18', 'gpt2']:
        lines = ['{:4d} {:22s} {:45s} in={} out={}'.format(i, op, str(o), ins[:2], outs) for i, op, o, ins, outs in G[name]]
        (WORK / 'ir' / 'T3_1_{}_tflite_ops.txt'.format(name)).write_text('\n'.join(lines))
    fused = [(n, i, op, o) for n in G for i, op, o, _, _ in G[n] if o.get('fused_activation') not in (None, 'NONE')]
    pads = [(i, op, o, ins, outs) for i, op, o, ins, outs in G['resnet18'] if op in ('PAD', 'PADV2')]
    transposes = [(n, i, ins, outs) for n in G for i, op, o, ins, outs in G[n] if op == 'TRANSPOSE']
    print('Ops with a fused activation: {} (first: {})'.format(len(fused), fused[:3]))
    print('PAD/PADV2 ops in ResNet-18 (each is half of a decomposed conv/maxpool):')
    for p in pads:
        nxt = G['resnet18'][p[0] + 1]
        print('  #{} {} {} -> next op #{} {} {}'.format(p[0], p[1], p[4], nxt[0], nxt[1], nxt[2]))
    print('TRANSPOSE ops (first 4):', transposes[:4])
    # GPT-2 block 0: list the op sequence between the first two FULLY_CONNECTED ops to show layer norm etc.
    first_fc = [i for i, op, *_ in G['gpt2'] if op == 'FULLY_CONNECTED'][:2]
    print('\nGPT-2 ops before the first FULLY_CONNECTED (embedding + first layer norm):')
    for i, op, o, ins, outs in G['gpt2'][:first_fc[0] + 1]:
        print('  #{:3d} {:22s} -> {}'.format(i, op, outs))
    # one GPT-2 block = distance between corresponding FULLY_CONNECTED ops of consecutive blocks
    fc = [i for i, op, *_ in G['gpt2'] if op == 'FULLY_CONNECTED']
    if len(fc) < 24:                         # linear layers emitted as BATCH_MATMUL instead
        fc = [i for i, op, *_ in G['gpt2'] if op in ('FULLY_CONNECTED', 'BATCH_MATMUL')]
    n_fc = len(fc) // 12                     # matmul-type ops per block (+ the LM head at the end)
    blk_ops = collections.Counter(op for _, op, *_ in G['gpt2'][fc[n_fc]:fc[2 * n_fc]]) if n_fc else {}
    print('\nGPT-2: {} LiteRT ops per transformer block: {}'.format(sum(blk_ops.values()), dict(blk_ops)))
    save_result('task3', {'T3_1_examples': {'fused': fused[:10], 'pads': pads, 'transposes': transposes[:10]},
                          'T3_1_per_block_gpt2': dict(blk_ops)})

# %% [markdown]
# ### T3.2 Delegation and operator profiling
# * Latency with 2 threads: XNNPACK (default resolver) vs built-in kernels only.
# * The delegate's log line "Replacing N out of M node(s) with delegate … yielding K partitions" is
#   captured when the interpreter is created.
# * Operator-level profile with the C++ `benchmark_model` tool (`--enable_op_profiling=true`), once with
#   `--use_xnnpack=true` and once with `--use_xnnpack=false`.

# %%
if SESSION == 'litert':
    T3_2 = {}
    for name, x in [('resnet18', images[:1]), ('gpt2', windows[:1])]:
        log = WORK / 'logs' / 'T3_2_delegate_{}.txt'.format(name)
        with capture_output(log):
            it_x = make_interp(TFL[name], xnnpack=True)
        it_b = make_interp(TFL[name], xnnpack=False)
        msg = re.findall(r'Replacing \d+ out of \d+ node\(s\).*', log.read_text())
        T3_2[name] = {'xnnpack_ms': bench(lambda: run_interp(it_x, x))['median_ms'],
                      'builtin_ms': bench(lambda: run_interp(it_b, x))['median_ms'],
                      'delegate_log': msg}
        print(name, T3_2[name])

    import urllib.request
    BM = SCRATCH / 'benchmark_model'
    PROFILE_HEADER = 'Operator-wise Profiling Info for Regular Benchmark Runs'

    def run_benchmark_model(path, xnnpack=True, extra=''):
        out = sh('{} --graph={} --num_threads={} --enable_op_profiling=true --use_xnnpack={} '
                 '--warmup_runs=10 --num_runs=20 {}'.format(BM, path, NUM_THREADS,
                                                            'true' if xnnpack else 'false', extra),
                 quiet=True, check=False)
        tag = '{}_{}'.format(pathlib.Path(path).stem, 'xnnpack' if xnnpack else 'builtin')
        (WORK / 'logs' / 'benchmark_model_{}.txt'.format(tag)).write_text(out)
        return out

    def summary_by_node_type(out):
        """Rows of the 'Summary by node type' table of the regular-run profile.
        The tool separates the columns with tabs and pads them with spaces, and a node type may
        itself contain spaces ('Convolution (NHWC, F32) IGEMM'), so split on tabs, not whitespace."""
        prof = out[out.find(PROFILE_HEADER):]
        sec = prof[prof.find('Summary by node type'):]
        rows = []
        for line in sec.splitlines()[1:]:
            cells = [c.strip() for c in line.split('\t') if c.strip()]
            if len(cells) >= 4 and not cells[0].startswith('['):
                try:
                    rows.append((cells[0], int(cells[1]), float(cells[2]), float(cells[3].rstrip('%'))))
                    continue
                except ValueError:
                    pass
            if rows:          # the table ends at the first non-data line after it
                break
        return rows

    try:
        if not BM.exists():
            urllib.request.urlretrieve(BENCHMARK_MODEL_URL, BM)
            BM.chmod(0o755)
        for name in ['resnet18', 'gpt2']:
            for xnn in [True, False]:
                out = run_benchmark_model(TFL[name], xnn)
                key = 'xnnpack' if xnn else 'builtin'
                deleg = re.search(r'Explicitly applied XNNPACK delegate.*', out)
                avg = re.search(r'Inference \(avg\):\s*([\d.e+]+)', out)
                # "... w/ N delegate kernels" = N delegate partitions; the in-process absl log of
                # the interpreter is not captured on this build, so take the count from the tool.
                parts = re.search(r'w/ (\d+) delegate kernels', out)
                nodes = re.search(r'Number of nodes executed: (\d+)', out)
                T3_2[name]['bm_' + key] = {'delegation': deleg.group(0) if deleg else None,
                                           'partitions': int(parts.group(1)) if parts else None,
                                           'nodes_executed': int(nodes.group(1)) if nodes else None,
                                           'avg_us': float(avg.group(1)) if avg else None,
                                           'by_node_type': summary_by_node_type(out)[:10]}
                print('\n{} [{}] {}'.format(name, key, deleg.group(0) if deleg else ''))
                save_table('T3_2_top5_{}_{}'.format(name, key), ['node type', 'count', 'avg ms', '%'],
                           [list(r) for r in summary_by_node_type(out)[:5]])
    except Exception as e:
        print('benchmark_model failed:', repr(e)[:300])
    save_table('T3_2_latency', ['model', 'XNNPACK (ms)', 'built-in only (ms)', 'XNNPACK speed-up'],
               [[n, T3_2[n]['xnnpack_ms'], T3_2[n]['builtin_ms'], T3_2[n]['builtin_ms'] / T3_2[n]['xnnpack_ms']]
                for n in T3_2])
    save_result('task3', {'T3_2': T3_2})

# %% [markdown]
# ### T3.3 Dynamic-range INT8 quantization
# `recipe.dynamic_wi8_afp32()` stores weights as INT8 (per-channel scales) and keeps activations FP32;
# kernels quantize activations on the fly. We measure size, XNNPACK latency (2 threads), ResNet-18 top-1
# agreement with the FP32 model on all 200 images, and GPT-2 perplexity on the 50 WikiText windows:
# PPL = exp(mean over windows and positions t = 0..126 of −log p(token[t+1] | tokens[≤t])).

# %%
if SESSION == 'litert':
    from ai_edge_quantizer import quantizer, recipe

    def log_softmax(z):
        z = z - z.max(-1, keepdims=True)
        return z - np.log(np.exp(z).sum(-1, keepdims=True))

    def perplexity(it, wins):
        nll = []
        for w in wins:
            logits = run_interp(it, w[None])[0][0]                     # (128, vocab)
            lp = log_softmax(logits[:-1].astype(np.float64))
            nll.append(-lp[np.arange(127), w[1:]])
        return float(np.exp(np.concatenate(nll).mean()))

    T3_3 = {}
    for name in ['resnet18', 'gpt2']:
        q_path = WORK / 'models' / '{}_int8_dynamic.tflite'.format(name)
        t0 = time.perf_counter()
        qt = quantizer.Quantizer(str(TFL[name]))
        qt.load_quantization_recipe(recipe.dynamic_wi8_afp32())
        qt.quantize().export_model(str(q_path), overwrite=True)   # re-runs must replace the file
        T3_3[name] = {'quantize_s': time.perf_counter() - t0}
        for kind, p in [('fp32', TFL[name]), ('int8', q_path)]:
            it = make_interp(p)
            x = images[:1] if name == 'resnet18' else windows[:1]
            T3_3[name][kind] = {'MB': p.stat().st_size / 1e6, 'ms': bench(lambda: run_interp(it, x))['median_ms']}
            if name == 'resnet18':
                T3_3[name][kind]['pred'] = np.array([run_interp(it, images[i:i + 1])[0].argmax() for i in range(200)])
            else:
                T3_3[name][kind]['ppl'] = perplexity(it, windows)
        if name == 'resnet18':
            T3_3[name]['top1_agree_int8_vs_fp32'] = float((T3_3[name]['int8']['pred'] == T3_3[name]['fp32']['pred']).mean())
            for k in ('fp32', 'int8'):
                T3_3[name][k].pop('pred')
        T3_3[name]['int8_ops'] = dict(tflite_ops(q_path).most_common())
        print(name, json.dumps(T3_3[name], indent=1, default=str))
    rows = []
    for n in T3_3:
        for k in ('fp32', 'int8'):
            acc = (T3_3[n].get('top1_agree_int8_vs_fp32', '') if k == 'int8' else 1.0) if n == 'resnet18' else T3_3[n][k]['ppl']
            rows.append([n, k, T3_3[n][k]['MB'], T3_3[n][k]['ms'], acc])
    save_table('T3_3_int8', ['model', 'weights', 'size (MB)', 'latency XNNPACK 2 thr (ms)',
                             'ResNet: top-1 agreement / GPT-2: perplexity'], rows)
    save_result('task3', {'T3_3': T3_3})
