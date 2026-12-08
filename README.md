# AI624 PA5

Bootstrap copy of Assignment 5: course docs, solution notebook, and the scripts needed to recreate the three CPU environments on a new Linux machine.

This repo does **not** contain virtualenvs, the llama.cpp build, `benchmark_model`, or model files. Those are rebuilt locally under `~/ai624/` (~20 GB free).

## On a new machine

```bash
sudo apt install python3-venv git build-essential cmake curl
git clone git@github.com:WajahatRiaz/pa5.git
cd pa5
bash solution/scripts/bootstrap_new_machine.sh
```

That script:

1. Creates `~/ai624/venvs/{jupyter,tvm,litert,llamacpp}` and registers Jupyter kernels `AI624 PA5 (tvm|litert|llamacpp)`
2. Installs the pinned Python packages into each session venv
3. Clones llama.cpp `b12223` (commit `0c6dca2`), patches the GPT-2 converter, builds the six tools
4. Installs `gguf-py` from that checkout
5. Downloads LiteRT `benchmark_model` to `~/ai624/scratch/benchmark_model`

Then start Jupyter:

```bash
tmux new -s pa5
~/ai624/venvs/jupyter/bin/jupyter lab --no-browser --ip=127.0.0.1 --port=8888 --notebook-dir="$PWD"
```

Open the printed `http://127.0.0.1:8888/lab?token=...` URL in Chrome on the machine. Kernel picker: **AI624 PA5 (tvm)** — not the generic `python3` kernel.

Run in this order, Restart Kernel and Run All each time:

1. `docs/LabManual_Codebase/pa5_tutorial.ipynb` — kernels tvm, then litert, then llamacpp
2. `solution/PA5_Solution.ipynb` — same three kernels

## Layout

| Path | What |
|---|---|
| `docs/LabManual_Codebase/` | Assignment PDF, guide, tutorial notebook, course `setup_local.sh` |
| `solution/PA5_Solution.ipynb` | Solution notebook (all three sessions) |
| `solution/src/` | Same code split by task |
| `solution/scripts/` | Venv setup, pip installs, llama.cpp build, bootstrap |
| `solution/requirements_*.txt` | Pinned deps per session |
| `solution/results.md` | Report template; `⟨…⟩` is filled after you measure |

## Pins (do not float)

- apache-tvm `0.25.0` + apache-tvm-ffi `0.1.12` (0.1.13+ fails with `undefined symbol`)
- ai-edge-litert `2.2.0`, litert-torch `0.9.4`, ai-edge-quantizer `0.9.0`
- torch CPU wheel, `torch<2.14`
- llama.cpp tag `b12223`
- `NUM_THREADS=2` for all timed runs
