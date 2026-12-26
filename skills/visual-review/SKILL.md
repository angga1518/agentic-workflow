---
name: visual-review
description: Use when the user requests a visual walkthrough of a PR, branch, commit, or working-tree diff — produce an interactive visual recap (file tree, annotated key diffs) after the PR opens, at the end of the Review and Ship phase.
---

# Visual Review

Turn a diff into a walkable visual recap so a human reviewer can follow the
change without spelunking hunks. This happens **after the PR exists** — it is
the last step of the Review and Ship phase, before handoff/merge decision.
It needs a visual-recap/MDX preview capability in the harness; if none is
available, say so and fall back to a written walkthrough. Never fake the
preview.

## Workflow

1. **Resolve the comparison exactly.** For a PR: its real base and head,
   including the parent branch of a stacked PR. For a branch: from its merge
   base with the intended target. For a commit: that commit. Include
   uncommitted edits only when requested, distinguishing staged, unstaged,
   and relevant untracked files. A cross-repo recap gets one comparison per
   participating repository.
2. **Read the changed paths and hunks.** Follow the reviewer's path through
   the change; use surrounding source to explain callers. Label inferred
   effects as inferred; separate source evidence from executed checks.
3. **Open with the most informative comparison.** Include the changed-file
   tree and annotated excerpts of the key diffs. Derive every field name,
   endpoint, and path from source — never invent contract details.
4. **Redact before writing any block:** credential values, customer or
   transaction identifiers, personal paths, and preview/bridge tokens.
5. **Create the recap in a temporary directory** unless the user requests a
   repo artifact. Validate it and open the interactive preview with the
   harness's local-files workflow. Report the source folder and exactly
   what was verified. Keep bridge tokens out of Git and out of PR comments.

## Choose the lens from the diff

- **UI-visible change:** affected route/screen and before/after states;
  trace through hooks/state/shared components. Mark reconstructed
  wireframes as reconstructed, not observed.
- **API contract change:** request/response fields, handler, callers on both
  sides; call out contract halves with no diff supplied.
- **Persistence/migration:** schema change, data flow, backfill/rollback
  story, affected queries.
- **Config/infra change:** what each setting does, blast radius, how to
  roll back.
- **Docs/skills/instructions change:** what a user/agent installs or invokes,
  discovery files changed, before/after commands and observable result.
- **Linked frontend/backend PRs:** connect the frontend request to the
  backend handler using verified method, path, and payload fields.

## Stop conditions

- Base/head cannot be resolved unambiguously: ask which comparison is wanted
  instead of guessing a target branch.
- The diff is huge: recap the key hunks and say what was intentionally
  omitted; do not produce a shallow list of every file.

## Provenance

- Based on the owner's team visual-review practice (private playbook, not
  linked publicly): comparison resolution, lens selection, redaction, and
  temporary-artifact rules generalized from it. The interactive MDX
  preview workflow follows the visual-recap local-files pattern the owner
  uses in practice (external tooling, not vendored here).
- Original rewrite by the repository owner (Muhammad Erlangga). MIT (this
  repository). Retrieved: 2026-12-26.
