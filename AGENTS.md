# QA AI Workflow Demo

This repository is a small JavaScript application used to demonstrate code-change analysis with OpenCode.

## Project

- Runtime: Node.js 18 or newer
- Test runner: Node.js built-in test runner
- Production code: `src/points.js`
- Tests: `tests/points.test.js`
- Prepared changes: `changes/`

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
- Prepare generic demo: `npm run demo:generic`
- Enable specialized skill: `npm run demo:skill`
- Restore the repository: `npm run demo:reset`

## Safety

Do not modify production code unless the user explicitly requests it.
