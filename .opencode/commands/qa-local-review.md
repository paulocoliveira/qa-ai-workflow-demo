---
description: Review uncommitted local changes using the QA Risk Reviewer skill
agent: plan
---

Load and apply the `qa-risk-reviewer` skill.

Do not edit any file.

Here is the current Git status:

!`git status --short`

Here is the current uncommitted diff for production code and tests:

!`git diff -- src/points.js tests/points.test.js`

Additional focus supplied by the user:

$ARGUMENTS

Produce the complete review in Portuguese, using the exact output structure required by the skill.