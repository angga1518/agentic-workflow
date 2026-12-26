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

## Verify the right binary is installed

```bash
rtk --version         # expect: rtk X.Y.Z
rtk gain              # expect: savings output, not "command not found"
which rtk             # confirm the binary you think it is
```

Name collision: a different `rtk` (Rust Type Kit) exists. If `rtk gain`
fails or behaves like a toolkit, that is the wrong binary — do not fight it.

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
