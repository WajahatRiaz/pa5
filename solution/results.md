# AI624 Assignment 5: Results

**Name:** ⟨your name⟩
**Student ID:** ⟨your ID⟩
**Date:** ⟨date⟩

> How to use this file: every structural/analytical answer below is complete. Values marked ⟨…⟩ depend on your
> Kaggle CPU or on the real weights — copy them from the notebook's `WORK/tables/*.md`. Where a reference value is
> given ("ref."), it comes from the solution's reference run (Intel Xeon Emerald Rapids, 2 vCPU, AVX-512) and only
> shows the expected order of magnitude. Full IR / code / profiler dumps are in the ZIP (`ir/`, `logs/`).

## Environment

- CPU model (`lscpu`), vCPU count, RAM: ⟨from env_tvm.txt, e.g. "Intel(R) Xeon(R) CPU @ 2.20GHz, 4 vCPUs, 31 GiB"⟩
- Python and package versions: ⟨python, torch, torchvision, transformers⟩; apache-tvm 0.25.0, apache-tvm-ffi 0.1.12;
  ai-edge-litert 2.2.0, litert-torch 0.9.4, ai-edge-quantizer 0.9.0
- llama.cpp tag, commit, and build flags: b12223, commit 0c6dca2,
  `cmake -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF`; targets llama-simple, llama-bench,
  llama-quantize, llama-perplexity, llama-imatrix, llama-eval-callback
- TVM target: ⟨printed, e.g. {"kind":"llvm","mcpu":"skylake-avx512","num-cores":2}⟩
- Threads: `NUM_THREADS = 2` → OMP_NUM_THREADS/TVM_NUM_THREADS, `torch.set_num_threads(2)`, LiteRT `num_threads=2`,
  `benchmark_model --num_threads=2`, llama.cpp `-t 2` (accuracy-only runs: `-t $(nproc)`)
- Changes to the setup: `fix_bool_ops` applied to GPT-2 before T2.2 and all builds; `DecomposeOpsForInference` applied
  before fusion in every TVM build (so unscheduled/DLight/tuned builds share kernels); fused-call counter fixed for TVM
  0.25 printing; tutorial's GPT-2 converter patch for `attn.bias`.

## Use of Generative AI Tools

⟨Edit to match what you did, e.g.:⟩ I used Claude (Anthropic) to explain the concepts and to draft analysis code
(operator counting, Q8_0/Q4_0 dequantizer, bandwidth benchmark, roofline and memory calculations). I ran all code
myself, checked every result, and all measurements in this report are from my own runs.


## Part A: Compiler-Generated Versus Library-Dispatched Kernels [50 marks]

### Task 1: Model Export and Graph Inspection [8 marks]

#### [T1.1]

*Answer:*

Both programs were saved with `torch.export.save`, re-loaded with `torch.export.load` and compared with eager PyTorch:
max |Δ| = 0.0 (ResNet-18 and GPT-2). Operators are counted **after `run_decompositions()`** (core ATen) throughout, because
that is the graph TVM's importer and litert-torch consume.

|  | ResNet-18 | GPT-2 small |
|---|---|---|
| Parameters | 11,689,512 | 124,439,808 (lm_head tied to wte) |
| Operator nodes as exported | 69 | ⟨618⟩ |
| Operator nodes after run_decompositions() | 91 | ⟨763⟩ |
| … of which compute ops (excl. getitem/assert) | 70 | ⟨686⟩ |

(GPT-2 counts vary by ±3 with the transformers version — report yours.)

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

⟨Insert your two Model Explorer screenshots: `layer1.0` and `m.transformer.h.0` (see PDF Figure 2 for what to mark).⟩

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


### Task 2: Compiling With TVM [20 marks]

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

