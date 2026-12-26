---
name: receiving-code-review
description: Use when acting on code-review feedback — verify each suggestion against the codebase before implementing it, and push back with reasons when a suggestion is wrong, out of scope, or not needed.
---

# Receiving Code Review

Review feedback is input to verify, not instructions to obey blindly and not
comments to perform agreement on.

## Workflow

1. **Read** every comment fully before reacting or editing.
2. **Understand.** Restate each item in your own words, or ask what it means.
   If any item is unclear, stop and ask about *all* unclear items before
   implementing anything.
3. **Verify** against the codebase: open the referenced code, check the
   claim, check for regressions and for the original rationale.
4. **Evaluate** technical soundness for *this* codebase, including platform
   and context the reviewer may not have.
5. **Respond** with acknowledgment or reasoned pushback (see Rules), in the
   review thread itself (e.g. `gh api repos/{owner}/{repo}/pulls/{pr}/comments/{id}/replies`),
   not as a top-level PR comment.
6. **Implement one item at a time**, testing each; verify no regressions
   before moving to the next.

Implementation order: clarifications first, then blocking issues, then simple
fixes, then complex fixes.

## Rules

- No performative agreement ("right!", "great point", thanks-apologies) and no
  "implementing now" before verification. Actions over words.
- Push back with technical reasoning when a suggestion breaks functionality,
  lacks context, is technically wrong, or conflicts with an agreed
  architectural decision.
- YAGNI check: for "implement this properly" suggestions, grep actual usage
  first. Unused generality is scope creep, not a defect.
- Be skeptical of external feedback, but check carefully before judging; a
  wrong dismissal and a blind implementation are both failures.
- If a suggestion needs a product or scope decision, stop and ask the user
  instead of deciding inside the review thread.

## Stop conditions

- Feedback items contradict each other: clarify before implementing any.
- Fixing an item requires changes outside the reviewed diff: report it as a
  separate follow-up instead of expanding the PR silently.

## Provenance

- Upstream project: `obra/superpowers` (MIT, © 2025 Jesse Vincent).
- Based on: `receiving-code-review` —
  https://github.com/obra/superpowers/blob/main/skills/receiving-code-review/SKILL.md
- Rewrite: kept the read→verify→evaluate→respond→implement loop and the
  in-thread reply rule (`gh api`); absolutist phrasing restated plainly;
  distinct from this repo's `change-review`, which *produces* feedback.
- Retrieved: 2026-12-26.
