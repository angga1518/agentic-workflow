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

- **Lead** — owns outcome, plan, sequencing, user decisions, the durable digest,
  reporting, and final verification; never accepts a report as proof unchecked.
- **Subworker** — owns one independent outcome end to end inside its brief, verifies its own work, reports exact evidence.

## Before delegating

1. Read repo instructions (`AGENTS.md` and linked docs); repo rules override this skill.
2. Verify live state: branch/base, dirty files, open PRs, existing work on the same files.
3. Resolve user preferences once per direction — models per role, concurrency cap,
   language, and authority to commit, push, open PRs, comment, merge — and record
   them in the brief/digest. Honor until changed; never carry them across directions.
4. Split by independent outcome: one owner per outcome. Work sharing files,
   interfaces, or a decision stays with one owner or the Lead.
5. Set the concurrency cap before dispatch: the user's cap, else **one** active
   subworker. Raise only for independent outcomes whose results the Lead can review.
6. Isolate parallel or risky work in separate worktrees from a verified base (record
   SHA/branch). Never edit in a dirty shared checkout or another owner's files.

## Delegation brief

Every subworker gets all of these. A missing item means stop and ask, never guess:

- **Outcome and scope** — wanted result; explicit non-goals.
- **Acceptance criteria** — observable conditions that prove the outcome.
- **Boundaries** — repo, base SHA/branch, worktree, allowed/forbidden files or
  areas; exact head or file limits where they apply.
- **Verification** — tests to write first, commands/flows to run, self-review,
  separate review or E2E; allowed environment class (e.g. disposable data only).
- **Prohibited actions** — anything not authorized: commit, push, PR actions, merge,
  publish, force operations, deletion, external writes, secret access.
- **Stop conditions** — failed gate, unexpected diff/head, live state contradicting
  the brief, needed user decision, or a limit blocking honest proof. Report facts;
  do not improvise past it.
- **Report-back format** — status, files changed, exact commands and results,
  live links/SHAs, blockers, residual risk.

State explicitly: do not open, search, or dump secrets, credential stores, or secret-bearing logs unless the brief authorizes it.

## Subworker execution

1. Follow repo rules and the brief; on conflict, stop and report it.
2. Test-first where feasible: name the acceptance test, see it fail for the expected
   reason, make the smallest satisfying change, rerun to green. If not feasible, say
   why and run the closest honest check. Never claim a check passed without running it.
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

**Merge gate** — verify live immediately before merging; stop without bypassing if
any fails: PR open, expected base and exact head; diff vs base is only the expected
change; required CI green at that head; mergeable and clean. Merge only when
authorized, by the specified method. Afterward verify merged state and merge SHA
live; follow post-merge CI to completion when required.

## Monitoring and digest

- Keep a durable digest where the user or repo keeps records: objective, tracks and
  owners, bases/heads, gates, decisions, links. Update at dispatch, each completion
  or decision, and close.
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
