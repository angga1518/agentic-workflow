# agentic-workflow

Personal agentic day-to-day kit: skills, rules, MCP templates, playbooks, and
portable handoff artifacts for working with coding agents on long or multi-step
tasks. Every skill is a **rewrite**, not a vendored copy: one canonical skill per
concept, deduplicated across the upstream packs and my own practice, in generic
workflow language (lead / subworker, GitHub issues and PRs, fresh-context
subagents, low-resource hosts).

## Workflow at a glance

`lead-delegation` wraps the whole flow; `autonomous-run` is the loop discipline
inside the Execute phase. `i-have-adhd` and `simple-english` shape all
human-facing output (responses, docs, reports) in every phase. A run is only done when its exit predicate is proven
true at the current head — see `rules/evidence-before-done.md`.

```mermaid
sequenceDiagram
    autonumber
    actor U as Operator
    participant L as Lead
    participant T as Tracker/PRs via gh
    participant W as Subworker, fresh context
    participant V as Verifier

    U->>L: Goal, constraints, authority
    Note over L,T: 1 MAP - brainstorm intent, wayfinder, research
    L->>T: Map issue plus decision tickets, frontier
    Note over L,W: 2 PLAN - grill-me stress-test, writing-plans, predicate
    L->>L: Brief drafted (pointers, boundaries, stop conditions)
    loop 3 EXECUTE - one ticket per session
        L->>W: Brief by pointers (ticket, seams, proof)
        W->>W: implement + tdd loop, diagnosing-bugs if red
        W-->>L: Evidence pointers (SHA, test output)
        Note over L,V: 4 EVIDENCE - evidence-gate, verification-harness
        L->>V: Verify the real artifact at exact head
        V-->>L: Verdict (PASS or findings)
        Note over L,T: 5 REVIEW and SHIP - change-review, receiving review, pr-evidence, shipping, finishing, visual recap post-PR
        L->>T: PR with Before/After evidence
        T-->>L: CI checks and review threads
        L->>T: Fixes land, predicate resets at new head
    end
    Note over L,U: 6 HANDOFF - handoff-and-resume, show-me-your-work
    L-->>U: Done only when exit predicate is true
    opt Pause, crash, or session end
        L->>T: wip commit plus resume note plus trail checkpoint
    end
```

| Phase | Skills | Exit proof |
|---|---|---|
| 1. Map | `brainstorming`, `wayfinder`, `research`, `domain-modeling` | Map issue exists; frontier ticket is the next session's job |
| 2. Plan | `grill-me`, `writing-plans`, `lead-delegation` (briefs), `implement` (spec → task graph), `autonomous-run` (predicate draft) | Ticket sized to one session; seams, acceptance criteria, boundaries, and exit predicate written |
| 3. Execute | `implement`, `tdd`, `diagnosing-bugs`, `autonomous-run` | Red turns green at agreed seams; exact head recorded |
| 4. Evidence | `evidence-gate`, `verification-harness`, `show-me-your-work`, `playwright-web-automation` (when browser evidence is the artifact) | Real artifact checked; trail rows appended per iteration |
| 5. Review & ship | `change-review`, `receiving-code-review`, `pr-evidence`, `shipping`, `finishing-a-development-branch`, `visual-review` (after the PR opens) | No material findings open; checks green at head; merge gate passes; visual recap linked on the PR when requested |
| 6. Handoff | `handoff-and-resume` | Next session resumes from note + trail without redoing work |

## What is here

| Path | Contents |
|---|---|
| `skills/` | 25 canonical skills (`<name>/SKILL.md`) |
| `rules/` | Always-on rules: evidence before done, low-resource host, token saving (rtk, caveman) |
| `playbooks/` | Worked study cases for `autonomous-run` |
| `templates/` | Handoff doc, resume note, append-only work trail TSV |
| `mcp/` | MCP setup notes (placeholders only) + curated server catalog (`catalog.yaml`) |
| `guides/` | Distribution guide: install paths per harness |
| `.claude-plugin/` | Marketplace manifest for plugin-style installs |
| `learnings/` | Dated notes from real runs |
| `scripts/install.sh` | Symlink installer (dry-run by default) |
| `REFERENCES.md` | Provenance table: canonical skill → upstream → rewrite scope |
| `AGENTS.md` | Contribution policy for agents editing this repo |

## Skills

