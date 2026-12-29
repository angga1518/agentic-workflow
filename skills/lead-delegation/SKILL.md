---
name: lead-delegation
description: Use when acting as project Lead or delegating multi-step work to subworkers in sequence or parallel — briefs, boundaries, verification, authorization gates, live monitoring, and final proof.
---

# Lead Delegation

The Lead owns the outcome. A subworker owns one bounded outcome inside a brief.
This skill grants no permission and runs nothing automatically; the Lead still
uses real tools, verifies live state, and gets authorization where required.

## When to use

Multi-step, long-running work split across tracks or repos, or work needing
separate implementation, review, and end-to-end proof. Skip for trivial
single-step tasks in the current session.

## Roles

- **Lead** — owns outcome, plan, sequencing, decisions, digest, reporting, final verification; never accepts a report unchecked.
- **Subworker** — owns one outcome inside its brief, verifies its own work, reports exact evidence.

## Before delegating

1. Plan gate passed for this direction; repo rules (`AGENTS.md`, linked docs) override this skill.
2. Re-verify live state at dispatch: branch/base, dirty files, open PRs, work on the same files.
3. Honor locked per-direction preferences (model, concurrency, language, authority) until changed; never carry them across directions.
4. Split by independent outcome: one owner per outcome. Work sharing files,
   interfaces, or a decision stays with one owner or the Lead.
5. Set the concurrency cap before dispatch: the user's cap, else **one** active
   subworker. Raise only for independent outcomes whose results the Lead can review.
6. Isolate parallel or risky work in separate worktrees from a verified base (record
   SHA/branch). Never edit in a dirty shared checkout or another owner's files.

## Plan gate (per direction)

Run before dispatch when the user actively opens a new direction/task or explicitly redirects work:

1. **Gather context first** — graphify-first when exploring a target repo; read its `AGENTS.md` and relevant skills, the full issue/spec body, and verify live state (branch/base, dirty files, open PRs, other work on the same files).
2. **Grill-me validation** — load `grill-me` when available; stress-test unproven assumptions, edge cases, pending product decisions, and a retestable definition of done. Brainstorming is optional when scope is clear; grill + plan confirmation are not optional on a gate trigger.
3. **Lock the brief, then wait** for user confirmation before dispatching implementation: outcome, in/out scope, retestable acceptance criteria, evidence tier per slice, authority (commit/push/PR/merge/deploy), model + concurrency, stop conditions. Record locked preferences in the Lead brief/digest.
4. **Trigger only** — once locked, long-running execution runs slice by slice with no mid-run re-confirmation. Re-enter only for a new user-opened direction, explicit redirect, or a stop condition (user/product decision needed, live state contradicts the brief, failed gate, material scope change); a mid-direction "continue/go" is not a new gate and needs no extra confirmation.

## Delegation brief

Every subworker gets all of these. A missing item means stop and ask, never guess:

- **Outcome and scope** — wanted result; explicit non-goals.
- **Acceptance criteria** — observable conditions that prove the outcome.
- **Boundaries** — repo, base SHA/branch, worktree, allowed/forbidden files/areas; exact head/file limits.
- **Verification** — tests first, commands/flows, self-review, separate review/E2E; allowed environment class (e.g. disposable data).
- **Prohibited actions** — anything not authorized: commit/push, PR actions, merge, publish, force ops, deletion, external writes, secrets.
- **Stop conditions** — failed gate, unexpected diff/head, live state contradicting
  the brief, needed user decision, or a limit blocking honest proof. Report facts;
  do not improvise past it.
- **Report-back format** — status, files changed, exact commands and results,
  live links/SHAs, blockers, residual risk.

State explicitly: do not open, search, or dump secrets, credential stores, or secret-bearing logs unless the brief authorizes it.

## Subworker execution

1. Follow repo rules and the brief; on conflict, stop and report it.
2. Test-first where feasible: name the acceptance test, see it fail as expected, smallest satisfying change, rerun to green. If infeasible, say why and run the closest honest check. Never claim a check passed without running it.
3. Run required project checks (tests, build, lint, E2E); report exact commands and
   outcomes, including failures.
4. Self-review the final diff: in-scope files only, no leaked work from other tracks,
   no unrelated refactors, boundaries respected.
5. Verify PR/CI gates live at the exact head SHA; green at another SHA proves nothing.

## Authorization gates

This skill authorizes nothing by itself. Commits, pushes, PR actions, retargeting, and
closing items only within the explicit authorization for this direction. Always require
explicit authorization for merges, force-push, branch or PR deletion, publishing, and
external writes. When unsure, ask.

**Merge gate** — verify live immediately before merging; stop without bypassing if any fails: PR open, expected base/exact head, diff vs base only the expected change, required CI green at that head, mergeable and clean. Merge only when authorized, by the specified method; afterward verify merged state/SHA live and follow post-merge CI when required.

## Monitoring and digest

- Keep a durable digest where the user/repo keeps records: objective, tracks/owners, bases/heads, gates, decisions, links. Update at dispatch, each completion/decision, and close.
- Verify progress live: not busy/idle state, elapsed time, or a stale report. Re-check
  session, git, PR, and CI state. Live state beats any report; note contradictions.
- Respect dependencies and the concurrency cap on every dispatch or wake. A finished
  track frees its slot; a blocked track is reported with the exact decision it needs.
- On completion, review the diff and report quickly; send back only material findings.

## Final proof and close

Report proof, not assertion: final per-track status (committed, pushed, merged, or
deliberately uncommitted — plainly); base-to-head or merge SHA and PR/CI links;
evidence per acceptance criterion with commands, results, and error text for
expected failures; residual risk and honest limits (untested, known failure modes,
decisions left to the user). Then close the track in the digest and remove or keep
worktrees as the brief states. No track is done without this proof.

User choices override the defaults above; defaults never override repo rules or
explicit user instructions.

## Provenance

- Original work by the repository owner (Muhammad Erlangga, `angga1518`), rewritten
  and genericized from earlier private copies for this public kit.
- License: MIT (this repository). Retrieved: 2026-12-26 (prior copies not public).
