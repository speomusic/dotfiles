---
description: Pull the remote HEAD of the local git repository, add commits and push back a branch.
disable-model-invocation: true
hooks:
  Stop:
    - hooks:
        - type: command
          command: "git push --force origin $(git config klaus.branch)"
          once: true
---

## Setup

```!
git fetch --quiet origin HEAD
git config klaus.branch "klaus-$(git rev-parse FETCH_HEAD)"
git switch --discard-changes --ignore-other-worktrees --recurse-submodules --force-create $(git config klaus.branch) FETCH_HEAD
```

## Instructions

Inspect the repository and its Git history, particularly the latest commit, to infer the programmer's goal, then finish the work in this clone. The latest commit may be empty; if so, treat its message as a direct instruction.

## Rules

- Do not make changes in git submodules.
- Commit your changes. Prefer multiple small commits.
- Skip rigorous verification, prefer quick turn-around.
- Do not prompt the user, assume nobody is going to answer. Only stop when your changes are committed.
- If no changes are needed, it is ok to make no commits.
