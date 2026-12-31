# 2026-12-31 — Orca as the multi-device orchestration substrate

## Why an orchestration layer above the harnesses

Agent work now spans several harnesses, several machines, and long
sessions that outlive a laptop lid. Juggling raw terminals, manual
`git worktree` calls, and per-machine logins per task does not scale:
parallel agents collide in one checkout, sessions on a remote host are
invisible from the desktop, and there is no single place to see which
agent is working, done, or waiting on input. The kit needed an execution
substrate that owns sessions, worktrees, and hosts — while the kit's
skills keep owning briefs, gates, and evidence.

## What Orca is

Orca is an open-source (MIT) desktop IDE for running coding agents in
parallel, each task in its own git worktree with its own agent terminal
or chat surface and an optional per-worktree browser tab. Desktop apps
cover macOS, Windows, and Linux, and a mobile companion pairs with a
desktop session. The upstream repository is large and actively pushed
(roughly 228k stars when this note was written, 2026-12-31).

## Why this tool for this setup

- **Multi-harness.** Supported agents include Claude Code, Codex,
  OpenCode, Gemini CLI, Cursor CLI, Copilot CLI, Pi, Grok, and ZCode,
  mostly with auto-setup and the operator's existing CLI login. The
  orchestrator does not force a harness switch to get orchestration.
- **Multi-device.** Mobile lists agents and worktrees across every
  connected desktop and remote server in one view, with live status
  (working, done, waiting on input), so a session started anywhere can
  be monitored and answered from anywhere.
- **Remote hosts.** A worktree can run on an SSH target instead of the
  local machine: the managed server installs over the operator's own SSH
  connection, git worktrees and agents run on the remote host, and the
  editor, diff, and browser still feel local. Remote Orca Servers and
  per-workspace cloud VMs cover the same need with different ownership.
  Agents keep running when the local laptop sleeps.
- **Orchestration built in.** One agent can be handed a large task, split
  it across worker agents in separate workspaces, and bring the results
  back — the same Lead/subworker shape this kit prescribes, enforced by
  workspace isolation instead of by convention alone.
- **Task entry points.** GitHub and Linear tasks surface in one place,
  and a workspace can start from a task. A per-worktree browser lets the
  operator send selected UI elements to an agent and watch it navigate,
  click, and verify pages.
- **Bots (newer).** Scheduled or chat-triggered workers with connectors
  (chat, mail, issue trackers) that report back to the requesting thread
  and can be opened in a tab exactly where they stopped.

## Fit with this kit

Orca is the substrate; the skills are the discipline. Orca supplies
isolated worktrees, session hosting across machines, and a place for
parallel agents to run — it does not supply briefs, acceptance criteria,
evidence tiers, or merge authorization. Those still come from
`lead-delegation`, the per-direction plan gate, and `evidence-gate`, and
the orchestrator plus host choice belongs in the locked brief (model,
concurrency, and authority per direction). A finished Orca session is a
report, and live state at the exact head still beats that report.

## Limits learned from real runs

- **Per-host setup is real.** An agent must be installed and signed in on
  the host where it runs; binaries outside `PATH` need an explicit path
  and a detection refresh. Budget setup time per new host.
- **Small hosts need a concurrency cap.** Spawning agents on a
  low-memory host causes swap pressure and stalls; ask for one active
  agent there, or give the work a bigger host. The orchestrator makes
  fan-out easy — the Lead still caps it.
- **Feature velocity is high.** Surfaces such as Bots change quickly;
  verify current behavior in the docs and live state instead of trusting
  older notes, including this one.

## Sources

- Product and documentation entry point: https://orca.dev/docs
- What Orca is and the supported-agent list:
  https://orca.dev/docs/agents/supported
- SSH worktrees and run modes:
  https://orca.dev/docs/ways-to-run
- Mobile companion: https://orca.dev/docs/mobile
- Upstream repository: https://github.com/stablyai/orca
