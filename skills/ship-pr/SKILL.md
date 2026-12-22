---
name: ship-pr
description: Take a finished change through a pull request, from branch to merge. Use when asked to open, ship or merge a PR.
---

# Ship a PR

1. **Scope.** One purpose per PR. If the working tree holds unrelated changes, leave them out
   and mention them.
2. **Review the full diff** as if someone else wrote it, and run the checks the repo runs.
3. **Open it.** Match the style of recently merged PRs. Say what changes and why, what was
   tested and what wasn't, and anything that must happen in a particular order.
4. **Wait for every check to finish.** If one fails, read its log and fix the cause.
5. **Merge when the user has approved merging this PR.** First check what the merge sets off,
   such as a deploy, and whether another run is waiting that it would disrupt.
6. **Finish up.** Update the local default branch, delete the merged branch, confirm that
   whatever the merge triggered succeeded, and report the link and any remaining steps.
