---
description: Review the current feature branch against master using the QA Risk Reviewer skill
agent: plan
---

Load and apply the `qa-risk-reviewer` skill.

Do not edit any file.

Here is the current branch:

!`git branch --show-current`

Here are the commits introduced by this feature branch:

!`git log --oneline master..HEAD`

Here is the diff of this feature branch against the point of divergence with master:

!`git diff master...HEAD -- src/points.js tests/points.test.js`

Here is the current Git status:

!`git status --short`

Additional focus supplied by the user:

$ARGUMENTS

Produce the complete review in Portuguese, using the exact output structure required by the skill.