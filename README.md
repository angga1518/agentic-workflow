# agentic-workflow

Personal agentic day-to-day kit: skills, rules, MCP templates, playbooks, and
portable handoff artifacts for working with coding agents on long or multi-step
tasks. Every skill is a **rewrite**, not a vendored copy: one canonical skill per
concept, deduplicated across the upstream packs and my own practice, in generic
workflow language (lead / subworker, GitHub issues and PRs, fresh-context
subagents, low-resource hosts).

## What is here

| Path | Contents |
|---|---|
| `skills/` | 14 canonical skills (`<name>/SKILL.md`) |
| `rules/` | Always-on rules: evidence before done, low-resource host |
| `playbooks/` | Worked study cases for `autonomous-run` |
| `templates/` | Handoff doc, resume note, append-only work trail TSV |
| `mcp/` | MCP setup notes with redacted `${VAR}` placeholders only |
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

## Attribution and license

Upstream ideas come from Matt Pocock's `mattpocock/skills`, Lauren Tan's
`pstack` in `cursor/plugins`, and `obra/superpowers`, all MIT-licensed; exact
per-skill sources, URLs, and retrieval date are in
[`REFERENCES.md`](REFERENCES.md) and in each skill's `## Provenance` section.
`lead-delegation` is my own skill, rewritten and genericized for this repo.

This repo is MIT-licensed — see [`LICENSE`](LICENSE).
