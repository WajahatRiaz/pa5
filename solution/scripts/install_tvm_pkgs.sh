#!/usr/bin/env bash
# Install the TVM-session packages one at a time into ~/ai624/venvs/tvm.
set -euo pipefail
PY="${HOME}/ai624/venvs/tvm/bin/python"
LOG="${HOME}/ai624/tvm-install.log"
exec > >(tee -a "$LOG") 2>&1

echo "=== $(date) start ==="
echo "python: $PY"

echo "=== CPU torch + torchvision ==="
"$PY" -m pip install 'torch<2.14' torchvision --index-url https://download.pytorch.org/whl/cpu

echo "=== transformers pillow numpy matplotlib ==="
"$PY" -m pip install transformers pillow numpy matplotlib

echo "=== apache-tvm==0.25.0 ==="
"$PY" -m pip install apache-tvm==0.25.0

echo "=== apache-tvm-ffi==0.1.12 ==="
"$PY" -m pip install apache-tvm-ffi==0.1.12

echo "=== ai-edge-model-explorer==0.1.34 ==="
"$PY" -m pip install ai-edge-model-explorer==0.1.34

echo "=== datasets xgboost psutil cloudpickle ==="
"$PY" -m pip install datasets xgboost psutil cloudpickle

echo "=== import check ==="
"$PY" -c 'import tvm, tvm_ffi; print(tvm.__version__, tvm_ffi.__version__)'
echo "=== $(date) DONE ==="
