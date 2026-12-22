---
name: update-dependencies
description: Bring dependencies up to date, or work through a backlog of automated update PRs. Use when asked to update, upgrade or bump dependencies, or to clear Dependabot or Renovate PRs.
---

# Update dependencies

1. **See what's waiting.** List open update PRs, security alerts, and anything pinned that no bot
   watches (tool versions, image digests, versions in scripts). Security fixes come first.
2. **Sort by risk, not by count.**
   - *Routine:* patch and minor versions, digests, the owner's own packages. Group these.
   - *Careful:* major versions, runtimes, databases, anything that changes stored data or
     infrastructure. One at a time.
3. **Read the release notes** for the careful ones, from the current version to the new one, and
   check whether this code uses what changed.
4. **Respect the repo's rules:** pinning style, waiting periods for new releases, and ignored
   versions, which usually have a reason. Update lock files with the package manager, not by hand.
5. **Test what the update touches.** Passing checks only count if they use the dependency; if none
   do, build or run the thing.
6. **Use the bot's PR when it's current.** If it's stale or conflicted, ask the bot to rebuild it. If
   that fails, make the change yourself and close the old PR: a stuck one can block newer updates.

Afterwards, say what was updated, what was held back and why, and what's worth automating or no
longer worth tracking.
