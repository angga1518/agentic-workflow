# AGENTS.md — agentic-workflow

Policy for any agent editing this public repository. Read this file and
[`REFERENCES.md`](REFERENCES.md) before changing a skill.

## What this repo is

A personal, public, MIT-licensed kit of agent skills, rules, templates,
playbooks, and MCP notes. It is generic by design: no employer, client,
internal hostname, personal path, or secret may appear here.

## Hard rules

1. **No skill without provenance.** Every `skills/<name>/SKILL.md` ends with a
   `## Provenance` section naming the upstream project, skill(s), URL(s),
   license, and retrieval date — or stating clearly that it is original work.
   Add or update the matching row in `REFERENCES.md` in the same commit.
2. **Read before edit.** Read `REFERENCES.md` and the target skill first. Check
   whether an existing canonical skill already covers the concept.
3. **Extend, do not twin.** One canonical skill per concept. If two skills
   start to overlap, fold the shared part into the more general one and link to
   it instead of copying. New siblings need a distinct trigger.
4. **Rewrite, do not vendor.** Upstream files are sources to understand and
   restate in generic workflow language, not text to paste. Keep each skill
   concise (~50–110 lines), with frontmatter `name` and `description` only.
5. **Public hygiene gate.** Before every commit, scan the staged tree for:
   employer/client names, personal usernames in absolute paths, access tokens
   or credential prefixes, internal IP ranges, mDNS-style local hostnames,
   real `.env` files, and MCP credentials. Run
   `bash scripts/hygiene-scan.sh` (exit 0 = clean). Only upstream attribution
   URLs and explicit `${VAR}` placeholders are allowed.
6. **Evidence gate.** A change is done only when you can show the command and
   output that proves it: link check for URLs, `scripts/install.sh` dry-run and
   an apply test against a temporary target, line counts for edited skills,
   and the hygiene scan. Report failures verbatim; do not claim a check passed
   without running it.
7. **Never test the installer against a real agent config** unless the user
   explicitly asks. Use a temporary directory under `${TMPDIR}`.
8. **No secrets, no client data.** MCP notes show `${VAR}` placeholders only.
   Playbooks and learnings must be genericized case studies, not logs.
9. **No force-push, no history edits.** Append corrections; do not rewrite
   published history.

## Layout contract

- `skills/<name>/SKILL.md` — canonical skill, required sections: purpose,
  workflow, stop conditions or checklist, `## Provenance`.
- `rules/` — short always-on constraints referenced by skills.
- `playbooks/` — longer worked examples; must not duplicate a skill body.
- `templates/` — plain-text artifacts skills point to.
- `mcp/` — setup notes, placeholders only.
- `learnings/` — dated, append-only notes.
- `scripts/install.sh` — dry-run by default; `--apply`; `--target=<dir>`.

## Commit and PR style

- One concept per commit. Message states intent and evidence, e.g.
  `skills(shipping): add gh stacked-PR landing gate` with a body listing checks
  run.
- PR body: what changed, why, evidence (commands + output), residual gaps.

## Review gate

Before reporting completion, run at minimum:

```bash
# 1. public hygiene scan (see "Public hygiene gate" above; expect zero matches)
bash scripts/hygiene-scan.sh
# 2. installer dry-run
./scripts/install.sh
# 3. line counts (each skill 50–110 lines)
wc -l skills/*/SKILL.md
# 4. provenance present in every skill
grep -L '^## Provenance' skills/*/SKILL.md
```

Report the exact output. An empty scan, a clean dry-run, every count in range,
and no missing provenance are the minimum bar.