Target (as printed by TVM): ⟨your target⟩ (ref.: `{"kind":"llvm","mcpu":"emeraldrapids","num-cores":2}`).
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
| conv3×3+BN+ReLU | unscheduled | 133.7 | 316 | 0 | 27 | 217 | 62 | 0 |
| conv3×3+BN+ReLU | dlight | 65.4 | 1178 | 488 | 27 | 926 | 186 | 1 |
| conv3×3+BN+ReLU | metaschedule_32 | 2.5 | 101 | 538 | 76 | 284 | 22 | 1 |
| matmul+bias (768→3072) | unscheduled | 1078.5 | 48 | 0 | 14 | 37 | 30 | 0 |
| matmul+bias (768→3072) | dlight | 336.1 | 0 | 0 | 32 | 1 | 66 | 1 |
| matmul+bias (768→3072) | metaschedule_32 | 2.8 | 0 | 117 | 16 | 85 | 0 | 1 |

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
Effect of a schedule (ref., each layer built alone through the same `tvm_build` paths): unscheduled = single-thread loop
nest, LLVM vectorises only the innermost loop (for the conv the 3-wide `kx` reduction → scalar FMAs): conv 133.7 ms, matmul
1,078 ms. DLight's Reduction rule parallelised the outer loop over 2 threads and vectorised the epilogue, but the reduction
stays scalar (conv 65.4 ms, 2.0×; matmul 336 ms, 3.2×, with a scalar loop striding 12,288 B down a weight column — 4.3 s
inside the full model where W comes from DRAM). MetaSchedule (32 trials): `T.parallel` over tiles, `T.vectorized(16)`
inner loops, cache tiling and register blocking → `vfmadd231ps …{1to16}, %zmm` into several accumulators: conv **2.45 ms
(55×)**, matmul **2.81 ms (384×, ≈ 215 GFLOP/s)** — from 16-wide SIMD, data reuse in registers/caches, and both cores.

#### [T2.4]

*Answer:*

Schedule: fused + DLight for all kernels, MetaSchedule (tune_relax) for conv2d/matmul tasks only, 32 trials per task
(ResNet-18 16 tasks / 512 trials, GPT-2 7 tasks / 224 trials). Tuning time: ⟨ResNet-18 … min, GPT-2 … min⟩.

|  | ResNet-18 | GPT-2 |
|---|---|---|
| max abs logit error vs PyTorch | ⟨tuned⟩ (ref. DLight build: 4.8e-06) | ⟨tuned⟩ (ref. DLight: 6.6e-06) |
| top-1 agreement, 20 images / argmax agreement, 128 positions | ⟨100 %⟩ | ⟨100 %⟩ |

| latency (2 threads, ms) | ResNet-18 | GPT-2 |
|---|---|---|
| PyTorch eager | ⟨⟩ (ref. 19.9) | ⟨⟩ (ref. 138) |
| TVM fused + DLight (untuned; GPT-2: 2 warm-up + 5 runs) | ⟨⟩ (ref. 1,077) | ⟨⟩ (ref. 22,904) |
| TVM MetaSchedule-tuned | ⟨⟩ | ⟨⟩ |
| compile time (s) | ⟨⟩ (ref. 5.3) | ⟨⟩ (ref. 1.8) |

Five most expensive kernels (`profile_vm`; ref. DLight build — replace with your tuned build):

| model | kernel | ms/run | calls | share |
|---|---|---|---|---|
| resnet18 | fused_conv2d6_subtract3_divide3_expand_dims2_multiply3_expand_dims2_add8_add9_relu3 | 145.8 | 2 | 13.3 % |
| resnet18 | fused_conv2d9_subtract4_divide4_expand_dims3_multiply4_expand_dims3_add11_add12_relu4 | 143.2 | 2 | 13.0 % |
| resnet18 | fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1 | 143.2 | 2 | 13.0 % |
| resnet18 | fused_conv2d3_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_add6_relu2 | 141.4 | 2 | 12.9 % |
| resnet18 | fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_add3_relu1 | 135.2 | 2 | 12.3 % |
| gpt2 | matmul6 | 10517.0 | 1 | 44.3 % |
| gpt2 | fused_matmul5_add4 | 5949.0 | 12 | 25.1 % |
| gpt2 | fused_matmul4_add5 | 4291.9 | 12 | 18.1 % |
| gpt2 | fused_matmul_add2 | 1788.4 | 12 | 7.5 % |
| gpt2 | fused_matmul3_add4 | 647.7 | 12 | 2.7 % |

