# AI624 PA5 — ML Compilation and Edge Runtimes

Solution for Assignment 5: the same two models (torchvision ResNet-18 and Hugging Face GPT-2 small) are exported
once and then followed down two compilation stacks (Apache TVM and LiteRT), and llama.cpp is taken apart from the
GGUF file up to a deployment decision under a 1 GB memory budget.

**Read first:** [`solution/results.md`](solution/results.md) (and the identical `solution/results.pdf`) is the
report; everything else in this repository exists to reproduce it.

## What is here

| Path | What |
|---|---|
| `solution/results.md`, `solution/results.pdf` | The report. Same answers, tables and figures in both. |
| `solution/pa5_tvm.ipynb`, `pa5_litert.ipynb`, `pa5_llamacpp.ipynb` | The three executed notebooks, with outputs. |
| `solution/PA5_Solution.ipynb` | The same notebook before execution (one file, three sessions). |
| `solution/src/` | The notebook's cells as plain `.py` files (jupytext "percent" format). Edit these. |
| `solution/build_notebook.py` | Assembles `PA5_Solution.ipynb` from `src/`. |
| `solution/run_session.py` | Runs one session headlessly, without Jupyter. |
| `solution/scripts/` | Environment setup, the llama.cpp build, every Part B shell command, the notebook runner. |
| `solution/requirements_*.txt` | Pinned dependencies, one file per session. |
| `artifacts/` | Figures, IR and generated-code dumps, profiler outputs, benchmark logs, `tables/`, `results/`, `env_*.txt`, `verification_*.json`. |
| `SUBMISSION.md` | How the optional LMS package is laid out if you build it with `bash solution/scripts/make_submission.sh` (not committed; download this repo instead). |
| `docs/LabManual_Codebase/` | The assignment PDF, the setup guide, and the course tutorial notebook. |

Model files are **not** committed: every `.gguf`, `.tflite`, `.pt2` and compiled library is rebuilt locally by the
notebooks. The exact commands that produce each of them are below and in `solution/scripts/partB_commands.sh`.

## Hardware and software this was measured on

Intel Xeon (family 6, model 207 — Emerald Rapids), 4 vCPUs, 15 GiB RAM, L1d 192 KiB, L2 8 MiB, L3 320 MiB,
AVX-512 with VNNI/BF16/FP16 and AMX. Ubuntu 24.04, Python 3.12.3.
All timed runs use **2 threads**; accuracy-only runs (perplexity, importance matrix, quantization) use all 4.

Pinned versions — do not float these:

- `apache-tvm` 0.25.0 with `apache-tvm-ffi` 0.1.12 (0.1.13+ fails with `undefined symbol`)
- `ai-edge-litert` 2.2.0, `litert-torch` 0.9.4, `ai-edge-quantizer` 0.9.0
- `torch` 2.13.0+cpu, `torchvision` 0.28.0+cpu, `transformers` 5.27.0, `numpy` 2.5.4
- llama.cpp tag **b12223**, commit **0c6dca2**

## Setting up a new machine

```bash
sudo apt install -y python3-venv python3-dev build-essential cmake curl git libstdc++-14-dev
git clone https://github.com/WajahatRiaz/pa5.git
cd pa5
bash solution/scripts/bootstrap_new_machine.sh
```

`libstdc++-14-dev` matters: on Ubuntu 24.04 `/usr/bin/c++` is clang using the GCC 14 sysroot, and the llama.cpp
link step fails with `cannot find -lstdc++` without it.

The bootstrap script creates `~/ai624/venvs/{jupyter,tvm,litert,llamacpp}`, registers the Jupyter kernels
`ai624-tvm`, `ai624-litert` and `ai624-llamacpp`, installs the pinned packages into each, builds llama.cpp, and
downloads LiteRT's `benchmark_model`. It needs about 20 GB of free disk.

## Running everything

The three sessions must run **one after another**, never concurrently: almost every number in the report is a
latency or throughput measurement, and a second job on the same 4 vCPUs would corrupt it.

```bash
bash solution/scripts/run_notebooks.sh                 # tvm, then litert, then llamacpp
```

That rebuilds `PA5_Solution.ipynb` from `solution/src/` and executes it once per session with
`jupyter nbconvert --execute`, writing `pa5_tvm.ipynb`, `pa5_litert.ipynb` and `pa5_llamacpp.ipynb` with their
outputs. Results land in `~/ai624/work/` (`tables/`, `results/`, `figures/`, `ir/`, `logs/`, `env_*.txt`,
`verification_*.json`). Expect roughly 20 min, 25 min and 2 h respectively; the long poles are MetaSchedule tuning
(12 min for ResNet-18, 5 min for GPT-2) and the `llama-perplexity` runs.

To run a session without Jupyter, or to skip the long jobs while checking the code paths:

```bash
AI624_SESSION=tvm       ~/ai624/venvs/tvm/bin/python      solution/run_session.py
AI624_SESSION=litert    ~/ai624/venvs/litert/bin/python   solution/run_session.py
AI624_SESSION=llamacpp  ~/ai624/venvs/llamacpp/bin/python solution/run_session.py

# smoke test: same code paths, long jobs off
AI624_SESSION=tvm AI624_RUN_TUNING=0 ~/ai624/venvs/tvm/bin/python solution/run_session.py
```

Environment variables: `AI624_SESSION` (`tvm`|`litert`|`llamacpp`), `AI624_WORK` (output directory, default
`~/ai624/work`), and `AI624_RUN_TUNING` / `AI624_RUN_PERPLEXITY` / `AI624_RUN_LLAMA_BENCH` (`0` switches one long
job off). Tuning records, quantized GGUF files, converted `.tflite` files and the importance matrix are all cached
in `AI624_WORK`, so a second run reuses them and only re-measures.

