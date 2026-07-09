---
description: Commit, push, and create a PR — branch if on main
---

## Context

- Current git status: !`git status`
- Staged + unstaged diff: !`git diff HEAD`
- Current branch: !`git branch --show-current`

## Task

1. If on main/master, create a new branch first
2. Stage all changes and create a single commit
3. Push the branch to origin
4. Create a pull request with `gh pr create`

Do everything in sequence — branch → commit → push → PR.
