#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

SOURCE="skill-source/qa-risk-reviewer"
TARGET=".opencode/skills/qa-risk-reviewer"

if [ ! -f "$SOURCE/SKILL.md" ]; then
  echo "ERROR: Skill source not found."
  exit 1
fi

rm -rf "$TARGET"
mkdir -p "$(dirname "$TARGET")"
cp -R "$SOURCE" "$TARGET"

echo "QA Risk Reviewer skill ENABLED."
echo "Close any existing OpenCode session and start a new one."
