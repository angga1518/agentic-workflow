---
name: playwright-web-automation
description: Use when creating, modifying, reviewing, or debugging Playwright web automation — reuse the project's page objects, fixtures, and auth mechanism; choose stable locators; investigate failures with evidence instead of masking them.
---

# Playwright Web Automation

Follow the project's established automation patterns. When they conflict
with anything here, the project's patterns win — this skill fills gaps, it
does not introduce a rival style.

## Before making changes

1. Understand the scenario and the expected behavior first.
2. Inspect the existing project structure and implementation.
3. Reuse existing page objects, fixtures, utilities, and test data; do not
   introduce a new pattern when one exists.
4. Do not assume product behavior that is not provided or documented. Ask,
   or record the assumption in the test name/report.

## Implementation

- Follow the existing project structure; keep page objects focused on one
  feature or responsibility.
- Keep tests independent of each other whenever possible.
- Reuse the project's authentication / storage-state mechanism. Do not
  perform a UI login unless login itself is the scenario under test.
- No unrelated changes; do not modify product behavior to make a test pass
  without flagging it as a product decision.

## Locator strategy

Prefer, in order, unless the project documents its own convention:

1. Role + accessible name (`getByRole`, `getByLabel`) — closest to the user.
2. Visible text (`getByText`) for stable, user-facing copy.
3. The project's test-id attribute, when the project uses one consistently.
4. CSS/XPath only as a last resort, anchored to stable structure — never
   generated class names, nth-of-type chains, or positions that shift when
   siblings change.

When a locator has to change, change it in the page object, not scattered
through tests.

## Debugging failures and flakes

1. Reproduce with the single test first; read the failure at face value
   before hypothesizing.
2. Capture the project's standard evidence (trace, screenshot, video) and
   read it — the failing assertion is usually visible there.
3. Decide explicitly: is the test wrong, the product wrong, or the
   environment? Fix that layer. Masking a failure with retries, sleeps, or
   weakened assertions without evidence is not a fix.
4. For flakes: report the flake with its evidence and frequency instead of
   silently retrying until green. A quarantined test with a paper trail is
   honest; a green-by-retry test is not.

## Validation

After implementation: run the relevant Playwright test, review the result,
investigate failures, re-run after the fix, and report what changed plus
the validation result (which tests, pass/fail counts, evidence location).
On a low-resource host, run the single relevant spec first, not the whole
suite.

## Scope

Do not create duplicate page objects, fixtures, utilities, or auth
mechanisms when existing ones can be reused. For ambiguous or impactful
changes, explain the proposed approach before modifying files.

## Provenance

- Based on the owner's team QA practice pattern (private playbook, not
  linked publicly), rewritten generic for this public kit: project-specific
  test-management workflow and reference files dropped; locator priority
  and debugging discipline distilled from that practice.
- Original rewrite by the repository owner (Muhammad Erlangga). MIT (this
  repository). Retrieved: 2026-12-26.
