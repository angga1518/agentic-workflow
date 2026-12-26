---
name: domain-modeling
description: Use when discussing codebase terminology, writing or editing a CONTEXT.md glossary, or recording an ADR — actively sharpen the domain model while designing, not just reading it for vocabulary.
---

# Domain Modeling

Build and sharpen the project's domain model while designing: challenge
terms, invent edge-case scenarios, and write the glossary and decisions
down the moment they crystallize. (Merely reading `CONTEXT.md` for
vocabulary is a one-line habit any skill can do; this skill is for when the
model itself is changing.)

## File structure

Most repos have a single context: a root `CONTEXT.md` glossary and
`docs/adr/` for decisions. If a `CONTEXT-MAP.md` exists at the root, the
repo has multiple contexts; the map points to each context's own
`CONTEXT.md` and ADR folder. Create files lazily — `CONTEXT.md` when the
first term resolves, `docs/adr/` when the first ADR is needed. Follow the
repo's existing layout if it differs.

## During the session

- **Challenge against the glossary.** When the user uses a term that
  conflicts with `CONTEXT.md`, call it out immediately: "Your glossary
  defines X as A, but you seem to mean B — which is it?"
- **Sharpen fuzzy language.** When a term is vague or overloaded, propose a
  precise canonical term: "Do you mean the Customer or the User? Those are
  different things." One concept, one name.
- **Discuss concrete scenarios.** Stress-test relationships with specific
  cases that probe edge boundaries between concepts, forcing precision.
- **Cross-reference with code.** When the user states how something works,
  check whether the code agrees. Surface contradictions with evidence.
- **Update `CONTEXT.md` inline.** When a term resolves, write it now — do
  not batch. It is a glossary and nothing else: no implementation details,
  no specs, no decision records (those are ADRs).

## Offer ADRs sparingly

Create an ADR only when all three hold:

1. **Hard to reverse** — changing the mind later is meaningfully costly.
2. **Surprising without context** — a future reader would wonder why.
3. **A real trade-off** — genuine alternatives existed and one was picked
   for specific reasons.

If any is missing, skip the ADR. Keep the entry short: context, decision,
alternatives rejected, consequences.

## Stop conditions

- The repo has no glossary convention and the user does not want one: agree
  terms in the conversation record instead; do not impose files.
- A term dispute is really a product decision: route it to `grill-me` or a
  `wayfinder` decision ticket rather than settling it by assertion.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `domain-modeling` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/SKILL.md
- Rewrite: kept the glossary/ADR discipline and the three-part ADR test;
  upstream format-file references replaced with inline guidance (format
  files not vendored); single- vs multi-context layout kept generic.
- Retrieved: 2026-12-26.
