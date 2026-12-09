# AI624 Assignment 5: Results

**Name:** Wajahat Riaz
**Student ID:** 25060008
**Date:** 8 December 2026

> All numbers in this report are from my own runs on the machine described below. Every measurement is reproducible
> from the three notebooks (`pa5_tvm.ipynb`, `pa5_litert.ipynb`, `pa5_llamacpp.ipynb`); the raw values are in
> `results/*.json` and `tables/*.md`, and the full IR / assembly / profiler dumps are in `ir/` and `logs/`.

## Environment

- CPU model (`lscpu`), vCPU count, RAM: Intel(R) Xeon(R) Processor (family 6, model 207 = Emerald Rapids), 4 vCPUs
  (1 thread/core, KVM guest), 15 GiB RAM. Caches: L1d 192 KiB (4×), L1i 128 KiB (4×), L2 8 MiB (4×), L3 320 MiB (1×).
  ISA: AVX-512F/DQ/BW/VL/VNNI/BF16/FP16, AVX-VNNI, AMX-TILE/INT8/BF16.
- Python and package versions: Python 3.12.3, torch 2.13.0+cpu, torchvision 0.28.0+cpu, transformers 5.27.0,
  numpy 2.5.4; apache-tvm 0.25.0, apache-tvm-ffi 0.1.12, xgboost 3.4.1, ai-edge-model-explorer 0.1.34;
  ai-edge-litert 2.2.0, litert-torch 0.9.4, ai-edge-quantizer 0.9.0
- llama.cpp tag, commit, and build flags: b12223, commit 0c6dca2,
  `cmake -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF`; targets llama-simple, llama-bench,
  llama-quantize, llama-perplexity, llama-imatrix, llama-eval-callback
- TVM target (as printed by TVM): `{"kind":"llvm","tag":"","keys":["cpu"],"num-cores":2,"mcpu":"emeraldrapids"}`
- Threads: `NUM_THREADS = 2` → OMP_NUM_THREADS/TVM_NUM_THREADS, `torch.set_num_threads(2)`, LiteRT `num_threads=2`,
  `benchmark_model --num_threads=2`, llama.cpp `-t 2` (accuracy-only runs: `-t $(nproc)`)
- Changes to the setup: `fix_bool_ops` applied to GPT-2 before T2.2 and all builds; `DecomposeOpsForInference` applied
  before fusion in every TVM build (so unscheduled/DLight/tuned builds share kernels); fused-call counter fixed for TVM
  0.25 printing; tutorial's GPT-2 converter patch for `attn.bias`.
- Measurement protocol: every latency figure is the **median of 20 timed runs after 10 warm-up runs**, batch size 1,
  with model loading, conversion, compilation and data loading excluded and reported separately. No build needed the
  "slower than 1 s per inference" exception (the slowest timed build, TVM-tuned GPT-2, is 546 ms). `llama-bench` uses
  `-r 5` and its own mean ± standard deviation. The three sessions were run strictly one after another, never
  concurrently, so no timing run shared the machine with another job.
- Throughout, **measured** values are stated as such; values obtained by calculation (bits per weight, bytes per
  token, bandwidth bounds, arithmetic intensity, memory budgets) are labelled as predictions or calculations, and
  the only specification lookups are the cache sizes and ISA flags from `lscpu`.
- Seeds and fixed inputs: `SEED = 0` (`torch.manual_seed`), the same 200 Imagenette validation images
  (first 20 for correctness), the same 50 non-overlapping 128-token WikiText-2 windows, and the same 1×3×224×224 and
  1×128 input tensors for every stack.

## Use of Generative AI Tools

