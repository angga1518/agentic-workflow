---
name: brainstorming
description: Use when intent is unclear or the work is new or creative — a feature, component, behavior change, or anything not yet decided — and a design needs the user's approval before anything is built.
---

# Brainstorming

Find out what the user actually wants and why before building. The deliverable
of this skill is an approved design, not code.

## When to use

- The request is new, open-ended, or behavior-changing.
- Two reasonable interpretations would lead to different work.
- The user asks to explore, design, or think something through first.

## When to skip

- Everything that matters is already decided in the request.
- A standalone change with obvious defaults and a diff small enough to show
  in one message: show it, get approval, build it — no design doc, no plan.
- The user explicitly opts out of questions. Record the opt-out; it does not
  extend to later, larger decisions.

## Workflow

1. **Check what is already known.** Read the code and context first. Never ask
   a question the project already answers.
2. **Ask one specific question at a time.** Play your understanding back in
   short chunks (roughly 200–300 words) and confirm before moving on.
3. **Investigate where useful.** A throwaway spike needs explicit approval
   and its output does not become product code without passing this gate.
4. **Lay out 2–3 concrete approaches** with trade-offs and one recommendation.
5. **Write the design down**, proportional to size: a short note in the
   message for small changes, a spec file where the repo keeps specs for
   larger ones. Work bigger than one session belongs on a `wayfinder` map;
   link to it instead of duplicating detail.
6. **Get explicit approval** of the design (or a chosen approach) from the
   user. Until then, do not build: no product code, scaffolding, installs, or
   implementation-skill invocation.
7. **Hand off.** Next step is `writing-plans` for a sized design, or
   `wayfinder` tickets when the work is multi-session.

## Stop conditions

- The user rejects every approach: iterate approaches, do not start building
  the least-bad one.
- Scope keeps growing during questions: stop and propose a `wayfinder` map.
- The design is approved but a key decision is still open: name it as an
  explicit assumption or a decision ticket; do not bury it in the design.

## Provenance

- Upstream project: `obra/superpowers` (MIT, © 2025 Jesse Vincent).
- Based on: `brainstorming` —
  https://github.com/obra/superpowers/blob/main/skills/brainstorming/SKILL.md
- Rewrite: approval gate restated in plain language; visual-companion server,
  telemetry, platform scripts, and the builder-check subagent dropped;
  cross-links to this repo's `wayfinder` and `writing-plans`.
- Retrieved: 2026-12-26.
