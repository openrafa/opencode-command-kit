---
description: Clean up local branches deleted on remote (marked [gone])
---

## Task

Remove all local branches that have been deleted on the remote (shown as `[gone]` in `git branch -v`). Also remove associated git worktrees.

Run:
```bash
# List stale branches
git branch -v | grep '\[gone\]'

# Remove worktrees and delete gone branches
git branch -v | grep '\[gone\]' | sed 's/^[+* ]//' | awk '{print $1}' | while read branch; do
  echo "Processing: $branch"
  worktree=$(git worktree list | grep "\\[$branch\\]" | awk '{print $1}')
  if [ -n "$worktree" ] && [ "$worktree" != "$(git rev-parse --show-toplevel)" ]; then
    echo "  Removing worktree: $worktree"
    git worktree remove --force "$worktree"
  fi
  echo "  Deleting branch: $branch"
  git branch -D "$branch"
done
```

If no branches are marked `[gone]`, report that nothing needs cleanup.
