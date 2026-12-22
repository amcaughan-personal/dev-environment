---
name: determine-conventions
description: Find how a codebase already does something, so new work reuses it and fits in. Use before adding a module, helper, workflow, or pattern to an unfamiliar area.
---

# Determine conventions

1. **Look for what already exists.** Search by what it does, not just the name you'd give it. Include
   shared libraries, and any sibling repos the docs point to.
2. **Read the written rules:** agent instructions, contributing docs, and linter and formatter config.
3. **Study two or three of the closest examples,** preferring recent ones. Note how they're named,
   structured, configured, tested and documented.
4. **Choose the smallest fit:** use what exists, extend it if it nearly fits, and write something new
   only when neither works.

When examples disagree, follow the written rule, or else the direction recent changes are heading.
If the same thing already exists in several versions, tell the user instead of adding another.

Briefly state what you'll follow and the file you took it from, then carry on with the task.
