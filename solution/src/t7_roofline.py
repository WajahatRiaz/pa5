# %% [markdown]
# ## Task 7: Roofline Analysis of Prefill and Decode (Qwen2.5-1.5B-Instruct)
# ### Models
# The official FP16 and Q4_K_M files come from `Qwen/Qwen2.5-1.5B-Instruct-GGUF`; Q8_0, Q6_K, Q4_K_M, Q3_K_M
# and Q2_K are quantized **from the FP16 file** with `llama-quantize` (the official Q4_K_M is kept as a check —
# note it stores a separate `output.weight`, while the FP16 file has tied embeddings, so the two Q4_K_M files differ).

# %%
if SESSION == 'llamacpp':
    from huggingface_hub import hf_hub_download
    QWEN_REPO = 'Qwen/Qwen2.5-1.5B-Instruct-GGUF'
    QWEN = SCRATCH / 'qwen'
    QF = {'F16': pathlib.Path(hf_hub_download(QWEN_REPO, 'qwen2.5-1.5b-instruct-fp16.gguf', local_dir=str(QWEN))),
          'Q4_K_M_official': pathlib.Path(hf_hub_download(QWEN_REPO, 'qwen2.5-1.5b-instruct-q4_k_m.gguf', local_dir=str(QWEN)))}
    QUANT_TIME = {}
    for ft in ['Q8_0', 'Q6_K', 'Q4_K_M', 'Q3_K_M', 'Q2_K']:
        QF[ft] = QWEN / 'qwen1.5b-{}.gguf'.format(ft.lower())
        if not QF[ft].exists():
            t0 = time.perf_counter()
            sh('{}/llama-quantize {} {} {} {}'.format(BIN, QF['F16'], QF[ft], ft, NPROC), tail=2)
            QUANT_TIME[ft] = time.perf_counter() - t0
    for k, p in QF.items():
        print('{:16s} {:8.1f} MB  {}'.format(k, p.stat().st_size / 1e6, p.name))
    save_result('task7', {'qwen_files_MB': {k: p.stat().st_size / 1e6 for k, p in QF.items()},
                          'quantize_s': QUANT_TIME, 'source': QWEN_REPO})

# %% [markdown]
# ### T7.1 (a) Memory bandwidth — large-array copy, 1 GiB per array, read + write counted
# The C benchmark (also `src/bandwidth.c`) copies a 1 GiB array into another with 1 and 2 OpenMP threads and
# reports `2 × bytes / time` (bytes read + bytes written). `memcpy` uses non-temporal stores for such sizes, so
# the destination is not read first (no write-allocate traffic).

# %%
if SESSION == 'llamacpp':
    BW_SRC = r'''
#include <omp.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#define BYTES (1UL << 30)
#define N_REPEAT 10
static double now(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec+1e-9*t.tv_nsec;}
static int cmp(const void*a,const void*b){double x=*(const double*)a,y=*(const double*)b; return (x>y)-(x<y);}
int main(int argc, char **argv){
  int threads = argc > 1 ? atoi(argv[1]) : 1; omp_set_num_threads(threads);
  char *src = aligned_alloc(4096, BYTES), *dst = aligned_alloc(4096, BYTES);
  #pragma omp parallel
  { int t=omp_get_thread_num(), n=omp_get_num_threads(); size_t c=BYTES/n, o=t*c; memset(src+o,1,c); memset(dst+o,0,c); }
  double gbs[N_REPEAT];
  for (int r = 0; r < N_REPEAT; r++) {
    double t0 = now();
    #pragma omp parallel
    { int t=omp_get_thread_num(), n=omp_get_num_threads(); size_t c=BYTES/n, o=t*c; memcpy(dst+o, src+o, c); }
    gbs[r] = 2.0 * BYTES / (now() - t0) / 1e9;    /* bytes read + bytes written */
  }
  volatile char s = dst[BYTES-1]; (void)s;
  qsort(gbs, N_REPEAT, sizeof(double), cmp);
  printf("threads=%d best=%.2f median=%.2f\n", threads, gbs[N_REPEAT-1], gbs[N_REPEAT/2]);
  return 0;
}
'''
    (WORK / 'bandwidth.c').write_text(BW_SRC)
    sh('gcc -O3 -march=native -fopenmp {} -o {}'.format(WORK / 'bandwidth.c', SCRATCH / 'bandwidth'))
    BW = {}
    for th in [1, 2]:
        o = sh('OMP_PROC_BIND=close {} {}'.format(SCRATCH / 'bandwidth', th), quiet=True)
        m = re.search(r'best=([\d.]+) median=([\d.]+)', o)
        BW[th] = {'best_GBs': float(m.group(1)), 'median_GBs': float(m.group(2))}
    print('measured copy bandwidth (read+write):', BW)
    save_table('T7_1_bandwidth', ['threads', 'best (GB/s)', 'median (GB/s)'],
               [[t, v['best_GBs'], v['median_GBs']] for t, v in BW.items()])
    save_result('task7', {'bandwidth': BW})

