#!/usr/bin/env bash
# AI624 PA5 - every llama.cpp command used in Part B (Tasks 5-9), in order.
# The notebook runs the same commands; this script documents them for the README / grading.
# Usage: BIN=~/ai624/scratch/llama.cpp/build/bin LLAMA=~/ai624/scratch/llama.cpp \
#        DATA=~/ai624/work/data MODELS=~/ai624/work/models QWEN=~/ai624/scratch/qwen bash scripts/partB_commands.sh
set -euo pipefail
: "${BIN:?}" "${LLAMA:?}" "${DATA:?}" "${MODELS:?}" "${QWEN:?}"
NPROC=$(nproc)
mkdir -p "$MODELS" "$QWEN"

# ---------------- Task 5: GPT-2 small -> GGUF ----------------
GPT2_DIR=$(python3 -c "from huggingface_hub import snapshot_download as s; print(s('openai-community/gpt2', allow_patterns=['*.json','*.safetensors','*.txt']))")
python3 "$LLAMA/convert_hf_to_gguf.py" "$GPT2_DIR" --outtype f32 --outfile "$MODELS/gpt2-f32.gguf"     # T5.1
gguf-dump "$MODELS/gpt2-f32.gguf" > "$MODELS/../logs/T5_1_gguf_dump.txt"
"$BIN/llama-quantize" --pure "$MODELS/gpt2-f32.gguf" "$MODELS/gpt2-q8_0-pure.gguf" Q8_0               # T5.2
"$BIN/llama-quantize" --pure "$MODELS/gpt2-f32.gguf" "$MODELS/gpt2-q4_0-pure.gguf" Q4_0
for f in Q8_0 Q4_0 Q4_K_M; do                                                                          # T5.3 (default mixes)
  "$BIN/llama-quantize" "$MODELS/gpt2-f32.gguf" "$MODELS/gpt2-${f,,}.gguf" "$f"
done
"$BIN/llama-quantize" "$MODELS/gpt2-f32.gguf" "$MODELS/gpt2-f16.gguf" F16                               # for T7.2

# ---------------- Task 6: ggml graph ----------------
"$BIN/llama-eval-callback" -m "$MODELS/gpt2-f32.gguf" -p "The capital of France is" -n 1 -t 2 \
    > "$MODELS/../logs/T6_gpt2_eval_callback.txt" 2>&1

# ---------------- Task 7: Qwen2.5-1.5B-Instruct ----------------
python3 - <<EOF
from huggingface_hub import hf_hub_download as d
for f in ['qwen2.5-1.5b-instruct-fp16.gguf', 'qwen2.5-1.5b-instruct-q4_k_m.gguf']:
    d('Qwen/Qwen2.5-1.5B-Instruct-GGUF', f, local_dir='$QWEN')
d('Qwen/Qwen2.5-0.5B-Instruct-GGUF', 'qwen2.5-0.5b-instruct-q8_0.gguf', local_dir='$QWEN')   # T9 fallback
EOF
F16="$QWEN/qwen2.5-1.5b-instruct-fp16.gguf"
for f in Q8_0 Q6_K Q4_K_M Q3_K_M Q2_K; do
  "$BIN/llama-quantize" "$F16" "$QWEN/qwen1.5b-${f,,}.gguf" "$f" "$NPROC"
done
gcc -O3 -march=native -fopenmp src/bandwidth.c -o bandwidth                                          # T7.1
OMP_PROC_BIND=close ./bandwidth 1; OMP_PROC_BIND=close ./bandwidth 2
for m in "$F16" "$QWEN"/qwen1.5b-{q8_0,q4_k_m,q2_k}.gguf "$MODELS"/gpt2-{f16,q8_0,q4_0}.gguf; do     # T7.2
  "$BIN/llama-bench" -m "$m" -p 512 -n 128 -r 5 -t 1,2 -o json > "$(basename "$m" .gguf)_bench.json"
done

# ---------------- Task 8: perplexity and importance matrix ----------------
for m in "$F16" "$QWEN"/qwen1.5b-{q8_0,q6_k,q4_k_m,q3_k_m,q2_k}.gguf; do
  "$BIN/llama-perplexity" -m "$m" -f "$DATA/wiki.test.raw" -c 512 --chunks 40 -t "$NPROC" 2>&1 | tail -4
done
"$BIN/llama-imatrix" -m "$F16" -f "$DATA/calib.train.txt" -o "$QWEN/qwen1.5b-imatrix.gguf" -c 512 --chunks 40 -t "$NPROC"
for f in Q3_K_M Q2_K; do
  "$BIN/llama-quantize" --imatrix "$QWEN/qwen1.5b-imatrix.gguf" "$F16" "$QWEN/qwen1.5b-${f,,}-imat.gguf" "$f" "$NPROC"
  "$BIN/llama-perplexity" -m "$QWEN/qwen1.5b-${f,,}-imat.gguf" -f "$DATA/wiki.test.raw" -c 512 --chunks 40 -t "$NPROC" 2>&1 | tail -4
done

# ---------------- Task 9: deployment candidates (memory + speed at a full 2,048-token context) ----------------
# peak RSS via the notebook's peak_rss (or /usr/bin/time -v where installed)
run() { python3 -c 'import resource,subprocess,sys; r=subprocess.run(sys.argv[1:]); print("Maximum resident set size (kbytes):", resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)' "$@"; }
run "$BIN/llama-bench" -m "$QWEN/qwen1.5b-q3_k_m-imat.gguf" -p 0 -n 64 -d 2048 -r 3 -t 2 -ctk q8_0 -ctv q8_0 -fa on -ub 128 --repack 0
