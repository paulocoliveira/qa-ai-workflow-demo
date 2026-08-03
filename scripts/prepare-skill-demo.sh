#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

if git diff --quiet -- src/points.js tests/points.test.js; then
  bash scripts/apply-change.sh 2
fi

bash scripts/enable-skill.sh

echo
echo "== Demo state =="
bash scripts/skill-status.sh
echo
echo "Open a NEW OpenCode session: opencode"
echo "Then type: /qa-risk-review"
