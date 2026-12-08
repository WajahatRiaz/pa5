#!/usr/bin/env bash
# AI624 PA5 - build llama.cpp b12223 (commit 0c6dca2) for the CPU, exactly as used in Part B.
# Usage: bash scripts/build_llamacpp.sh [install_dir]     (default: ~/ai624/scratch)
set -euo pipefail
DIR="${1:-$HOME/ai624/scratch}"
mkdir -p "$DIR" && cd "$DIR"
[ -d llama.cpp ] || git clone --depth 1 --branch b12223 https://github.com/ggml-org/llama.cpp
cd llama.cpp
git rev-parse --short HEAD          # expect 0c6dca2

# Fix the GPT-2 converter bug of this release ("Can not map tensor 'h.0.attn.bias'"):
# the attention-mask buffers must be skipped, not passed on.
python3 - <<'EOF'
import pathlib
p = pathlib.Path('conversion/gpt2.py'); s = p.read_text()
bad = ('if name.endswith((".attn.bias", ".attn.masked_bias")):\n'
       '            yield from super().modify_tensors(data_torch, name, bid)\n            return')
if bad in s:
    p.write_text(s.replace(bad, 'if name.endswith((".attn.bias", ".attn.masked_bias")):\n            return'))
    print('patched conversion/gpt2.py')
EOF

# Native CPU build (= -march=native), no OpenSSL/CURL, only the six tools of the assignment.
cmake -B build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DLLAMA_OPENSSL=OFF
cmake --build build --config Release -j "$(nproc)" --target \
      llama-simple llama-bench llama-quantize llama-perplexity llama-imatrix llama-eval-callback
"${HOME}/ai624/venvs/llamacpp/bin/python" -m pip install -e gguf-py
ls build/bin
