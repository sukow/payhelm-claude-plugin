#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/dist/payhelm-claude-plugin.zip}"

cd "$ROOT"

if ! command -v claude >/dev/null 2>&1; then
  echo "error: claude CLI not found (needed for plugin validate)" >&2
  exit 1
fi

echo "Validating plugin..."
claude plugin validate "$ROOT"

mkdir -p "$(dirname "$OUT")"
rm -f "$OUT"

echo "Creating zip: $OUT"
zip -r "$OUT" . \
  -x '.git/*' \
  -x '.git/**' \
  -x 'dist/*' \
  -x 'dist/**' \
  -x 'scripts/*' \
  -x 'scripts/**' \
  -x '*.zip' \
  -x '.DS_Store'

echo "Done. Upload this file in the Claude plugin submission form:"
echo "  $OUT"
