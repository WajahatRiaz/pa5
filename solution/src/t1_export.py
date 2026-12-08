# %% [markdown]
# # Part A — Compiler-Generated Versus Library-Dispatched Kernels
# ## Task 1: Model Export and Graph Inspection
# ### T1.1 Export
# **a)** Save both `ExportedProgram`s with `torch.export.save`, load them back, and check that the
# re-loaded program reproduces the eager model (max |Δ|).
#
# **b)** Count graph nodes by ATen operator. **Choice used throughout the assignment: count AFTER
# `run_decompositions()`** (the "core ATen" opset). Reason: both downstream tools consume the
# decomposed graph — TVM's `from_exported_program` calls `run_decompositions()` by default and
# litert-torch runs it in its "ExportedProgram Run Decompositions" stage — so post-decomposition
# counts are the fair baseline for the Relax (T2.1) and LiteRT (T3.1) counts. The pre-decomposition
# counts are printed as well, for reference.
#
# `getitem` nodes (tuple unpacking) and `_assert_*` / `sym_*` nodes are graph bookkeeping, not
# operators: we report them but exclude them from the "compute operators" total.

# %%
if SESSION in ('tvm', 'litert'):
    NON_COMPUTE = ('getitem', '_assert', 'sym_', 'scalar_tensor')

    def aten_histogram(ep):
        """Counter of call_function targets, e.g. 'aten.convolution.default'."""
        return collections.Counter(str(n.target) for n in ep.graph.nodes if n.op == 'call_function')

    def compute_ops(hist):
        return {k: v for k, v in hist.items() if not any(s in k for s in NON_COMPUTE)}

    def n_params(model):
        # unique parameters; GPT-2's lm_head.weight is tied to wte and counted once
        return sum(p.numel() for p in model.parameters())

    # a) save, reload, verify
    paths = {'resnet18': WORK / 'models' / 'resnet18.pt2', 'gpt2': WORK / 'models' / 'gpt2.pt2'}
    torch.export.save(ep_resnet, str(paths['resnet18']))
    torch.export.save(ep_gpt2, str(paths['gpt2']))
    with torch.no_grad():
        ep_r_loaded = torch.export.load(str(paths['resnet18']))
        ep_g_loaded = torch.export.load(str(paths['gpt2']))
        diff_r = (ep_r_loaded.module()(x_img) - resnet(x_img)).abs().max().item()
        diff_g = (ep_g_loaded.module()(x_ids) - gpt2(x_ids)).abs().max().item()
    print('saved + reloaded: ResNet-18 max|diff| = {:.3e}, GPT-2 max|diff| = {:.3e}'.format(diff_r, diff_g))

    # b) operator histograms, before and after run_decompositions()
    ep_core = {'ResNet-18': ep_resnet.run_decompositions(), 'GPT-2': ep_gpt2.run_decompositions()}
    T1 = {}
    for name, ep, model in [('ResNet-18', ep_resnet, resnet), ('GPT-2', ep_gpt2, gpt2)]:
        h_exp = aten_histogram(ep)
        h_core = aten_histogram(ep_core[name])
        T1[name] = {'params': n_params(model),
                    'nodes_exported': sum(h_exp.values()),
                    'nodes_core': sum(h_core.values()),
                    'compute_nodes_core': sum(compute_ops(h_core).values()),
                    'top10_core': h_core.most_common(10),
                    'top10_exported': h_exp.most_common(10),
                    'max_abs_diff_reload': diff_r if name == 'ResNet-18' else diff_g}
        print('\n{}: {:,} parameters | {} nodes as exported | {} after run_decompositions() '
              '({} compute ops)'.format(name, T1[name]['params'], T1[name]['nodes_exported'],
                                        T1[name]['nodes_core'], T1[name]['compute_nodes_core']))
        save_table('T1_1_top10_{}'.format(name.replace('-', '').lower()), ['count', 'core ATen operator'],
                   [[n, op] for op, n in h_core.most_common(10)])
    save_result('task1', {k: {kk: vv for kk, vv in v.items()} for k, v in T1.items()})

