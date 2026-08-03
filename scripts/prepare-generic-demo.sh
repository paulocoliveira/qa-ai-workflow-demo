#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

bash scripts/disable-skill.sh
bash scripts/apply-change.sh 1

echo
echo "== Existing test suite =="
npm test

echo
echo "== Demo state =="
bash scripts/skill-status.sh
echo
echo "Open a NEW OpenCode session: opencode"
echo "Then type:"
echo "Analise o git diff atual e sugira testes. Não altere arquivos."
