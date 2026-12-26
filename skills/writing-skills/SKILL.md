---
name: writing-skills
description: Use when creating or editing a skill — make the description a trigger only, match the guidance form to the failure type, and test the wording against a baseline before trusting it.
---

# Writing Skills

A skill is process documentation an agent acts on under pressure. Write it
like code: baseline failure first, minimal guidance, retest. Scale the
testing to the host — this repo runs on small machines.

## Description rules

- Frontmatter carries `name` and `description` only. Name: lowercase
  letters, digits, hyphens; matches the directory.
- The description says **when** to use the skill ("Use when …"), never a
  summary of its workflow. An agent that reads a workflow summary follows
  the summary instead of reading the skill.
- One distinct trigger per skill. If two descriptions could both fire, the
  skills overlap — merge or sharpen the triggers (see `REFERENCES.md`).

## Match the form to the failure

| Failure type | Guidance form |
|---|---|
| Discipline violation under pressure | Prohibition + named rationalizations + red flags |
| Wrong output shape | Positive recipe: exact sections/order, example |
| Missing field or step | Structural slot in a template or checklist |
| Conditional behavior | Branch on an observable predicate, stated explicitly |

No nuance clauses: every rule must be checkable from observable state.
"If appropriate" is not a rule.

## Test discipline (scaled)

1. **Baseline (RED).** Write a small pressure scenario for the failure the
   skill prevents. Run it *without* the skill (fresh context if available)
   and record the actual failure behavior.
2. **Minimal skill (GREEN).** Write only the guidance that addresses the
   observed failure. Rerun the scenario; it should now pass.
3. **Close loopholes (REFACTOR).** If the agent finds a way around the new
   guidance, add the specific prohibition or slot it exploited, and retest
   once. One loop is proportionate here; multi-rep subagent harnesses are
   for skills that failed in real runs, not for every edit.
4. Never claim a skill works because it reads well. An untested skill is a
   draft; say so.

Skill types, for choosing success criteria: **discipline-enforcing**
(agent must refuse a tempting shortcut), **technique** (a concrete method),
**pattern** (a reusable shape), **reference** (facts lookup). State the
type in the skill when it is not obvious.

## Deployment checklist (this repo)

- [ ] Trigger distinct; canonical-skill check in `REFERENCES.md` done
- [ ] `## Provenance` section present; matching `REFERENCES.md` row added
- [ ] 50–110 lines; frontmatter is `name` + `description` only
- [ ] `bash scripts/hygiene-scan.sh` clean; installer dry-run clean

## Provenance

- Upstream project: `obra/superpowers` (MIT, © 2025 Jesse Vincent).
- Based on: `writing-skills` —
  https://github.com/obra/superpowers/blob/main/skills/writing-skills/SKILL.md
- Rewrite: compact authoring checklist only. The upstream multi-rep
  subagent test harness, reference files, and graph renderer are omitted —
  too costly on a low-resource host for routine edits; the baseline-first
  discipline and description rules are kept.
- Retrieved: 2026-12-26.
