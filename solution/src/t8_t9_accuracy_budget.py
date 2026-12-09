# %% [markdown]
# ## Task 8: Accuracy, Size, and Speed
# ### T8.1 Perplexity trade-off
# `llama-perplexity -f wiki.test.raw -c 512 --chunks 40` (≈ 20k tokens) for F16, Q8_0, Q6_K, Q4_K_M, Q3_K_M, Q2_K.
# Accuracy-only runs may use all vCPUs (`-t $(nproc)`); every *timing* still uses `-t 2`. Decode speed for
# formats not measured in T7.2 (Q6_K, Q3_K_M) is measured here with `llama-bench -p 0 -n 128 -r 5 -t 2`.

# %%
if SESSION == 'llamacpp':
    def perplexity(model, extra=''):
        tag = '{}_{}'.format(pathlib.Path(model).stem, re.sub(r'\W+', '_', extra))
        log = WORK / 'logs' / 'ppl_{}.txt'.format(tag)
        # Reuse a previous llama-perplexity log when present (notebook re-runs after a full sweep).
        if log.exists():
            out = log.read_text()
            m = re.search(r'Final estimate: PPL = ([\d.]+) \+/- ([\d.]+)', out)
            if m:
                print('reusing {} (PPL = {} ± {})'.format(log.name, m.group(1), m.group(2)))
                return (float(m.group(1)), float(m.group(2)))
        out = sh('{}/llama-perplexity -m {} -f {} -c 512 --chunks 40 -t {} {}'.format(BIN, model, WIKI_RAW, NPROC, extra),
                 quiet=True, check=False)
        log.write_text(out)
        m = re.search(r'Final estimate: PPL = ([\d.]+) \+/- ([\d.]+)', out)
        return (float(m.group(1)), float(m.group(2))) if m else (float('nan'), float('nan'))

    FORMATS = ['F16', 'Q8_0', 'Q6_K', 'Q4_K_M', 'Q3_K_M', 'Q2_K']
    PPL, TG = {}, {}
    if RUN_PERPLEXITY:
        for ft in FORMATS:
            t0 = time.perf_counter()
            PPL[ft] = perplexity(QF[ft])
            print('{:7s} PPL = {:.4f} ± {:.4f}   ({:.0f} s)'.format(ft, *PPL[ft], time.perf_counter() - t0))
    for ft in FORMATS:
        if ft in MEAS:
            TG[ft] = next(m['tps'] for m in MEAS[ft] if m['test'] == 'tg128' and m['threads'] == 2)
        elif RUN_LLAMA_BENCH:
            TG[ft] = llama_bench(QF[ft], '-p 0 -n 128 -r 5 -t 2')[0]['tps']
    SIZE = {ft: QF[ft].stat().st_size / 1e6 for ft in FORMATS}

    def pareto(points):
        """points: {name: (cost, ppl)} with lower = better for both; returns the non-dominated names."""
        keep = []
        for a, (ca, pa) in points.items():
            if not any((cb <= ca and pb <= pa) and (cb < ca or pb < pa) for b, (cb, pb) in points.items() if b != a):
                keep.append(a)
        return keep

    if PPL:
        par_size = pareto({f: (SIZE[f], PPL[f][0]) for f in FORMATS})
        par_speed = pareto({f: (-TG[f], PPL[f][0]) for f in FORMATS if f in TG})
        save_table('T8_1_tradeoff', ['format', 'perplexity (± s.e.)', 'file size (MB)', 'decode tg128, 2 thr (tok/s)',
                                     'Pareto (size)', 'Pareto (speed)'],
                   [[f, '{:.3f} ± {:.3f}'.format(*PPL[f]), SIZE[f], TG.get(f, 'n/a'),
                     'yes' if f in par_size else '', 'yes' if f in par_speed else ''] for f in FORMATS])
        import matplotlib.pyplot as plt
        fig, ax = plt.subplots(1, 2, figsize=(12, 4.6))
        for j, (xs, xl, par) in enumerate([({f: SIZE[f] for f in FORMATS}, 'file size (MB)', par_size),
                                            ({f: TG[f] for f in TG}, 'decode speed, 2 threads (tokens/s)', par_speed)]):
            for f, x in xs.items():
                ax[j].scatter(x, PPL[f][0], s=70, c='C3' if f in par else 'C0', zorder=3)
                ax[j].annotate(f, (x, PPL[f][0]), xytext=(5, 3), textcoords='offset points')
            front = sorted((xs[f], PPL[f][0]) for f in par if f in xs)
            ax[j].plot(*zip(*front), 'C3--', lw=1, label='Pareto front')
            ax[j].set_xlabel(xl); ax[j].set_ylabel('WikiText-2 perplexity (c=512, 40 chunks)'); ax[j].legend()
        ax[0].set_title('Perplexity vs size'); ax[1].set_title('Perplexity vs decode speed')
        plt.tight_layout(); plt.savefig(WORK / 'figures' / 'T8_1_pareto.png', dpi=150); plt.show()
        save_result('task8', {'ppl': PPL, 'size_MB': SIZE, 'tg128_2t': TG, 'pareto_size': par_size, 'pareto_speed': par_speed})

