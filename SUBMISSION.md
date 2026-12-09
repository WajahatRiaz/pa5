# Optional LMS package layout

The **complete solution lives in this git repository** (`solution/` + `artifacts/`). Prefer
downloading the repo (GitHub → Code → Download ZIP). If LMS wants a single flattened folder, build
one locally with `bash solution/scripts/make_submission.sh` — that ZIP is **not** stored in git.

The generated package uses a top folder `AI624_PA5/`. Paths below are relative to that folder.

| In the ZIP | Comes from the repo | Contents |
|---|---|---|
| `README.md` | `README.md` | How to reproduce the runs in the git tree |
| `SUBMISSION.md` | `SUBMISSION.md` | This file (ZIP layout only) |
| `results.md`, `results.pdf` | `solution/results.md`, `solution/results.pdf` | The report (same answers in both) |
| `notebooks/` | `solution/pa5_*.ipynb`, `solution/PA5_Solution.ipynb` | Executed session notebooks + source notebook |
| `code/` | `solution/src/`, `solution/scripts/`, `solution/requirements_*.txt`, `solution/build_notebook.py`, `solution/run_session.py` | Code used to produce the report |
| `figures/` | `artifacts/figures/` | Model Explorer screenshots, roofline and Pareto plots |
| `tables/` | `artifacts/tables/` | Markdown tables pasted into the report |
| `results/` | `artifacts/results/` | JSON dumps of measured values |
| `ir/` | `artifacts/ir/` | Relax / TensorIR / assembly / TFLite op dumps |
| `logs/` | `artifacts/logs/` | Profiler, `benchmark_model`, `llama-bench`, perplexity logs |
| `env_*.txt` | `artifacts/env_*.txt` | Environment reports per session |
| `verification_*.json` | `artifacts/verification_*.json` | Automated check results per session |

Rebuild the ZIP from a checkout of this repo (no `~/ai624/work` needed):

```bash
bash solution/scripts/make_submission.sh
```

That writes `AI624_PA5_submission.zip` at the repository root. Model weight files (`.gguf`,
`.tflite`, `.pt2`, `.so`) and anything larger than 50 MB are excluded.
