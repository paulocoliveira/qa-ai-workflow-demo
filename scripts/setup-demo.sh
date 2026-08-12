#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "== Checking prerequisites =="

if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: Node.js is not installed."
  exit 1
fi

NODE_MAJOR="$(node -p 'Number(process.versions.node.split(".")[0])')"
if [ "$NODE_MAJOR" -lt 18 ]; then
  echo "ERROR: Node.js 18 or newer is required. Current: $(node --version)"
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: Git is not installed."
  exit 1
fi

if command -v opencode >/dev/null 2>&1; then
  echo "OpenCode found: $(opencode --version 2>/dev/null || echo installed)"
else
  echo "WARNING: OpenCode was not found in PATH."
fi

chmod +x scripts/*.sh

echo
echo "== Initializing Git repository (if needed) =="

if [ ! -d .git ]; then
  echo "== Initializing Git repository =="
  git init >/dev/null
  git add .
  git -c user.name="QA Demo" -c user.email="qa-demo@example.com" \
    commit -m "Initial demo baseline" >/dev/null
else
  echo "Git repository already initialized."
fi

echo
echo "== Ensuring master branch =="
CURRENT="$(git branch --show-current || true)"
if [ -z "$CURRENT" ]; then
  CURRENT="master"
fi
if ! git show-ref --verify --quiet refs/heads/master; then
  if [ "$CURRENT" = "master" ] || [ -z "$CURRENT" ]; then
    git -c user.name="QA Demo" -c user.email="qa-demo@example.com" \
      commit --allow-empty -m "Initial demo baseline" >/dev/null 2>&1 || true
    git branch -m master 2>/dev/null || true
  else
    git branch master "$CURRENT" >/dev/null 2>&1 || true
  fi
fi

git checkout master >/dev/null 2>&1 || true

echo
echo "== Disabling skill =="
bash scripts/disable-skill.sh >/dev/null

echo
echo "== Creating feature branches =="
bash scripts/create-demo-branches.sh

echo
echo "== Back to master =="
git checkout master >/dev/null 2>&1 || true

echo
echo "== Disabling skill =="
bash scripts/disable-skill.sh >/dev/null

echo
echo "== Running tests =="
npm test

echo
echo "Setup completed."
echo "Next: npm run demo:generic"