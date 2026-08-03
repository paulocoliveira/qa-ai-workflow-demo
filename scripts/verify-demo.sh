#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "Node: $(node --version)"
echo "Git: $(git --version)"
if command -v opencode >/dev/null 2>&1; then
  echo "OpenCode: $(opencode --version 2>/dev/null || echo installed)"
else
  echo "OpenCode: NOT FOUND"
fi

echo
bash scripts/skill-status.sh
echo
echo "Git status:"
git status --short
echo
echo "Current code/test diff:"
git diff -- src/points.js tests/points.test.js || true
echo
echo "Tests:"
npm test
