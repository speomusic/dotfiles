---
description: Pull the remote HEAD of origin, extrapolate goals and add commits.
disable-model-invocation: true
---

## Setup

```!
git fetch --quiet origin HEAD
git switch --discard-changes --ignore-other-worktrees --recurse-submodules --force-create klaus-$(git rev-parse FETCH_HEAD) FETCH_HEAD
```

## Instructions

Inspect the repository and its Git history, particularly the latest commit, to infer the programmer's goal, then finish the work in this clone. The latest commit may be empty; if so, treat its message as a direct instruction.

## Rules

- Do not make changes in git submodules.
- Commit your changes. Prefer multiple small commits.
- Do not prompt the user, assume nobody is going to answer.
- Only stop when your changes are committed.
- Mention in your last commit's message that your changes are concluded.
- If no changes are needed, add an empty commit with a message explaining why.