# %% [markdown]
# **c) Which ATen operators implement one GPT-2 attention block?** Every node carries
# `meta['nn_module_stack']`, the chain of `nn.Module`s that produced it. Selecting the nodes whose stack
# contains `transformer.h.0.attn` lists the attention operators of block 0 in execution order.

# %%
if SESSION in ('tvm', 'litert'):
    def nodes_of_module(ep, path_fragment):
        out = []
        for n in ep.graph.nodes:
            if n.op != 'call_function':
                continue
            stack = n.meta.get('nn_module_stack', {})
            if any(path_fragment in str(v[0]) for v in stack.values()):
                shape = tuple(n.meta['val'].shape) if hasattr(n.meta.get('val'), 'shape') else ''
                out.append((str(n.target), shape))
        return out

    attn_ops = nodes_of_module(ep_core['GPT-2'], 'transformer.h.0.attn')
    print('Core ATen operators of GPT-2 block 0 attention ({} nodes):'.format(len(attn_ops)))
    for op, shape in attn_ops:
        print('  {:45s} -> {}'.format(op, shape))
    attn_hist = collections.Counter(op for op, _ in attn_ops)
    save_table('T1_1_gpt2_attention_ops', ['core ATen operator', 'count'],
               [[k, v] for k, v in attn_hist.most_common()])
    save_result('task1', {'gpt2_attention_block_ops': attn_ops})

# %% [markdown]
# ### T1.2 Visualise in Model Explorer + an analytical FLOP profile for the prediction
# The `.pt2` files are saved above; open them on your own computer
# (`pip install ai-edge-model-explorer==0.1.34 torch==<same version>`; `model-explorer resnet18.pt2 gpt2.pt2`)
# and screenshot `layer1.0` (ResNet-18 basic block) and `m.transformer.h.0` (GPT-2 block).
#
# To *justify* the run-time prediction we count FLOPs per operator type from the shapes stored in each
# node's `meta['val']` (our own counting code, as required): convolution = 2·N·Cout·H·W·(Cin/g)·kh·kw,
# matmul / addmm / bmm = 2·M·K·N.

# %%
if SESSION in ('tvm', 'litert'):
    def node_flops(n):
        t = str(n.target)
        shp = lambda a: tuple(a.meta['val'].shape)
        out = tuple(n.meta['val'].shape) if hasattr(n.meta.get('val'), 'shape') else None
        if 'convolution' in t:
            w = shp(n.args[1])                                    # (Cout, Cin/g, kh, kw)
            return 2 * np.prod(out) * np.prod(w[1:])
        if t.startswith('aten.addmm'):
            a, b = shp(n.args[1]), shp(n.args[2])                 # (M,K) x (K,N)
            return 2 * a[0] * a[1] * b[1]
        if t.startswith(('aten.mm', 'aten.bmm', 'aten.matmul')):
            a = shp(n.args[0])
            return 2 * np.prod(out) * a[-1]                       # every output element = K MACs
        return 0

    def flop_profile(ep):
        prof = collections.Counter()
        for n in ep.graph.nodes:
            if n.op == 'call_function':
                prof[str(n.target)] += node_flops(n)
        return prof

    for name in ['ResNet-18', 'GPT-2']:
        prof = flop_profile(ep_core[name])
        total = sum(prof.values())
        rows = [[op, v / 1e9, 100 * v / total] for op, v in prof.most_common() if v > 0]
        print('\n{}: {:.2f} GFLOP per inference'.format(name, total / 1e9))
        save_table('T1_2_flops_{}'.format(name.replace('-', '').lower()),
                   ['operator', 'GFLOP', '% of FLOPs'], rows)
        save_result('task1', {'flops_' + name: {'total_gflop': total / 1e9, 'by_op': rows}})
    show_in_model_explorer = None   # defined in the tutorial; saving the .pt2 files is enough on Kaggle
    print('\nOpen on your computer: model-explorer {} {}'.format(paths['resnet18'].name, paths['gpt2'].name))
