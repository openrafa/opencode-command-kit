---
description: Simplify recently modified code for clarity and maintainability
---

Analyze recently modified code and apply refinements:

1. **Preserve functionality**: Never change what code does, only how.
2. **Apply project standards**: Follow conventions in AGENTS.md.
3. **Enhance clarity**: Reduce nesting, eliminate redundancy, improve naming, remove obvious comments.
4. **Maintain balance**: Avoid over-simplification. Don't nest ternaries, don't inline everything, don't make it clever at the cost of readable.
5. **Focus scope**: Only recently modified code unless asked to go broader.

Prefer explicit over compact. Run `git diff` to see what changed, then apply simplifications.
