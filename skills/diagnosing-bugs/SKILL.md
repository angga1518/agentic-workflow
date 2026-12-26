---
name: diagnosing-bugs
description: Use when debugging a failure, regression, or broken behavior — build a tight red-capable feedback loop first, then reproduce, minimise, rank falsifiable hypotheses, instrument one variable, and add a regression test before the fix.
---

# Diagnosing Bugs

Find the cause with evidence, not guesses. Build a feedback loop before forming
theories, and do not edit production code until the cause is confirmed.

## Hard gate

**No red-capable command, no Phase 2.** Phase 1 ends only when you have a command
that:

- asserts the user's exact reported symptom (not an adjacent failure),
- runs deterministically and fast enough to repeat,
- is runnable by the agent without human steps,
- has been run once and its failing output shown.

If no such loop exists, build one (test, script, `curl`, reproduction) and say
what is missing until you can.

## Phase 1 — Build the loop

1. Read repo instructions and domain docs for the affected area.
2. Find or write the smallest reproduction that shows the symptom.
3. Run it and capture the exact failure output. Show it before continuing.
4. If the symptom cannot be reproduced, stop and report what you tried and what
   information you need.

## Phase 2 — Reproduce and minimise

- Confirm the reproduction matches the reported conditions (inputs, flags,
  environment, data shape).
- Remove elements one at a time while the failure persists; keep only what is
  load-bearing. A minimal repro is faster to reason about and becomes the test.

## Phase 3 — Rank hypotheses

List 3–5 candidate causes, each **falsifiable**: state what observation would
prove or disprove it. Order by likelihood × ease of checking. Share the list
with the user when the bug is ambiguous or costly to investigate.

## Phase 4 — Instrument one variable

- Test hypotheses one at a time, most likely first.
- Add targeted, tagged logs (`[DBG:tag]`) or assertions; avoid broad logging
  and avoid changing behavior while measuring.
- Record what each result rules in or out. Discard disproven hypotheses.

## Phase 5 — Regression test before the fix

- Add a test at a correct seam that fails for the confirmed cause.
- If no correct seam exists, document that fact and use the closest honest
  check; do not fake a seam that couples to internals.
- Confirm the test is red before touching the fix.

## Phase 6 — Fix, verify, clean up

1. Apply the smallest fix targeting the confirmed cause.
2. Re-run the regression test, relevant tests, and the original reproduction.
3. Remove debug instrumentation and throwaway files.
4. State the confirmed cause (and rejected hypotheses when useful) in the
   commit message or PR body, with before/after output.

## Stop conditions

- Gate not met → report and ask, do not theorise in code.
- Two plausible causes remain after reasonable instrumentation → report both
  with evidence and ask for direction.
- Fix requires widening scope, changing the spec, or touching a protected
  system → stop and ask.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `diagnosing-bugs` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md
- Rewrite: condensed into six phases; the red-capable gate, hypothesis ranking,
  and regression-before-fix rules restated with generic wording.
- Retrieved: 2026-12-26.
