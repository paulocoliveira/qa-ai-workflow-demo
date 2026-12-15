Leia em português: [README.pt-BR.md](README.pt-BR.md)

# QA AI Workflow Demo (version 4)

Demo for the talk **Stop just prompting: turn your QA knowledge into an AI tool** (The Test Tribe Porto meetup, Aug 2026).

**What this repo demonstrates:** how `AGENTS.md` (always-on project context) combines with a toggleable Agent Skill (`qa-risk-reviewer`, built on the CHANGE framework) to turn generic AI code review into a specialized QA risk analysis. You switch the skill on and off with `npm run skill:on` / `npm run skill:off`, and check which one the agent actually loaded with `npm run skill:status`, so the difference you see is a result you can verify, not a guess.

## Flow

1. Skill disabled: generic analysis of the feature branch.
2. Skill enabled: specialized analysis using the CHANGE framework.

The skill source lives in `skill-source/`, outside the path OpenCode discovers.
`npm run skill:on` copies the skill into `.opencode/skills/`.
`npm run skill:off` removes the active copy.

## Branch model

The changes under review are no longer local patches applied with `git apply`.
Each change lives in its own independent feature branch, derived from `master`:

```text
master
   |
   +-- feature/balance-boundary
   |
   +-- feature/inactive-vip-bypass
   |
   +-- feature/status-contract
```

Each branch contains only one functional change and one commit.

### The difference between `git diff` and `git diff master...HEAD`

- `git diff` shows only **uncommitted** changes in the working tree.
- `git diff master...HEAD` shows everything the feature branch introduced since the **point of divergence** from `master` (the branch's commits).

The demo uses `master...HEAD` to analyze the whole branch, not work in progress.

## Quick start

```bash
npm run setup
npm run demo:generic
opencode
```

In OpenCode:

```text
Analyze this branch against master and suggest the most important tests. Do not change any files.
```

(The original demo prompt is in Portuguese; see `README.pt-BR.md`.)

Close OpenCode, then:

```bash
npm run demo:skill
opencode
```

In OpenCode:

```text
/qa-risk-review
```

## Two review workflows

- `/qa-risk-review` analyzes the **whole feature branch** against `master` (`git diff master...HEAD`).
- `/qa-local-review` analyzes **local, uncommitted changes** (`git diff`).

Both use the same `qa-risk-reviewer` skill and the CHANGE framework.

## Proof of reuse

```bash
npm run demo:change:2
opencode
```

In OpenCode:

```text
/qa-risk-review
```

The idea is to show:

```text
new change
+
same skill
+
same CHANGE framework
=
analysis adapted to the new context
```

See also `DEMO-RUNBOOK.md`, `PROJECT-GUIDE.md` and `TROUBLESHOOTING.md` (currently in Portuguese).