I used a generative AI coding assistant (Claude, Anthropic) to explain concepts; to draft parts of the analysis
code (operator counters, the Q8_0/Q4_0 dequantizer, the memory-bandwidth benchmark, and the roofline and
memory-budget arithmetic); to generate plots (roofline and Pareto figures); and to set up and manage the Python
environments and other dependencies across the TVM, LiteRT, and llama.cpp sessions. I reviewed and ran all of the
code myself, checked every result against an independent cross-check where one existed (gguf-py's reference
dequantizer for T5.2, `llama-bench`'s own model sizes for T5.3, PyTorch eager for T2.4/T3.1), and every measurement
reported here comes from my own runs on the machine above.


## Part A: Compiler-Generated Versus Library-Dispatched Kernels

### Task 1: Model Export and Graph Inspection

#### [T1.1]

*Answer:*

Both programs were saved with `torch.export.save`, re-loaded with `torch.export.load` and compared with eager PyTorch:
max |Δ| = 0.0 (ResNet-18 and GPT-2). Operators are counted **after `run_decompositions()`** (core ATen) throughout, because
that is the graph TVM's importer and litert-torch consume.

|  | ResNet-18 | GPT-2 small |
|---|---|---|
| Parameters | 11,689,512 | 124,439,808 (lm_head tied to wte) |
| Operator nodes as exported | 69 | 618 |
| Operator nodes after run_decompositions() | 91 | 763 |
| … of which compute ops (excl. getitem/assert) | 70 | 686 |

(GPT-2 counts vary by ±3 with the transformers version; these are for transformers 5.27.0.)

Ten most frequent core-ATen operators:

| ResNet-18 | count | GPT-2 | count |
|---|---|---|---|
| <built-in function getitem> | 21 | view.default | 220 |
| convolution.default | 20 | add.Tensor | 64 |
| _native_batch_norm_legit_no_training.default | 20 | <built-in function getitem> | 61 |
| relu.default | 17 | permute.default | 61 |
| add.Tensor | 8 | mul.Tensor | 60 |
| max_pool2d_with_indices.default | 1 | expand.default | 50 |
| mean.dim | 1 | clone.default | 49 |
| view.default | 1 | addmm.default | 48 |
| permute.default | 1 | native_layer_norm.default | 25 |
| addmm.default | 1 | bmm.default | 24 |

**One GPT-2 attention block (core ATen, 38 nodes):** `addmm` (c_attn, QKV) → `view` → `split_with_sizes` + 3 `getitem` →
3 × (`view` + `permute`) to 12 heads × 64 → `permute` (Kᵀ) → `expand`/`view` → `bmm` (Q·Kᵀ) → `view` → `mul` (×1/√64) →
`add` (causal mask) → `_softmax` → `clone` (dropout, eval) → `expand`/`view` → `bmm` (P·V) → `view` → `permute` → `clone`
→ `view` (merge heads) → `addmm` (c_proj) → `view` → `clone`. Compute operators: 2 `addmm`, 2 `bmm`, 1 `mul`, 1 `add`,
1 `_softmax`; the rest is data movement (14 view, 5 permute, 4 expand, 3 clone, split + 3 getitem, 1 assert).

**Changes needed to export GPT-2:** a wrapper that returns only `.logits` (the HF output object with a KV-cache is not
exportable as a graph output), `use_cache=False` (no `past_key_values`/DynamicCache), `attn_implementation="eager"`
(otherwise one fused `scaled_dot_product_attention` hides the softmax), a fixed 1 × 128 input, `eval()` + `no_grad()`.
No operator rewrites were needed for `torch.export` itself.

#### [T1.2]

*Answer:*

![ResNet-18 layer1.0 expanded in Model Explorer](figures/T1_2_resnet18_layer1_0_expanded.png)

*Figure 1 — ResNet-18 `layer1.0` (`BasicBlock_0`) expanded in Model Explorer. Reading down the block:
`aten.conv2d` → `aten.batch_norm` (**normalization**) → `ReLU_relu` → `aten.conv2d` → `aten.batch_norm` →
`aten.add_`. The edge that leaves `ReLU_relu` on the right and re-joins at `aten.add_` without passing through the
two convolutions is the **identity residual connection**. `BasicBlock_1` is drawn as an "identical layer"; the
right-hand panel lists the six other blocks with the same internal structure.*

![GPT-2 transformer block h.0 expanded in Model Explorer](figures/T1_2_gpt2_block0_expanded.png)

*Figure 2 — GPT-2 `transformer.h.0` (`GPT2Block_0`) expanded in Model Explorer (opened in a pop-up so only the block
is shown). Pre-norm layout: `aten.layer_norm` (ln_1, **normalization**) → `GPT2Attention_attn` (the **attention
softmax** lives inside it, on a 1×12×128×128 score tensor) → `aten.add` (**residual 1**, fed by the edge that
bypasses attention) → `aten.layer_norm` (ln_2) → `GPT2MLP_mlp` → `aten.add` (**residual 2**).*

- **ResNet-18 BasicBlock:** conv 3×3 → **batch_norm (normalization)** → ReLU → conv 3×3 → **batch_norm** → **`add`
  = residual connection** (identity shortcut; 1×1 stride-2 conv + BN in the first block of layers 2–4) → ReLU.
  No softmax in the model (logits).
- **GPT-2 block (pre-norm):** **`native_layer_norm` (ln_1)** → attention (… `mul` scale, `add` mask, **`_softmax` =
  attention softmax** on 1×12×128×128 …) → **`add` = residual 1** → **`native_layer_norm` (ln_2)** → MLP (addmm, tanh-GELU,
  addmm) → **`add` = residual 2**.
- **Prediction** (from our FLOP count over node shapes): ResNet-18 = 3.63 GFLOP, **convolutions 99.97 %** → conv kernels
  will dominate; BN/ReLU/add are memory-bound and fusable. GPT-2 (128 tokens) = 32.2 GFLOP: `addmm` 67.5 % (QKV, proj,
  MLP), **LM head `mm` 30.7 % (single largest op, 128×768×50,257)**, attention `bmm` 1.9 % → matrix multiplications will
  dominate, the LM head being the largest kernel; softmax/layer-norm/GELU are cheap in FLOPs but memory-bound.


### Task 2: Compiling With TVM

#### [T2.1]

*Answer:*

Imported with `from_exported_program(ep, keep_params_as_input=True)` + `relax.frontend.detach_params`
(full text: `ir/T2_1_resnet18_relax.py`, `ir/T2_1_gpt2_relax.py`; block slices `ir/T2_1_*_block.py`).

```python
# ResNet-18 layer1.0 (7 Relax operators)
lv8:  R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.conv2d(lv7, p_layer1_0_conv1_weight, strides=[1, 1], padding=[1, 1, 1, 1], ...)
lv9:  R.Tuple(R.Tensor((1, 64, 56, 56)), R.Tensor((64,)), R.Tensor((64,))) = R.nn.batch_norm(lv8, p_layer1_0_bn1_weight, p_layer1_0_bn1_bias, ..., training=False)
lv10: R.Tensor((1, 64, 56, 56), dtype="float32") = lv9[0]
lv11: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.relu(lv10)
lv12: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.conv2d(lv11, p_layer1_0_conv2_weight, ...)
lv13: R.Tuple(...) = R.nn.batch_norm(lv12, p_layer1_0_bn2_weight, p_layer1_0_bn2_bias, ...)
lv14: R.Tensor((1, 64, 56, 56), dtype="float32") = lv13[0]
lv15: R.Tensor((1, 64, 56, 56), dtype="float32") = R.add(lv14, lv7)        # residual
lv16: R.Tensor((1, 64, 56, 56), dtype="float32") = R.nn.relu(lv15)
```

```python
# GPT-2 h.0 (excerpt; 53 Relax operators per block)
lv49: R.Tensor((1, 128, 768), dtype="float32") = R.nn.layer_norm(lv12, p_m_transformer_h_0_ln_1_weight, p_m_transformer_h_0_ln_1_bias, axes=[-1], epsilon=1e-05)
lv51: R.Tensor((128, 2304), dtype="float32") = R.matmul(lv50, p_m_transformer_h_0_attn_c_attn_weight, out_dtype="float32")
lv52: R.Tensor((128, 2304), dtype="float32") = R.add(p_m_transformer_h_0_attn_c_attn_bias, lv51)
lv54: R.Tuple(R.Tensor((1, 128, 768)), R.Tensor((1, 128, 768)), R.Tensor((1, 128, 768))) = R.split(lv53, indices_or_sections=[768, 1536], axis=2)
lv69: R.Tensor((12, 128, 128), dtype="float32") = R.matmul(lv66, lv68, out_dtype="float32")      # Q·Kᵀ
lv71: R.Tensor((1, 12, 128, 128), dtype="float32") = R.multiply(lv70, R.const(0.125, "float32"))
lv72: R.Tensor((1, 12, 128, 128), dtype="float32") = R.add(lv71, lv48)                           # causal mask
lv73: R.Tensor((1, 12, 128, 128), dtype="float32") = R.nn.softmax(lv72, axis=-1)
```

|  | ResNet-18 | GPT-2 |
|---|---|---|
| core-ATen nodes / compute ops (T1.1) | 91 / 70 | 763 / 686 |
| Relax operators in main | 72 | 694 |
| Relax operators in one block | 7 | 53 |

Differences: `getitem` (21 / 61) become TupleGetItem expressions (`lv9[0]`), not operators; `addmm` → `R.matmul` + `R.add`
(+1 / +48); eval-mode identities disappear (49 `clone`, `_assert_tensor_metadata`); 1:1 renames (`view → reshape`,
`expand → broadcast_to`, `permute → permute_dims`, `bmm/mm → matmul`, `_softmax → nn.softmax`); the importer adds
`R.zeros_like` for max-pool indices and `fix_bool_ops` adds `astype` ops in GPT-2's mask code.
**Each Relax value carries its struct info: `R.Tensor((shape…), dtype=…)` = rank + full static shape + data type**
(tuples carry the struct info of each field), so legalization, memory planning and shape checks are static.

#### [T2.2]

*Answer:*

| stage | R18 Relax ops | R18 call_tir | R18 fused calls | R18 PrimFuncs | GPT-2 Relax ops | GPT-2 call_tir | GPT-2 fused calls | GPT-2 PrimFuncs |
|---|---|---|---|---|---|---|---|---|
| import | 72 | 0 | 0 | 0 | 694 | 0 | 0 | 0 |
| LegalizeOps | 0 | 72 | 0 | 32 | 1 | 689 | 0 | 82 |
| AnnotateTIROpPattern | 0 | 72 | 0 | 32 | 1 | 689 | 0 | 82 |
| FuseOps | 0 | 25 | 18 | 32 | 1 | 96 | 178 | 82 |
| FuseTIR | 0 | 42 | 0 | 28 | 1 | 274 | 0 | 39 |
| DeadCodeElimination | 0 | 42 | 0 | 28 | 1 | 274 | 0 | 39 |

(The remaining GPT-2 Relax op is `R.cumsum`, lowered later by `DispatchSortScan`; FuseTIR turns 96 plain + 178 fused calls
into 274 kernel launches from 39 distinct PrimFuncs.)

Three fused GPT-2 PrimFuncs and their original operators:
1. `fused_matmul4_add5` = `matmul` (MLP c_fc 768→3072, OutEWiseFusable) + `add` (bias, ElemWise).
2. `fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13` = the whole tanh-GELU
   (reshape, ×0.5, x³, ×0.044715, +, ×√(2/π), tanh, +1, ×, reshape — ElemWise/Injective).
3. `fused_reshape8_multiply_add3` = reshape + ×(1/√64) + causal-mask add (attention scores).
   (Also `fused_softmax_broadcast_to4`, `fused_matmul_add2` (QKV + bias), `fused_matmul5_add4`.)

Not fused (16 stand-alone kernels): `matmul1`/`matmul2` (attention Q·Kᵀ, P·V) and `matmul6` (LM head) — **OutEWiseFusable**
anchors can only absorb ElemWise/Broadcast consumers, but their consumers are `reshape`s (**Injective**) or nothing; the
same Injective reshape separates `fused_matmul4_add5` from the GELU chain. `layer_norm` (OutEWiseFusable reduction)
feeds a reshape and cannot absorb its producer. `take` ×2 (embeddings) and `index_tensor` ×4 (mask) are **Opaque** and
never fused. A few reshape/transpose/cast/broadcast_to sit between such kernels or have several consumers.
ResNet-18: after plain LegalizeOps `batch_norm` is an **Injective** tuple-returning kernel, so conv2d (11 distinct
kernels) stays alone and BN+ReLU(+add) fuse; with `DecomposeOpsForInference` the conv absorbs BN+ReLU(+residual).


#### [T2.3]

*Answer:*

Target (as printed by TVM): `{"kind":"llvm","tag":"","keys":["cpu"],"num-cores":2,"mcpu":"emeraldrapids"}`.
Selected kernels: ResNet-18 `fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1`
(layer1.0 conv 3×3 64→64 + BN + ReLU) and GPT-2 `fused_matmul4_add5` (MLP c_fc + bias).

```python
# TensorIR (unscheduled), annotated
def main(lv4: T.Buffer((1, 64, 56, 56)), p_layer1_0_conv1_weight: T.Buffer((64, 64, 3, 3)), ...,  # buffers = args
         T_relu_intermediate: T.Buffer((1, 64, 56, 56))):                                      # output buffer
    pad_temp = T.sblock_alloc_buffer((1, 64, 58, 58))            # kernel-local intermediate buffer
    for nn, ff, yy, xx, rc, ry, rx in T.grid(1, 64, 56, 56, 64, 3, 3):   # 7 nested loops
        with T.sblock("conv2d_nchw"):                             # block
            v_nn, v_ff, v_yy, v_xx, v_rc, v_ry, v_rx = T.axis.remap("SSSSRRR", [...])  # S = spatial, R = reduction (c_in, ky, kx)
            with T.init(): conv[v_nn, v_ff, v_yy, v_xx] = 0.0      # reduction init
            conv[...] += pad_temp[v_nn, v_rc, v_yy + v_ry, v_xx + v_rx] * w[v_ff, v_rc, v_ry, v_rx]
    # ... fused epilogue blocks T_subtract / T_divide / T_multiply / T_add (BN) / T_relu
# GPT-2: for i0, i1, k in T.grid(128, 3072, 768): T.axis.remap("SSR", ...)  matmul;  then T_add (bias) block
```

Generated code (counts from the kernel's own assembly; full dumps in `ir/T2_3_*.s`, `ir/T2_3_*.ll`):

| kernel | build | ms | ymm | zmm | vfmadd | packed ps | scalar ss | ParallelLaunch |
|---|---|---|---|---|---|---|---|---|
| conv3×3+BN+ReLU | unscheduled | 103.5 | 316 | 0 | 27 | 217 | 62 | 0 |
| conv3×3+BN+ReLU | dlight | 53.8 | 1178 | 488 | 27 | 926 | 186 | 1 |
| conv3×3+BN+ReLU | metaschedule_32 | 0.907 | 684 | 1626 | 184 | 1288 | 20 | 1 |
| matmul+bias (768→3072) | unscheduled | 990.1 | 48 | 0 | 14 | 37 | 30 | 0 |
| matmul+bias (768→3072) | dlight | 284.4 | 0 | 0 | 32 | 1 | 66 | 1 |
| matmul+bias (768→3072) | metaschedule_32 | 2.34 | 0 | 282 | 48 | 160 | 12 | 1 |

```asm
# unscheduled conv: scalar FMA, one thread
    vfmadd231ss  4(%rsi,%rbp,4), %xmm2, %xmm10
# DLight conv: outer loop parallel, epilogue vectorised, reduction still scalar
    movq   __TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
    vmaxps %zmm0, %zmm1, %zmm1              # ReLU on 16 floats
# MetaSchedule: tiled + register-blocked 16-wide FMAs
    vfmadd231ps (%rcx), %zmm16, %zmm0
```

Vector instructions: packed single-precision AVX/AVX2/AVX-512 ops on `ymm` (8 floats) / `zmm` (16 floats) —
`vmovups`, `vbroadcastss`, `vaddps`, `vmulps`, `vmaxps`, `vfmadd231ps`; scalar forms `vfmadd231ss`/`vaddss` on `xmm`.
Parallel loops = calls through `TVMBackendParallelLaunch` to an outlined `…_compute_` function.
Effect of a schedule (each layer built alone through the same `tvm_build` paths, so the numbers isolate the schedule):
unscheduled = single-thread loop nest, LLVM vectorises only the innermost loop (for the conv that is the 3-wide `kx`
reduction, hence scalar FMAs): conv **103.5 ms**, matmul **990.1 ms**. DLight's Reduction rule parallelises the outer
loop over the 2 threads and vectorises the epilogue, but the reduction stays scalar — conv **53.8 ms (1.9×)**, matmul
**284.4 ms (3.5×)**, the latter still walking a weight column with a 12,288-byte stride. MetaSchedule (32 trials)
adds `T.parallel` over tiles, `T.vectorized(16)` inner loops, cache tiling and register blocking, emitting
`vfmadd231ps …{1to16}, %zmm` into several accumulators: conv **0.907 ms (114× over unscheduled, ≈ 255 GFLOP/s on
231 MFLOP)** and matmul **2.34 ms (423×, ≈ 258 GFLOP/s on 604 MFLOP)**. The instruction counts show why: the tuned
conv has 1,626 `zmm` references and 184 `vfmadd` sites against 27 scalar-dominated ones unscheduled, and the tuned
matmul is the only matmul build that uses `zmm` registers at all.

#### [T2.4]

*Answer:*

Schedule: fused + DLight for all kernels, MetaSchedule (tune_relax) for conv2d/matmul tasks only, 32 trials per task
(ResNet-18 16 tasks / 512 trials, GPT-2 7 tasks / 224 trials). Tuning time: ResNet-18 711.4 s (11.9 min),
GPT-2 288.0 s (4.8 min). After tuning, rebuilding from the recorded schedules (no search) takes 6.0 s / 1.7 s.

|  | ResNet-18 | GPT-2 |
|---|---|---|
| max abs logit error vs PyTorch | 2.67e-05 | 1.24e-03 |
| top-1 agreement, 20 images / argmax agreement, 128 positions | 100 % | 100 % |

| latency (2 threads, ms) | ResNet-18 | GPT-2 |
|---|---|---|
| PyTorch eager | 15.55 | 105.6 |
| TVM MetaSchedule-tuned | 25.94 | 545.6 |
| compile time from the tuning records (s) | 6.0 | 1.7 |

The tuned GPT-2 logit error (1.2e-03 on logits of magnitude ~100) is larger than ResNet-18's because MetaSchedule
re-associates the reduction of the 50,257-wide LM-head matmul; the argmax is unchanged at all 128 positions.

Five most expensive kernels of the tuned build (`profile_vm`):

| model | kernel | ms/run | calls | share |
|---|---|---|---|---|
| resnet18 | fused_conv2d3_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_add6_relu2 | 3.93 | 2 | 15.0 % |
| resnet18 | fused_conv2d9_subtract4_divide4_expand_dims3_multiply4_expand_dims3_add11_add12_relu4 | 3.42 | 2 | 13.1 % |
| resnet18 | fused_conv2d9_subtract4_divide4_expand_dims3_multiply4_expand_dims3_add11_relu4 | 3.35 | 1 | 12.8 % |
| resnet18 | fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1 | 2.15 | 2 | 8.2 % |
| resnet18 | fused_conv2d3_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2 | 2.14 | 1 | 8.2 % |
| gpt2 | transpose3 (LM-head weight, 50257×768 → 768×50257) | 197.9 | 1 | 37.0 % |
| gpt2 | matmul6 (LM head) | 113.1 | 1 | 21.1 % |
| gpt2 | fused_matmul4_add5 (MLP c_fc + bias) | 78.3 | 12 | 14.6 % |
| gpt2 | fused_reshape12_…_tir_tanh_…_reshape13 (tanh-GELU) | 54.5 | 12 | 10.2 % |
| gpt2 | fused_matmul5_add4 (MLP c_proj + bias) | 36.7 | 12 | 6.9 % |

Fraction of kernel time in convolution or matmul kernels: ResNet-18 **95.3 %**, GPT-2 **50.0 %**
(total kernel time 26.1 ms and 534.9 ms, so almost all of the 25.9 ms / 545.6 ms end-to-end latency is kernel time).

**Prediction partly correct.** For ResNet-18 it is exactly right: the five heaviest kernels are all fused
conv+BN+ReLU(+residual) blocks and convolution accounts for 95 % of kernel time, matching the predicted 99.97 % of
FLOPs. For GPT-2 the FLOP prediction identified the right *compute* kernels — the LM-head `matmul6` is 21 % of time
against 31 % of FLOPs, and the MLP/QKV matmuls follow — but the single most expensive kernel is not a matmul at all:
`transpose3`, the permutation of the tied 50,257×768 embedding matrix into the LM head's (768, 50257) operand, costs
197.9 ms (37 %) for one call and zero FLOPs. It is pure data movement over 154 MB, and because the weights are
imported with `keep_params_as_input=True` TVM cannot constant-fold it, while MetaSchedule was only pointed at the
`conv2d`/`matmul` tasks so the transpose kept its DLight schedule. Counting it, data movement (transpose + GELU +
reshapes) is half of GPT-2's kernel time — the FLOP model under-predicts memory-bound work, which is exactly the
regime Part B studies.


### Task 3: Converting and Running With LiteRT

#### [T3.1]

*Answer:*

Correctness (same metrics as T2.4): ResNet-18 max |logit error| **1.98e-05**, top-1 agreement on 20 images **100 %**;
GPT-2 max |logit error| **2.41e-03**, argmax agreement over 128 positions **100 %**.
Conversion time: ResNet-18 3.8 s → 46.8 MB; GPT-2 15.3 s → 495.2 MB.

Operator histograms (LiteRT built-ins, undelegated interpreter):

| ResNet-18 op | count |
|---|---|
| CONV_2D | 20 |
| ADD | 8 |
| PAD | 4 |
| TRANSPOSE | 1 |
| PADV2 | 1 |
| MAX_POOL_2D | 1 |
| SUM | 1 |
| FULLY_CONNECTED | 1 |

| GPT-2 op | count |
|---|---|
| RESHAPE | 185 |
| ADD | 88 |
| MUL | 63 |
| MEAN | 50 |
| FULLY_CONNECTED | 49 |
| TRANSPOSE | 48 |
| SLICE | 36 |
| SQUARED_DIFFERENCE | 25 |
| RSQRT | 25 |
| SUB | 25 |
| BATCH_MATMUL | 24 |
| SOFTMAX | 12 |
| GELU | 12 |
| CAST | 1 |
| EMBEDDING_LOOKUP | 1 |
| SELECT_V2 | 1 |

- **Fused:** conv + batch_norm + relu → one `CONV_2D` (BN folded into weights/bias, `fused_activation_function=RELU`; 17 ops
  carry a fused RELU); residual `add`+`relu` → `ADD` with fused RELU; GPT-2 `addmm` → one `FULLY_CONNECTED` with bias input;
  GPT-2's tanh-GELU chain → one `GELU` op per block; position embeddings constant-folded.
- **Decomposed:** stride-2 conv with symmetric padding → `PAD` + `CONV_2D(VALID)` (4×); `max_pool2d(padding=1)` → `PADV2`
  (pad with −inf) + `MAX_POOL_2D`; GPT-2 `native_layer_norm` → 10 ops (MEAN, RESHAPE, SQUARED_DIFFERENCE, MEAN, ADD, RSQRT,
  MUL, SUB, RESHAPE/MUL, ADD).
- **Layout change:** one `TRANSPOSE` NCHW→NHWC at the ResNet input (NHWC is then propagated through all convs; the
  global average pool becomes `SUM` with 1/49 folded into the FC); GPT-2's head split/merge permutes → `TRANSPOSE`.
- **Conversion stages (log):** Torch Export: serving_default (incl. ExportedProgram Run Decompositions) → Run FX Passes →
  Lower to MLIR: serving_default (Run Decompositions, Create MLIR Module) → Merge MLIR Modules → Run LiteRT Converter
  Passes → Write Model to …tflite.
- **MLIR** appears in "Lower to MLIR" (StableHLO dialect) and "Run LiteRT Converter Passes" (StableHLO → TFLite dialect,
  constant folding, activation fusion, layout, quantization). It is not visible in the .tflite file because the final
  step serialises the TFLite-dialect module into the FlatBuffer schema (ops, tensors, buffers, subgraphs); MLIR is an
  in-memory compiler IR that is discarded after conversion.

#### [T3.2]

*Answer:*

| latency, 2 threads (ms) | XNNPACK | built-in only | XNNPACK speed-up |
|---|---|---|---|
| resnet18 | 14.23 | 63.82 | 4.5× |
| gpt2 | 145.0 | 1054.3 | 7.3× |

Delegation (`benchmark_model` log). ResNet-18: *"the model graph will be partially executed by the delegate w/ 2
delegate kernels"* — only `PADV2` (the −∞ pad in front of the max-pool) stays on a built-in kernel, and it splits the
graph into **2 partitions**. GPT-2: *"… w/ 13 delegate kernels"* — `CAST`, `EMBEDDING_LOOKUP` and `SELECT_V2`
(token-id cast, token embedding, causal mask) have no XNNPACK kernel, and because they sit between delegated regions
they cut the graph into **13 partitions**.

Five most expensive operator types with XNNPACK (`--enable_op_profiling`, "Summary by node type"):

| ResNet-18 node type | n | avg ms | % | GPT-2 node type | n | avg ms | % |
|---|---|---|---|---|---|---|---|
| Convolution (NHWC, F32) IGEMM | 19 | 14.04 | 95.9 | Fully Connected (NC, F32) GEMM | 5 | 133.14 | 92.8 |
| PADV2 (built-in fallback) | 1 | 0.308 | 2.1 | GELU | 12 | 5.29 | 3.7 |
| Max Pooling (NHWC, F32) | 1 | 0.081 | 0.6 | Batch Matrix Multiply (NC, F32) GEMM | 2 | 1.83 | 1.3 |
| Unary Elementwise (NC) | 8 | 0.076 | 0.5 | Binary Elementwise (ND) | 18 | 1.28 | 0.9 |
| Transpose (ND, X32) | 1 | 0.052 | 0.4 | Slice (ND, X32) | 3 | 0.66 | 0.5 |

Without the delegate the same two models are dominated by `CONV_2D` (20 nodes, 22.53 ms, 94.8 %) and by
`FULLY_CONNECTED` (49 nodes, 147.3 ms, 57.5 %) plus `BATCH_MATMUL` (24 nodes, 89.6 ms, 35.0 %). Note how XNNPACK
*merges* nodes: 49 FULLY_CONNECTED built-ins become 5 fused GEMM kernels and 24 BATCH_MATMULs become 2, which is a
large part of the 7.3× GPT-2 speed-up on top of the faster microkernels.

**Partitions matter** because every partition boundary leaves the delegate: tensors are materialised in the
interpreter arena (possibly re-laid-out), a single-op built-in kernel runs, control returns — copies, dispatch
overhead and no cross-op optimisation across the boundary. One partition is ideal; many small ones can be slower
than no delegate at all. ResNet-18's 2 partitions cost almost nothing (one `PADV2`), whereas GPT-2's 13 partitions
are the reason its delegated profile still shows 16 `Copy (NC, X32)` nodes.

#### [T3.3]

*Answer:*

Recipe: `ai-edge-quantizer` `recipe.dynamic_wi8_afp32()` — INT8 weights, FP32 activations, applied to every supported
op. Quantization itself took 0.08 s (ResNet-18) and 0.68 s (GPT-2) on the already-converted FlatBuffer.

| model | weights | size (MB) | latency XNNPACK 2 thr (ms) | ResNet top-1 agreement vs FP32 (200 img) / GPT-2 PPL (50 windows) |
|---|---|---|---|---|
| ResNet-18 | FP32 | 46.78 | 13.60 | 100 % (reference) |
| ResNet-18 | INT8 dyn. | 11.81 | 3.35 | 98.5 % |
| GPT-2 | FP32 | 495.23 | 146.28 | 64.77 |
| GPT-2 | INT8 dyn. | 126.23 | 18.36 | 100.22 |

Both models shrink by ≈ 3.95× and both get faster: ResNet-18 **4.07×**, GPT-2 **7.97×**.

![Model Explorer: the same conv_2d node in the FP32 and INT8 .tflite files](figures/T3_3_modelexplorer_fp32_vs_int8.png)

*Figure 3 — the same `conv_2d` node (ResNet-18 `conv1`) in the FP32 and the dynamic-range INT8 FlatBuffer, opened
side by side in Model Explorer. Everything structural is unchanged: same op id, same `fused_activation = RELU`,
same `VALID` padding and stride 2, same three inputs and one output, activations `float32[1,230,230,3]` in and
`float32[1,112,112,64]` out, bias still `float32[64]`. The only difference is input 1, the filter: `float32[64,7,7,3]`
becomes `int8[64,7,7,3]` with a `quantization` list of 64 scales (0.00141275, 0.000350397, …) and
`quantized_dimension = 0`, i.e. one scale per output channel.*

Graph change (Model Explorer): the op list is **identical** before and after — 37 built-ins for ResNet-18 and 645 for
GPT-2, with no `QUANTIZE`/`DEQUANTIZE` nodes inserted anywhere. What changes is the *buffers*: the constant weight
tensors of `CONV_2D`, `FULLY_CONNECTED` and the embedding table become `int8` with a per-output-channel scale array
attached as quantization parameters, while every activation tensor stays `float32`. This is what "dynamic range"
means here — the kernels are hybrid, they quantize the activation row on the fly, do an int8·int8 dot product and
re-scale, so no explicit conversion op is needed and the graph topology is untouched. `BATCH_MATMUL` keeps FP32
operands because both of its inputs are activations, not constants.

**GPT-2 benefits roughly twice as much** (8.0× vs 4.1×), and the profiles explain why. GPT-2's FP32 time is 93 % in
`FULLY_CONNECTED` GEMMs whose operands are a 128-row activation against very large constant matrices (the 154 MB LM
head alone), so it is weight-bandwidth-bound and 4× less weight traffic translates almost directly into speed, with
AVX-512 VNNI doing the int8 dot products. ResNet-18's 11.7 M convolution weights are small relative to the activation
work and each one is reused across 56×56 output positions, so the convolutions are closer to compute-bound; the gain
comes mostly from VNNI throughput rather than from traffic, and it stops at ≈ 4×.

**Accuracy is not free for GPT-2.** ResNet-18 still predicts the same class for 197 of 200 images (98.5 % agreement),
which is the expected small perturbation. GPT-2's perplexity, however, rises from 64.77 to 100.22 (+55 %) — mean NLL
4.171 → 4.607, next-token argmax agreement 61.7 %, logit correlation 0.977, and no diverged window (no position with
NLL > 20). The damage is concentrated in the tied 50,257 × 768 token-embedding matrix, which serves as both the
embedding table and the LM head and is quantized to int8 with one scale per row: a row for a rare token has a small
dynamic range but still only 256 levels, and the same quantized matrix is then used for the output projection. So
dynamic-range INT8 is a good trade for the convolutional classifier and a visible quality cost for the language
model, even though both files are ~4× smaller.


### Task 4: Comparing the Two Stacks

#### [T4.1]

*Answer:*

| level | TVM artifact | TVM count (R18 / GPT-2) | LiteRT artifact | LiteRT count (R18 / GPT-2) | inspected with |
|---|---|---|---|---|---|
| framework graph | ExportedProgram (.pt2) | 91 / 763 core-ATen | same program, re-exported by litert-torch | 91 / 763 | Model Explorer, node Counter |
| high-level IR | Relax IRModule | 72 / 694 Relax ops | StableHLO → TFLite MLIR (in memory) | not saved | mod.show(), converter log |
| lowered IR | TensorIR PrimFuncs after FuseTIR | 28 / 39 PrimFuncs | .tflite FlatBuffer built-in ops | 37 / 645 | ir/*.py, Model Explorer, tflite schema |
| kernels | generated LLVM/x86 code | 28 / 39 kernels | XNNPACK microkernels + built-in fallbacks | 8 / 10 node types in the profile | inspect_source("asm"), benchmark_model |
| dispatch / profile | Relax VM call sequence | 42 / 274 launches | Interpreter: delegate partitions + fallback ops | 2 / 13 partitions | profile_vm, benchmark_model --enable_op_profiling |

#### [T4.2]

*Answer:*

| runtime (2 threads, batch 1) | ResNet-18 (ms) | GPT-2 128 tok (ms) | compile / conversion time (R18 / GPT-2) |
|---|---|---|---|
| PyTorch eager | 15.55 | 105.6 | — |
| TVM (MetaSchedule-tuned) | 25.94 | 545.6 | tuning 11.9 / 4.8 min (one-off) + compile 6.0 / 1.7 s |
| LiteRT FP32 (built-in kernels only) | 63.82 | 1054.3 | conversion 3.8 / 15.3 s |
| LiteRT FP32 (XNNPACK) | 14.23 | 145.0 | conversion 3.8 / 15.3 s |
| LiteRT INT8 dynamic range (XNNPACK) | **3.35** | **18.36** | + quantization 0.08 / 0.68 s |

#### [T4.3]

*Answer:*

- **Faster: LiteRT, on both models, at every precision.** FP32 with XNNPACK it is 14.23 ms vs TVM's 25.94 ms on
  ResNet-18 (1.8×) and 145.0 ms vs 545.6 ms on GPT-2 (3.8×); with INT8 dynamic range the margin grows to 7.7× and
  29.7×. LiteRT also wins on time-to-first-run: 3.8 s / 15.3 s of conversion against 11.9 min / 4.8 min of
  MetaSchedule search. The kernel profiles of T2.4 and T3.2 say where the difference comes from. On ResNet-18 the
  two stacks are genuinely close in the inner loop — XNNPACK's IGEMM convolutions take 14.04 ms of the 14.23 ms,
  TVM's tuned fused conv+BN+ReLU kernels take 24.9 ms of 26.1 ms — so a 32-trial-per-task search gets TVM to within
  about 1.8× of a hand-written, years-tuned NHWC IGEMM, which is a respectable result for an automatic scheduler.
  On GPT-2 the gap is structural rather than arithmetic: XNNPACK merges 49 `FULLY_CONNECTED` nodes into 5 GEMM
  kernels, while TVM spends 37 % of its time in a single `transpose3` of the LM-head weight and another 10 % in a
  fused GELU chain — half of TVM's time is data movement that LiteRT either folds away at conversion time or hides
  inside a fused kernel. Where TVM does compete is the matmul itself (2.34 ms for the tuned 128×768×3072 MLP GEMM,
  ≈ 258 GFLOP/s). A larger trial budget, tuning the non-matmul tasks as well, and importing the weights as constants
  so the transpose can be folded would all narrow the gap; the measured conclusion with this budget is that the
  library-dispatched stack wins.
- **Decisions:** TVM — compile time: legalization, fusion, memory planning, schedules (DLight rules, MetaSchedule measured
  search), vectorisation width, threading, codegen for `mcpu`; run time: only executing the fixed VM call sequence.
  LiteRT — conversion time: op legalization to built-ins, constant folding (BN into conv), activation fusion, NHWC layout,
  quantization; load time: delegate partitioning, weight packing, arena planning, microkernel selection by detected CPU
  features; run time: interpreter dispatch of each node/partition.
- **New operator unsupported by XNNPACK → TVM**: it generates (and can fuse and tune) a kernel for any op expressible in
  TensorIR (custom converter), with no fallback path; in LiteRT the op would need a custom C++ op or run on a slow built-in
  kernel while splitting the graph into extra partitions with boundary copies.


## Part B: Inside an LLM Runtime With llama.cpp

### Task 5: GGUF and Block Quantization

#### [T5.1]

*Answer:*

`convert_hf_to_gguf.py <gpt2 snapshot> --outtype f32` → 148 tensors, 499.5 MB; 22 KV pairs (+3 header fields
`GGUF.version=3`, `tensor_count=148`, `kv_count=22`): `general.architecture=gpt2`, `general.type=model`,
`general.size_label=124M`, `gpt2.block_count=12`, `context_length=1024`, `embedding_length=768`,
`feed_forward_length=3072`, `attention.head_count=12`, `attention.layer_norm_epsilon=1e-5`, `general.file_type=0`,
`general.quantization_version=2`, and the tokenizer (`gpt2` model, `gpt-2` pre-tokenizer, 50,257 tokens, 50,257 token
types, 50,000 merges, bos=eos=50256, `add_bos_token=False`). Full list: `tables/T5_1_metadata.md`,
`tables/T5_1_tensors.md`.

| Hugging Face | GGUF | change |
|---|---|---|
| h.N.ln_1.{weight,bias} | blk.N.attn_norm.{weight,bias} | same |
| h.N.attn.c_attn.weight (768, 2304) | blk.N.attn_qkv.weight (2304, 768) [ne 768, 2304] | **transposed** |
| h.N.attn.c_attn.bias | blk.N.attn_qkv.bias | same |
| h.N.attn.c_proj.weight (768, 768) | blk.N.attn_output.weight (768, 768) | **transposed** (square: shape unchanged, values transposed) |
| h.N.ln_2.* | blk.N.ffn_norm.* | same |
| h.N.mlp.c_fc.weight (768, 3072) | blk.N.ffn_up.weight (3072, 768) | **transposed** |
| h.N.mlp.c_proj.weight (3072, 768) | blk.N.ffn_down.weight (768, 3072) | **transposed** |
| wte (50257, 768) / wpe (1024, 768) | token_embd / position_embd | same |
| ln_f.* | output_norm.* | same |
| lm_head (tied) | — (no output.weight) | not written |
| h.N.attn.bias, masked_bias (mask buffers) | — dropped | not stored |

Transposed because GPT-2's `Conv1D` stores (in, out); the converter writes the (out, in) layout `ggml_mul_mat` expects. Nothing is reshaped.

|  | GGUF | .tflite | TVM executable |
|---|---|---|---|
| weights | yes (F32/F16/block-quantized, aligned, mmap-able) | yes (FlatBuffer buffers; FP32 or INT8 + scales) | no — passed as arguments (`keep_params_as_input`), stored separately |
| graph | no (only `general.architecture`) | yes (ops, tensors, subgraphs) | yes, lowered (VM bytecode: kernel-call sequence) |
| generated code | no (kernels in the llama.cpp binary) | no (kernels in runtime/XNNPACK) | yes (machine code of every PrimFunc) |
| tokenizer | yes (vocab, merges, types, special ids, pre-tokenizer) | no | no |
| hyperparameters | yes (named KV metadata) | implicit in tensor shapes | implicit, baked into shapes/loops |

**Graph source:** C++ code in llama.cpp. `general.architecture = gpt2` selects `llama_model_gpt2`; `load_arch_hparams` reads
the `gpt2.*` keys, `load_arch_tensors` binds tensors by name/shape (tied `output` ← `token_embd`), and `build_arch_graph`
builds a fresh ggml graph for every micro-batch (norm → qkv → attention with KV cache → ffn, residuals). The graph is code,
not data.

#### [T5.2]

*Answer:*

- **Q8_0:** `{f16 d; int8 qs[32]}` = 34 B / 32 weights; x = d·q.
- **Q4_0:** `{f16 d; uint8 qs[16]}` = 18 B / 32 weights; byte j = weight j (low nibble, `qs[j] & 0x0F`) + weight j+16
  (high nibble, `qs[j] >> 4`); x = d·(q − 8), q ∈ 0…15; d = max/−8 (max = value of largest magnitude).

```python
def dequant_q8_0(raw):                       # raw: uint8 (rows, bytes_per_row)
    b = np.ascontiguousarray(raw, np.uint8); rows = b.shape[0]; b = b.reshape(-1, 34)
    d = b[:, :2].copy().view('<f2').astype(np.float32)          # (n_blocks, 1)
    q = b[:, 2:].view(np.int8).astype(np.float32)               # (n_blocks, 32)
    return (d * q).reshape(rows, -1)

def dequant_q4_0(raw):
    b = np.ascontiguousarray(raw, np.uint8); rows = b.shape[0]; b = b.reshape(-1, 18)
    d = b[:, :2].copy().view('<f2').astype(np.float32)
    qs = b[:, 2:]
    lo = (qs & 0x0F).astype(np.int8) - 8                         # weights 0..15
    hi = (qs >> 4).astype(np.int8) - 8                           # weights 16..31
    return (d * np.concatenate([lo, hi], axis=1).astype(np.float32)).reshape(rows, -1)
```

| format | class | tensors | max \|error\| | RMSE | relative error |
|---|---|---|---|---|---|
| Q8_0 | attention | 24 | 0.03532 | 7.509e-04 | 0.551 % |
| Q8_0 | MLP | 24 | 0.06414 | 7.280e-04 | 0.570 % |
| Q8_0 | embeddings | 1 | 0.00691 | 7.968e-04 | 0.555 % |
| Q4_0 | attention | 24 | 0.6385 | 1.204e-02 | 8.831 % |
| Q4_0 | MLP | 24 | 1.0260 | 1.155e-02 | 9.042 % |
| Q4_0 | embeddings | 1 | 0.1066 | 1.277e-02 | 8.888 % |

(Relative error = RMSE ÷ RMS of the original weights, per tensor class.) The measurements match theory closely:
for roughly Gaussian blocks the expected Q8_0 relative error is absmax/127/√12 ≈ 0.54 % and we measure 0.55–0.57 %,
and for Q4_0 the predicted ≈ 8.5 % comes out as 8.8–9.0 %. The ordering across tensor classes is informative:
the MLP weights are the worst for both formats (largest max |error|, 0.064 and 1.03) because `ffn_up`/`ffn_down`
contain the strongest outliers — a single large value in a 32-weight block sets `d` and wastes the levels for the
other 31 — while the embedding table, whose values are the most uniformly distributed, has the lowest max error
despite having the highest RMSE relative to its small magnitudes. Going from 8.5 to 4.5 bits per weight costs
roughly 16× in RMSE, exactly the 2^4 the extra four bits of step size predict.
**Agreement with gguf-py's reference dequantizer: max |ours − reference| = 0 on all 49 quantized tensors of both
files (bit-exact, `np.array_equal`).**

#### [T5.3]

*Answer:*

Bits per weight: Q8_0 = (2 + 32)·8/32 = **8.5**; Q4_0 = (2 + 16)·8/32 = **4.5**; Q4_K = (2 + 2 + 12 + 128)·8/256 = **4.5**
(super-block of 256: d, dmin, 8 × 6-bit scales+mins in 12 B, 256 4-bit quants).

| file | naive prediction (MB) | prediction with mix rules + metadata (MB) | actual (MB) |
|---|---|---|---|
| Q8_0 | 132.2 | 136.66 | 136.66 |
| Q4_0 | 70.0 | 84.84 | 84.84 |
| Q4_K_M | 70.0 | 91.23 | 91.23 |

| file | type | tensors | weights | MB |
|---|---|---|---|---|
| Q8_0 | Q8_0 | 49 | 123,532,032 | 131.25 |
| Q8_0 | F32 | 99 | 907,776 | 3.63 |
| Q4_0 | Q4_0 | 48 | 84,934,656 | 47.78 |
| Q4_0 | Q6_K | 1 | 38,597,376 | 31.66 |
| Q4_0 | F32 | 99 | 907,776 | 3.63 |
| Q4_K_M | Q6_K | 13 | 63,369,984 | 51.98 |
| Q4_K_M | Q4_K | 36 | 60,162,048 | 33.84 |
| Q4_K_M | F32 | 99 | 907,776 | 3.63 |

Remaining differences vs the naive estimate: norms/biases **and `position_embd`** stay F32 (3.63 MB); tied `token_embd` is
treated as the output tensor → **Q6_K** in Q4_0 and Q4_K_M; Q4_K_M bumps `ffn_down` and the fused `attn_qkv` (attn_v rule) to
**Q6_K** in the use_more_bits layers {0,3,6,9,10,11}; ≈ 1.775 MB of metadata (tokenizer) + alignment padding in every file.
With these rules our predictions match the actual sizes exactly.


### Task 6: The ggml Graph

#### [T6.1]

*Answer:*

One GPT-2 block (`llama-eval-callback`, F32) = 32 nodes = **20 compute ops** — ADD 8, MUL_MAT 4, NORM 2, MUL 2, SET_ROWS 2,
FLASH_ATTN_EXT 1, GELU 1 — **+ 12 view ops** (VIEW 8, PERMUTE 3, RESHAPE 1) that launch no kernel. Whole graph: 396 nodes.
Comparison per block: TVM after FuseTIR = **21 kernel launches** (from 53 Relax ops); LiteRT = **52 built-in ops**
(15 RESHAPE, 7 ADD, 5 MUL, 4 FULLY_CONNECTED, 4 TRANSPOSE, 4 MEAN, 3 SLICE, 2 BATCH_MATMUL, 2 SQUARED_DIFFERENCE,
2 RSQRT, 2 SUB, 1 SOFTMAX, 1 GELU), of which XNNPACK merges many at delegation time.
**TVM fused what ggml runs separately:** matmul + bias (ggml MUL_MAT + ADD ×4), layer-norm affine (ggml NORM + MUL + ADD),
attention scale + mask, softmax + broadcast, residual add + reshape. **ggml's single hand-fused ops:** `FLASH_ATTN_EXT`
(QKᵀ, scale, mask, online softmax, ·V in one kernel, scores never materialised), `GELU` (one op vs 10 elementwise ops in
Relax), `NORM`, `SET_ROWS` (direct KV-cache write), and dequantization fused into every quantized `MUL_MAT`; views are free
(strided tensors) whereas TVM materialises reshape/transpose kernels.


### Task 7: Roofline Analysis of Prefill and Decode

#### [T7.1]

*Answer:*

Bandwidth (1 GiB copy, read + write counted, `src/bandwidth.c`, best of 5): **1 thread 23.91 GB/s, 2 threads
47.76 GB/s** (medians 23.74 / 47.38 GB/s — the copy scales almost perfectly to the second core).

Bytes per token = every 2-D matrix weight the decode step touches in full. Note that the Qwen2.5-1.5B-Instruct GGUF
is **not** tied: it ships both `token_embd.weight` and a separate `output.weight` (339 tensors, 1,776,943,104 weights
in 2-D tensors). During decode `token_embd` is only row-indexed (1 row of 1,536), so it does not count, while
`output.weight` (151,936 × 1,536) is read in full every token. Add the KV cache, 28 kB per context token.

| file | effective bpw | bytes/token (MB) | bound 1 thr (tok/s) | bound 2 thr (tok/s) |
|---|---|---|---|---|
| F16 | 16.000 | 3089.6 | 7.74 | 15.46 |
| Q8_0 | 8.500 | 1642.5 | 14.56 | 29.08 |
| Q4_K_M | 5.001 | 981.9 | 24.35 | 48.64 |
| Q2_K | 3.360 | 672.2 | 35.57 | 71.05 |

Arithmetic intensity (2 FLOP per weight ÷ bytes per weight = 16/bpw):

| format | decode (FLOP/B) | prefill, 512 tokens (FLOP/B) |
|---|---|---|
| F16 | 1.15 | 589 |
| Q8_0 | 2.16 | 1,108 |
| Q4_K_M | 3.62 | 1,853 |
| Q2_K | 5.29 | 2,707 |

Ridge point = attainable compute rate ÷ bandwidth. Rather than quote a paper peak I took the compute rate from the
machine's own prefill runs (T7.2): 2 threads at 82.0 tok/s on F16 pp512 with 2 × 1.777 G weights = 3.554 GFLOP per
token is **291 GFLOP/s**, so the float ridge is 291 / 47.76 ≈ **6.1 FLOP/B**. On the int8 path VNNI makes the machine
much faster — Q8_0 pp512 reaches 256 tok/s ≈ 909 GOP/s, a ridge of ≈ **19 OP/B**. Either way decode (1.2–5.3 FLOP/B)
sits far to the left of the ridge and is **memory-bound**, while prefill (589–2,707 FLOP/B) sits two to three orders
of magnitude to the right and is **compute-bound**.

#### [T7.2]

*Answer:*

| model | threads | pp512 (tok/s) | tg128 (tok/s) | bound (tok/s) | tg128 / bound |
|---|---|---|---|---|---|
| F16 | 1 | 40.48 ± 1.41 | 3.39 ± 0.06 | 7.74 | 44 % |
| F16 | 2 | 82.01 ± 4.14 | 6.79 ± 0.11 | 15.46 | 44 % |
| Q8_0 | 1 | 128.22 ± 3.88 | 8.67 ± 0.21 | 14.56 | 60 % |
| Q8_0 | 2 | 255.73 ± 11.71 | 17.54 ± 0.25 | 29.08 | 60 % |
| Q4_K_M | 1 | 125.69 ± 1.99 | 8.17 ± 0.12 | 24.35 | 34 % |
| Q4_K_M | 2 | 236.56 ± 15.76 | 15.99 ± 0.23 | 48.64 | 33 % |
| Q2_K | 1 | 76.84 ± 1.00 | 8.90 ± 0.09 | 35.57 | 25 % |
| Q2_K | 2 | 154.70 ± 3.79 | 17.77 ± 0.66 | 71.05 | 25 % |
| gpt2_F16 | 1 | 552.5 ± 16.6 | 76.7 ± 8.7 | 96.59 | 79 % |
| gpt2_F16 | 2 | 991.8 ± 55.7 | 162.0 ± 23.4 | 192.93 | 84 % |
| gpt2_Q8_0 | 1 | 1575 ± 8 | 180.3 ± 0.2 | 181.49 | 99 % |
| gpt2_Q8_0 | 2 | 2987 ± 26 | 364.3 ± 1.9 | 362.53 | **100 %** |
| gpt2_Q4_0 | 1 | 1523 ± 7 | 249.9 ± 8.8 | 299.15 | 84 % |
| gpt2_Q4_0 | 2 | 2855 ± 57 | 451.0 ± 5.3 | 597.55 | 75 % |

![Roofline: predicted vs measured decode; prefill and decode vs bits per weight](figures/T7_2_roofline_plots.png)

*Figure 4 — predicted vs measured decode speed (left) and pp512 / tg128 against bits per weight (right).*

#### [T7.3]

*Answer:*

- **Decode is memory-bound.** For Qwen, tg128 scales with the second thread exactly as the copy bandwidth does
  (F16 3.39 → 6.79 tok/s, Q8_0 8.67 → 17.54, Q4_K_M 8.17 → 15.99, Q2_K 8.90 → 17.77 — all 1.96–2.02×), and the ratio
  to the bandwidth bound is identical at 1 and 2 threads for every format (44 %, 60 %, 33–34 %, 25 %). Nothing about
  the arithmetic changed between those two runs, only the available bandwidth, which is the signature of a
  bandwidth-limited kernel. **Prefill is compute-bound:** pp512 is 12–24× faster than tg128 on the same weights,
  so the bytes cannot be what limits it, and it tracks kernel efficiency instead — Q8_0 reaches 255.7 tok/s while
  Q2_K, which moves 2.4× *fewer* bytes, manages only 154.7 tok/s.
- **Quantization helps decode more.** Decode time ≈ bytes ÷ bandwidth, so fewer bytes are directly fewer
  microseconds: F16 → Q8_0 halves the bytes and gives 2.6× the decode rate. Prefill time ≈ FLOPs ÷ compute rate and
  the FLOP count does not change with precision, so prefill only improves where the quantized kernel is a better fit
  for the ISA (Q8_0's VNNI path, 3.1× over F16) and gets *worse* where unpacking dominates (Q2_K, 1.9× over F16 but
  0.6× of Q8_0).
- **Fraction of the bound, 2 threads: F16 44 %, Q8_0 60 %, Q4_K_M 33 %, Q2_K 25 %.** The gap and especially its shape
  are informative. On only two cores the K-quants' unpacking — 4- or 2-bit codes, 6-bit sub-block scales, a second
  level of super-block scaling — costs more instructions per byte delivered than the memory system needs to deliver
  them, so low-bit decode stops being memory-bound and becomes compute-limited. The clearest evidence is that
  **Q4_K_M decodes slower in absolute terms than Q8_0** (15.99 vs 17.54 tok/s) despite moving 1.67× fewer bytes, and
  Q2_K only draws level with Q8_0 (17.77) while moving 2.4× fewer. The remaining gap for F16 and Q8_0 comes from
  effects the copy benchmark does not have: a GEMV keeps fewer loads in flight than a `memcpy` stream, F16→F32
  conversion, and per-token fixed costs (graph build, ~400 kernel launches with thread synchronisation, attention
  over the KV cache, a 151,936-wide output projection).
- **GPT-2 reaches its bound — because it fits in cache.** This machine has L2 8 MiB (4 × 2 MiB) and **L3 320 MiB**,
  against GPT-2 per-token footprints of 247.6 MB (F16), 131.7 MB (Q8_0) and 79.9 MB (Q4_0). Q8_0 and Q4_0 fit
  comfortably in the 320 MiB L3 and are therefore re-read from cache rather than DRAM: **gpt2_Q8_0 hits 99 % of the
  DRAM bound at 1 thread and 100 % at 2** (364.3 tok/s measured against a 362.5 tok/s DRAM bound), which a kernel
  actually served by DRAM cannot do, since it would have to beat a pure `memcpy`. gpt2_F16, at 247.6 MB, is close
  enough to the L3 capacity that it shares it with the KV cache and activations and only reaches 79–84 %, and
  gpt2_Q4_0 falls back to 75–84 % because at that point unpacking, not traffic, is the limit. Qwen's 0.67–3.1 GB per
  token cannot fit in any cache, which is why it never exceeds its DRAM bound.


### Task 8: Accuracy, Size, and Speed

#### [T8.1]

*Answer:*

| format | WikiText-2 PPL (c=512, 40 chunks) ± s.e. | file size (MB) | decode tg128, 2 thr (tok/s) |
|---|---|---|---|
| F16 | 9.155 ± 0.240 | 3,560 | 6.79 |
| Q8_0 | 9.158 ± 0.240 | 1,895 | 17.54 |
| Q6_K | 9.225 ± 0.241 | 1,464 | 9.49 |
| Q4_K_M | 9.557 ± 0.251 | 1,117 | 15.99 |
| Q3_K_M | 10.288 ± 0.273 | 924 | 14.46 |
| Q2_K | 15.255 ± 0.411 | 753 | 17.77 |

![Pareto: perplexity vs file size and vs decode speed](figures/T8_1_pareto.png)

*Figure 5 — WikiText-2 perplexity against file size (left) and against decode speed tg128 at 2 threads (right).*

**Pareto-optimal on size: all six**, because perplexity rises monotonically as the file shrinks — there is no format
here that is both smaller and more accurate than another. **Pareto-optimal on speed: F16, Q8_0 and Q2_K only.**
Q6_K, Q4_K_M and Q3_K_M are each dominated by Q8_0, which is simultaneously more accurate *and* faster to decode
(17.54 tok/s against 9.49 / 15.99 / 14.46), for the reason established in T7.3: on two cores the K-quants' unpacking
costs more than the bandwidth it saves. Q2_K survives on the speed frontier only by a hair (17.77 vs 17.54 tok/s) and
pays 5.7 points of perplexity for it.

The accuracy picture is the familiar one. Q8_0 is free: 9.158 against F16's 9.155 is a 0.03 % change, far inside the
±0.24 standard error, at half the size and 2.6× the decode speed — **F16 has no reason to exist on this machine**.
Q6_K costs 0.8 % and Q4_K_M 4.4 %, both arguably invisible in use. Q3_K_M costs 12 % and Q2_K **67 %**, which is the
point where the format stops being a cheaper version of the same model and becomes a worse model.

#### [T8.2]

*Answer:*

Importance matrix: `llama-imatrix -m qwen2.5-1.5b-instruct-fp16.gguf -f calib.train.txt -c 512 --chunks 40`, where
`calib.train.txt` is taken from the WikiText-2 **train** split, so it does not overlap the test split used for the
perplexity numbers.

| format | PPL without imatrix | PPL with imatrix | PPL reduction | gap to F16 without | gap to F16 with |
|---|---|---|---|---|---|
| Q3_K_M | 10.288 ± 0.273 | 10.116 ± 0.268 | **1.7 %** | +12.4 % | +10.5 % |
| Q2_K | 15.255 ± 0.411 | 12.913 ± 0.344 | **15.4 %** | +66.6 % | +41.1 % |

The effect is an order of magnitude larger at 2 bits than at 3: the matrix recovers 1.7 % of Q3_K_M's perplexity but
15.4 % of Q2_K's, closing more than a third of Q2_K's gap to F16 (66.6 % → 41.1 %). Q2_K with calibration
(12.913) is still clearly worse than Q3_K_M without it (10.288), so calibration narrows the gap but does not buy a
whole bit.

The importance matrix stores E[x_j²] of every input column (from WikiText-2 *train* text — no test leakage); with it the
quantizer minimises Σ_j E[x_j²](w_j − ŵ_j)², which is the expected output error of the layer, instead of the plain weight
error. Calibration matters more at fewer bits because the step size grows as 2^−b: at 6–8 bits the error is far below the
weights' natural noise (little to gain), at 2–3 bits it is comparable to the weights, so deciding which weights (columns
with large/outlier activations) keep their precision removes a large share of the output error.


### Task 9: Deploying Under a Budget

#### [T9]

*Answer:*

Memory = weights (tensor bytes) + KV cache (2·n_layer·n_ctx·n_kv·d_head·bytes: 58.7 MB F16, 31.2 MB q8_0 for 1.5B at 2,048)
+ overhead (compute buffer for one micro-batch: logits 151,936 × n_ubatch × 4 B ≈ 311 MB at 512, 78 MB at 128; + activations,
binary, vocabulary).

Calculated budget (weights from the GGUF tensor bytes, KV from 2·n_layer·n_ctx·n_kv_head·d_head·bytes, overhead =
logits buffer 151,936 × n_ubatch × 4 B plus activations and loader):

| candidate | weights (MB) | KV @ 2048 (MB) | overhead (MB) | calculated total (MB) | vs 1 GB |
|---|---|---|---|---|---|
| Q4_K_M, f16 KV, ub512, repack | 1,111 | 58.7 | 445.1 | 1,615 | over |
| Q4_K_M, q8_0 KV, ub128, no repack | 1,111 | 31.2 | 156.3 | 1,299 | over |
| Q3_K_M+imat, q8_0 KV, ub128, repack | 918.5 | 31.2 | 156.3 | 1,106 | over |
| Q3_K_M+imat, q8_0 KV, ub128, no repack | 918.5 | 31.2 | 156.3 | 1,106 | over |
| Q2_K+imat, q8_0 KV, ub128, no repack | 746.9 | 31.2 | 156.3 | 934.4 | fits |
| 0.5B Q8_0, q8_0 KV, ub128, no repack | 669.8 | 13.4 | 148.0 | 831.1 | fits |

Measured:

| candidate | calculated (MB) | measured peak RSS (MB) | calc. error | decode tg64 @ d2048, 2 thr (tok/s) | PPL | meets all 3 constraints |
|---|---|---|---|---|---|---|
| Q4_K_M, f16 KV, ub512, repack | 1,615 | 2,179 | −25.9 % | 14.10 | 9.557 | no (memory) |
| Q4_K_M, q8_0 KV, ub128, no repack | 1,299 | 1,265 | +2.7 % | 10.50 | 9.571 | no (memory) |
| Q3_K_M+imat, q8_0 KV, ub128, repack | 1,106 | 1,452 | −23.8 % | 12.12 | 10.161 | no (memory) |
| Q3_K_M+imat, q8_0 KV, ub128, no repack | 1,106 | 1,072 | +3.2 % | 11.07 | 10.146 | no (memory, by 4.7 %) |
| **Q2_K+imat, q8_0 KV, ub128, no repack** | 934.4 | **900.4** | +3.8 % | **13.11** | **12.972** | **yes** |
| 0.5B Q8_0, q8_0 KV, ub128, no repack | 831.1 | 775.3 | +7.2 % | 22.91 | 14.368 | yes |

Commands: `llama-bench -m <file> -p 0 -n 64 -d 2048 -r 3 -t 2 -ctk <k> -ctv <v> -fa on -ub <ub> --repack <0|1>` under
`peak_rss`; perplexity as in T8.1, re-run with `-ctk q8_0 -ctv q8_0 -fa on` for the KV-quantized candidates (which is
why Q4_K_M reads 9.571 here against 9.557 in T8.1 — quantizing the KV cache costs 0.15 % of perplexity, essentially
nothing).

**Choice: Qwen2.5-1.5B-Instruct Q2_K + imatrix, q8_0 K and V cache with flash attention, `-ub 128`, `--repack 0`,
`-c 2048`, `-t 2`.** It is the lowest-perplexity configuration that satisfies all three constraints: 900 MB peak RSS
(≤ 1 GB), 13.1 tok/s at depth 2,048 (≥ 8 tok/s), full 2,048-token context. Its perplexity of 12.97 beats the only
other feasible candidate, Qwen2.5-**0.5B** at Q8_0, which is 1.7× faster but 10.8 % worse (14.37) — **parameters beat
bits**: a 2-bit 1.5B model is still a better language model than an 8-bit 0.5B one. The importance matrix is what
makes this choice possible at all; without it Q2_K would score 15.26 and lose to the 0.5B model.

**Binding constraint: memory.** Every candidate clears the speed constraint with room to spare (10.5–22.9 tok/s
against a floor of 8), and all of them support 2,048 tokens of context, so the 1 GB limit is the only thing that
rejects anything. It is a near miss for the better model: Q3_K_M+imatrix without repacking needs 1,072 MB, only
4.7 % over the limit, and would have given 10.15 perplexity — 22 % better than the chosen configuration. Dropping
`-ub` from 128 to 32 would release about 59 MB of logits buffer and bring it to ≈ 1,013 MB, which is within 1 % of
the limit; with a seventh candidate allowed, that is the first thing I would measure.

**Calculation accuracy.** Weights and KV cache are exact — they are read straight from the tensor bytes and the
cache formula. For the four candidates loaded normally the prediction is good to **2.7–7.2 % and always on the high
side**, because the 151,936-wide logits buffer is reserved but only partly touched, so the overhead term is slightly
over-estimated. The calculation fails badly in exactly one situation: **weight repacking**. With `--repack 1` the
loader builds a repacked (`CPU_REPACK` / AMX-tiled) copy of the quantized weights that lives alongside the resident
mmap'd file pages, roughly doubling the weight footprint — Q3_K_M measures 1,452 MB with repacking against 1,072 MB
without, and Q4_K_M with an f16 KV cache and `-ub 512` reaches 2,179 MB against a calculated 1,615 MB, a 24–26 %
under-estimate. Smaller things the calculation also misses: flash-attention and mask temporaries, KV padding up to a
256-cell boundary, the tokenizer's vocabulary tables, thread stacks and the shared libraries themselves.
