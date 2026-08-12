#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

echo "== Checking working tree =="
if ! git diff --quiet; then
  echo "ERROR: Working tree is dirty. Commit or stash your changes before resetting."
  git status --short
  exit 1
fi

echo
echo "== Disabling skill =="
bash scripts/disable-skill.sh

echo
echo "== Checking out master =="
git checkout master

echo
echo "== Final status =="
bash scripts/skill-status.sh
echo
git status --short
echo
echo "Demo restored: on master with the skill disabled."