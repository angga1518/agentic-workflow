---
name: pr-evidence
description: Use when opening or updating a pull request — write the body with mandatory Before/After Evidence and Merge Danger sections, plus scope and checks run.
---

# PR Evidence

A PR body must let a reviewer see that the change works and what could go wrong
if it merges. Lead with the template; never open a PR with only a title.

## Body template

```markdown
## What and why
<one paragraph: problem, change, link to ticket/spec>

## Evidence
### Before
<failing test output, broken behavior, or screenshot — at base>
### After
<passing run, live result, or screenshot — at the PR head SHA>

## Merge danger
- Door: one-way / two-way
- Blast radius: <what breaks or must be coordinated if this is wrong>

## Scope
<files/areas touched; explicit non-goals>

## Checks run
- <command> → <result>
```

## Evidence rules

- **Before** shows the problem existed: failing test, error response, or a
  screenshot/capture of the wrong behavior.
- **After** shows it fixed at the exact PR head SHA. Include the SHA.
- Evidence is tiered — prefer what you can observe over what you infer:
  1. Screenshot, live artifact, or actual API response.
  2. Test/command output (paste the decisive lines and the exit status).
  3. Typecheck/lint/build output.
  4. Code reading — never sufficient alone for a behavior claim.
  Execution output ranks below screenshots/live captures when a UI is involved.
- "Tests pass" without a command and output is not evidence.
- If a check could not run, say so under Checks run with the reason.

## Merge danger

State whether the change is a **one-way door** (hard to reverse: migrations,
published contracts, data deletion, force operations) or a **two-way door**
(easily reverted code change), and the **blast radius** (services, users, or
teammates affected if it is wrong). Flag any required deploy order or
follow-up.

## Rules

- Keep the body current after review fixes: re-run evidence at the new head and
  update the After section and SHA. Stale evidence is a defect.
- Describe what the diff actually does; no aspirational claims.
- Link the ticket with closing keywords only when the PR should close it.
- Keep it short — paste decisive lines, link to full logs.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `pr` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md
- Rewrite: restated template and evidence tiering in generic terms; branch
  naming and product specifics removed.
- Retrieved: 2026-12-26.
