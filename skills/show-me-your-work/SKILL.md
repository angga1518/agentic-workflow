---
name: show-me-your-work
description: Use during long, unattended, or multi-step runs — keep an append-only TSV decision trail with pointer evidence, never rewrite history, and audit the log at the end.
---

# Show Me Your Work

Make the run auditable. One append-only TSV row per decision: what was decided,
why, what proves it, and what happened. The trail is how a reviewer (or a
future session) checks the work without replaying the whole transcript.

## The trail

Start from `templates/work-trail.tsv`. One file per run, stored off the repo or
in the location the user designates (never commit it unless asked).

Columns (tab-separated, one header row):

| Column | Meaning |
|---|---|
| `ts` | UTC timestamp, ISO 8601 |
| `phase` | Short stage label (e.g. `survey`, `fix-2`, `verify`) |
| `decision` | What was chosen or learned, one sentence |
| `why` | Justification or hypothesis |
| `evidence` | **Pointer only**: SHA, PR/issue number, `file:line`, command, or artifact path |
| `result` | `kept`, `discarded`, `verified`, `superseded`, or `blocked` |

Rules:

- **Append only.** Never edit or delete earlier rows.
- **Correct by superseding.** A wrong call gets a new row with
  `result=superseded`; history stays intact.
- **Evidence is a pointer, never prose.** If a row needs a paragraph, the
  paragraph belongs in a commit, PR, or ticket that the row links to.
- **One row per decision**, not per tool call. Routine reads don't need rows.
- A discarded hypothesis is still a row — it prevents someone repeating it.

## When to keep one

- Autonomous or unattended runs (pair with `autonomous-run`).
- Multi-session work where a later session must trust earlier conclusions.
- Any task where the user asks "how do you know?" and the answer spans steps.

## End-of-run audit

1. **Audit the log against the transcript.** Every row's evidence pointer must
   exist and support the decision; every major decision in the run should have
   a row. Fix discrepancies by appending correction rows, not edits.
2. **Cross-model review.** When another model or vendor is available, have it
   review the trail and diff adversarially (it did not do the work). Keep only
   findings backed by a pointer that can be checked.
3. **Report with an Attention section.** List for the user: unverified rows,
   superseded decisions that still leave residue, and anything the reviewer
   flagged but you did not resolve.
4. Pair with `evidence-gate` before declaring the run done.

## Provenance

- Upstream project: Lauren Tan, `pstack` in `cursor/plugins` (MIT).
- Based on: `show-me-your-work` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/show-me-your-work/SKILL.md
- Rewrite: column definitions and append-only rules restated; template added at
  `templates/work-trail.tsv`; cross-model review kept optional per available
  models.
- Retrieved: 2026-12-26.