# %% [markdown]
# ### T7.1 (b) Bytes read per generated token and predicted decode bound
# For every file we read the **actual** tensor types with gguf-py and add up the bytes that one decode step must
# stream from DRAM: every 2-D weight inside the blocks, plus the LM head. Qwen2.5-1.5B has **tied embeddings** in
# the FP16 file (no `output.weight`), so `token_embd.weight` *is* the LM head and is read in full every token,
# even though the embedding lookup itself (GET_ROWS) touches only one row. In the official Q4_K_M file a separate
# `output.weight` exists; then `token_embd` is only gathered (one row) and `output.weight` is read in full.
#
# Bound: `tokens/s ≤ bandwidth / bytes_per_token` (KV-cache reads are added for a context of n tokens:
# 2·n_layer·n_kv_head·d_head·2 bytes = 28 kB per token of context at F16; small at tg128).

# %%
if SESSION == 'llamacpp':
    KV_PER_TOKEN_F16 = 2 * 28 * 2 * 128 * 2           # K and V, 28 layers, 2 KV heads x 128, f16
    PRED = {}
    for ft in ['F16', 'Q8_0', 'Q4_K_M', 'Q2_K', 'Q4_K_M_official']:
        tens = gguf_tensors(QF[ft])
        bpt = bytes_per_token(tens, n_ctx=64, kv_bytes_per_token=KV_PER_TOKEN_F16)   # mean context in tg128
        PRED[ft] = {'bytes_per_token': bpt['total_bytes'], 'tied': bpt['tied_embeddings'],
                    'bpw_matrices': effective_bpw(tens),
                    'pred_tps_1t': decode_bound_tps(BW[1]['best_GBs'], bpt['total_bytes']),
                    'pred_tps_2t': decode_bound_tps(BW[2]['best_GBs'], bpt['total_bytes'])}
    save_table('T7_1_predictions', ['file', 'tied emb.', 'effective bpw', 'bytes / token (MB)',
                                    'bound 1 thread (tok/s)', 'bound 2 threads (tok/s)'],
               [[k, v['tied'], v['bpw_matrices'], v['bytes_per_token'] / 1e6, v['pred_tps_1t'], v['pred_tps_2t']]
                for k, v in PRED.items()])
    # arithmetic intensity: FLOPs = 2 x (weights multiplied) x tokens ; bytes = weight bytes read once
    n_mat = sum(x[2] for x in gguf_tensors(QF['F16']) if len(x[4]) == 2)   # incl. tied LM head
    AI = []
    for ft in ['F16', 'Q8_0', 'Q4_K_M', 'Q2_K']:
        b = PRED[ft]['bytes_per_token']
        AI.append([ft, arithmetic_intensity(n_mat, b, 1), arithmetic_intensity(n_mat, b, 512)])
    save_table('T7_1_arithmetic_intensity', ['format', 'decode (FLOP/byte)', 'prefill 512 tokens (FLOP/byte)'], AI)
    save_result('task7', {'predictions': PRED, 'arithmetic_intensity': AI, 'n_matrix_weights': n_mat})

# %% [markdown]
# ### T7.2 Measure with `llama-bench` (pp512 / tg128, 1 and 2 threads, 5 repetitions)
# `-o json` makes the output machine-readable (`avg_ts` = mean tokens/s, `stddev_ts` = standard deviation).

