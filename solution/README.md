# AI624 Assignment 5 — Solution code

ML compilation and edge runtimes: **TVM** (compiler-generated kernels), **LiteRT** (library-dispatched kernels) and
**llama.cpp** (hand-written LLM runtime). Everything runs on a CPU (Kaggle "Accelerator: None", or Linux/WSL2).

## Contents

| Path | What it is |
|---|---|
| `PA5_Solution.ipynb` | The solution notebook — one notebook for all three sessions (`SESSION = 'tvm' / 'litert' / 'llamacpp'`). |
| `src/00_setup.py` … `src/99_summary.py` | The same code, one file per task, in Jupytext "percent" format (`# %%` = cell). |
| `src/pa5_dequant.py` | Q8_0 / Q4_0 dequantizers (vectorised NumPy). `python src/pa5_dequant.py file.gguf` verifies a file against gguf-py. |
| `src/pa5_llm_analysis.py` | Bits/weight, file-size prediction (re-implements llama-quantize's mix rules), bytes per token, KV cache, roofline. `python src/pa5_llm_analysis.py` prints the predictions. |
| `src/bandwidth.c` | 1 GiB copy-bandwidth benchmark (T7.1), 1 and 2 OpenMP threads. |
| `scripts/build_llamacpp.sh` | Exact llama.cpp build (tag b12223, commit 0c6dca2) incl. the GPT-2 converter fix. |
| `scripts/partB_commands.sh` | Every llama.cpp command of Tasks 5–9 (conversion, quantization, bench, perplexity, imatrix, eval-callback). |
| `scripts/setup_local.sh` | Course script: one virtual environment + Jupyter kernel per session (Linux/WSL2). |
| `results.md` | Completed report template. Values marked ⟨…⟩ must be replaced with **your** measurements. |
| `requirements_{tvm,litert,llamacpp}.txt` | Pinned dependencies per session. |
| `build_notebook.py` | Rebuilds `PA5_Solution.ipynb` from `src/` (`python build_notebook.py`). |

## How to run (Kaggle)

1. Create three notebooks from `PA5_Solution.ipynb` (File → Import Notebook). Settings: Accelerator **None**, Internet **On**.
2. In the first code cell set `SESSION = 'tvm'`, `'litert'` or `'llamacpp'` (one per notebook).
3. Long jobs are controlled by flags in the same cell: `RUN_TUNING` (T2.4 MetaSchedule, ~1.5 h + 40 min),
   `RUN_LLAMA_BENCH` (T7.2/T9, ~30–45 min), `RUN_PERPLEXITY` (T8/T9, ~1 h with all vCPUs). Run long jobs in a
   committed version ("Save Version → Save & Run All") so an idle session is not stopped.
4. *Run All*. Every result is written to `WORK = /kaggle/working/ai624_a5`:
   `results/*.json`, `tables/*.md` (paste into results.md), `figures/*.png`, `ir/` (IR, LLVM IR, assembly dumps),
   `logs/` (converter, profiler, benchmark logs), `env_<session>.txt`, `verification_<session>.json`, and
   `submission_<session>.zip` (all files ≤ 50 MB).
5. Tasks 4 and 6 combine sessions: copy `results/task2.json` (tvm) and `results/task3.json` (litert) into the
   `results/` folder of the session that prints the comparison tables, or upload them as a Kaggle dataset and set
   `IMPORT_RESULTS_DIR`.

Locally (Linux/WSL2): `bash scripts/setup_local.sh`, start `~/ai624/venvs/jupyter/bin/jupyter lab`, open the notebook and
pick the kernel "AI624 PA5 (<session>)".

## Exact conversion and build commands

```bash
# ---- Part A ----
# models are exported in the notebook with torch.export (GPT-2 wrapped: logits only, use_cache=False, eager attention)
# LiteRT FP32:  litert_torch.convert(model, (example_input,)).export('model_fp32.tflite')
# LiteRT INT8:  ai_edge_quantizer.Quantizer('model_fp32.tflite') + recipe.dynamic_wi8_afp32()
./benchmark_model --graph=model.tflite --num_threads=2 --enable_op_profiling=true --use_xnnpack=true   # and =false

# ---- Part B: llama.cpp b12223 ----
git clone --depth 1 --branch b12223 https://github.com/ggml-org/llama.cpp
cmake -S llama.cpp -B llama.cpp/build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF
cmake --build llama.cpp/build --config Release -j $(nproc) --target llama-simple llama-bench llama-quantize \
      llama-perplexity llama-imatrix llama-eval-callback
pip install -e llama.cpp/gguf-py
python llama.cpp/convert_hf_to_gguf.py <openai-community/gpt2 snapshot> --outtype f32 --outfile gpt2-f32.gguf
llama-quantize --pure gpt2-f32.gguf gpt2-q8_0-pure.gguf Q8_0        # also Q4_0 (T5.2)
llama-quantize gpt2-f32.gguf gpt2-q4_k_m.gguf Q4_K_M                 # also Q8_0, Q4_0 without --pure (T5.3)
llama-quantize qwen2.5-1.5b-instruct-fp16.gguf qwen1.5b-q3_k_m.gguf Q3_K_M   # Qwen formats from the official FP16
llama-bench -m <model> -p 512 -n 128 -r 5 -t 1,2 -o json             # T7.2
llama-perplexity -m <model> -f wiki.test.raw -c 512 --chunks 40 -t $(nproc)   # T8.1
llama-imatrix -m <fp16> -f calib.train.txt -o imatrix.gguf -c 512 --chunks 40  # T8.2
llama-bench -m <candidate> -p 0 -n 64 -d 2048 -r 3 -t 2 [-ctk q8_0 -ctv q8_0 -fa on -ub 128 --repack 0]   # T9
```
See `scripts/partB_commands.sh` for the complete list in order.

## Model sources (files > 50 MB are not included)

* ResNet-18: `torchvision.models.resnet18(weights=ResNet18_Weights.IMAGENET1K_V1)`
* GPT-2 small: Hugging Face `openai-community/gpt2`
* Qwen2.5-1.5B-Instruct: `Qwen/Qwen2.5-1.5B-Instruct-GGUF` (`qwen2.5-1.5b-instruct-fp16.gguf`; official
  `…-q4_k_m.gguf` used only as a check); all other formats quantized locally from the FP16 file
* Qwen2.5-0.5B-Instruct (T9 fallback): `Qwen/Qwen2.5-0.5B-Instruct-GGUF`
* Data: Imagenette (`imagenette2-320.tgz`, fast.ai), WikiText-2 raw (`Salesforce/wikitext`)

## Changes to the course setup

* `fix_bool_ops` (from the tutorial) is applied to GPT-2 before the T2.2 pass counts and every build.
* `tvm_build` applies `DecomposeOpsForInference` before fusion in *every* build (the tutorial does it only in the tuning
  path), so the unscheduled, DLight and tuned builds contain the same fused kernels (batch-norm otherwise blocks
  conv fusion).
* The fused-function counter uses the whole-module printout (TVM 0.25 omits the `cls.` prefix when a single function
  is printed) and treats `R.tuple` as structure.
* GPT-2 converter fix of b12223 (`attn.bias` buffers skipped), as in the tutorial.
