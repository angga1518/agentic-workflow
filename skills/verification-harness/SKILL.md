---
name: verification-harness
description: Use once per project to generate a project-local verify-<app> skill that launches the app, drives real features, and captures evidence — and prove it end-to-end before handing it over.
---

# Verification Harness

Turn "how do we know it works?" into a reusable project-local skill that any
agent can run. The result is a harness a reviewer can rerun, not a one-off
manual check.

## Step 1 — Interview the repo

Inspect the project and confirm answers with the user where ambiguous:

- **Surface** — web UI, HTTP API, CLI, worker, library? Local or remote?
- **Launch** — exact command to start it, ports, required services, startup
  readiness signal.
- **Doctor** — how to check prerequisites (toolchain, dependencies, database,
  feature flags) before blaming the app.
- **Drive** — how an agent can exercise a feature: browser automation, `curl`,
  CLI invocation, seed/fixture script.
- **Evidence** — what to capture (response body, status code, screenshot, log
  line, row count) and where artifacts are saved.
- **Isolation** — how to avoid touching real data: disposable database/schema,
  test tenant, seeded fixtures, cleanup command.

## Step 2 — Generate the project-local skill

Create `verify-<app>/SKILL.md` in the project's agent skills directory, with
these sections:

1. **Launch** — commands and readiness probe.
2. **Doctor** — prerequisite checks with expected output.
3. **Drive** — per-feature recipes: preconditions, action, expected result.
4. **Evidence** — what to save, naming, and the final evidence block to paste
   into reports.
5. **Cleanup** — teardown and data reset, run in all outcomes.
6. **Helpers** — scripts the harness depends on and where they live.
7. **Feature map** — seeded table of key features → recipe → expected
   evidence, kept up to date as features land.

Frontmatter: `name: verify-<app>` and a description that says when to run it.

## Step 3 — Prove it before handover

Run the generated skill end-to-end once, yourself:

1. Launch the app with the documented command.
2. Run the doctor checks.
3. Drive at least one mapped feature to a real result.
4. Capture evidence and confirm it is readable and proves the feature.
5. Clean up and confirm the evidence artifact survived cleanup and the
   environment is clean (processes stopped, data reset).

If any step fails, fix the skill or harness first; do not hand over untested
instructions. Record the proof run in the skill or a README beside it.

## Maintenance

- Re-run the harness when setup, dependencies, or launch steps change.
- When a new feature lands, add or update its row in the feature map.
- Treat stale commands as bugs: if a recipe no longer matches reality, fix it
  in the same change that broke it.

## Rules

- The harness is generic to any stack; HTTP responses are valid evidence for
  services without a UI.
- Never put real credentials, tenant IDs, or customer data in the harness.
- Prefer scripts checked into the project over long command lines pasted into
  the skill.
- If the environment cannot support a real drive step, say so explicitly in
  the skill's limits rather than faking it.

## Provenance

- Upstream project: Lauren Tan, `pstack` in `cursor/plugins` (MIT).
- Based on: `create-verification-skill` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/create-verification-skill/SKILL.md
- Rewrite: restated in generic harness language; directory choice left to the
  project; added maintenance and generic-stack rules.
- Retrieved: 2026-12-26.
