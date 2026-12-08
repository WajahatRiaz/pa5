# %% [markdown]
# ## Task 6: The ggml Graph
# `llama-eval-callback` prints one line per graph node while it evaluates the prompt:
# `common_debug_cb_eval: <name> = (<type>) <OP>(<src0>{ne}, <src1>{ne}) = {<output ne>}`.
# Nodes created inside layer *i* carry the suffix `-i` (`norm-0`, `wqkv-0`, `ffn_gelu-0`, …); unnamed nodes
# (`node_24`) belong to the block of the last named node before them. We count block 0 by operator type and
# separate real compute ops from *view* ops (`VIEW`, `PERMUTE`, `RESHAPE`, `TRANSPOSE`) that only change tensor
# metadata and launch no kernel.

# %%
if SESSION == 'llamacpp':
    NODE_RE = re.compile(r'^\w+:\s+(.+?) = \((\w+)\)\s+(\w+)\((.*)\) = \{([^}]*)\}\s*$')
    VIEW_OPS = {'VIEW', 'PERMUTE', 'RESHAPE', 'TRANSPOSE'}

    prompt = 'The capital of France is'
    out = sh('{}/llama-eval-callback -m {} -p {} -n 1 {}'.format(BIN, F32, shlex.quote(prompt), T), quiet=True, check=False)
    (WORK / 'logs' / 'T6_gpt2_eval_callback.txt').write_text(out)
    nodes = [m.groups() for m in map(NODE_RE.match, out.splitlines()) if m]
    print('{} graph nodes'.format(len(nodes)))

    def block_of(name, current):
        m = re.search(r'-(\d+)(?:\s|$)', name)
        return int(m.group(1)) if m else current

    blocks, cur = collections.defaultdict(list), -1
    for name, dtype, op, args, shape in nodes:
        cur = block_of(name, cur)
        blocks[cur].append((name, op, shape))
    # nodes after the last block's l_out belong to the output head
    tail = []
    last = max(k for k in blocks if k >= 0)
    while blocks[last] and not blocks[last][-1][0].startswith('l_out'):
        tail.insert(0, blocks[last].pop())
    blk0 = blocks[0]
    lines = ['{:28s} {:16s} {{{}}}'.format(n, op, s) for n, op, s in blk0]
    (WORK / 'logs' / 'T6_block0_nodes.txt').write_text('\n'.join(lines))
    print('\n'.join(lines))
    h_all = collections.Counter(op for _, op, _ in blk0)
    h_compute = {k: v for k, v in h_all.items() if k not in VIEW_OPS}
    print('\nblock 0: {} nodes, {} compute ops, {} view ops'.format(
        len(blk0), sum(h_compute.values()), len(blk0) - sum(h_compute.values())))
    same = all(collections.Counter(op for _, op, _ in blocks[i]) == h_all for i in range(1, last))
    print('all middle blocks have the same op mix:', same)
    save_table('T6_block0_ops', ['ggml op', 'count', 'kind'],
               [[k, v, 'view (no kernel)' if k in VIEW_OPS else 'compute'] for k, v in h_all.most_common()])
    save_result('task6', {'nodes_total': len(nodes), 'block0_hist': dict(h_all), 'block0_compute': h_compute,
                          'prologue': [x[1] for x in blocks[-1]], 'head': [x[1] for x in tail]})

# %% [markdown]
# **Comparison with TVM (after `FuseTIR`) and LiteRT.** Copy `task2.json` and `task3.json` into
# `WORK/results/` (or fill the numbers in by hand from T2.2 / T3.1) to print the per-block comparison.

# %%
if SESSION == 'llamacpp':
    R2 = json.loads((WORK / 'results' / 'task2.json').read_text()) if (WORK / 'results' / 'task2.json').exists() else {}
    R3 = json.loads((WORK / 'results' / 'task3.json').read_text()) if (WORK / 'results' / 'task3.json').exists() else {}
    tvm_blk = R2.get('T2_2_per_block', {}).get('gpt2', {})
    lit_blk = R3.get('T3_1_per_block_gpt2', {})
    save_table('T6_compare', ['system', 'ops (kernels) per GPT-2 block', 'notes'], [
        ['ggml (llama.cpp)', '{} compute + {} view'.format(sum(h_compute.values()), len(blk0) - sum(h_compute.values())),
         'hand-written kernels; FLASH_ATTN_EXT, NORM, GELU are single fused ops'],
        ['TVM Relax after FuseTIR', tvm_blk.get('call_tir', 'see T2.2'), 'compiler-fused PrimFuncs'],
        ['LiteRT', sum(lit_blk.values()) if lit_blk else 'see T3.1', 'built-in ops; XNNPACK may fuse further'],
    ])
