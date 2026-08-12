#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

BRANCH="${1:-}"
if [ -z "$BRANCH" ]; then
  echo "Usage: bash scripts/checkout-demo-branch.sh <branch>"
  exit 1
fi

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

if [ ! "$(git branch --show-current)" = "master" ] && [ "$(git branch --show-current)" = "$BRANCH" ]; then
  echo "Already on $BRANCH"
else
  if ! git diff --quiet; then
    echo "ERROR: Working tree is dirty. Commit or stash your changes before switching."
    git status --short
    exit 1
  fi

  if ! git show-ref --verify --quiet "refs/heads/$BRANCH"; then
    echo "ERROR: Branch '$BRANCH' does not exist. Run 'npm run branches:setup' first."
    exit 1
  fi

  git checkout "$BRANCH"
fi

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
echo "== Tests =="
npm test