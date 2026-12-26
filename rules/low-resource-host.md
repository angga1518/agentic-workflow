# Rule — Low-resource host

For machines with limited RAM and CPU (for example an 8 GB laptop) and for
any session where multiple agents compete for the same hardware. Detail:
`skills/lead-delegation/SKILL.md` (concurrency) and
`skills/autonomous-run/SKILL.md` (wake discipline).

## Concurrency

- Default to **one active subworker** unless the user sets a higher cap. Raise
  it only for truly independent outcomes that the Lead can review.
- Prefer fresh-context subagents for short, bounded work over keeping many
  long-lived sessions alive at once.
- Isolate parallel work in separate worktrees; never run concurrent edits or
  heavy test suites in the same checkout.
- Do not spawn multi-model panels or cloud verifiers unless the user asks for
  them; a single independent verifier is enough.

## Commands and tests

- Run the narrowest check that proves the point: single test file, single
  package, targeted probe. Save full suites for the final gate.
- Capture long output to a file and read the relevant lines instead of dumping
  thousands of lines into context.
- Avoid keeping dev servers, watchers, or browsers running when not needed;
  stop what you started before ending a turn.
- Prefer deterministic fixtures and small datasets over production-like data.

## Context and wakeups

- Bound each ticket, subagent brief, and trail note so it fits comfortably in
  one fresh context window.
- Never tight-poll. Wait on a scheduled wake, background command notification,
  or subagent completion; on each wake, re-check live state.
- Checkpoint via commit + trail row before long waits so a crash or sleep loses
  little work.
- Stop and report when the host is thrashing (swap pressure, timeouts) instead
  of retrying heavier work.
