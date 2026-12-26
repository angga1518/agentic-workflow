---
name: writing-plans
description: Use when a spec or requirements exist for a multi-step task and implementation is about to start — write a bite-sized plan an implementer can execute without your conversation context.
---

# Writing Plans

A plan is for an implementer who has seen neither the codebase nor this
conversation. Every path, signature, and expected result is written down.

## Workflow

1. **Map the file structure first**: which files are created, modified, or
   tested by this plan, and why.
2. **Write the header** (see `templates/implementation-plan.md`): goal,
   architecture sketch, spec path, global constraints, and review focus —
   the things a reviewer should pay attention to, and what is out of scope.
3. **Break the work into bite-sized tasks.** Each task lists:
   - exact file paths (create / modify / test),
   - interfaces: what it consumes and produces, with exact signatures,
   - checkbox steps in test-first order: write the failing test → run it and
     expect FAIL → implement the exact signature → run and expect PASS →
     commit.
4. **One reasonable action per step.** If a step needs interpretation, split
   it or spell the decision out.
5. **Self-review before handing over**: spec coverage (every requirement maps
   to a task), placeholder scan (no TBD, no "handle edge cases"), signature
   consistency across tasks, proportion to the spec.
6. **Save where the repo keeps plans** (user preference overrides any default
   path) and present it for review.
7. **Leave the executor choice open**: fresh subagents per task
   (`implement` Mode B) or inline execution — recommend one with a reason,
   but the user, or an already-agreed pipeline, decides.

## Rules

- A plan longer than the code it describes has written the code instead.
  Shrink it: decisions written twice are written nowhere.
- No lines that decide nothing. "TBD", "appropriate handling", and "add
  tests" without names are placeholders, not plan steps.
- Self-review is done by the plan's author. Do not spawn a reviewer to do
  the author's checklist.
- Wait for the human's plan review before implementation starts, unless
  execution was already authorized with the spec.

## Stop conditions

- The plan exposes a spec gap or an undecided question: stop and send it back
  to `brainstorming` or as a `wayfinder` decision ticket. Do not invent the
  missing decision inside a task step.
- File structure cannot be mapped yet: the next step is exploration, not a
  plan with guessed paths.

## Provenance

- Upstream project: `obra/superpowers` (MIT, © 2025 Jesse Vincent).
- Based on: `writing-plans` —
  https://github.com/obra/superpowers/blob/main/skills/writing-plans/SKILL.md
- Rewrite: header/task format generalized; upstream workspace paths, script
  references, and mandated sub-skill invocation stripped; executor choice
  left open and cross-linked to this repo's `implement` modes; template
  extracted to `templates/implementation-plan.md`.
- Retrieved: 2026-12-26.
