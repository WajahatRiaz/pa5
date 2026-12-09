#!/usr/bin/env bash
# Execute PA5_Solution.ipynb once per session and keep the executed copies with their outputs.
#
#   bash solution/scripts/run_notebooks.sh [tvm] [litert] [llamacpp]
#
# The three sessions run strictly one after another: every latency and throughput number in the
# report is measured, so two sessions must never share the machine.
set -euo pipefail

AI624="${AI624:-$HOME/ai624}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
JUP="$AI624/venvs/jupyter/bin/jupyter"
export AI624_WORK="${AI624_WORK:-$AI624/work}"

sessions=("$@")
[ ${#sessions[@]} -eq 0 ] && sessions=(tvm litert llamacpp)

cd "$HERE"
python3 build_notebook.py

for s in "${sessions[@]}"; do
  echo "=== executing notebook for session $s ($(date -u +%H:%M:%S))"
  # Tuning / perplexity / bench reuse records and logs under AI624_WORK when present.
  AI624_SESSION="$s" "$JUP" nbconvert \
    --to notebook --execute \
    --ExecutePreprocessor.kernel_name="ai624-$s" \
    --ExecutePreprocessor.timeout=-1 \
    --ExecutePreprocessor.startup_timeout=120 \
    --output "pa5_$s.ipynb" PA5_Solution.ipynb
  echo "=== wrote pa5_$s.ipynb ($(date -u +%H:%M:%S))"
done
