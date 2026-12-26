---
name: tdd
description: Use when writing or changing code through red-green-refactor — test only at agreed seams, watch each new test fail first, write only enough code to pass, and keep slices vertical.
---

# TDD

Red before green. Tests are written at **seams agreed with the user** before
implementation, and each cycle is one failing test followed by only enough code
to pass it.

## Before the first cycle

1. Read repo instructions and domain docs (glossary, ADRs) for terminology.
2. Identify the seams — the public behaviors worth testing. Confirm them with
   the user when the choice is non-obvious. Prefer existing seams over new ones.
3. Know the test command for a single test file and for the full suite.

## The cycle

1. **Red.** Write one test for one behavior at an agreed seam. Run it. Confirm
   it fails for the expected reason (assertion, not import or syntax error).
2. **Green.** Write the smallest production change that makes it pass. No
   speculative generality, no unrequested fields or branches.
3. **Rerun.** The new test and the existing relevant tests pass.
4. **Next slice.** Choose the next smallest observable behavior and repeat
   vertically — each cycle adds a test and just enough implementation.

One test → one implementation per cycle. Do not write a batch of tests first
and then implement.

## Bug fixes

If a bug has a cheap local test seam: write a failing test that reproduces the
symptom first, then fix. If no correct seam exists, say so explicitly and use
the closest honest verification (`diagnosing-bugs` covers finding the seam).

## Anti-patterns

- **Implementation-coupled** — asserting private calls, internal state, or
  exact call order instead of observable behavior.
- **Tautological** — the test recomputes the expected value with the same logic
  as production code; it can never disagree.
- **Mock drift** — mocks that no longer match the real collaborator, so tests
  pass while the integration fails.
- **Horizontal slicing** — writing all tests for a layer, then all code; no
  feedback until the end.

## Refactoring

Refactor only after green; keep behavior identical. Larger cleanup is deferred
to the `change-review` pass so the red-green loop stays small. If a refactor
requires changing tests, that is a new cycle.

## Reporting

Report tests added, the first failing output, the passing output, and any seam
you could not test with the reason. Never claim a test passes without running
it at the current head.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `tdd` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md
  with the bug-fix stance from pstack `tdd` (README:
  https://github.com/cursor/plugins/blob/main/pstack/README.md).
- Rewrite: condensed Matt's base; added the explicit bug-fix rule; generic
  seam language.
- Retrieved: 2026-12-26.
