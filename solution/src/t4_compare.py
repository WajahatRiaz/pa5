# %% [markdown]
# ## Task 4: Comparing the Two Stacks
# Tasks 2 and 3 run in different sessions (TVM and LiteRT cannot share a Python environment), so each
# session saves its numbers to `WORK/results/task2.json` / `task3.json`. Copy both files (and
# `task1.json`) into the `results/` folder of whichever session you run this cell in — or set
# `IMPORT_RESULTS_DIR` to a folder that holds them — and the cell assembles the T4.1 and T4.2 tables.

# %%
IMPORT_RESULTS_DIR = None      # e.g. '/kaggle/input/pa5-results' (a dataset with the JSON files)


def load_results(name):
    dirs = ([pathlib.Path(IMPORT_RESULTS_DIR)] if IMPORT_RESULTS_DIR else []) + [WORK / 'results']
    for d in dirs:
        p = d / '{}.json'.format(name)
        if p.exists():
            return json.loads(p.read_text())
    return {}


R1, R2, R3 = load_results('task1'), load_results('task2'), load_results('task3')
have = {'task1': bool(R1), 'task2': bool(R2), 'task3': bool(R3)}
print('results available:', have)


def get(d, *keys, default='n/a'):
    for k in keys:
        if not isinstance(d, dict) or k not in d:
            return default
        d = d[k]
    return d


# %% [markdown]
# ### T4.1 Five levels, both stacks, both models
# Numbers are pulled from the saved results: ATen nodes (T1.1), Relax operators (T2.1), PrimFuncs /
# `call_tir` sites after fusion (T2.2), LiteRT operators (T3.1) and XNNPACK delegate partitions (T3.2).

# %%
rows = []
for tag, Tn in [('resnet18', 'ResNet-18'), ('gpt2', 'GPT-2')]:
    passes = dict((r[0], r[1]) for r in get(R2, 'T2_2_counts', tag, default=[]) or [])
    lit_ops = sum(get(R3, 'T3_1', 'hist', tag, default={}).values()) if get(R3, 'T3_1', 'hist', tag, default=None) else 'n/a'
    deleg = get(R3, 'T3_2', tag, 'delegate_log', default=[])
    rows += [
        [Tn, 'framework graph', 'ExportedProgram (.pt2), ATen ops', get(R1, Tn, 'nodes_core'),
         'same .pt2 (litert-torch re-exports the module)', get(R1, Tn, 'nodes_core'),
         'Model Explorer; Counter over graph nodes'],
        [Tn, 'high-level IR', 'Relax IRModule (TVMScript)', get(R2, 'T2_1', Tn, 'relax_ops_main'),
         'StableHLO → TFLite MLIR dialect (in memory, not saved)', 'not visible',
         'mod.show(); converter stage log'],
        [Tn, 'lowered IR', 'TensorIR PrimFuncs after FuseTIR', get(passes, 'FuseTIR', 'primfuncs'),
         '.tflite FlatBuffer: built-in ops + weights', lit_ops, 'ir/*.py dumps; Model Explorer; tflite schema'],
        [Tn, 'kernels', 'generated LLVM → x86 code (one per PrimFunc)', get(passes, 'FuseTIR', 'call_tir'),
         'XNNPACK microkernels / built-in kernels', '; '.join(deleg) if deleg else 'see T3.2',
         'inspect_source("asm"); benchmark_model'],
        [Tn, 'dispatch / profile', 'Relax VM: call_tir launches per inference', get(passes, 'FuseTIR', 'call_tir'),
         'Interpreter: delegate partitions + fallback ops', 'see T3.2', 'profile_vm; benchmark_model --enable_op_profiling'],
    ]
save_table('T4_1_levels', ['model', 'level', 'TVM artifact', 'TVM count', 'LiteRT artifact', 'LiteRT count', 'how inspected'], rows)

# %% [markdown]
# ### T4.2 One CPU latency table (2 threads, batch 1)

# %%
rows = []
for tag, Tn in [('resnet18', 'ResNet-18'), ('gpt2', 'GPT-2')]:
    t24 = get(R2, 'T2_4', tag, default={})
    t33 = get(R3, 'T3_3', tag, default={})
    t32 = get(R3, 'T3_2', tag, default={})
    secs = lambda v: v if isinstance(v, str) else '{:.1f}'.format(v)
    rows += [
        [Tn, 'PyTorch eager', get(t24, 'torch_ms'), '-'],
        [Tn, 'TVM ({} build)'.format(get(t24, 'build')), get(t24, 'tvm_ms'),
         'tuning {} s (one-off) + compile {} s'.format(secs(get(R2, 'tune_time_s', tag)),
                                                       secs(get(R2, 'tuned_compile_s', tag)))],
        [Tn, 'LiteRT FP32 (XNNPACK)', get(t32, 'xnnpack_ms'),
         'convert {} s'.format(secs(get(R3, 'T3_1', 'convert', tag, 'seconds')))],
        [Tn, 'LiteRT FP32 (built-in)', get(t32, 'builtin_ms'), '-'],
        [Tn, 'LiteRT INT8 dyn-range (XNNPACK)', get(t33, 'int8', 'ms'),
         'convert + quantize {} s'.format(secs(get(t33, 'quantize_s')))],
    ]
save_table('T4_2_latency', ['model', 'runtime', 'median latency (ms)', 'compilation / conversion time'], rows)
