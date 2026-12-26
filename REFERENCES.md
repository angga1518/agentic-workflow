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
| `implement` | `skills/implement/SKILL.md` | Matt `implement` — https://github.com/mattpocock/skills/blob/main/skills/engineering/implement/SKILL.md · `implement-spec` — https://github.com/mattpocock/skills/blob/main/skills/engineering/implement-spec/SKILL.md · superpowers `using-git-worktrees` — https://github.com/obra/superpowers/blob/main/skills/using-git-worktrees/SKILL.md | Two modes: single ticket and whole spec (task graph, fresh subagents, one integration branch); worktree isolation guards folded into Setup (no twin skill) | 2026-12-26 |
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
| `brainstorming` | `skills/brainstorming/SKILL.md` | superpowers `brainstorming` — https://github.com/obra/superpowers/blob/main/skills/brainstorming/SKILL.md | Intent questions one at a time, approaches with trade-offs, approval gate before building; visual companion, telemetry, and scripts dropped; hands off to `writing-plans` / `wayfinder` | 2026-12-26 |
| `grill-me` | `skills/grill-me/SKILL.md` | Matt `grill-me` — https://github.com/mattpocock/skills/blob/main/skills/productivity/grill-me/SKILL.md · `grilling` — https://github.com/mattpocock/skills/blob/main/skills/productivity/grilling/SKILL.md · `grill-with-docs` — https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md | Entry point + method merged into one user-invoked skill; design-tree frontier rounds with recommended answers; facts looked up by the agent, decisions by the user; Plan phase, between `brainstorming` and `writing-plans`; `grill-with-docs` folded in as a mode | 2026-12-26 |
| `i-have-adhd` | `skills/i-have-adhd/SKILL.md` | Own practice (repo owner) — private team playbook copy, not linked | Rewritten generic for this public kit; output-shaping rules distilled (action-first, numbered steps, state restated, pre-send check) | 2026-12-26 |
| `simple-english` | `skills/simple-english/SKILL.md` | Owner's private copy paraphrasing ASD-STE100 Issue 9 (official standard: https://asd-ste100.org) | 53-rule catalog distilled to the rules agents break; ASD dictionary not reproduced (copyrighted); substitution/consistency tables kept generic | 2026-12-26 |
| `domain-modeling` | `skills/domain-modeling/SKILL.md` | Matt `domain-modeling` — https://github.com/mattpocock/skills/blob/main/skills/engineering/domain-modeling/SKILL.md | Glossary/ADR discipline kept; upstream format files not vendored, guidance inlined | 2026-12-26 |
| `playwright-web-automation` | `skills/playwright-web-automation/SKILL.md` | Owner's team QA practice pattern (private playbook, not linked) | Rewritten generic and self-contained: project patterns win, locator priority, evidence-based debugging; test-management workflow and reference files dropped | 2026-12-26 |
| `visual-review` | `skills/visual-review/SKILL.md` | Owner's team practice pattern (private playbook, not linked); preview workflow follows the external visual-recap MDX local-files pattern | Genericized lenses (UI / API / persistence / config / docs / linked PRs); redaction + temporary-artifact rules; placed at the end of Review & Ship, after the PR opens | 2026-12-26 |
| `receiving-code-review` | `skills/receiving-code-review/SKILL.md` | superpowers `receiving-code-review` — https://github.com/obra/superpowers/blob/main/skills/receiving-code-review/SKILL.md | Verify-before-implement loop, no performative agreement, reply in-thread via `gh api`; complements `change-review` (which produces feedback) | 2026-12-26 |
| `writing-plans` | `skills/writing-plans/SKILL.md` | superpowers `writing-plans` — https://github.com/obra/superpowers/blob/main/skills/writing-plans/SKILL.md | Header, file map, exact Interfaces, RED→GREEN steps; executor choice left open; template in `templates/implementation-plan.md` | 2026-12-26 |
| `finishing-a-development-branch` | `skills/finishing-a-development-branch/SKILL.md` | superpowers `finishing-a-development-branch` — https://github.com/obra/superpowers/blob/main/skills/finishing-a-development-branch/SKILL.md | End-game menu (merge / PR / keep), never-committed-file guard, owned-worktree cleanup only; stacks defer to `shipping` | 2026-12-26 |
| `writing-skills` | `skills/writing-skills/SKILL.md` | superpowers `writing-skills` — https://github.com/obra/superpowers/blob/main/skills/writing-skills/SKILL.md | Compact only: description-as-trigger, form-to-failure matching, scaled baseline test; full multi-rep subagent harness omitted (low-resource host) | 2026-12-26 |

