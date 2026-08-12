# QA AI Workflow Demo

This repository is a small JavaScript application used to demonstrate code-change analysis with OpenCode.

## Project

- Runtime: Node.js 18 or newer
- Test runner: Node.js built-in test runner
- Production code: `src/points.js`
- Tests: `tests/points.test.js`
- Prepared changes: `changes/` (patch sources used only by `npm run branches:setup`)

## Branch model

Changes are reviewed as feature branches derived from `master`:

```text
master
   |
   +-- feature/balance-boundary
   |
   +-- feature/inactive-vip-bypass
   |
   +-- feature/status-contract
```

Each feature branch contains exactly one functional change.

## Domain

The application transfers points between accounts.

Accounts contain:

- an id;
- a balance;
- an active state;
- a role.

Transfers may include a request id used to prevent duplicate processing.

## Useful commands

- Run tests: `npm test`
- Setup: `npm run setup`
- Verify environment: `npm run verify`
- Prepare generic demo (checkout `feature/balance-boundary`): `npm run demo:generic`
- Enable specialized skill: `npm run demo:skill`
- Switch demo branch: `npm run demo:change:1|2|3`
- Restore the repository: `npm run demo:reset`
- Create feature branches: `npm run branches:setup`

## OpenCode commands

- `/qa-risk-review` — review the current feature branch against `master`.
- `/qa-local-review` — review uncommitted local changes.

## Safety

Do not modify production code unless the user explicitly requests it.

Skills provide specialized instructions and workflows for specific tasks.
Use the skill tool to load a skill when a task matches its description.