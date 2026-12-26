# References and provenance

Every skill in this repo is a **rewrite** in generic workflow language, not a
copy of the upstream file. This table records what each canonical skill is
based on, what was rewritten or merged, and when the upstream was retrieved.
All upstream projects listed are MIT-licensed; retrieval date for every row is
**2026-12-26**.

Upstream projects:

- **Matt Pocock — `mattpocock/skills`**: https://github.com/mattpocock/skills
  (MIT). Skills live under `skills/engineering/` and `skills/productivity/`.
- **Lauren Tan — `pstack` in `cursor/plugins`**:
  https://github.com/cursor/plugins/tree/main/pstack (MIT, `pstack/LICENSE`).
- **`obra/superpowers`**: https://github.com/obra/superpowers (MIT), pattern
  `skills/verification-before-completion/SKILL.md`.
- **Own practice** — `lead-delegation`, written and maintained by the repo
  owner (Muhammad Erlangga, `angga1518`), MIT.

## Canonical skills

| Canonical | Path | Based on (upstream skill + URL) | Rewrite / dedupe notes | Retrieved |
|---|---|---|---|---|
| `wayfinder` | `skills/wayfinder/SKILL.md` | Matt `wayfinder` — https://github.com/mattpocock/skills/blob/main/skills/engineering/wayfinder/SKILL.md · `to-tickets` — https://github.com/mattpocock/skills/blob/main/skills/engineering/to-tickets/SKILL.md | Map-of-decision-tickets plus tracer-bullet sizing; tracker-agnostic labels; one ticket per session | 2026-12-26 |
| `autonomous-run` | `skills/autonomous-run/SKILL.md` | pstack `autonomous-run` — https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/autonomous-run.md | Predicate-first loop; wake via background/schedule rather than a product `/loop`; study cases split to `playbooks/` | 2026-12-26 |
| `handoff-and-resume` | `skills/handoff-and-resume/SKILL.md` | Matt `handoff` — https://github.com/mattpocock/skills/blob/main/skills/productivity/handoff/SKILL.md · pstack `session-pickup` — https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/session-pickup.md · pstack `pause-safely` — https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/pause-safely.md | Three modes (hand off, pause, pick up) merged into one skill; templates in `templates/` | 2026-12-26 |
| `implement` | `skills/implement/SKILL.md` | Matt `implement` — https://github.com/mattpocock/skills/blob/main/skills/engineering/implement/SKILL.md · `implement-spec` — https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md | Two modes: single ticket and whole spec (task graph, fresh subagents, one integration branch) | 2026-12-26 |
| `evidence-gate` | `skills/evidence-gate/SKILL.md` | pstack `principle-prove-it-works` — https://github.com/cursor/plugins/blob/main/pstack/skills/principle-prove-it-works/SKILL.md · superpowers `verification-before-completion` — https://github.com/obra/superpowers/blob/main/skills/verification-before-completion/SKILL.md | Merged into one done-gate: real artifact, fresh run, verbatim output, evidence tiers | 2026-12-26 |
| `verification-harness` | `skills/verification-harness/SKILL.md` | pstack `create-verification-skill` — https://github.com/cursor/plugins/blob/main/pstack/skills/create-verification-skill/SKILL.md | Generates a project-local `verify-<app>` skill and proves it end-to-end before handover; harness-directory agnostic | 2026-12-26 |
| `show-me-your-work` | `skills/show-me-your-work/SKILL.md` | pstack `show-me-your-work` — https://github.com/cursor/plugins/blob/main/pstack/skills/show-me-your-work/SKILL.md | Append-only TSV trail (`templates/work-trail.tsv`), transcript audit, cross-model Attention review | 2026-12-26 |
| `tdd` | `skills/tdd/SKILL.md` | Matt `tdd` — https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md | Matt's red→green discipline as the base; pstack `tdd`'s bug-fix stance folded in | 2026-12-26 |
| `diagnosing-bugs` | `skills/diagnosing-bugs/SKILL.md` | Matt `diagnosing-bugs` — https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md | Red-capable loop gate, minimise, ranked falsifiable hypotheses, regression test before fix | 2026-12-26 |
| `change-review` | `skills/change-review/SKILL.md` | Matt `code-review` — https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md | Generic two-axis review (Standards + Spec), read-only, findings side by side | 2026-12-26 |
| `pr-evidence` | `skills/pr-evidence/SKILL.md` | Matt `pr` — https://github.com/mattpocock/skills/blob/main/skills/engineering/pr/SKILL.md | Mandatory Evidence (Before/After) and Merge Danger sections; evidence tiers | 2026-12-26 |
| `shipping` | `skills/shipping/SKILL.md` | pstack `shipping` — https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/shipping.md · `babysit` — https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/babysit.md | Merged verify+land and babysit for `gh` stacked PRs; patch-id re-checks; never force-push | 2026-12-26 |
| `lead-delegation` | `skills/lead-delegation/SKILL.md` | Own skill (repo owner) — earlier private copies | Rewritten for this repo: generic language, public-safe, merged lead/subworker/authorization/monitoring gates | 2026-12-26 |
| `research` | `skills/research/SKILL.md` | Matt `research` — https://github.com/mattpocock/skills/blob/main/skills/engineering/research/SKILL.md | Background agent, primary sources only, one cited Markdown note | 2026-12-26 |

## Non-skill artifacts

| Artifact | Path | Basis |
|---|---|---|
| Study cases | `playbooks/autonomous-run-study-cases.md` | Original write-ups of two genericized runs (data repair; stacked-PR babysitting) using patterns from `autonomous-run` and `shipping` |
| Handoff template | `templates/handoff.md` | Shape derived from Matt `handoff` and pstack `pause-safely`; written fresh |
| Resume note template | `templates/resume-note.md` | Shape derived from pstack `pause-safely`; written fresh |
| Work trail template | `templates/work-trail.tsv` | Columns from pstack `show-me-your-work` (ts, phase, decision, why, evidence, result) |
| Rules | `rules/evidence-before-done.md`, `rules/low-resource-host.md` | Original; second rule reflects pstack's model-panel cost caveat and the 8 GB host constraint |
| MCP notes | `mcp/README.md` | Original; placeholders only |
| Learnings | `learnings/README.md`, `learnings/2026-12-26-founding.md` | Original |
| Installer | `scripts/install.sh` | Original |

## Change log

- **2026-12-26** — Initial public release. All 14 skills authored, provenance
  and URLs verified, hygiene-scanned, installer tested against a temporary
  target.