To view the exported programs and the `.tflite` files interactively:

```bash
~/ai624/venvs/litert/bin/model-explorer --host 127.0.0.1 --port 8099
```

## Exact conversion, build and benchmark commands

### Export (Task 1)

```python
ep = torch.export.export(model.eval(), (example_input,))
torch.export.save(ep, 'resnet18.pt2')                       # and gpt2.pt2
ep_core = torch.export.load('resnet18.pt2').run_decompositions()   # all operator counts use this graph
```

GPT-2 is wrapped so that `forward(input_ids)` returns only `.logits`, with `use_cache=False` and
`attn_implementation='eager'`, exported at a fixed shape of 1 × 128 tokens.

### TVM (Task 2)

```python
mod = relax.frontend.torch.from_exported_program(ep, keep_params_as_input=True)
mod, params = relax.frontend.detach_params(mod)
mod = relax.transform.DecomposeOpsForInference()(mod)
for p in [relax.transform.LegalizeOps(), relax.transform.AnnotateTIROpPattern(),
          relax.transform.FuseOps(), relax.transform.FuseTIR(), relax.transform.DeadCodeElimination()]:
    mod = p(mod)
target = tvm.target.Target({'kind': 'llvm', 'mcpu': 'emeraldrapids', 'num-cores': 2})
mod = dlight.ApplyDefaultSchedule(dlight.gpu.Fallback())(mod)          # DLight baseline
mod = relax.transform.MetaScheduleTuneIRMod(...)(mod)                  # 32 trials per conv2d/matmul task
ex = tvm.compile(mod, target)
```

### LiteRT (Task 3)

```python
import litert_torch
litert_torch.convert(ep).export('resnet18_fp32.tflite')

from ai_edge_quantizer import quantizer, recipe
qt = quantizer.Quantizer('resnet18_fp32.tflite')
qt.load_quantization_recipe(recipe.dynamic_wi8_afp32())
qt.quantize().export_model('resnet18_int8_dynamic.tflite', overwrite=True)
```

Benchmarks (`benchmark_model` from the LiteRT release):

```bash
benchmark_model --graph=resnet18_fp32.tflite --num_threads=2 --use_xnnpack=true  \
                --enable_op_profiling=true --num_runs=20 --warmup_runs=10
benchmark_model --graph=resnet18_fp32.tflite --num_threads=2 --use_xnnpack=false \
                --enable_op_profiling=true --num_runs=20 --warmup_runs=10
```

### llama.cpp (Tasks 5–9)

Build — see `solution/scripts/build_llamacpp.sh` for the full script including the GPT-2 converter patch this
release needs:

```bash
git clone --depth 1 --branch b12223 https://github.com/ggml-org/llama.cpp && cd llama.cpp
git rev-parse --short HEAD                                   # 0c6dca2
cmake -B build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF
cmake --build build --config Release -j "$(nproc)" --target \
      llama-simple llama-bench llama-quantize llama-perplexity llama-imatrix llama-eval-callback
pip install -e gguf-py
```

Models and measurements — the whole sequence is in `solution/scripts/partB_commands.sh`; the ones the report
quotes directly:

```bash
# T5.1  GPT-2 small -> GGUF
python3 convert_hf_to_gguf.py <gpt2 snapshot> --outtype f32 --outfile gpt2-f32.gguf

# T5.2  single-type files for the dequantizer
llama-quantize --pure gpt2-f32.gguf gpt2-q8_0-pure.gguf Q8_0
llama-quantize --pure gpt2-f32.gguf gpt2-q4_0-pure.gguf Q4_0

# T5.3  default mixes
llama-quantize gpt2-f32.gguf gpt2-q4_k_m.gguf Q4_K_M

# T6.1  the ggml graph, one node per line
llama-eval-callback -m gpt2-f32.gguf -p "The capital of France is" -n 1 -t 2

# T7    Qwen2.5-1.5B-Instruct: official FP16 from Qwen/Qwen2.5-1.5B-Instruct-GGUF, quantized here
llama-quantize qwen2.5-1.5b-instruct-fp16.gguf qwen1.5b-q4_k_m.gguf Q4_K_M "$(nproc)"
llama-bench -m <file> -p 512 -n 128 -r 5 -t 1,2 -o json

# T8.1  perplexity
llama-perplexity -m <file> -f wiki.test.raw -c 512 --chunks 40 -t "$(nproc)"

# T8.2  importance matrix from the WikiText-2 *train* split, then re-quantize
llama-imatrix -m qwen2.5-1.5b-instruct-fp16.gguf -f calib.train.txt -o qwen1.5b-imatrix.gguf -c 512 --chunks 40
llama-quantize --imatrix qwen1.5b-imatrix.gguf <f16> qwen1.5b-q2_k-imat.gguf Q2_K "$(nproc)"

# T9    deployment candidates at a filled 2,048-token context, under peak_rss
llama-bench -m <file> -p 0 -n 64 -d 2048 -r 3 -t 2 -ctk q8_0 -ctv q8_0 -fa on -ub 128 --repack 0
```

Model sources: `openai-community/gpt2`, `Qwen/Qwen2.5-1.5B-Instruct-GGUF` (official FP16 file, and the official
Q4_K_M only as a cross-check of our own quantization), `Qwen/Qwen2.5-0.5B-Instruct-GGUF`, the Imagenette validation
split (200 fixed images) and the WikiText-2 raw test split (50 non-overlapping 128-token windows).