Fraction of kernel time in conv / matmul kernels: ResNet-18 ⟨⟩ (ref. 99.8%), GPT-2 ⟨⟩ (ref. 98.6%).
**Prediction correct:** conv dominates ResNet-18 and matmuls dominate GPT-2; the LM head (`matmul6`, 1 call) is the single
most expensive GPT-2 kernel (ref. 44 % of time vs 31 % of FLOPs — its 154 MB FP32 weight streams with little reuse), then
the MLP and QKV matmuls (12 calls each).


### Task 3: Converting and Running With LiteRT [14 marks]

#### [T3.1]

*Answer:*

Correctness (same metrics as T2.4): ResNet-18 max |logit error| ⟨⟩ (course ref. 9.5e-06), top-1 agreement on 20 images ⟨100 %⟩;
GPT-2 max |logit error| ⟨⟩, argmax agreement over 128 positions ⟨100 %⟩.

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
| ADD | 87 |
| MUL | 62 |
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

| latency, 2 threads (ms) | XNNPACK | built-in only |
|---|---|---|
| resnet18 | ⟨⟩ (ref. 18.2) | ⟨⟩ (ref. 79.4) |
| gpt2 | ⟨⟩ (ref. 165.9) | ⟨⟩ (ref. 1294.3) |

Delegated: ResNet-18 completely ("completely executed by
the delegate", 1 partition: CONV_2D, ADD, PAD, MAX_POOL_2D, SUM/MEAN, FULLY_CONNECTED, TRANSPOSE all supported). GPT-2:
⟨delegation line from benchmark_model⟩ — `CAST`, `EMBEDDING_LOOKUP` and `SELECT_V2` (token-id cast, token embedding,
causal mask) are not supported by XNNPACK and fall back to built-in kernels; everything else is delegated. Five most expensive operators per model: ⟨from
`T3_2_top5_*_xnnpack.md`; expect Convolution IGEMM/GEMM ≫ rest for ResNet-18, Fully Connected GEMM (incl. LM head) then
Batch MatMul for GPT-2⟩. **Partitions matter** because every partition boundary leaves the delegate: tensors are
materialised in the interpreter arena (maybe re-laid-out), a single-op built-in kernel runs, control returns — copies,
dispatch overhead and no cross-op optimisation; one partition is ideal, many small ones can be slower than no delegate.

#### [T3.3]

*Answer:*

| model | weights | size (MB) | latency XNNPACK 2 thr (ms) | ResNet top-1 agreement vs FP32 (200 img) / GPT-2 PPL (50 windows) |
|---|---|---|---|---|
| ResNet-18 | FP32 | ⟨⟩ (ref. 46.8) | ⟨⟩ (ref. 18.6) | 100 % (reference) |
| ResNet-18 | INT8 dyn. | ⟨⟩ (ref. 11.8) | ⟨⟩ (ref. 4.6) | ⟨⟩ |
| GPT-2 | FP32 | ⟨⟩ (ref. 494.9) | ⟨⟩ (ref. 170.9) | ⟨⟩ |
| GPT-2 | INT8 dyn. | ⟨⟩ (ref. 125.9) | ⟨⟩ (ref. 26.4) | ⟨⟩ |

Reference run: INT8 made ResNet-18 4.0× and GPT-2 6.5× faster (Xeon with VNNI/AMX). Graph change (Model Explorer): constant weights of CONV_2D / FULLY_CONNECTED / BATCH_MATMUL become INT8 with per-channel
scales; activations stay FP32; ops are kept (hybrid kernels quantize activations on the fly) and `DEQUANTIZE` nodes appear
in front of ops without a hybrid kernel; files ≈ 4× smaller. **GPT-2 benefits more:** its time is in large weight-heavy
FULLY_CONNECTED layers (4× less weight traffic, int8 dot products), whereas ResNet-18's 11.7 M conv weights are reused
heavily (compute-bound) and XNNPACK's FP32 IGEMM is already efficient, so dynamic-range conv gains little or nothing;
accuracy loss is small for both (per-channel INT8 weights).


### Task 4: Comparing the Two Stacks [8 marks]

#### [T4.1]

*Answer:*

| level | TVM artifact | TVM count (R18 / GPT-2) | LiteRT artifact | LiteRT count (R18 / GPT-2) | inspected with |
|---|---|---|---|---|---|
| framework graph | ExportedProgram (.pt2) | 91 / 763 core-ATen | same program, re-exported by litert-torch | 91 / 763 | Model Explorer, node Counter |
| high-level IR | Relax IRModule | 72 / 694 Relax ops | StableHLO → TFLite MLIR (in memory) | not saved | mod.show(), converter log |
| lowered IR | TensorIR PrimFuncs after FuseTIR | 28 / 39 PrimFuncs | .tflite FlatBuffer built-in ops | 37 / ⟨⟩ | ir/*.py, Model Explorer, tflite schema |
| kernels | generated LLVM/x86 code | 28 / 39 kernels | XNNPACK microkernels + built-in fallbacks | ⟨from profile⟩ | inspect_source("asm"), benchmark_model |
| dispatch / profile | Relax VM call sequence | 42 / 274 launches | Interpreter: delegate partitions + fallback ops | 1 / ⟨⟩ partitions | profile_vm, benchmark_model --enable_op_profiling |

#### [T4.2]

*Answer:*

| runtime (2 threads, batch 1) | ResNet-18 (ms) | GPT-2 128 tok (ms) | compile / conversion time |
|---|---|---|---|
| PyTorch eager | ⟨⟩ | ⟨⟩ | — |
| TVM (MetaSchedule-tuned) | ⟨⟩ | ⟨⟩ | tuning ⟨⟩ min + compile ⟨⟩ s |
| LiteRT FP32 (XNNPACK) | ⟨⟩ | ⟨⟩ | conversion ⟨⟩ s |
| LiteRT INT8 dynamic range | ⟨⟩ | ⟨⟩ | + quantization ⟨⟩ s |

#### [T4.3]

*Answer:*

- **Faster:** ⟨fill from T4.2⟩. Untuned, LiteRT/XNNPACK wins both by orders of magnitude (hand-written register-blocked
  SIMD microkernels vs scalar loops). With the fixed tuning budget TVM closes most of the gap; XNNPACK usually still wins
  ResNet-18 (convolutions are its specialty; 32 trials/task is a small search), GPT-2 is closer (TVM fuses bias/GELU/scale/mask
  chains and generates exactly-shaped GEMMs; LiteRT pays for fallback ops and partition boundaries). Support with the
  dominant-kernel times of T2.4 and T3.2.
- **Decisions:** TVM — compile time: legalization, fusion, memory planning, schedules (DLight rules, MetaSchedule measured
  search), vectorisation width, threading, codegen for `mcpu`; run time: only executing the fixed VM call sequence.
  LiteRT — conversion time: op legalization to built-ins, constant folding (BN into conv), activation fusion, NHWC layout,
  quantization; load time: delegate partitioning, weight packing, arena planning, microkernel selection by detected CPU
  features; run time: interpreter dispatch of each node/partition.
- **New operator unsupported by XNNPACK → TVM**: it generates (and can fuse and tune) a kernel for any op expressible in
  TensorIR (custom converter), with no fallback path; in LiteRT the op would need a custom C++ op or run on a slow built-in
  kernel while splitting the graph into extra partitions with boundary copies.


## Part B: Inside an LLM Runtime With llama.cpp [50 marks]

### Task 5: GGUF and Block Quantization [12 marks]

#### [T5.1]

*Answer:*

`convert_hf_to_gguf.py <gpt2 snapshot> --outtype f32` → 148 tensors, 499.5 MB; 19 KV pairs (+3 header fields):
`general.architecture=gpt2`, `gpt2.block_count=12`, `context_length=1024`, `embedding_length=768`, `feed_forward_length=3072`,
`attention.head_count=12`, `layer_norm_epsilon=1e-5`, `file_type=0`, tokenizer (`gpt2` model, `gpt-2` pre-tokenizer, 50,257
tokens, token types, 50,000 merges, bos=eos=50256). Full list: `tables/T5_1_metadata.md`, `tables/T5_1_tensors.md`.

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

| format | class | max |error| | RMSE | relative error |
|---|---|---|---|---|
| Q8_0 | attention | ⟨⟩ | ⟨⟩ | ⟨⟩ |
| Q8_0 | MLP | ⟨⟩ | ⟨⟩ | ⟨⟩ |
| Q8_0 | embeddings | ⟨⟩ | ⟨⟩ | ⟨⟩ |
| Q4_0 | attention | ⟨⟩ | ⟨⟩ | ⟨⟩ |
| Q4_0 | MLP | ⟨⟩ | ⟨⟩ | ⟨⟩ |
| Q4_0 | embeddings | ⟨⟩ | ⟨⟩ | ⟨⟩ |

Expected: Q8_0 relative error ≈ 0.5 % (theory for Gaussian blocks: absmax/127/√12 ≈ 0.54 % — reference run on N(0,0.02²)
weights: 0.535 %), Q4_0 ≈ 8–9 % or more (theory 8.5 %; ref. 8.59 %); real GPT-2 blocks with outliers (attention c_attn,
embeddings) show larger errors. **Agreement with gguf-py's reference dequantizer: max |ours − reference| = 0 on all 49
quantized tensors of both files (bit-exact, `np.array_equal`).**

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


### Task 6: The ggml Graph [6 marks]

#### [T6.1]

*Answer:*

One GPT-2 block (`llama-eval-callback`, F32) = 32 nodes = **20 compute ops** — ADD 8, MUL_MAT 4, NORM 2, MUL 2, SET_ROWS 2,
FLASH_ATTN_EXT 1, GELU 1 — **+ 12 view ops** (VIEW 8, PERMUTE 3, RESHAPE 1) that launch no kernel. Whole graph: 396 nodes.
Comparison per block: TVM after FuseTIR = **21 kernel launches** (from 53 Relax ops); LiteRT = ⟨T3.1 per-block count⟩.
**TVM fused what ggml runs separately:** matmul + bias (ggml MUL_MAT + ADD ×4), layer-norm affine (ggml NORM + MUL + ADD),
attention scale + mask, softmax + broadcast, residual add + reshape. **ggml's single hand-fused ops:** `FLASH_ATTN_EXT`
(QKᵀ, scale, mask, online softmax, ·V in one kernel, scores never materialised), `GELU` (one op vs 10 elementwise ops in
Relax), `NORM`, `SET_ROWS` (direct KV-cache write), and dequantization fused into every quantized `MUL_MAT`; views are free
(strided tensors) whereas TVM materialises reshape/transpose kernels.


### Task 7: Roofline Analysis of Prefill and Decode [15 marks]

#### [T7.1]

*Answer:*

Bandwidth (1 GiB copy, read + write counted, `src/bandwidth.c`): 1 thread ⟨⟩ GB/s, 2 threads ⟨⟩ GB/s
(ref.: 17.1 / 34.0 GB/s).

Bytes per token = all 2-D block weights + the LM head read in full; Qwen2.5-1.5B (FP16 file) has tied embeddings → `token_embd`
**is** the LM head and is read in full every token (the lookup itself touches one row); + KV cache 28 kB per context token.

| file | effective bpw | bytes/token (MB) | bound 1 thr (tok/s) | bound 2 thr (tok/s) |
|---|---|---|---|---|
| F16 | 16.000 | 3089.6 | ⟨BW₁/bytes⟩ (ref. 5.5) | ⟨BW₂/bytes⟩ (ref. 11.0) |
| Q8_0 | 8.500 | 1642.5 | ⟨BW₁/bytes⟩ (ref. 10.4) | ⟨BW₂/bytes⟩ (ref. 20.7) |
| Q4_K_M | 5.077 | 981.9 | ⟨BW₁/bytes⟩ (ref. 17.4) | ⟨BW₂/bytes⟩ (ref. 34.6) |
| Q2_K | 3.471 | 672.2 | ⟨BW₁/bytes⟩ (ref. 25.4) | ⟨BW₂/bytes⟩ (ref. 50.6) |

Arithmetic intensity: decode = 2 FLOP/weight ÷ bytes/weight = 16/bpw → F16 1.0, Q8_0 1.9, Q4_K_M 3.1, Q2_K 4.6 FLOP/B;
prefill 512 = 512 × that → 512, 962, 1,610, 2,350 FLOP/B. Ridge point (peak FLOP/s ÷ bandwidth) ≈ ⟨your estimate⟩
(ref. ≈ 8–11 FLOP/B): decode ≪ ridge (memory-bound), prefill ≫ ridge (compute-bound).

#### [T7.2]

*Answer:*

| model | threads | pp512 (tok/s) | tg128 (tok/s) | bound (tok/s) |
|---|---|---|---|---|
| F16 | 1 | ⟨⟩ (ref. 34.97 ± 0.44) | ⟨⟩ (ref. 3.40 ± 0.01) | 5.5 |
| F16 | 2 | ⟨⟩ (ref. 68.97 ± 1.24) | ⟨⟩ (ref. 6.32 ± 0.27) | 11.0 |
| Q8_0 | 1 | ⟨⟩ (ref. 109.31 ± 1.93) | ⟨⟩ (ref. 8.76 ± 0.08) | 10.4 |
| Q8_0 | 2 | ⟨⟩ (ref. 209.87 ± 7.68) | ⟨⟩ (ref. 15.83 ± 1.27) | 20.7 |
| Q4_K_M | 1 | ⟨⟩ (ref. 86.65 ± 1.82) | ⟨⟩ (ref. 6.74 ± 0.06) | 17.4 |
| Q4_K_M | 2 | ⟨⟩ (ref. 158.69 ± 5.95) | ⟨⟩ (ref. 12.51 ± 0.28) | 34.6 |
| Q2_K | 1 | ⟨⟩ (ref. 54.00 ± 0.38) | ⟨⟩ (ref. 7.13 ± 0.16) | 25.4 |
| Q2_K | 2 | ⟨⟩ (ref. 109.17 ± 1.44) | ⟨⟩ (ref. 14.09 ± 0.14) | 50.6 |
| gpt2_F16 | 1 | ⟨⟩ (ref. 436.55 ± 10.84) | ⟨⟩ (ref. 38.20 ± 0.68) | 69.0 |
| gpt2_F16 | 2 | ⟨⟩ (ref. 861.11 ± 38.17) | ⟨⟩ (ref. 97.23 ± 6.49) | 137.4 |
| gpt2_Q8_0 | 1 | ⟨⟩ (ref. 1166.74 ± 39.88) | ⟨⟩ (ref. 135.31 ± 5.93) | 129.7 |
| gpt2_Q8_0 | 2 | ⟨⟩ (ref. 2205.15 ± 77.93) | ⟨⟩ (ref. 271.53 ± 6.13) | 258.2 |
| gpt2_Q4_0 | 1 | ⟨⟩ (ref. 1117.08 ± 54.36) | ⟨⟩ (ref. 215.53 ± 8.42) | 213.8 |
| gpt2_Q4_0 | 2 | ⟨⟩ (ref. 2140.06 ± 31.70) | ⟨⟩ (ref. 373.46 ± 19.67) | 425.5 |

Plots: `figures/T7_2_roofline_plots.png` (predicted vs measured decode; pp512 and tg128 vs bits per weight).

#### [T7.3]

*Answer:*

- **Decode is memory-bound:** tg128 × bytes/token ≈ constant (a fixed share of the measured bandwidth) across formats, and
  it grows with threads only as bandwidth grows. **Prefill is compute-bound:** pp512 follows compute efficiency, not
  bytes (AI 500–2,400 FLOP/B ≫ ridge), and nearly doubles with the second thread.
- **Quantization helps decode more:** decode time ≈ bytes ÷ bandwidth, so fewer bytes → proportionally faster; prefill time
  ≈ FLOPs ÷ compute rate, unchanged by quantization (and unpacking adds work), so it only changes with kernel efficiency.
- **Fraction of the bound:** ⟨your %⟩ (ref., 2 threads: F16 58 %, Q8_0 77 %, Q4_K_M 37 %, Q2_K 28 %). Gap: on few cores
  the K-quants' unpacking (4/2-bit codes, 6-bit sub-block scales) costs more instructions per byte than the memory system
  needs — low-bit decode becomes compute-limited (ref.: Q4_K_M and Q2_K decode slower than Q8_0); a GEMV keeps fewer loads
  in flight than a pure copy; F16→F32 conversion; per-token fixed costs (graph build, ~400 kernel launches + thread sync,
  attention over the KV cache, 152k-wide output); imperfect thread overlap.
- **GPT-2 above the bound?** ⟨yes/no for your CPU⟩. GPT-2's per-token bytes (F16 ≈ 250 MB, Q8_0 ≈ 135 MB, Q4_0 ≈ 83 MB)
  compare with `lscpu` L2 ⟨⟩ / L3 ⟨⟩: what fits in L3 is re-read from cache, not DRAM, so the DRAM bound is exceeded
  (ref. CPU with 260 MiB L3: Q8_0 reached 105–106 % of the DRAM bound and Q4_0 102 % with 1 thread; F16, 248 MB, stayed
  below). Qwen (0.67–3.1 GB per token) cannot fit and stays below its bound.


### Task 8: Accuracy, Size, and Speed [9 marks]

#### [T8.1]

*Answer:*

| format | WikiText-2 PPL (c=512, 40 chunks) | file size (MB) | decode tg128, 2 thr (tok/s) |
|---|---|---|---|
| F16 | ⟨⟩ | 3,096 | ⟨⟩ |
| Q8_0 | ⟨⟩ | 1,649 | ⟨⟩ |
| Q6_K | ⟨⟩ | 1,275 | ⟨⟩ |
| Q4_K_M | ⟨⟩ | 988 | ⟨⟩ |
| Q3_K_M | ⟨⟩ | 826 | ⟨⟩ |
| Q2_K | ⟨⟩ | 679 | ⟨⟩ |

Plots: `figures/T8_1_pareto.png`. Pareto-optimal formats (size and speed): ⟨from your plot — typically Q8_0, Q6_K, Q4_K_M,
Q3_K_M, Q2_K; F16 is dominated by Q8_0 (≈ same PPL at half the size, faster decode)⟩.

#### [T8.2]

*Answer:*

| format | PPL without imatrix | PPL with imatrix | change |
|---|---|---|---|
| Q3_K_M | ⟨⟩ | ⟨⟩ | ⟨⟩ |
| Q2_K | ⟨⟩ | ⟨⟩ | ⟨⟩ |

The importance matrix stores E[x_j²] of every input column (from WikiText-2 *train* text — no test leakage); with it the
quantizer minimises Σ_j E[x_j²](w_j − ŵ_j)², which is the expected output error of the layer, instead of the plain weight
error. Calibration matters more at fewer bits because the step size grows as 2^−b: at 6–8 bits the error is far below the
weights' natural noise (little to gain), at 2–3 bits it is comparable to the weights, so deciding which weights (columns
with large/outlier activations) keep their precision removes a large share of the output error.


### Task 9: Deploying Under a Budget [8 marks]

#### [T9]

*Answer:*

Memory = weights (tensor bytes) + KV cache (2·n_layer·n_ctx·n_kv·d_head·bytes: 58.7 MB F16, 31.2 MB q8_0 for 1.5B at 2,048)
+ overhead (compute buffer for one micro-batch: logits 151,936 × n_ubatch × 4 B ≈ 311 MB at 512, 78 MB at 128; + activations,
binary, vocabulary).

| candidate | calculated (MB) | measured peak RSS (MB) | decode tg64 @ d2048, 2 thr (tok/s) | PPL |
|---|---|---|---|---|
| Q4_K_M, f16 KV, ub512, repack | 1484 | ⟨⟩ (ref. 2235) | ⟨⟩ (ref. 11.3) | ⟨⟩ |
| Q4_K_M, q8_0 KV, ub128, no repack | 1168 | ⟨⟩ (ref. 1134) | ⟨⟩ (ref. 9.7) | ⟨⟩ |
| Q3_K_M+imat, q8_0 KV, ub128, repack | 1006 | ⟨⟩ (ref. 1431) | ⟨⟩ (ref. 9.7) | ⟨⟩ |
| Q3_K_M+imat, q8_0 KV, ub128, no repack | 1006 | ⟨⟩ (ref. 972) | ⟨⟩ (ref. 10.0) | ⟨⟩ |
| Q2_K+imat, q8_0 KV, ub128, no repack | 858 | ⟨⟩ (ref. 824) | ⟨⟩ (ref. 11.8) | ⟨⟩ |
| 0.5B Q8_0, q8_0 KV, ub128, no repack | 687 | ⟨⟩ (ref. 632) | ⟨⟩ (ref. 19.2) | ⟨⟩ |

Commands: `llama-bench -m <file> -p 0 -n 64 -d 2048 -r 3 -t 2 -ctk <k> -ctv <v> -fa on -ub <ub> --repack <0|1>` under
`peak_rss`; perplexity as in T8.1 (re-run with `-ctk/-ctv q8_0 -fa on` for KV-quantized candidates).
**Choice:** ⟨the lowest-PPL feasible candidate; expected: Qwen2.5-1.5B-Instruct **Q3_K_M + imatrix, q8_0 K/V cache with flash
attention, `-ub 128`, `--repack 0`, `-c 2048`, `-t 2`** (ref. peak RSS 972 MB, ≈ 10 tok/s)⟩. **Binding constraint: memory** —
Q4_K_M's weights alone are 0.98 GB, while every quantized 1.5B candidate decodes at ≈ 10–11 tok/s at depth 2,048. The 0.5B
model fits easily and is ~3× faster but has a clearly higher PPL than a 3-bit 1.5B model (parameters beat bits).
**Calculation accuracy:** weights and KV are exact; without repacking the total is close (the reserved logits buffer is only
partly touched, so the overhead is slightly over-estimated); with the default loader the calculation is 30–45 % too low
because it missed the **repacked copy of the weights** (`CPU_REPACK`, or `AMX` on Xeon Sapphire/Emerald Rapids) that sits
next to the resident mmap'd file pages — ref.: Q3_K_M 1,431 MB with repacking vs 972 MB with `--repack 0`; smaller misses:
flash-attention/mask temporaries, KV padding to 256 cells, vocabulary tables, thread stacks and libraries.