# %%
if SESSION == 'llamacpp':
    def llama_bench(model, args):
        log = WORK / 'logs' / 'llama_bench_{}_{}.json'.format(pathlib.Path(model).stem, re.sub(r'\W+', '_', args))
        if log.exists() and log.stat().st_size > 10:
            out = log.read_text()
            print('reusing', log.name)
        else:
            out = sh('{}/llama-bench -m {} {} -o json'.format(BIN, model, args), quiet=True, check=False)
            log.write_text(out)
        j = json.loads(out[out.find('['):out.rfind(']') + 1])
        return [{'test': 'pp{}'.format(e['n_prompt']) if e['n_gen'] == 0 else 'tg{}'.format(e['n_gen']),
                 'threads': e['n_threads'], 'depth': e.get('n_depth', 0), 'tps': e['avg_ts'], 'sd': e['stddev_ts'],
                 'size_MB': e['model_size'] / 1e6, 'params': e['model_n_params']} for e in j]

    MEAS = {}
    if RUN_LLAMA_BENCH:
        for ft in ['F16', 'Q8_0', 'Q4_K_M', 'Q2_K']:
            MEAS[ft] = llama_bench(QF[ft], '-p 512 -n 128 -r 5 -t 1,2')
            print(ft, [(m['test'], m['threads'], round(m['tps'], 2), round(m['sd'], 2)) for m in MEAS[ft]])
        # GPT-2 small: F16, Q8_0, Q4_0 (quantized from the F32 file)
        G2 = {'F16': WORK / 'models' / 'gpt2-f16.gguf', 'Q8_0': DEFAULT['Q8_0'], 'Q4_0': DEFAULT['Q4_0']}
        if not G2['F16'].exists():
            sh('{}/llama-quantize {} {} F16'.format(BIN, F32, G2['F16']), tail=1)
        for ft, p in G2.items():
            MEAS['gpt2_' + ft] = llama_bench(p, '-p 512 -n 128 -r 5 -t 1,2')
            bpt = bytes_per_token(gguf_tensors(p))['total_bytes']
            PRED['gpt2_' + ft] = {'bytes_per_token': bpt, 'bpw_matrices': effective_bpw(gguf_tensors(p)),
                                  'pred_tps_1t': decode_bound_tps(BW[1]['best_GBs'], bpt),
                                  'pred_tps_2t': decode_bound_tps(BW[2]['best_GBs'], bpt)}
        save_result('task7', {'measured': MEAS, 'predictions': PRED})
    elif (WORK / 'results' / 'task7.json').exists():
        # Notebook re-run after a completed sweep: restore measurements so later cells still have outputs.
        prev = json.loads((WORK / 'results' / 'task7.json').read_text())
        MEAS = prev.get('measured', {})
        PRED.update(prev.get('predictions', {}))
        print('loaded {} measured configs from results/task7.json'.format(len(MEAS)))
    rows = []
    for k, ms in MEAS.items():
        for m in ms:
            p = PRED[k]['pred_tps_{}t'.format(m['threads'])] if m['test'].startswith('tg') else None
            rows.append([k, m['test'], m['threads'], m['tps'], m['sd'], p if p else '-',
                         '{:.0%}'.format(m['tps'] / p) if p else '-'])
    save_table('T7_2_measurements', ['model', 'test', 'threads', 'mean (tok/s)', 'std (tok/s)',
                                     'bandwidth bound (tok/s)', 'measured / bound'], rows)

# %% [markdown]
# ### T7.2 Plots: predicted vs measured decode, and throughput vs bits per weight

# %%
if SESSION == 'llamacpp' and MEAS:
    import matplotlib.pyplot as plt
    fig, ax = plt.subplots(1, 3, figsize=(17, 4.8))
    for th, mk in [(1, 'o'), (2, 's')]:
        xs, ys, labels = [], [], []
        for k in MEAS:
            tg = next(m['tps'] for m in MEAS[k] if m['test'] == 'tg128' and m['threads'] == th)
            xs.append(PRED[k]['pred_tps_{}t'.format(th)]); ys.append(tg); labels.append(k)
        ax[0].scatter(xs, ys, marker=mk, s=60, label='{} thread{}'.format(th, 's' if th > 1 else ''))
        for x, y, l in zip(xs, ys, labels):
            ax[0].annotate(l, (x, y), fontsize=8, xytext=(4, 2), textcoords='offset points')
    lim = max(ax[0].get_xlim()[1], ax[0].get_ylim()[1])
    ax[0].plot([0, lim], [0, lim], 'k--', lw=1, label='measured = bound')
    ax[0].set_xscale('log'); ax[0].set_yscale('log')
    ax[0].set_xlabel('predicted decode bound (tokens/s)'); ax[0].set_ylabel('measured tg128 (tokens/s)')
    ax[0].set_title('Decode: measured vs bandwidth bound'); ax[0].legend(fontsize=8)
    for j, test in [(1, 'pp512'), (2, 'tg128')]:
        for th, mk in [(1, 'o-'), (2, 's-')]:
            ks = ['F16', 'Q8_0', 'Q4_K_M', 'Q2_K']
            bpw = [PRED[k]['bpw_matrices'] for k in ks]
            v = [next(m['tps'] for m in MEAS[k] if m['test'] == test and m['threads'] == th) for k in ks]
            ax[j].plot(bpw, v, mk, label='{} thread(s)'.format(th))
            for x, y, l in zip(bpw, v, ks):
                ax[j].annotate(l, (x, y), fontsize=8, xytext=(4, 2), textcoords='offset points')
        ax[j].set_xlabel('effective bits per weight (2-D tensors)'); ax[j].set_ylabel('{} throughput (tokens/s)'.format(test))
        ax[j].set_title('Qwen2.5-1.5B {} vs bits/weight'.format(test)); ax[j].legend(fontsize=8)
    plt.tight_layout()
    plt.savefig(WORK / 'figures' / 'T7_2_roofline_plots.png', dpi=150)
    plt.show()
