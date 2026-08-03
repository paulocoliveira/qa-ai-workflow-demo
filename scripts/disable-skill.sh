#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

rm -rf ".opencode/skills/qa-risk-reviewer"
echo "QA Risk Reviewer skill DISABLED."
echo "Close any existing OpenCode session and start a new one."
