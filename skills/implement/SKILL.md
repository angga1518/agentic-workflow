---
name: implement
description: Use when building a single ticket or implementing a whole spec — drive tdd at agreed seams, and for a spec use a task graph with fresh implementer subagents, one integration branch, and a closing review.
---

# Implement

Build working, verified code. Two modes: **ticket** for one change, **spec** for
a plan that spans several tickets.

## Setup (both modes)

1. Read repo instructions (`AGENTS.md` and linked docs). Repo rules win.
2. Verify live state: current branch, base SHA, dirty files, open PRs.
3. **Isolation.** Detect whether you are already in a linked worktree
   (`--git-dir` differs from `--git-common-dir`; beware submodules) — do not
   nest worktrees. Prefer the harness's native worktree tool when one exists;
   fall back to `git worktree add`. For a project-local worktree directory,
   verify it is git-ignored first (add and commit the ignore entry if not).
   Verify the new worktree's base equals the recorded base SHA; stop on
   divergence.
4. Agree the seams under test before writing code. Use `tdd` at those seams.
5. Know the checks: typecheck, lint, single test file, full suite, and any repo
   gate script. Run a cheap baseline check before the first edit and report
   pre-existing failures instead of proceeding past them silently. Run a
   single test often; run the full suite at the end.

## Mode A — Ticket

1. Restate the ticket's acceptance criteria as observable checks.
2. For each check, run the test first and watch it fail for the right reason.
3. Write the smallest implementation that passes; rerun.
4. Typecheck and run the relevant single tests after each cycle.
5. Commit in coherent steps with a message stating intent and evidence.
6. Review the session's commits with `change-review`; commit fixes on top.
7. Report with `evidence-gate`.

## Mode B — Spec

Use for a written spec or a `wayfinder` frontier that spans multiple sessions.

1. **Prepare one integration branch** from a verified base (or follow the
   repo's stacked-PR convention when history reviews are required).
2. **Build the task graph.** Break the spec into tracer-bullet tickets, each
   sized for one fresh context window, with explicit blocking edges. Confirm
   granularity with the user when it is ambiguous.
3. **Optionally explore once.** Run a single exploration pass and save notes
   outside the repo as pointers for all implementers, rather than making every
   implementer repeat discovery.
4. **Dispatch per frontier ticket.** Each fresh implementer gets: its ticket,
   pointers to the spec and shared notes, its own worktree and branch off the
   verified base, a requirement to merge the latest integration tip before
   reporting, and the checks to run. Implementers communicate through context
   pointers, not pasted history.
5. **Merge via one owner.** A merger step (the Lead or a dedicated subagent)
   lands each completed ticket onto integration in dependency order and
   re-runs the integration checks. Newly unblocked tickets feed the next
   frontier dispatch, bounded by the concurrency cap.
6. **Close with review.** Run `change-review` against the full integration
   diff, send material findings to one fix pass, and re-verify.
7. **Open a draft PR** when the tracker closes via PRs, including evidence and
   the ticket list. Mark ready only after the full suite passes at the head.

## Rules

- One owner per file or outcome at a time; isolated worktrees for parallel work.
- Implementers never merge each other's branches or touch the integration
  branch directly.
- Keep stateless communication: pass paths, SHAs, and ticket links; never rely
  on a subagent's memory of the conversation.
- If a ticket is blocked, ambiguous, or contradicts the spec, stop and ask
  rather than inventing scope.
- Do not refactor outside the ticket; note follow-ups instead.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `implement` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/implement/SKILL.md
  and `implement-spec` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md
- Also based on (isolation guards only): superpowers `using-git-worktrees` —
  https://github.com/obra/superpowers/blob/main/skills/using-git-worktrees/SKILL.md
  (MIT). Folded into Setup; no standalone twin skill.
- Rewrite: both modes merged into one skill; generic worktree/branch language;
  stacked-PR convention noted as a repo option; cross-references to this repo's
  `tdd`, `change-review`, and `evidence-gate`.
- Retrieved: 2026-12-26.
