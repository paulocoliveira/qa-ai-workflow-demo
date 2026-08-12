#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ ! -d .git ]; then
  echo "ERROR: Run 'npm run setup' first."
  exit 1
fi

if ! git show-ref --verify --quiet refs/heads/master; then
  echo "ERROR: branch 'master' does not exist. Run 'npm run setup' first."
  exit 1
fi

START_BRANCH="$(git branch --show-current)"

create_branch() {
  local BRANCH="$1"
  local PATCH="$2"
  local MSG="$3"

  echo "== $BRANCH =="

  if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
    echo "Branch '$BRANCH' already exists — skipping."
    echo
    return
  fi

  git checkout master >/dev/null
  git checkout -b "$BRANCH" >/dev/null
  git apply --whitespace=nowarn "$PATCH"

  git add src/points.js
  if ! git diff --cached --quiet -- tests/points.test.js; then
    git add tests/points.test.js
  fi

  git -c user.name="QA Demo" -c user.email="qa-demo@example.com" \
    commit -m "$MSG" >/dev/null

  echo "Created '$BRANCH' with commit: $MSG"
  echo
}

create_branch \
  "feature/balance-boundary" \
  "changes/01-balance-boundary.diff" \
  "Change balance boundary validation"

create_branch \
  "feature/inactive-vip-bypass" \
  "changes/02-inactive-vip-bypass.diff" \
  "Allow inactive VIP accounts to transfer points"

create_branch \
  "feature/status-contract" \
  "changes/03-api-status-contract.diff" \
  "Change transfer status contract"

git checkout "$START_BRANCH" >/dev/null
echo "Done. Currently on: $(git branch --show-current)"