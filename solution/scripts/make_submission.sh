#!/usr/bin/env bash
# Collect an optional LMS submission ZIP from this repository only (no ~/ai624/work).
#
#   bash solution/scripts/make_submission.sh [output.zip]
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT="${1:-$REPO/AI624_PA5_submission.zip}"
ART="$REPO/artifacts"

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

# Figures live next to the report; other dumps stay under artifacts/.
mkdir -p "$D/figures"
cp "$REPO"/solution/figures/* "$D/figures/"
for d in tables results ir logs; do
  [ -d "$ART/$d" ] && cp -r "$ART/$d" "$D/"
done
cp "$ART"/env_*.txt "$ART"/verification_*.json "$D/" 2>/dev/null || true

# Hard requirement: no model files and nothing over 50 MB.
find "$D" \( -name '*.gguf' -o -name '*.tflite' -o -name '*.pt2' -o -name '*.so' -o -name '*.tar' \) -delete
find "$D" -type f -size +50M -print -delete

rm -f "$OUT"
( cd "$STAGE" && zip -qr "$OUT" AI624_PA5 )
echo "wrote $OUT ($(du -h "$OUT" | cut -f1), $(unzip -Z1 "$OUT" | wc -l) entries)"