| Skill | Use when |
|---|---|
| [`wayfinder`](skills/wayfinder/SKILL.md) | Work is larger than one session; map decisions as tracker tickets |
| [`autonomous-run`](skills/autonomous-run/SKILL.md) | Drive a long task to a checkable exit predicate without stopping |
| [`handoff-and-resume`](skills/handoff-and-resume/SKILL.md) | End, pause, or take over a session without losing state |
| [`implement`](skills/implement/SKILL.md) | Build a ticket or a whole spec (task graph, fresh subagents) |
| [`evidence-gate`](skills/evidence-gate/SKILL.md) | Decide whether "done" is actually proven |
| [`verification-harness`](skills/verification-harness/SKILL.md) | Generate a project-local `verify-<app>` skill |
| [`show-me-your-work`](skills/show-me-your-work/SKILL.md) | Keep an append-only decision and evidence trail |
| [`tdd`](skills/tdd/SKILL.md) | Write behavior through red → green at agreed seams |
| [`diagnosing-bugs`](skills/diagnosing-bugs/SKILL.md) | Find a bug's cause with evidence, not guesses |
| [`change-review`](skills/change-review/SKILL.md) | Review a diff on Standards and Spec axes |
| [`pr-evidence`](skills/pr-evidence/SKILL.md) | Write a PR body with Before/After proof and merge danger |
| [`shipping`](skills/shipping/SKILL.md) | Verify, babysit, and land a stack of PRs via `gh` |
| [`lead-delegation`](skills/lead-delegation/SKILL.md) | Act as Lead delegating bounded outcomes to subworkers |
| [`research`](skills/research/SKILL.md) | Answer a question from primary sources in one cited file |
| [`brainstorming`](skills/brainstorming/SKILL.md) | Intent unclear or work is new; get design approval before building |
| [`grill-me`](skills/grill-me/SKILL.md) | Stress-test a plan or decision; relentless frontier-round interview |
| [`i-have-adhd`](skills/i-have-adhd/SKILL.md) | Shape responses for an ADHD reader: action first, numbered steps, visible wins |
| [`simple-english`](skills/simple-english/SKILL.md) | Write technical text in ASD-STE100 so it survives one read |
| [`domain-modeling`](skills/domain-modeling/SKILL.md) | Sharpen terms into a glossary; ADRs only for hard trade-offs |
| [`playwright-web-automation`](skills/playwright-web-automation/SKILL.md) | Playwright tests: project patterns first, stable locators, evidence-based debugging |
| [`visual-review`](skills/visual-review/SKILL.md) | Interactive visual recap of a PR/diff, after the PR opens (end of Review & Ship) |
| [`receiving-code-review`](skills/receiving-code-review/SKILL.md) | Act on review feedback; verify before implementing suggestions |
| [`writing-plans`](skills/writing-plans/SKILL.md) | Spec ready for a multi-step task; write a bite-sized plan first |
| [`finishing-a-development-branch`](skills/finishing-a-development-branch/SKILL.md) | Implementation complete; merge, PR, or keep — operator decides |
| [`writing-skills`](skills/writing-skills/SKILL.md) | Create or edit a skill; trigger-only descriptions, baseline-tested |

## Install

The installer symlinks each `skills/<name>` into a target skills directory. It
is dry-run by default and never touches a file without `--apply`.

```bash
# Preview links into the default target (~/.agents/skills)
./scripts/install.sh

# Apply to the default target
./scripts/install.sh --apply

# Apply to another agent's skills directory
./scripts/install.sh --apply --target="${HOME}/.claude/skills"

# Preview first, always
./scripts/install.sh --target=/path/to/skills
```

Behavior:

- Idempotent: an existing symlink that already points at this repo is left as-is.
- Real files or directories (and symlinks to elsewhere) are moved aside to
  `<target>/<name>.bak-<YYYYMMDD>` before linking; an existing backup of the
  same name is never overwritten (a counter is appended).
- Only canonical `skills/<name>` directories are linked; root docs are ignored.

## Rules

- [`rules/evidence-before-done.md`](rules/evidence-before-done.md) — no done
  claim without fresh evidence at the current head.
- [`rules/low-resource-host.md`](rules/low-resource-host.md) — keep concurrency
  and context small on modest machines.
- [`rules/rtk.md`](rules/rtk.md) — route noisy command output through a
  token-compressing proxy (or manual filters); payload stays verbatim.
  Install steps inside.
- [`rules/caveman.md`](rules/caveman.md) — terse output mode: answer first,
  kill ceremony, never drop negation; full clarity for safety and questions.
  Install/activate steps inside.

## Attribution and license

Upstream ideas come from Matt Pocock's `mattpocock/skills`, Lauren Tan's
`pstack` in `cursor/plugins`, and `obra/superpowers`, all MIT-licensed; exact
per-skill sources, URLs, and retrieval date are in
[`REFERENCES.md`](REFERENCES.md) and in each skill's `## Provenance` section.
`lead-delegation` is my own skill, rewritten and genericized for this repo.

This repo is MIT-licensed — see [`LICENSE`](LICENSE).
