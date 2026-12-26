# RTK — token-optimized command output

Always-on rule (not a skill). Goal: keep noisy command output out of the
context window. The heaviest files in a session are usually test/build
logs, `git status`/`log`/`diff`, and search results — compress those
mechanically instead of reading them raw.

## What RTK is

RTK (Rust Token Killer) is a CLI proxy that filters and compresses command
output before it reaches the model, claiming large token savings on routine
dev operations. Some harnesses rewrite shell commands through it
automatically (for example a Claude Code hook turns `git status` into
`rtk git status` transparently); elsewhere, invoke it explicitly for noisy
commands.

## Meta commands (run `rtk` directly)

```bash
rtk gain              # token savings analytics
rtk gain --history    # command usage history with savings
rtk discover          # find missed compression opportunities in history
rtk proxy <cmd>       # run the raw command unfiltered (debugging)
```

## Install

Upstream: https://github.com/rtk-ai/rtk (docs:
https://www.rtk-ai.app/docs/getting-started/installation/). First check
whether RTK is already installed — and is the right RTK. Two unrelated
projects share the name: Rust Token Killer (this one) and Rust Type Kit
(`reachingforthejack/rtk`, a type generator). `rtk gain` showing a savings
dashboard proves you have the right one; if `rtk --version` works but
`rtk gain` does not, uninstall the wrong binary first (`cargo uninstall rtk`)
and reinstall.

```bash
rtk --version && rtk gain && which rtk   # already-correct check; skip install if green
```

Install methods (pick one):

```bash
# Quick install, Linux/macOS/Git Bash (installs to ~/.local/bin; ensure it is on PATH)
curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/master/install.sh | sh

# Homebrew (macOS/Linux)
brew install rtk-ai/tap/rtk

# Windows: winget install rtk-ai.rtk
# Cargo: cargo install --git https://github.com/rtk-ai/rtk --branch master rtk
#        (bare `cargo install rtk` may fetch Rust Type Kit instead — avoid)
```

The binary ships in two editions that cannot coexist: the default build
(BUSL-1.1 compression engine) and an Apache-2.0-only `rtk-oss` build
(`RTK_EDITION=oss` with the curl installer, or `brew install rtk-ai/tap/rtk-oss`).
Pick per your licence policy; see upstream docs.

Then wire it into your agent (registers the auto-rewrite hook and writes
`RTK.md` plus an `@RTK.md` reference in your instructions file):

```bash
rtk init -g                  # global: menu picks the agents it finds; --agent <name> skips it
rtk init                     # this project only
rtk gain                     # verify: savings dashboard, not "command not found"
```

Uninstall mirrors install scope: `rtk init -g --uninstall` (global) or
`rtk init --uninstall` (project), then remove the binary with the uninstall
command for how you installed it.

## Rules of use

- Route noisy commands through the proxy or an equivalent filter
  (`head`/`tail`, `grep -c`, `jq` projections, `--stat`/`--oneline`):
  full logs only when the failure itself is the object of study
  (`rtk proxy`, or redirect to a file and read the failing region).
- **Payload verbatim:** errors, commands, paths, numbers, and SHAs that
  evidence depends on are never summarized away. Compression removes
  noise, not proof (see `rules/evidence-before-done.md`).
- If the binary is missing or is the wrong `rtk`, fall back to manual
  filtering and say so in the report. Never block work on the tool.
- Check `rtk gain` occasionally on long-running tasks; if savings are
  near zero, the proxy is not in the path — fix the wiring or filter by
  hand.
