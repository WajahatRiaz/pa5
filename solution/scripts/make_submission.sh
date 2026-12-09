#!/usr/bin/env bash
# Collect the LMS submission ZIP: notebooks with outputs, the report in both formats, the code,
# and every artifact (figures, IR and generated-code dumps, profiler output, benchmark logs,
# env_*.txt and verification_*.json). Model files are excluded; nothing over 50 MB is included.
#
#   bash solution/scripts/make_submission.sh [output.zip]
set -euo pipefail

AI624="${AI624:-$HOME/ai624}"
WORK="${AI624_WORK:-$AI624/work}"
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT="${1:-$REPO/AI624_PA5_submission.zip}"

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
D="$STAGE/AI624_PA5"
mkdir -p "$D"

cp "$REPO/README.md" "$D/"
cp "$REPO/solution/results.md" "$REPO/solution/results.pdf" "$D/"
mkdir -p "$D/notebooks"
cp "$REPO"/solution/pa5_*.ipynb "$REPO/solution/PA5_Solution.ipynb" "$D/notebooks/"
mkdir -p "$D/code"
cp -r "$REPO/solution/src" "$REPO/solution/scripts" "$REPO"/solution/requirements_*.txt \
      "$REPO/solution/build_notebook.py" "$REPO/solution/run_session.py" "$D/code/"

for d in figures tables results ir logs; do
  [ -d "$WORK/$d" ] && cp -r "$WORK/$d" "$D/"
done
cp "$WORK"/env_*.txt "$WORK"/verification_*.json "$D/" 2>/dev/null || true

# Hard requirement: no model files and nothing over 50 MB.
find "$D" \( -name '*.gguf' -o -name '*.tflite' -o -name '*.pt2' -o -name '*.so' -o -name '*.tar' \) -delete
find "$D" -type f -size +50M -print -delete

rm -f "$OUT"
( cd "$STAGE" && zip -qr "$OUT" AI624_PA5 )
echo "wrote $OUT ($(du -h "$OUT" | cut -f1), $(unzip -Z1 "$OUT" | wc -l) entries)"
