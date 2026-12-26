---
name: shipping
description: Use when verifying, babysitting, or landing a stack of pull requests on GitHub via gh — independent verification, contiguous verified runs landed bottom-up, patch-id re-checks after rebases, never force-push.
---

# Shipping

Land a stack of pull requests safely. Two activities: **babysit** a PR or stack
until it is merge-ready, and **land** verified PRs in dependency order. Use
`gh` (or the repo's specified CLI); never require a paid stacking service.

## Independent verification

A PR counts as verified only when someone other than its author checks it at
the exact head SHA. Green CI and bot approvals are **inputs, not verdicts**.

- Verifier checks: diff vs base is only the intended change; tests ran at this
  head; evidence in the PR body matches live behavior; no secrets or debug
  residue; scope creep absent.
- The verifier is a fresh-context subagent (or a human) that did not write the
  code. Record the verdict with the head SHA it applies to.
- If the head changes, the verdict is void: re-verify.

## Babysitting modes

- **`drive`** — keep working until merge-ready: resolve conflicts, address
  review threads, fix CI. Stop at "needs an author decision" or "needs merge
  authority".
- **`threads-only`** — address review comments only; do not touch CI or
  conflicts.
- **`check`** — report readiness only, no changes.

Order of work: **conflicts → review threads → CI.**

Rules:

- **Never rebase or force-push on your own initiative.** If a rebase is
  genuinely needed (base moved, conflicts), report it and stop; only proceed
  when the brief or user authorizes it.
- Re-fetch PR state on every wake. When waiting on CI, arrange a real wake
  (background check or scheduled re-check) instead of polling in a tight loop.
- Each comment response states what changed and the commit SHA; resolve a
  thread only when addressed or explicitly deferred.

## Landing

1. Confirm authorization to merge for this run and the allowed method (the
   repo's default, often `gh pr merge --squash`).
2. Compute the verified run: starting at the bottom of the stack, take PRs that
   are open, verified at the current head, mergeable, and green until the first
   one that is not. **Land only that contiguous verified run, bottom-up.**
3. Before each merge, re-check live: expected base, exact head SHA, diff scope,
   required checks green, mergeable state clean. Do not bypass protections.
4. Merge with the authorized method. Verify the merge SHA live.
5. **Retarget children:** the next PR's base becomes the trunk (or the next
   unmerged parent). After any authorized rebase/retarget, recompute what was
   verified: use `git patch-id` to confirm the reviewed change is the same
   patch; if it differs, the verdict is void.
6. Repeat until the verified run is merged or a gate fails. On failure, stop
   and report facts; do not work around.

## Merge gate (all must hold at the exact head)

- PR open, targets expected base, head SHA equals verified head.
- Diff vs base contains only the expected change.
- Required CI green at that SHA; independent verdict recorded for that SHA.
- Mergeable and clean per repo rules.

## Stop conditions and report

Stop on: any failed gate, unexpected diff or head, conflicts needing rebase,
missing permission, or requested merge of a PR outside the verified run. Report:
per-PR status, SHAs, verdicts, what merged, what remains, and the exact blocker.

## Provenance

- Upstream project: Lauren Tan, `pstack` in `cursor/plugins` (MIT).
- Based on: `shipping` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/shipping.md
  and `babysit` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/babysit.md
- Rewrite: merged verify/land and babysit into one skill; generic `gh` stacked
  PRs; explicit patch-id re-check and wake discipline.
- Retrieved: 2026-12-26.
