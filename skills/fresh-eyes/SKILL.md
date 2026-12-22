---
name: fresh-eyes
description: Give an honest assessment of a repo, design or document, or one aspect of it such as its conventions, using independent subagents as reviewers. Use when asked for a fresh look, a critique, a second opinion, or how something comes across to others.
---

# Fresh eyes

The goal is an accurate picture, not a list of complaints or a pat on the back. "This is in
good shape" is a complete answer when it's true.

## 1. Set the standard

Work out what this is for and who it's for, and judge it against that. A weekend project and a
payment system deserve different reviews.

If the user named a focus, such as the conventions, the docs or one module, review that and only
that. Fit the roles below to it. For conventions, the newcomer infers the rules from the code, the
maintainer adds something by following them, and the critic asks which ones earn their keep.

## 2. Pick the size

Every reviewer reads the code from scratch, so cost grows with the number of reviewers and the
amount to read. Use the smallest size that fits:

- **Small repo, document or narrow focus:** the critic alone. Check its findings yourself, as in
  step 5.
- **Typical repo:** all three reviewers and a judge.
- **Several repos:** say roughly how many agents it would take and get a go-ahead first. Offer to
  start with the most important repo.

## 3. Get independent views

Start a separate subagent for each role, with a clean context. Asking for fresh eyes is the user's
request for these subagents: you've already formed impressions, and they haven't.

- **Newcomer:** using only what's written down, work out what this is and how to run it. Where
  did you get stuck or guess wrong?
- **Maintainer:** pick a likely change and trace what it would take. What's duplicated,
  surprising, or harder than it should be?
- **Critic:** make the strongest honest case against this. Which claims don't hold up? Which
  parts aren't earning their keep?

Tell them where to look, the purpose, and that finding nothing significant is a valid result.
Leave out who made it, your own opinion, earlier discussion, and what anyone hopes to hear.
If you have no way to start subagents, take each role in turn, judge last, and write down each
result before the next.

## 4. Let them compare notes, if it would help

Do this when reviewers contradict each other on something that matters, or when the user asks for a
discussion. Otherwise go straight to the judge.

Send each reviewer the others' findings, without saying who raised them. For each finding they
reply agree, disagree or can't tell, with evidence, and say whether it's worth anyone's time to fix.
One round is enough. They don't need to reach agreement, and should change their mind only for
evidence.

## 5. Have it judged

Reviewers asked to find problems will find some, so findings are claims until tested. Give a new
subagent the purpose, the findings and any replies, with the roles removed. It checks the evidence
itself, tries to prove each finding wrong, and rules: fix, minor, toss-up or drop. Evidence counts;
the number of reviewers who agree doesn't.

A finding stays only if it's clear who it affects, when, and what goes wrong. Matters of taste go.
Praise meets the same standard: the specific thing, and what it achieves.

## 6. Handle judgement calls evenly

For a debatable decision, give the best case for each side before choosing. Then ask whether you'd
say the same if the user had made the opposite choice, or had sounded proud or worried when they
asked. If not, call it a toss-up.

## 7. Report

- The overall verdict, in a sentence or two.
- Confirmed problems, by consequence, each with its location and evidence.
- Suspicions you couldn't confirm, and what would settle them.
- Judgement calls, kept separate from problems.
- What you didn't check.

Don't round up a short list. Leave the fixes until the user has picked which ones they want.
