---
name: research
description: Use when a question needs investigation from primary sources — delegate to a fresh background agent if available, cite every claim, and deliver a single Markdown note saved where the repo keeps notes.
---

# Research

Answer a question with a single cited Markdown file built from primary sources.
Prefer a fresh-context background agent so the main session stays free; if
delegation is unavailable, run the steps directly.

## Workflow

1. **Sharpen the question.** Restate what must be decided, what is in scope,
   and what would count as a sufficient answer. Note the date of research —
   facts drift.
2. **Delegate if possible.** Spawn a background agent with the question, the
   source constraints (primary sources only), and the output path. Give the
   deadline for a first result and how to report uncertainty.
3. **Search primary sources first.** Upstream repositories (README, source
   files, license files), official docs and specifications, release notes,
   and author statements. Use secondary write-ups and search snippets only as
   pointers to primary sources — label them as such and do not cite claims to
   them.
4. **Verify each claim at the source.** If a file or page was not actually
   read, do not pretend it was; record it under gaps. Note when search access
   is incomplete (for example login-gated code search) and say what claim
   rests on weaker evidence.
5. **Write one Markdown file** in the location the repo keeps notes (for
   example `docs/research/<topic>.md`, or a path the user names). Do not
   scatter findings across chat and files.
6. **Report back** with the file path and a three-line summary.

## Note structure

```markdown
# <Topic> — primary-source research
Date: YYYY-MM-DD · Research-only (what was and was not done)

## TL;DR verdict
<direct answer, bullets>

## Findings
<per-question sections or tables: claim → primary source URL>

## Gaps and unverified items
<what could not be confirmed, and why>

## Primary sources index
<every URL cited, grouped by owner/project>
```

## Citation rules

- Every non-obvious claim carries the URL of the exact file or page (pin to a
  commit or tag when permanence matters).
- Distinguish directly-read sources from descriptions of sources; say which
  files were read in full versus assessed from an index or summary.
- Never invent stars, version numbers, dates, or quotes. If unknown, omit or mark
  unknown.
- Record licenses for any repo whose material might be reused.
- State explicitly when no changes were made to the system (research-only).

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `research` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/research/SKILL.md
- Rewrite: generic delegation wording; added output structure, citation rules,
  and gaps section.
- Retrieved: 2026-12-26.
