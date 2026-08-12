#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

echo "== Versions =="
node --version
git --version
if command -v opencode >/dev/null 2>&1; then
  opencode --version 2>/dev/null || echo "OpenCode: installed (version unavailable)"
else
  echo "OpenCode: NOT FOUND"
fi

echo
echo "== Current branch =="
git branch --show-current

echo
echo "== Git status =="
git status --short

echo
echo "== Branches =="
git branch --list

echo
echo "== Skill status =="
bash scripts/skill-status.sh

if [ "$(git branch --show-current)" != "master" ]; then
  echo
  echo "== Commits introduced by this feature =="
  git log --oneline master..HEAD

  echo
  echo "== Diff against master =="
  git diff master...HEAD -- src/points.js tests/points.test.js
fi

echo
echo "== Tests =="
npm test