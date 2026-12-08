# %% [markdown]
# ## Task 2: Compiling With TVM (SESSION = 'tvm')
# Flow: `ExportedProgram` → **Relax** (graph IR) → `LegalizeOps` → **TensorIR** `PrimFunc`s (loop IR)
# → fusion → **schedule** (DLight / MetaSchedule) → **LLVM IR / assembly** → **Relax VM**.
#
# The helper code in the next cell is the tutorial's (target selection, `tvm_import`, `relax_counts`,
# `run_passes`, `op_patterns`, `fix_bool_ops`, `tvm_build`, `tvm_vm`, `schedule_report`,
# `dump_sources`, `profile_vm`), kept unchanged so the numbers are comparable with the course's.

# %%
if SESSION == 'tvm':
    import importlib.metadata as md
    import tvm
    import tvm_ffi
    from tvm import relax
    from tvm.relax.frontend.torch import from_exported_program
    from tvm.s_tir import dlight as dl
    from tvm.relax.expr_functor import PyExprMutator, mutator
    from tvm.s_tir import meta_schedule

    # ---- target: the host CPU (records mcpu so LLVM may use AVX2/AVX-512/FMA) ----
    HOST_CPU = str(tvm.target.codegen.llvm_get_system_cpu())
    TARGET_CONFIG = {'kind': 'llvm', 'mcpu': HOST_CPU, 'num-cores': NUM_THREADS}
    TARGET = tvm.target.Target(TARGET_CONFIG)
    print('TVM', md.version('apache-tvm'), '| host target:', TARGET)
    simd = sorted(f for f in map(str, tvm.target.codegen.llvm_get_cpu_features(TARGET))
                  if f.startswith(('sse', 'avx', 'fma')))
    print('SIMD features enabled by the target:', ' '.join(simd))
    save_result('task2', {'target': str(TARGET), 'simd_features': simd})
    tvm_tensor = tvm.runtime.tensor

    def to_numpy(out):
        return out.numpy() if hasattr(out, 'numpy') else out[0].numpy()

    def tvm_import(ep):
        mod = from_exported_program(ep, keep_params_as_input=True)   # weights become arguments
        mod, params = relax.frontend.detach_params(mod)               # ... and are returned separately
        return mod, params['main']

    # ---- counting Relax operators / call_tir sites / PrimFuncs ----
    # Change vs. the tutorial: 'R.tuple' (building the output tuple) is structure, not an operator.
    STRUCTURAL = {'R.output', 'R.func_attr', 'R.dataflow', 'R.function', 'R.const', 'R.tuple',
                  'R.prim_value', 'R.shape', 'R.str', 'R.dtype', 'R.call_tir'}
    CALL_RE = re.compile(r'\b(R\.[A-Za-z_][\w.]*)\(')
    FUSED_RE = re.compile(r'\bcls\.\w+\(')
    OP_PATTERN = {0: 'ElemWise', 1: 'Broadcast', 2: 'Injective', 3: 'CommReduce',
                  4: 'OutEWiseFusable', 7: 'Tuple', 8: 'Opaque'}

    def primfuncs(mod):
        return {gv.name_hint: f for gv, f in mod.functions.items() if type(f).__name__ == 'PrimFunc'}

    def func_text(mod, name, module_text=None):
        """Text of one function as printed INSIDE the module. In TVM 0.25 only the module printout
        writes calls to other functions as `cls.<name>(...)`; mod[name].script() drops the prefix."""
        text = module_text or mod.script()
        m = re.search(r'^    def {}\('.format(re.escape(name)), text, re.M)
        if not m:
            return ''
        nxt = re.search(r'^    @(R|T)\.', text[m.end():], re.M)
        return text[m.start(): m.end() + nxt.start()] if nxt else text[m.start():]

    def relax_ops_in(text):
        calls = collections.Counter(CALL_RE.findall(text))
        return {k: v for k, v in calls.items() if k not in STRUCTURAL and not k.split('.')[-1][:1].isupper()}

    def relax_counts(mod):
        text = func_text(mod, 'main')
        calls = collections.Counter(CALL_RE.findall(text))
        return {'relax_ops': sum(relax_ops_in(text).values()),
                'call_tir': calls.get('R.call_tir', 0),
                'fused_fn_calls': len(FUSED_RE.findall(text)),
                'primfuncs': len(primfuncs(mod))}

    PASSES = [('LegalizeOps', relax.transform.LegalizeOps()),
              ('AnnotateTIROpPattern', relax.transform.AnnotateTIROpPattern()),
              ('FuseOps', relax.transform.FuseOps()),
              ('FuseTIR', relax.transform.FuseTIR()),
              ('DeadCodeElimination', relax.transform.DeadCodeElimination())]

    def run_passes(mod, tag):
        stages = {'import': mod}
        rows = [('import', relax_counts(mod))]
        (WORK / 'ir' / '{}_0_import.py'.format(tag)).write_text(mod.script())
        for i, (name, p) in enumerate(PASSES, start=1):
            mod = p(mod)
            stages[name] = mod
            (WORK / 'ir' / '{}_{}_{}.py'.format(tag, i, name)).write_text(mod.script())
            rows.append((name, relax_counts(mod)))
        return mod, rows, stages

    def op_patterns(mod):
        return {name: OP_PATTERN.get(int(f.attrs['op_pattern']), f.attrs['op_pattern'])
                for name, f in primfuncs(mod).items()
                if f.attrs is not None and 'op_pattern' in f.attrs}

    # ---- GPT-2 fix: TVM 0.25's LLVM codegen cannot do == / cumsum on bool tensors ----
    BOOL_COMPARE = {'relax.equal': relax.op.equal, 'relax.not_equal': relax.op.not_equal}

    @mutator
    class _BoolOpsToInt(PyExprMutator):
        def visit_call_(self, call):
            call = super().visit_call_(call)
            if (not isinstance(call.op, tvm.ir.Op) or not call.args
                    or getattr(call.args[0].struct_info, 'dtype', None) != 'bool'):
                return call
            if call.op.name in BOOL_COMPARE:
                a, b = call.args
                return BOOL_COMPARE[call.op.name](relax.op.astype(a, 'int8'), relax.op.astype(b, 'int8'))
            if call.op.name == 'relax.cumsum':
                summed = relax.op.cumsum(relax.op.astype(call.args[0], 'int64'), axis=call.attrs.axis,
                                         dtype='int64', exclusive=call.attrs.exclusive)
                return relax.op.astype(summed, call.struct_info.dtype)
            return call

    def fix_bool_ops(mod):
        rewriter = _BoolOpsToInt(mod)
        for gv, f in list(mod.functions.items()):
            if isinstance(f, relax.Function):
                rewriter.builder_.update_func(gv, rewriter.visit_expr(f))
        return rewriter.builder_.get()

    BUILD_TIMEOUT_S = 300

    def tvm_build(mod, target=None, fuse=True, dlight=True, tune_dir=None, tune_trials=0,
                  trials_per_task=32, tune_ops=None):
        """fuse (zero pipeline) -> optional MetaSchedule tuning -> DLight for the rest -> compile.
        Change vs. the tutorial: the DecomposeOpsForInference step of the tuning path is also applied
        to the untuned builds. It rewrites inference-mode batch_norm into element-wise scale/shift ops;
        without it batch_norm legalizes to an Injective kernel that blocks conv fusion, so the
        unscheduled / DLight / tuned builds would not contain the same kernels (T2.3 compares them)."""
        tgt = tvm.target.Target(target or TARGET_CONFIG)
        t0 = time.perf_counter()
        mod = fix_bool_ops(mod)
        if tune_dir is not None or fuse:
            with tgt:
                mod = tvm.transform.Sequential([relax.transform.DecomposeOpsForInference(),
                                                relax.transform.CanonicalizeBindings()])(mod)
        if tune_dir is not None:
            with tgt:
                mod = relax.get_pipeline('zero')(mod)
                if tune_trials > 0:
                    meta_schedule.relax_integration.tune_relax(
                        mod=mod, params={}, target=tgt, work_dir=str(tune_dir),
                        max_trials_global=tune_trials, max_trials_per_task=trials_per_task,
                        op_names=tune_ops,
                        builder=meta_schedule.builder.LocalBuilder(timeout_sec=BUILD_TIMEOUT_S))
                mod = relax.transform.MetaScheduleApplyDatabase(str(tune_dir))(mod)
        elif fuse:
            mod = relax.get_pipeline('zero')(mod)
        if dlight:
            with tgt:
                mod = dl.ApplyDefaultSchedule(dl.cpu.GEMV(), dl.cpu.Reduction())(mod)
        ex = tvm.compile(mod, target=tgt)
        return ex, time.perf_counter() - t0, mod

    def tvm_vm(ex, inputs, params):
        dev = tvm.cpu()
        vm = relax.VirtualMachine(ex, dev)
        args = ([tvm_tensor(np.asarray(a), dev) for a in inputs] +
                [tvm_tensor(p.numpy(), dev) for p in params])
        return vm, args

    def schedule_report(mod):
        done, todo = [], []
        for n, f in primfuncs(mod).items():
            sched = f.attrs is not None and 'tirx.is_scheduled' in f.attrs and bool(f.attrs['tirx.is_scheduled'])
            (done if sched else todo).append(n)
        return {'scheduled': done, 'unscheduled': todo}

    def dump_sources(ex, fmts=('ll', 'asm')):
        rt = ex.mod if hasattr(ex, 'mod') else ex
        found = {}
        for i, m in enumerate([rt] + list(rt.imports)):
            for fmt in fmts:
                try:
                    src = m.inspect_source(fmt)
                except Exception:
                    continue
                if src:
                    found[(i, str(m.kind), fmt)] = src
        return found

    def profile_vm(ex, inputs, params, runs=20, warmup=5):
        """Per-kernel time with VM instrumentation (the Relax VM profiler was removed in 0.25)."""
        vm, args = tvm_vm(ex, inputs, params)
        for _ in range(warmup):
            vm['main'](*args)
        total = collections.defaultdict(float)
        calls = collections.Counter()
        start = {}

        def instrument(func, name, before_run, ret_value, *call_args):
            name = str(name)
            if before_run:
                start[name] = time.perf_counter()
            else:
                total[name] += time.perf_counter() - start.pop(name)
                calls[name] += 1
            return 0

        vm.set_instrument(tvm_ffi.convert(instrument))
        for _ in range(runs):
            vm['main'](*args)
        rows = [(name, total[name] / runs * 1e3, calls[name] // runs) for name in total]
        return sorted(rows, key=lambda r: -r[1])

# %% [markdown]
# ### T2.1 Import to Relax
# `from_exported_program(ep, keep_params_as_input=True)` turns every weight into an argument of `main`
# (`R.func_attr({"num_input": 1})` marks only the first argument as the real input), and
# `detach_params` returns the weight values separately. GPT-2 is passed through `fix_bool_ops` first so
# that the T2.2 counts describe exactly the module that is built.
#
# To show **one block**, we slice the printed `main` between the first line that uses the block's first
# weight (`layer1_0_conv1_weight`, `h_0_ln_1_weight`) and the first line of the next block.

# %%
if SESSION == 'tvm':
    mod_r, params_r = tvm_import(ep_resnet)
    mod_g, params_g = tvm_import(ep_gpt2)
    mod_g = fix_bool_ops(mod_g)
    (WORK / 'ir' / 'T2_1_resnet18_relax.py').write_text(mod_r.script())
    (WORK / 'ir' / 'T2_1_gpt2_relax.py').write_text(mod_g.script())

    def block_slice(mod, start_key, end_key):
        """Lines of main between the first use of start_key and the first use of end_key."""
        lines = mod['main'].script().splitlines()
        i0 = next(i for i, l in enumerate(lines) if start_key in l and '=' in l and 'def main' not in l)
        i1 = next(i for i, l in enumerate(lines) if end_key in l and '=' in l and i > i0)
        return '\n'.join(lines[i0:i1])

    blk_r = block_slice(mod_r, 'layer1_0_conv1_weight', 'layer1_1_conv1_weight')
    blk_g = block_slice(mod_g, 'h_0_ln_1_weight', 'h_1_ln_1_weight')
    (WORK / 'ir' / 'T2_1_resnet18_layer1_0_block.py').write_text(blk_r)
    (WORK / 'ir' / 'T2_1_gpt2_h0_block.py').write_text(blk_g)
    print('==== ResNet-18 layer1.0 (BasicBlock) in Relax ====\n' + blk_r)
    print('\n==== GPT-2 h.0 (first 25 lines of the transformer block) ====\n' + '\n'.join(blk_g.splitlines()[:25]))

    T2_1 = {}
    for name, mod, blk, core in [('ResNet-18', mod_r, blk_r, 'ResNet-18'), ('GPT-2', mod_g, blk_g, 'GPT-2')]:
        whole = relax_ops_in(mod['main'].script())
        per_block = relax_ops_in(blk)
        T2_1[name] = {'relax_ops_main': sum(whole.values()), 'relax_hist': dict(collections.Counter(whole).most_common()),
                      'relax_ops_one_block': sum(per_block.values()), 'block_hist': per_block,
                      'aten_core_nodes': T1[core]['nodes_core'], 'aten_core_compute': T1[core]['compute_nodes_core']}
        print('\n{}: {} Relax ops in main (ATen core: {} nodes, {} compute ops); one block = {} Relax ops'.format(
            name, T2_1[name]['relax_ops_main'], T1[core]['nodes_core'], T1[core]['compute_nodes_core'],
            T2_1[name]['relax_ops_one_block']))
        save_table('T2_1_relax_hist_{}'.format(name.replace('-', '').lower()), ['Relax operator', 'count'],
                   [[k, v] for k, v in collections.Counter(whole).most_common()], show=False)
    save_result('task2', {'T2_1': T2_1})

# %% [markdown]
# ### T2.2 Pass-by-pass lowering and fusion
# The five passes are applied one at a time; after each pass the module text is saved
# (`ir/<model>_<k>_<pass>.py`) and we record high-level Relax operators in `main`, `R.call_tir` sites,
# calls to fused Relax functions, and the number of `PrimFunc`s.

# %%
if SESSION == 'tvm':
    T2_2 = {}
    for tag, mod in [('resnet18', mod_r), ('gpt2', mod_g)]:
        final, rows, stages = run_passes(mod, tag)
        T2_2[tag] = {'rows': rows, 'stages': stages, 'final': final}
        print('\n' + tag)
        save_table('T2_2_passes_{}'.format(tag), ['stage', 'Relax ops in main', 'R.call_tir sites',
                                                  'fused-function calls', 'PrimFuncs'],
                   [[n, c['relax_ops'], c['call_tir'], c['fused_fn_calls'], c['primfuncs']] for n, c in rows])
    # per-block counts after FuseTIR (used in T6): kernels launched for one block
    per_block = {}
    for tag, a, b in [('resnet18', 'layer1_0_conv1_weight', 'layer1_1_conv1_weight'),
                      ('gpt2', 'h_0_ln_1_weight', 'h_1_ln_1_weight')]:
        lines = func_text(T2_2[tag]['final'], 'main').splitlines()
        i0 = next(i for i, l in enumerate(lines) if a in l and '= R.' in l)
        i1 = next(i for i, l in enumerate(lines) if b in l and '= R.' in l and i > i0)
        blk = '\n'.join(lines[i0:i1])
        per_block[tag] = {'call_tir': blk.count('R.call_tir('),
                          'kernels': collections.Counter(re.findall(r'R\.call_tir\(cls\.(\w+?)\d*,', blk))}
        print('{}: one block after FuseTIR = {} call_tir: {}'.format(tag, per_block[tag]['call_tir'],
                                                                     dict(per_block[tag]['kernels'])))
    save_result('task2', {'T2_2_counts': {k: v['rows'] for k, v in T2_2.items()}, 'T2_2_per_block': per_block})

# %% [markdown]
# **Fusion groups.** After `FuseOps`, every group is a Relax function marked `Primitive` whose body is a
# chain of `R.call_tir` calls to the original (legalized) `PrimFunc`s; `FuseTIR` then merges each group
# into one `PrimFunc` of the same name. Listing the calls inside each group gives "the original operators
# each fused `PrimFunc` contains". The operator pattern of each original `PrimFunc` (from
# `AnnotateTIROpPattern`) explains what could be fused.

# %%
if SESSION == 'tvm':
    def fused_groups(mod_after_fuseops):
        text = mod_after_fuseops.script()
        groups = {}
        for gv, f in mod_after_fuseops.functions.items():
            if isinstance(f, relax.Function) and f.attrs is not None and 'Primitive' in f.attrs:
                body = func_text(mod_after_fuseops, gv.name_hint, text)
                groups[gv.name_hint] = re.findall(r'R\.call_tir\(cls\.(\w+)', body)
        return groups

    for tag in ['gpt2', 'resnet18']:
        st = T2_2[tag]['stages']
        pats = op_patterns(st['AnnotateTIROpPattern'])
        groups = fused_groups(st['FuseOps'])
        T2_2[tag]['patterns'] = pats
        T2_2[tag]['groups'] = groups
        pat_hist = collections.Counter(pats.values())
        print('\n{}: operator patterns of the {} legalized PrimFuncs: {}'.format(tag, len(pats), dict(pat_hist)))
        # distinct fused kernels (identical layers share one PrimFunc)
        uniq = collections.OrderedDict()
        for g, ops in groups.items():
            uniq.setdefault(re.sub(r'\d+$', '', g), (g, ops))
        rows = [[g, ' → '.join(ops), ' / '.join(pats.get(o, '?') for o in ops)] for g, ops in list(groups.items())]
        save_table('T2_2_fused_groups_{}'.format(tag), ['fused PrimFunc', 'original operators (in order)',
                                                        'their patterns'], rows, show=(tag == 'gpt2'))
        # which final kernels were NOT the result of fusion?
        final_names = list(primfuncs(T2_2[tag]['final']))
        unfused = [n for n in final_names if not n.startswith('fused_')]
        print('{}: {} kernels after DCE, {} fused, {} stand-alone: {}'.format(
            tag, len(final_names), len(final_names) - len(unfused), len(unfused),
            sorted(set(re.sub(r'\d+$', '', n) for n in unfused))))
        T2_2[tag]['unfused'] = {n: pats.get(n, '?') for n in unfused}
        save_table('T2_2_unfused_{}'.format(tag), ['stand-alone kernel', 'pattern'],
                   [[n, pats.get(n, '?')] for n in unfused], show=False)
    save_result('task2', {'T2_2_groups': {t: T2_2[t]['groups'] for t in T2_2},
                          'T2_2_patterns': {t: T2_2[t]['patterns'] for t in T2_2},
                          'T2_2_unfused': {t: T2_2[t]['unfused'] for t in T2_2}})

# %% [markdown]
# ### T2.4 (part 1) Build with a schedule — DLight, then MetaSchedule tuning
# T2.3 needs a *scheduled* convolution / matmul, which only MetaSchedule provides on CPU, so the tuning
# runs here. Fixed budget (assignment): tune only conv2d / matmul tasks, 32 trials per task
# (ResNet-18: 16 tasks → 512 trials; GPT-2: 7 tasks → 224 trials). Records are saved in
# `WORK/tuning/<model>`, so a later session rebuilds with `tune_trials=0` in seconds.

# %%
if SESSION == 'tvm':
    BUILDS = {}
    for tag, mod in [('resnet18', mod_r), ('gpt2', mod_g)]:
        ex, t, built = tvm_build(mod, dlight=False)                    # unscheduled (for T2.3 only)
        BUILDS[(tag, 'unscheduled')] = (ex, t, built)
        ex, t, built = tvm_build(mod)                                  # fused + DLight
        BUILDS[(tag, 'dlight')] = (ex, t, built)
        print('{}: fused+DLight compiled in {:.1f}s; {}'.format(tag, t, {k: len(v) for k, v in schedule_report(built).items()}))

    TUNE = {'resnet18': dict(tune_trials=512, trials_per_task=32, tune_ops=['conv2d', 'matmul']),
            'gpt2': dict(tune_trials=224, trials_per_task=32, tune_ops=['matmul'])}
    TUNE_TIME = {}
    for tag, mod in [('resnet18', mod_r), ('gpt2', mod_g)]:
        tdir = WORK / 'tuning' / tag
        have_records = (tdir / 'database_tuning_record.json').exists()
        if RUN_TUNING or have_records:
            kw = dict(TUNE[tag]) if (RUN_TUNING and not have_records) else dict(tune_trials=0)
            ex, t, built = tvm_build(mod, tune_dir=tdir, **kw)
            TUNE_TIME[tag] = t if kw['tune_trials'] else json.loads(
                (WORK / 'results' / 'task2.json').read_text()).get('tune_time_s', {}).get(tag, float('nan'))
            BUILDS[(tag, 'tuned')] = (ex, t, built)
            print('{}: MetaSchedule {} -> {:.0f}s; {}'.format(tag, kw, t, {k: len(v) for k, v in schedule_report(built).items()}))
    # The timing above covers the search as well. Rebuild once from the saved records so that the
    # report can separate the one-off tuning search from the compile time of the tuned module.
    REBUILD_TIME = {}
    for tag, mod in [('resnet18', mod_r), ('gpt2', mod_g)]:
        if (tag, 'tuned') in BUILDS:
            _, REBUILD_TIME[tag], _ = tvm_build(mod, tune_dir=WORK / 'tuning' / tag, tune_trials=0)
            print('{}: rebuild from tuning records (no search) in {:.1f}s'.format(tag, REBUILD_TIME[tag]))
    save_result('task2', {'tune_time_s': TUNE_TIME, 'tune_budget': TUNE,
                          'tuned_compile_s': REBUILD_TIME,
                          'compile_time_s': {'{}_{}'.format(*k): v[1] for k, v in BUILDS.items()}})

# %% [markdown]
# ### T2.3 From TensorIR to generated code
# **a)** We pick one fused kernel per model — ResNet-18's first 3×3 convolution of `layer1` with its
# bias/batch-norm and ReLU, and GPT-2's MLP up-projection `matmul + bias + GELU` — print the TensorIR and
# annotate it (see the PDF for the annotated excerpts).
#
# **b)** For each build (unscheduled / DLight / MetaSchedule) we extract the kernel's own assembly
# (function label → `.Lfunc_end`) and count vector-register use (`xmm` = 4 floats, `ymm` = 8, `zmm` = 16),
# packed (`…ps`) vs scalar (`…ss`) arithmetic, FMA instructions, and `TVMBackendParallelLaunch` calls
# (parallel loops); then we time the same kernel with `profile_vm`.

# %%
if SESSION == 'tvm':
    MARKERS = {'xmm': r'%xmm\d+', 'ymm': r'%ymm\d+', 'zmm': r'%zmm\d+', 'vfmadd': r'\bvfmadd\w*',
               'packed_ps': r'\bv?\w+ps\b', 'scalar_ss': r'\bv?\w+ss\b',
               'ParallelLaunch': r'TVMBackendParallelLaunch'}

    def pick_kernel(mod, must, signature):
        """First PrimFunc whose name contains every string in `must` and whose printed
        signature contains `signature` (used to select a kernel by its weight shape)."""
        found = []
        for n, f in primfuncs(mod).items():
            if all(m in n for m in must):
                sig = next((l for l in f.script().splitlines() if 'def main' in l), '')
                if signature in sig:
                    found.append(n)
        return min(found, key=len) if found else None      # shortest name = simplest epilogue

    def kernel_asm(asm, kernel):
        """Assembly of `kernel` and of the parallel-lambda functions TVM outlines from it."""
        out, keep = [], False
        for line in asm.splitlines():
            m = re.match(r'^([A-Za-z_][\w.$]*):', line)
            if m:
                keep = m.group(1) == kernel or m.group(1).startswith(kernel + '_compute')
            if keep:
                out.append(line)
        return '\n'.join(out)

    # ResNet-18: layer1's 3x3 conv (64->64 channels) + batch-norm + ReLU;
    # GPT-2: MLP up-projection matmul (768 -> 3072) + bias.
    SELECT = {'resnet18': (['fused', 'conv2d', 'relu'], 'T.int64(64), T.int64(64), T.int64(3), T.int64(3)'),
              'gpt2': (['fused', 'matmul', 'add'], 'T.int64(768), T.int64(3072)')}
    T2_3 = {}
    for tag in ['resnet18', 'gpt2']:
        fused_mod = BUILDS[(tag, 'unscheduled')][2]          # same kernels as the DLight / tuned builds
        kname = pick_kernel(fused_mod, *SELECT[tag])
        tir = fused_mod[kname].script()
        (WORK / 'ir' / 'T2_3_{}_{}_tensorir.py'.format(tag, kname)).write_text(tir)
        print('==== {} : {} (TensorIR, unscheduled) ====\n{}'.format(tag, kname, tir[:2500]))
        T2_3[tag] = {'kernel': kname}
        for variant in ['unscheduled', 'dlight', 'tuned']:
            if (tag, variant) not in BUILDS:
                continue
            ex, _, built = BUILDS[(tag, variant)]
            k = pick_kernel(built, *SELECT[tag]) or kname
            srcs = dump_sources(ex)
            asm = ''.join(s for (i, kind, fmt), s in srcs.items() if fmt == 'asm')
            ll = ''.join(s for (i, kind, fmt), s in srcs.items() if fmt == 'll')
            (WORK / 'ir' / 'T2_3_{}_{}.s'.format(tag, variant)).write_text(asm)
            (WORK / 'ir' / 'T2_3_{}_{}.ll'.format(tag, variant)).write_text(ll)
            ka = kernel_asm(asm, k)
            (WORK / 'ir' / 'T2_3_{}_{}_{}.s'.format(tag, variant, k)).write_text(ka)
            stats = {m: len(re.findall(p, ka)) for m, p in MARKERS.items()}
            stats['asm_lines'] = ka.count('\n')
            if variant != 'unscheduled' or tag == 'resnet18':     # untuned GPT-2 matmul takes ~30 s per run
                inputs = [images[:1]] if tag == 'resnet18' else [windows[:1]]
                prof = profile_vm(ex, inputs, params_r if tag == 'resnet18' else params_g,
                                  runs=3 if variant != 'tuned' else 20, warmup=1 if variant != 'tuned' else 5)
                stats['kernel_ms'] = next((ms for n, ms, c in prof if n == k), float('nan'))
            T2_3[tag][variant] = {'kernel': k, **stats}
            print('{:9s} {:12s} {}'.format(tag, variant, stats))
    save_result('task2', {'T2_3': T2_3})
    save_table('T2_3_codegen', ['model', 'build', 'kernel', 'ymm', 'zmm', 'vfmadd', 'ParallelLaunch', 'kernel ms'],
               [[t, v, T2_3[t][v]['kernel'], T2_3[t][v]['ymm'], T2_3[t][v]['zmm'], T2_3[t][v]['vfmadd'],
                 T2_3[t][v]['ParallelLaunch'], T2_3[t][v].get('kernel_ms', float('nan'))]
                for t in T2_3 for v in ['unscheduled', 'dlight', 'tuned'] if v in T2_3[t]])

# %% [markdown]
# ### T2.3 (b, kernel level) The two layers on their own: unscheduled vs DLight vs MetaSchedule
# Timing one kernel inside a full untuned GPT-2 costs ~30 s per inference, so we also export each selected layer
# as a tiny model — layer1's conv 3×3 64→64 + BatchNorm + ReLU on 1×64×56×56, and GPT-2's MLP up-projection
# `Linear(768, 3072)` on 128×768 — and push it through the *same* `tvm_build` paths as the full models
# (unscheduled / DLight / MetaSchedule via `tune_relax`, 32 trials = the per-task budget of T2.4). `profile_vm`
# then gives the time of the fused kernel alone, and its assembly is extracted as above. ~10 min in total.

# %%
if SESSION == 'tvm':
    KERNEL_EXPERIMENT = True

    class ConvBnRelu(torch.nn.Module):
        def __init__(self):
            super().__init__()
            self.conv = torch.nn.Conv2d(64, 64, 3, padding=1, bias=False)
            self.bn = torch.nn.BatchNorm2d(64)

        def forward(self, x):
            return torch.relu(self.bn(self.conv(x)))

    KX = {}
    if KERNEL_EXPERIMENT:
        layers = {'resnet18': (ConvBnRelu().eval(), torch.randn(1, 64, 56, 56), 'conv2d'),
                  'gpt2': (torch.nn.Linear(768, 3072).eval(), torch.randn(128, 768), 'matmul')}
        for tag, (layer, x, op) in layers.items():
            with torch.no_grad():
                ep_k = torch.export.export(layer, (x,))
            mod_k, prm_k = tvm_import(ep_k)
            KX[tag] = {}
            variants = [('unscheduled', dict(dlight=False)), ('dlight', dict()),
                        ('metaschedule_32', dict(tune_dir=WORK / 'tuning' / 'kernel_{}'.format(tag),
                                                 tune_trials=32, trials_per_task=32, tune_ops=[op]))]
            for name, kw in variants:
                ex, t_build, built = tvm_build(mod_k, **kw)
                kname = next(n for n in primfuncs(built) if op in n)
                prof = profile_vm(ex, [x.numpy()], prm_k, runs=5, warmup=2)
                ms = next(m for n, m, c in prof if n == kname)
                asm = ''.join(src for (i, kind, fmt), src in dump_sources(ex, ('asm',)).items())
                ka = kernel_asm(asm, kname)
                (WORK / 'ir' / 'T2_3_kernel_{}_{}.s'.format(tag, name)).write_text(ka)
                if name == 'metaschedule_32':
                    (WORK / 'ir' / 'T2_3_kernel_{}_tuned_tensorir.py'.format(tag)).write_text(built[kname].script())
                KX[tag][name] = {'kernel': kname, 'ms': ms, 'build_s': t_build,
                                 **{k: len(re.findall(p, ka)) for k, p in MARKERS.items()}}
                print('{:9s} {:16s} {:10.2f} ms  {}'.format(tag, name, ms, KX[tag][name]))
        save_table('T2_3_kernel_experiment', ['layer', 'build', 'kernel ms', 'ymm', 'zmm', 'vfmadd', 'packed ps',
                                              'scalar ss', 'ParallelLaunch'],
                   [[t, v, KX[t][v]['ms'], KX[t][v]['ymm'], KX[t][v]['zmm'], KX[t][v]['vfmadd'],
                     KX[t][v]['packed_ps'], KX[t][v]['scalar_ss'], KX[t][v]['ParallelLaunch']]
                    for t in KX for v in ['unscheduled', 'dlight', 'metaschedule_32']])
        save_result('task2', {'T2_3_kernel_experiment': KX})

# %% [markdown]
# ### T2.4 (part 2) Verify, time and profile
# * **Correctness** (before timing): max |logit error| vs PyTorch; ResNet-18 top-1 agreement on the first
#   20 images; GPT-2 next-token argmax agreement over all 128 positions.
# * **Latency**: median of 20 runs after 10 warm-ups, 2 threads, for PyTorch eager and TVM. The untuned
#   (DLight-only) GPT-2 build takes ~30 s per run, so it uses 2 warm-up + 5 timed runs (allowed).
# * **Profile**: `profile_vm` per kernel; top-5 kernels; share of conv/matmul kernels.

# %%
if SESSION == 'tvm':
    T2_4 = {}
    torch.set_num_threads(NUM_THREADS)
    variant = lambda tag: 'tuned' if (tag, 'tuned') in BUILDS else 'dlight'
    with torch.no_grad():
        ref_r = resnet(torch.from_numpy(images[:20])).numpy()
        ref_g = gpt2(x_ids).numpy()

    # --- ResNet-18 ---
    ex = BUILDS[('resnet18', variant('resnet18'))][0]
    vm, args = tvm_vm(ex, [images[:1]], params_r)
    outs = []
    for i in range(20):
        args[0] = tvm_tensor(images[i:i + 1].copy(), tvm.cpu())
        outs.append(to_numpy(vm['main'](*args)))
    out_r = np.concatenate(outs)
    T2_4['resnet18'] = {'build': variant('resnet18'),
                        'max_abs_logit_err': float(np.abs(out_r - ref_r).max()),
                        'top1_agreement': float((out_r.argmax(1) == ref_r.argmax(1)).mean())}
    args[0] = tvm_tensor(images[:1].copy(), tvm.cpu())
    T2_4['resnet18']['tvm_ms'] = bench(lambda: vm['main'](*args))['median_ms']
    with torch.no_grad():
        T2_4['resnet18']['torch_ms'] = bench(lambda: resnet(x_img))['median_ms']

    # --- GPT-2 ---
    v = variant('gpt2')
    ex = BUILDS[('gpt2', v)][0]
    vm, args = tvm_vm(ex, [windows[:1]], params_g)
    out_g = to_numpy(vm['main'](*args))
    T2_4['gpt2'] = {'build': v, 'max_abs_logit_err': float(np.abs(out_g - ref_g).max()),
                    'argmax_agreement': float((out_g.argmax(-1) == ref_g.argmax(-1)).mean())}
    wr = (10, 20) if v == 'tuned' else (2, 5)
    T2_4['gpt2']['timing_runs'] = wr
    T2_4['gpt2']['tvm_ms'] = bench(lambda: vm['main'](*args), *wr)['median_ms']
    with torch.no_grad():
        T2_4['gpt2']['torch_ms'] = bench(lambda: gpt2(x_ids))['median_ms']
    for tag in T2_4:
        T2_4[tag]['compile_s'] = BUILDS[(tag, T2_4[tag]['build'])][1]
    print(json.dumps(T2_4, indent=1))

    # --- per-kernel profile ---
    for tag, inp, prm in [('resnet18', [images[:1]], params_r), ('gpt2', [windows[:1]], params_g)]:
        ex = BUILDS[(tag, variant(tag))][0]
        runs = 20 if variant(tag) == 'tuned' else 3
        prof = profile_vm(ex, inp, prm, runs=runs, warmup=min(5, runs))
        (WORK / 'logs' / 'T2_4_profile_{}.txt'.format(tag)).write_text('\n'.join(
            '{:50s} {:12.4f} ms {:5d} calls'.format(*r) for r in prof))
        kernels = [r for r in prof if not r[0].startswith('vm.builtin')]
        tot = sum(r[1] for r in kernels)
        heavy = sum(r[1] for r in kernels if ('conv2d' in r[0] or 'matmul' in r[0]))
        T2_4[tag]['top5'] = [(n, ms, c, 100 * ms / tot) for n, ms, c in kernels[:5]]
        T2_4[tag]['conv_matmul_fraction'] = heavy / tot
        T2_4[tag]['kernel_total_ms'] = tot
        print('\n{} ({} build): conv/matmul kernels = {:.1%} of kernel time'.format(tag, variant(tag), heavy / tot))
        save_table('T2_4_top5_{}'.format(tag), ['kernel', 'ms / run', 'calls / run', '% of kernel time'],
                   [[n, ms, c, p] for n, ms, c, p in T2_4[tag]['top5']])
    save_table('T2_4_latency', ['model', 'TVM build', 'PyTorch eager (ms)', 'TVM (ms)', 'speed-up', 'compile (s)'],
               [[t, T2_4[t]['build'], T2_4[t]['torch_ms'], T2_4[t]['tvm_ms'],
                 T2_4[t]['torch_ms'] / T2_4[t]['tvm_ms'], T2_4[t]['compile_s']] for t in T2_4])
    check('T2.4 ResNet-18 correctness', T2_4['resnet18']['top1_agreement'] == 1.0, T2_4['resnet18'])
    check('T2.4 GPT-2 correctness', T2_4['gpt2']['argmax_agreement'] >= 0.99, T2_4['gpt2'])
    save_result('task2', {'T2_4': T2_4})
