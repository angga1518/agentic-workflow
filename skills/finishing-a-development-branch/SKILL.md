---
name: finishing-a-development-branch
description: Use when implementation is complete and tests pass and the work must be integrated — merge locally, open a PR, or keep the branch — decided by the operator, with never-committed files protected.
---

# Finishing a Development Branch

The end of a branch is an operator decision, presented as a fixed menu —
not an automatic merge. For stacks of PRs, `shipping` owns the landing;
this skill is the single-branch end-game.

## Workflow

1. **Verify first.** Run the full test suite. If anything fails, report the
   failures and stop; do not offer integration options on a red suite.
2. **Inventory the workspace.** Detect linked-worktree vs normal checkout
   (`git rev-parse --git-dir` vs `--git-common-dir`). List uncommitted and
   untracked files separately — they are never cleanup collateral.
3. **Confirm the base branch** with the operator.
4. **Present the menu**, adapted to the checkout shape:
   - merge locally into the base,
   - push and open a PR,
   - keep the branch as-is.
   (Detached HEAD: PR or keep.)
5. **Execute only the chosen option**, within existing authorization:
   - Local merge → run tests on the *merged* result before any cleanup.
   - PR → push normally, create the PR with `pr-evidence`; copy deferred or
     parked findings into the PR description under a "Deferred items"
     heading; keep the worktree for iteration.
   - Keep → leave branch and worktree untouched.
6. **Clean up only what you own**: worktrees created for this task in
   declared locations, via plain `git worktree remove` followed by
   `git worktree prune`. Never `--force`.

## Hard rules

- Never delete never-committed files by any route (`rm`, `git clean`,
  `git stash`, `git restore`, forced worktree removal). Discard happens only
  on the operator's explicit, typed confirmation.
- Cleanup refused, or uncommitted files present: stop and ask
  (commit / move / delete / leave). No answer means leave them.
- A failing merged result stops everything; report, do not paper over.
- A rejected push means investigate the cause. Force-push only on explicit
  request.
- Integration is the operator's decision even when the work is green.

## Stop conditions

- Base branch moved under the work: report the divergence instead of
  merging blind; rebasing needs its own authorization.
- The menu's right option is unclear: default to "keep the branch" and ask.

## Provenance

- Upstream project: `obra/superpowers` (MIT, © 2025 Jesse Vincent).
- Based on: `finishing-a-development-branch` —
  https://github.com/obra/superpowers/blob/main/skills/finishing-a-development-branch/SKILL.md
- Rewrite: menu generalized (upstream directory names and verbatim menu
  text dropped); never-committed-file guard and owned-worktree cleanup kept
  as the core safety rules; stacks explicitly delegated to this repo's
  `shipping` and `pr-evidence`.
- Retrieved: 2026-12-26.
