---
name: change-review
description: Use when reviewing a diff, branch, commit, or working tree on two independent axes — Standards and Spec — with fresh-context reviewers, reporting findings side by side without reranking.
---

# Change Review

Review a change along two axes that must not mask each other: **Standards**
(does it follow documented engineering standards?) and **Spec** (does it do
what the task asked, no more and no less?).

## Scope selection

Determine the exact diff under review and state it:

- `working tree` — uncommitted changes vs `HEAD`.
- `staged` — index vs `HEAD`.
- `commit <sha>` — one commit.
- `<base>..HEAD` — branch range (for a PR, use the base branch/merge-base).

## How to run

Launch two read-only reviewers with **fresh context** (separate subagents when
available; otherwise two sequential passes that do not see each other's notes).
Each gets: the scope, repo instructions, and the spec or ticket text when one
exists. Reviewers report findings only — they do not edit files, run fixes, or
re-run the whole test suite.

### Axis 1 — Standards

- Read the repo's documented standards (`AGENTS.md`, style guides, lint
  configs, architecture docs). **Repo rules override generic baselines.**
- Where docs are silent, use a conventional smell baseline (long functions,
  duplicated logic, unclear names, hidden coupling, error handling gaps) and
  label those findings as baseline, not violations.
- Flag missing or inadequate tests for changed behavior, and security-sensitive
  handling (secrets, input validation, authz boundaries) as high priority.

### Axis 2 — Spec

- Missing or partial implementation: requirements in the spec/ticket absent
  from the diff. **Quote the exact spec line** for each finding.
- Scope creep: changes that are not required and expand risk.
- Wrong-looking implementation: code that contradicts the spec even if tests
  pass.
- When no written spec exists, derive the intended behavior from the branch
  description, commit messages, and linked tickets, and say that you did so.

## Reporting

- Present both axes **side by side** and deliberately do not merge or rerank
  them — the reader decides which matters.
- Each finding: severity, file:line, problem, why it matters, suggested fix in
  one line. Skip praise and style nits the linter already enforces.
- If an axis has no findings, say "no findings" explicitly.
- State what was reviewed (scope, base/head SHAs) and what was not.

## Limits

- Reviewers do not prove runtime behavior; pair with `evidence-gate`.
- Read-only: fixes happen after the user approves specific findings, then a new
  review runs on the updated change.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `code-review` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md
- Rewrite: genericized scope options, repo-override rule, read-only constraints,
  and reporting format; no product-specific agents.
- Retrieved: 2026-12-26.