# %% [markdown]
# ### T8.2 Importance matrix
# `llama-imatrix` on the F16 model with **calibration text from the WikiText-2 training split** (`calib.train.txt`,
# no overlap with the test split), `-c 512 --chunks 40`; then `llama-quantize --imatrix` for Q3_K_M and Q2_K.

# %%
if SESSION == 'llamacpp':
    IMAT = QWEN / 'qwen1.5b-imatrix.gguf'
    if RUN_PERPLEXITY:
        if not IMAT.exists():
            t0 = time.perf_counter()
            sh('{}/llama-imatrix -m {} -f {} -o {} -c 512 --chunks 40 -t {}'.format(BIN, QF['F16'], CALIB, IMAT, NPROC), tail=3)
            print('imatrix in {:.0f}s'.format(time.perf_counter() - t0))
        for ft in ['Q3_K_M', 'Q2_K']:
            QF[ft + '_imat'] = QWEN / 'qwen1.5b-{}-imat.gguf'.format(ft.lower())
            if not QF[ft + '_imat'].exists():
                sh('{}/llama-quantize --imatrix {} {} {} {} {}'.format(BIN, IMAT, QF['F16'], QF[ft + '_imat'], ft, NPROC), tail=1)
            PPL[ft + '_imat'] = perplexity(QF[ft + '_imat'])
        rows = [[ft, '{:.3f} ± {:.3f}'.format(*PPL[ft]), '{:.3f} ± {:.3f}'.format(*PPL[ft + '_imat']),
                 100 * (PPL[ft][0] - PPL[ft + '_imat'][0]) / PPL[ft][0],
                 100 * (PPL[ft][0] - PPL['F16'][0]) / PPL['F16'][0], 100 * (PPL[ft + '_imat'][0] - PPL['F16'][0]) / PPL['F16'][0]]
                for ft in ['Q3_K_M', 'Q2_K']]
        save_table('T8_2_imatrix', ['format', 'PPL without imatrix', 'PPL with imatrix', 'PPL reduction (%)',
                                    'gap to F16 without (%)', 'gap to F16 with (%)'], rows)
        save_result('task8', {'ppl': PPL})

# %% [markdown]
# ## Task 9: Deploying Under a Budget (≤ 1 GB peak RSS incl. KV cache, ≥ 8 tok/s at 2 threads with a full
# 2,048-token context, n_ctx = 2,048)
# **(a) Calculate before measuring.** Memory = weights (actual tensor bytes; llama.cpp mmaps the file and touches
# every weight) + KV cache (Background formula) + runtime overhead. The overhead is dominated by the compute
# buffer, whose worst case is reserved for a full micro-batch (`n_ubatch` = 512 tokens): the logits alone are
# n_vocab × n_ubatch × 4 B = 151,936 × 512 × 4 B ≈ 311 MB, plus activations (≈ 25 MB) and ≈ 60 MB for the
# binary, vocabulary and thread pools. A smaller micro-batch (`-ub 128`) shrinks that buffer ≈ 4×.
# Quantizing V requires flash attention (`-fa on`).
#
# **Weight repacking.** On x86 the CPU backend copies the weights of supported quantized types into an extra,
# SIMD-friendly buffer at load time (`CPU_REPACK`, or `AMX` on Sapphire/Emerald Rapids; the load log prints
# "… model buffer size"). With mmap the original file pages have also been read, so **both copies count in RSS**.
# `--repack 0` (llama-bench / llama-cli `--no-repack`) keeps one copy. We therefore measure candidates both ways.

# %%
if SESSION == 'llamacpp':
    GB = 1e9
    CANDIDATES = [   # (name, model key, k type, v type, ubatch, repack)
        ('Q4_K_M, f16 KV, ub512, repack', 'Q4_K_M', 'f16', 'f16', 512, 1),
        ('Q4_K_M, q8_0 KV, ub128, no repack', 'Q4_K_M', 'q8_0', 'q8_0', 128, 0),
        ('Q3_K_M+imat, q8_0 KV, ub128, repack', 'Q3_K_M_imat', 'q8_0', 'q8_0', 128, 1),
        ('Q3_K_M+imat, q8_0 KV, ub128, no repack', 'Q3_K_M_imat', 'q8_0', 'q8_0', 128, 0),
        ('Q2_K+imat, q8_0 KV, ub128, no repack', 'Q2_K_imat', 'q8_0', 'q8_0', 128, 0),
        ('0.5B Q8_0, q8_0 KV, ub128, no repack', 'Q8_0_0.5B', 'q8_0', 'q8_0', 128, 0),
    ]
    if 'Q8_0_0.5B' not in QF:
        QF['Q8_0_0.5B'] = pathlib.Path(hf_hub_download('Qwen/Qwen2.5-0.5B-Instruct-GGUF',
                                                       'qwen2.5-0.5b-instruct-q8_0.gguf', local_dir=str(QWEN)))
    for k in ['Q3_K_M_imat', 'Q2_K_imat']:           # fall back to the plain files if T8.2 was skipped
        QF.setdefault(k, QF[k.replace('_imat', '')])

    def overhead_bytes(n_vocab, n_embd, n_ff, ubatch):
        logits = n_vocab * ubatch * 4
        acts = ubatch * (n_ff * 3 + n_embd * 6) * 4
        return logits + acts + 60e6

    CALC = []
    for name, key, kt, vt, ub, rp in CANDIDATES:
        small = '0.5B' in key
        hp = QWEN25_0P5B if small else QWEN25_1P5B
        w = sum(x[3] for x in gguf_tensors(QF[key]))
        kv = kv_cache_bytes(hp['n_layer'], 2048, hp['n_kv_head'], hp['d_head'], kt, vt)
        ov = overhead_bytes(hp['n_vocab'], hp['n_embd'], 4864 if small else 8960, ub)
        CALC.append([name, w / 1e6, kv / 1e6, ov / 1e6, (w + kv + ov) / 1e6, 'fits' if w + kv + ov <= GB else 'over'])
    save_table('T9_calculated', ['candidate', 'weights (MB)', 'KV cache 2048 (MB)', 'overhead (MB)', 'total (MB)',
                                 'vs 1 GB'], CALC)
    print('(repack = 1 can add up to one more copy of the weights; see the load log "... model buffer size")')

