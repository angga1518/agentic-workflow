# Distribution guide — installing these skills into an agent harness

This repo is kept as one canonical copy of each skill. Harnesses differ in
how they discover skills, so there are several install paths. Pick the one
your harness documents; verify against your harness version before relying
on it. Pattern adapted from the owner's team playbook packaging practice,
genericized.

## Layout assumptions

- Each skill is a directory `skills/<name>/` containing `SKILL.md`
  (frontmatter `name` + `description`, `## Provenance` section).
- Skills are grouped by function into plugins/marketplaces when a harness
  supports that concept; the grouping never changes the skill bodies.

## Paths

### 1. This repo's installer (symlink, any harness)

```bash
./scripts/install.sh                                  # dry-run first, always
./scripts/install.sh --apply                          # default target ~/.agents/skills
./scripts/install.sh --apply --target=<skills-dir>    # another harness
```

Symlinks mean edits in this repo are live everywhere. Real files at the
target are backed up (`<name>.bak-<date>`), never overwritten silently.

### 2. skills CLI (Vercel `skills`)

```bash
npx skills@latest add https://github.com/angga1518/agentic-workflow -a <agent>
npx skills@latest update
```

Copies are editable snapshots, not symlinks; re-run `update` (or reinstall)
to pick up changes here. Use when you want a frozen copy per project.

### 3. Claude Code marketplace pattern

`.claude-plugin/marketplace.json` at the repo root registers this repo as a
marketplace with one plugin whose source is `./skills` (the directory
holding the skill folders). In Claude Code, add the marketplace and install
the plugin through its plugin UI/commands. Verify the manifest schema
against your Claude Code version's marketplace documentation before
relying on it — schemas drift.

### 4. Gemini CLI native skills (pattern)

Gemini CLI installs Agent Skills per skill, globally or per workspace:

```bash
gemini skills install https://github.com/angga1518/agentic-workflow --path skills/<name> --consent
gemini skills install https://github.com/angga1518/agentic-workflow --path skills/<name> --scope workspace --consent
```

Paths and flags follow the playbook packaging practice this guide adapts;
confirm against your Gemini CLI version's `gemini skills` help.

## Adding a skill here (distribution order)

1. Write/rewrite the skill (see the `writing-skills` skill); prove it per
   `evidence-gate`.
2. Add its `REFERENCES.md` row in the same commit.
3. Run `bash scripts/hygiene-scan.sh` and `./scripts/install.sh` (dry-run).
4. Commit with intent + evidence in the message; push main. No force-push.

## Notes and limits

- No generic per-skill copy/symlink install is documented by every harness;
  the paths above are the documented ones used in practice, not a promise
  for yours. When in doubt: path 1 (symlink installer) works anywhere a
  skills directory exists.
- Marketplace/plugin manifests are packaging metadata only. They carry no
  credentials and must never gain any (see `mcp/README.md` placeholder rules).