## Non-skill artifacts

| Artifact | Path | Basis |
|---|---|---|
| Study cases | `playbooks/autonomous-run-study-cases.md` | Original write-ups of two genericized runs (data repair; stacked-PR babysitting) using patterns from `autonomous-run` and `shipping` |
| Handoff template | `templates/handoff.md` | Shape derived from Matt `handoff` and pstack `pause-safely`; written fresh |
| Resume note template | `templates/resume-note.md` | Shape derived from pstack `pause-safely`; written fresh |
| Work trail template | `templates/work-trail.tsv` | Columns from pstack `show-me-your-work` (ts, phase, decision, why, evidence, result) |
| Implementation plan template | `templates/implementation-plan.md` | Header/task shape generalized from superpowers `writing-plans`; written fresh for `writing-plans` / `implement` |
| Rules | `rules/evidence-before-done.md`, `rules/low-resource-host.md`, `rules/rtk.md`, `rules/caveman.md` | Original (evidence, low-resource; second rule reflects pstack's model-panel cost caveat and small-RAM host limits); `rtk` and `caveman` generalized from the owner's local always-on rule files — RTK is an external CLI proxy (`rtk-ai/rtk` — install methods, agent setup, and name-collision note in the rule file), caveman is the owner's terse-output directives; no project-specific content in either |
| MCP notes | `mcp/README.md` | Original; placeholders only |
| Learnings | `learnings/README.md`, `learnings/2026-12-26-founding.md` | Original |
| Installer | `scripts/install.sh` | Original |
| MCP catalog | `mcp/catalog.yaml` (+ Catalog section in `mcp/README.md`) | Schema and access-policy pattern generalized from the owner's team playbook catalog; entries rewritten generic (upstream servers are public, MIT/Apache-2.0); no internal roles, hosts, or names |
| Distribution guide + marketplace manifest | `guides/distribution.md`, `.claude-plugin/marketplace.json` | Install-path patterns adapted from the owner's team playbook packaging practice, genericized; per-harness commands to be verified against each harness version |

## Change log

- **2026-12-26** — Initial public release. All 14 skills authored, provenance
  and URLs verified, hygiene-scanned, installer tested against a temporary
  target.
- **2026-12-26 (2)** — Five skills rewritten from `obra/superpowers` v7.1.0
  (MIT): `brainstorming`, `receiving-code-review`, `writing-plans`,
  `finishing-a-development-branch`, compact `writing-skills`; worktree
  isolation guards from superpowers `using-git-worktrees` folded into
  `implement` Setup (no twin skill).
- **2026-12-26 (3)** — Added `grill-me` (Matt `grill-me` + `grilling` merged)
  and placed it in the Plan phase of the README workflow, between
  `brainstorming` (Map) and `writing-plans`.
- **2026-12-26 (4)** — Adapted from the owner's team playbook (patterns
  above, genericized): five skills (`i-have-adhd`, `simple-english`,
  `domain-modeling`, `playwright-web-automation`, `visual-review`),
  `grill-with-docs` folded into `grill-me` as a mode, MCP catalog
  (`mcp/catalog.yaml`), distribution guide + marketplace manifest.
  `visual-review` placed at the end of Review & Ship (after a PR opens).
- **2026-12-26 (5)** — Added always-on token-saving **rules** (not skills):
  `rules/rtk.md` (compressed command output) and `rules/caveman.md` (terse
  output mode), generalized from the owner's local rule files.
- **2026-12-26 (6)** — Added install sections to both token-saving rules:
  RTK upstream install methods + `rtk init` agent setup (from
  `rtk-ai/rtk` installation docs), caveman rule-install/activation steps.