# %% [markdown]
# **(b) Measure** peak RSS at full context *and* decode speed in one run: `llama-bench -p 0 -n 64 -d 2048 -r 3 -t 2`
# (the 2,048-token depth is filled before timing tg64; flags `-ctk/-ctv/-fa on/-ub/--repack` per candidate) wrapped by `peak_rss` (Python `resource` in a fresh
# wrapper process; `/usr/bin/time -v` is not installed on Kaggle). Perplexity reuses T8 where the candidate is
# identical; KV-quantized candidates are re-measured with the same `-ctk/-ctv/-fa` flags.

# %%
if SESSION == 'llamacpp':
    RSS_WRAPPER = ('import resource, subprocess, sys; r = subprocess.run(sys.argv[1:]); '
                   'print("Maximum resident set size (kbytes):", '
                   'resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss); sys.exit(r.returncode)')

    def peak_rss(cmd):
        out = sh('{} -c {} {}'.format(sys.executable, shlex.quote(RSS_WRAPPER), cmd), quiet=True, check=False)
        m = re.search(r'Maximum resident set size \(kbytes\): (\d+)', out)
        return (int(m.group(1)) * 1024 if m else None), out

    MEASURED = []
    if (WORK / 'tables' / 'T9_measured.md').exists() and (WORK / 'results' / 'task9.json').exists():
        prev = json.loads((WORK / 'results' / 'task9.json').read_text())['measured']
        MEASURED = prev
        for row in MEASURED:
            print(row)
        print('loaded {} T9 candidates from results/task9.json'.format(len(MEASURED)))
    else:
        for (name, key, kt, vt, ub, rp), calc in zip(CANDIDATES, CALC):
            flags = '-ctk {} -ctv {} -fa on -ub {} --repack {}'.format(kt, vt, ub, rp)
            log = WORK / 'logs' / 'T9_{}.txt'.format(re.sub(r'\W+', '_', name))
            if log.exists() and 'avg_ts' in log.read_text():
                out = log.read_text(); print('reusing', log.name)
                m = re.search(r'Maximum resident set size \(kbytes\): (\d+)', out)
                rss = int(m.group(1)) * 1024 if m else None
            else:
                rss, out = peak_rss('{}/llama-bench -m {} -p 0 -n 64 -d 2048 -r 3 -t 2 {} -o json'.format(BIN, QF[key], flags))
                log.write_text(out)
            j = json.loads(out[out.find('['):out.rfind(']') + 1])
            tg = j[0]['avg_ts']
            if RUN_PERPLEXITY:
                same_as_t8 = (kt, vt) == ('f16', 'f16') and key in PPL
                ppl = PPL[key] if same_as_t8 else perplexity(QF[key], '-ctk {} -ctv {} -fa on'.format(kt, vt))
            else:
                ppl = (float('nan'), float('nan'))
            ok = rss <= GB and tg >= 8
            MEASURED.append([name, calc[4], rss / 1e6, 100 * (rss - calc[4] * 1e6) / rss, tg, ppl[0], 'yes' if ok else 'no'])
            print(MEASURED[-1])
        save_table('T9_measured', ['candidate', 'calculated (MB)', 'measured peak RSS (MB)', 'calc error (%)',
                                   'decode tg64 @ d2048, 2 thr (tok/s)', 'WikiText-2 PPL', 'meets all constraints'], MEASURED)
    feasible = [r for r in MEASURED if r[-1] == 'yes' and r[5] == r[5]]
    if feasible:
        best = min(feasible, key=lambda r: r[5])
        print('\nChosen configuration: {} (PPL {:.3f}, {:.0f} MB, {:.1f} tok/s)'.format(best[0], best[5], best[2], best[4]))
    save_result('task9', {'calculated': CALC, 'measured': MEASURED})
