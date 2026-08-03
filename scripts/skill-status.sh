#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ -f ".opencode/skills/qa-risk-reviewer/SKILL.md" ]; then
  echo "ENABLED: .opencode/skills/qa-risk-reviewer/SKILL.md exists."
else
  echo "DISABLED: the specialized skill is outside OpenCode's discovery path."
fi
