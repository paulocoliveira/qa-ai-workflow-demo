#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

echo "== Confirming we are not on master =="
CURRENT="$(git branch --show-current)"
if [ "$CURRENT" = "master" ]; then
  echo "ERROR: You are on master. Run 'npm run demo:generic' or 'npm run demo:change:N' first."
  exit 1
fi

echo
echo "== Checking working tree =="
if ! git diff --quiet; then
  echo "ERROR: Working tree is dirty. Commit or stash your changes before continuing."
  git status --short
  exit 1
fi

echo
echo "== Enabling skill =="
bash scripts/enable-skill.sh

echo
echo "== Current branch =="
git branch --show-current

echo
echo "== Diff against master =="
git diff master...HEAD -- src/points.js tests/points.test.js

echo
echo "== Skill status =="
bash scripts/skill-status.sh

echo
echo "Open a NEW OpenCode session: opencode"
echo "Then run:"
echo
echo "/qa-risk-review"