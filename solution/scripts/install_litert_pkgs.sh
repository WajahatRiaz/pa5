#!/usr/bin/env bash
# LiteRT-session packages, one install at a time, into ~/ai624/venvs/litert.
set -euo pipefail
PY="${HOME}/ai624/venvs/litert/bin/python"
LOG="${HOME}/ai624/litert-install.log"
exec > >(tee -a "$LOG") 2>&1

echo "=== $(date) start ==="
echo "python: $PY"

echo "=== CPU torch + torchvision ==="
"$PY" -m pip install 'torch<2.14' torchvision --index-url https://download.pytorch.org/whl/cpu

echo "=== transformers pillow numpy matplotlib tflite ==="
"$PY" -m pip install transformers pillow numpy matplotlib tflite

echo "=== ai-edge-litert==2.2.0 ==="
"$PY" -m pip install ai-edge-litert==2.2.0

echo "=== litert-torch==0.9.4 ==="
"$PY" -m pip install litert-torch==0.9.4

echo "=== ai-edge-quantizer==0.9.0 ==="
"$PY" -m pip install ai-edge-quantizer==0.9.0

echo "=== ai-edge-model-explorer==0.1.34 ==="
"$PY" -m pip install ai-edge-model-explorer==0.1.34

echo "=== datasets ==="
"$PY" -m pip install datasets

echo "=== import check ==="
"$PY" -c 'import importlib.metadata as m
for p in ["ai-edge-litert","litert-torch","ai-edge-quantizer","ai-edge-model-explorer"]:
    print(p, m.version(p))'
echo "=== $(date) DONE ==="
