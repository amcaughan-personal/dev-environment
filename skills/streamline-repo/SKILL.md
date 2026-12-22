---
name: streamline-repo
description: Find where a codebase's structure is making work harder, and agree on a cleaner one. Use when asked to streamline, modularize, simplify or untangle a repo, or when separate pieces of work have each done things their own way.
---

# Streamline a repo

The goal is that the next changes are easier, not that the code looks tidier. "Leave it as it is" is
a good answer when it's true.

1. **Find out where it's heading.** Use the roadmap, open work and recent changes, and ask the user
   if that isn't clear. Structure is only better or worse for the changes that are coming.
2. **Look for evidence of what's been hard, and what's been easy.**
   - *In the history:* files that always change together, the same area fixed again and again,
     reverts, small features that touched many places. Many have a good reason: code and its tests
     should change together. Look for the ones that don't.
   - *Across repos:* the same file copied between them, and fixes that had to be made more than once.
   - *In the code:* one job done several ways, knowledge repeated by hand, workarounds, and logic
     that has to know about every case.
   - *What went smoothly* shows which patterns to spread.
3. **Look up current practice for the problems you found,** in official docs and well-kept projects.
   Take what fits a repo this size.
4. **Test each idea before proposing it.** Name a real past change it would have made easier, and a
   likely future one. Combine code that changes for the same reason, not code that only looks alike.
   Prefer deleting to adding, and picking one existing way over inventing another.
5. **Propose a short list, best first.** For each: the evidence, what gets easier, what it costs or
   risks, and the smallest version worth doing. Say what you'd leave alone and why. Let the user pick.
6. **Make one change at a time,** each its own PR with behaviour unchanged. Where tests don't cover
   the code being moved, add them first. Check what the code gets from where it runs, such as
   secrets, permissions and paths, and that it still will after the move. Try it with one use, then
   move the rest over and remove the old way, or it becomes one more way of doing it.
7. **Make it stick.** Write the chosen way, with its reason, where people and agents will read it
   before starting, and point to a good example. If breaking it would be easy to miss, add a check.
