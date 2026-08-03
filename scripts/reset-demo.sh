#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

bash scripts/disable-skill.sh
if [ -d .git ]; then
  git checkout -- src/points.js tests/points.test.js
fi
echo "Demo restored to original code with the skill disabled."
