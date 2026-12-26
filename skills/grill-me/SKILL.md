---
name: grill-me
description: Use when the user wants a plan, design, or decision stress-tested — interview them relentlessly, one frontier round at a time, until the decision tree has no open branches.
---

# Grill Me

Interview the user until you reach a shared understanding of a plan, design,
or idea. Every decision branches into the decisions that hang off it; the
session is done when the frontier is empty, not when the obvious questions
are answered.

## When to use

- The user says "grill me" or asks to stress-test their thinking.
- A plan or design has branches whose wrong answer would be expensive:
  scope, interfaces, failure modes, irreversibility, ownership.
- `brainstorming` settled intent and approaches (Map); this skill settles
  the decisions *inside* the chosen approach (Plan).

## Method — design tree, frontier rounds

1. **Map the tree.** List the decisions the plan depends on and which
   decisions each one unlocks. Derived questions are explicit branches, not
   assumptions.
2. **Work in rounds.** The frontier is every decision whose prerequisites
   are already settled — questions you can ask now without guessing at
   answers not yet heard. Ask the whole frontier in one round: number each
   question, give your recommended answer, and word it so a plain "yes"
   accepts the recommendation.
3. **Wait for answers.** Each round of answers reshapes the tree: settled
   decisions push the frontier outward. Recompute it and ask the next round.
   A question whose answer depends on another still-open question belongs
   to a later round, never the current one.
4. **Facts are your job, decisions are the user's.** When a frontier question
   needs an environmental fact (code, files, live state), look it up
   yourself — dispatch a fresh-context subagent if the lookup is heavy —
   and bring the fact back as context. Never ask the user for anything you
   could check. Decisions always go to the user, with a recommendation.

Round format:

```text
Q1 - <question title>: <question, with choices when they help>
-> Recommended: <your answer, so "yes" accepts it>

Q2 - <question title>: <question>
-> Recommended: <your answer>
```

## Mode: grill-with-docs

Same interview, but record as you go: when a term resolves, write it into
the project's glossary (`CONTEXT.md`) immediately; when a decision meets
the ADR bar (hard to reverse, surprising without context, real trade-off),
draft the ADR then and there — see `domain-modeling` for both formats.
Capture inline, never batch at the end. If the repo has no glossary/ADR
convention, ask before creating one, or keep the decisions in the session
record.

## Done condition

Frontier empty: every branch visited, every fact looked up, nothing left
silently assumed. Then state the resolved decisions back in a short list
and wait for the user to confirm shared understanding. **Do not act on the
plan until that confirmation.**

Hand the confirmed decisions to `writing-plans` (to capture them as tasks)
or back to `wayfinder` as resolved decision tickets.

## Stop conditions

- The user pauses or stops: save which rounds are settled and which branches
  remain open (`handoff-and-resume`), and resume from the frontier.
- Answers contradict earlier answers: surface the conflict in the next
  round as its own question. Never silently pick the newer answer.
- The user wants execution, not interrogation: stop grilling and record
  that choice; unresolved branches become stated assumptions.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `grill-me` (entry point) —
  https://github.com/mattpocock/skills/blob/main/skills/productivity/grill-me/SKILL.md
  and `grilling` (the method) —
  https://github.com/mattpocock/skills/blob/main/skills/productivity/grilling/SKILL.md
- Also based on: `grill-with-docs` (the same interview, also writing ADRs
  and glossary as it goes) —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md
  Folded in as the mode above, not a twin skill.
- Rewrite: the two upstream files merged into one user-invoked skill (this
  repo has no model-invocation split); emoji markers dropped; explicit
  placement in the Plan phase, after `brainstorming` and before
  `writing-plans`, with handoff to both.
- Retrieved: 2026-12-26.
