---
name: evidence-gate
description: Use before claiming any task is done, fixed, or passing — require fresh, command-level evidence from the real artifact at the current head, and report failures verbatim.
---

# Evidence Gate

No "done" without proof. Before reporting completion, run the check that proves
each claim and read its actual output. Memory, a previous run, or "it compiles"
is not evidence.

## The gate

For every claim you intend to make, answer all five:

1. **Claim** — what exactly are you asserting? ("The retry test passes.",
   "PR #12 is mergeable.", "The endpoint returns 422 for bad input.")
2. **Command** — what single command or live check proves it?
3. **Fresh** — did you run it after the last relevant change, at the current
   head SHA? If not, run it now.
4. **Output** — what did it print? Read exit status and the relevant lines.
5. **Match** — does the output prove the claim, or only something adjacent?

If any answer is missing, the claim is not verified.

## Evidence tiers

Prefer higher tiers; state the tier when it matters.

| Tier | Example | Proves |
|---|---|---|
| 1 | Screenshot / live artifact / actual API response | The user-visible behavior |
| 2 | Test or script output at the current head | The checked behavior under test |
| 3 | Typecheck, lint, build output | Static correctness only |
| 4 | Reading the code or diff | Intent, not runtime behavior |

A lower tier cannot prove a higher-tier claim. "It typechecks" never proves the
feature works.

## Required in every completion report

- The exact commands run and their results (pass **or** fail).
- The commit SHA or working-tree state the evidence applies to.
- Any claim you could not verify, and why.
- Known limits: what was not tested, expected failures, residual risk.

## Stop and say so when

- A command fails: report the failure text, do not soften or omit it.
- A check could not run (missing dependency, credential, service): say so
  explicitly; do not substitute a weaker check silently.
- Evidence is stale: a commit, rebase, or merge happened after the run.
- You are tempted to write "should work", "probably", or "seems to".

## Reporting failures

State what failed, the command, the relevant output, and what you tried. Do
not mark an item complete, move it to done, or merge around a red gate.

## Provenance

- Upstream projects: Lauren Tan, `pstack` in `cursor/plugins` (MIT);
  `obra/superpowers` (MIT).
- Based on: pstack `principle-prove-it-works` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md;
  superpowers `verification-before-completion` —
  https://github.com/obra/superpowers/blob/main/skills/verification-before-completion/SKILL.md
- Rewrite: merged into one done-gate with five-point checklist, evidence tiers,
  and reporting rules.
- Retrieved: 2026-12-26.
