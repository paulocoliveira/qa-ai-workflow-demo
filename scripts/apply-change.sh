#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

CHANGE="${1:-}"
if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

case "$CHANGE" in
  1) PATCH="changes/01-balance-boundary.diff" ;;
  2) PATCH="changes/02-inactive-vip-bypass.diff" ;;
  3) PATCH="changes/03-api-status-contract.diff" ;;
  *) echo "Usage: bash scripts/apply-change.sh <1|2|3>"; exit 1 ;;
esac

git checkout -- src/points.js tests/points.test.js
git apply "$PATCH"

echo "Applied change $CHANGE: $PATCH"
echo
git diff -- src/points.js tests/points.test.js
