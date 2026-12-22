---
name: explain-repo
description: Teach someone how a codebase works, from its core outwards. Use when asked to explain or walk through a repo or a part of one.
---

# Explain a repo

1. **Read enough to find the core:** the part everything else depends on or exists to support.
2. **Open with a map:** what the repo is for in a sentence, then its layers from the core
   outwards, one line each.
3. **Explain one layer at a time,** starting at the core, then pause for questions. For each: what
   it does, why it's needed, how it connects to the layer before, and the file to open.
4. **Follow one real example** through the layers covered so far, such as a request or a deploy.

Pitch it at what the person already knows, and link new ideas to those. Define a term when it
first matters. Say which parts are standard for the tools involved and which are this repo's own
choices. Separate what the code shows from what you're inferring, and point out where the docs and
the code disagree.
