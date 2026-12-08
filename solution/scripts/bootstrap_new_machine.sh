#!/usr/bin/env bash
# Recreate PA5 local environments on a new Linux machine.
# Usage: bash solution/scripts/bootstrap_new_machine.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
export PIP_DEFAULT_TIMEOUT="${PIP_DEFAULT_TIMEOUT:-180}"
export PIP_RETRIES="${PIP_RETRIES:-15}"

echo "== 1/4  venvs + Jupyter kernels"
bash "$HERE/setup_local.sh"

echo "== 2/4  session Python packages"
bash "$HERE/install_tvm_pkgs.sh"
bash "$HERE/install_litert_pkgs.sh"
bash "$HERE/install_llamacpp_pkgs.sh"

echo "== 3/4  llama.cpp b12223 + gguf-py"
bash "$HERE/build_llamacpp.sh"

echo "== 4/4  LiteRT benchmark_model"
SCRATCH="${HOME}/ai624/scratch"
mkdir -p "$SCRATCH"
BM="${SCRATCH}/benchmark_model"
BM_URL='https://storage.googleapis.com/tensorflow-nightly-public/prod/tensorflow/release/lite/tools/nightly/latest/linux_x86-64_benchmark_model'
if [ ! -x "$BM" ]; then
  curl -fL --retry 15 --retry-delay 5 --retry-all-errors -o "$BM" "$BM_URL"
  chmod 755 "$BM"
fi
file "$BM"

echo
echo "Bootstrap finished."
echo "Start Jupyter:"
echo "  ${HOME}/ai624/venvs/jupyter/bin/jupyter lab --no-browser --ip=127.0.0.1 --port=8888"
