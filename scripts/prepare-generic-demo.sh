#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

echo "== Disabling skill =="
bash scripts/disable-skill.sh

echo
echo "== Checking working tree =="
if ! git diff --quiet; then
  echo "ERROR: Working tree is dirty. Commit or stash your changes before continuing."
  git status --short
  exit 1
fi

echo
echo "== Checking out feature/balance-boundary =="
git checkout feature/balance-boundary

echo
echo "== Running tests =="
npm test

echo
echo "== Current branch =="
git branch --show-current

echo
echo "== Commits introduced by this feature =="
git log --oneline master..HEAD

echo
echo "== Diff against master (point of divergence) =="
git diff master...HEAD -- src/points.js tests/points.test.js

echo
echo "== Skill status =="
bash scripts/skill-status.sh

echo
echo "Open a NEW OpenCode session: opencode"
echo "Then type:"
echo
echo "Analise esta branch em relação à master e sugira os testes mais importantes. Não altere arquivos."