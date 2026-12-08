#!/usr/bin/env bash
# llama.cpp-session Python packages, one install at a time, into ~/ai624/venvs/llamacpp.
# The llama.cpp source build itself is done later by the tutorial notebook.
set -euo pipefail
PY="${HOME}/ai624/venvs/llamacpp/bin/python"
LOG="${HOME}/ai624/llamacpp-install.log"
exec > >(tee -a "$LOG") 2>&1

echo "=== $(date) start ==="
echo "python: $PY"

echo "=== CPU torch + torchvision ==="
"$PY" -m pip install 'torch<2.14' torchvision --index-url https://download.pytorch.org/whl/cpu

echo "=== transformers pillow numpy matplotlib ==="
"$PY" -m pip install transformers pillow numpy matplotlib

echo "=== sentencepiece datasets huggingface_hub cmake ==="
"$PY" -m pip install sentencepiece datasets huggingface_hub cmake

echo "=== import check ==="
"$PY" -c 'import torch, sentencepiece, datasets, huggingface_hub, cmake
print("torch", torch.__version__)
print("sentencepiece ok")
print("cmake", cmake.__file__)'
echo "=== $(date) DONE ==="
