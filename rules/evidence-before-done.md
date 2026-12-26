# Rule — Evidence before done

Applies to every task, every agent, in this repo and wherever these skills are
installed. Detail and examples: `skills/evidence-gate/SKILL.md`.

- Do not say done, fixed, passing, or merge-ready without fresh evidence from
  the real artifact at the current head SHA.
- Evidence means a command or live check you ran after the last relevant
  change, whose output you read. Memory, a previous run, a subagent's summary,
  or "it compiles" is not evidence.
- Report failed checks and skipped checks verbatim. Never silently substitute a
  weaker check for the one you could not run.
- Tier evidence: live artifact or screenshot > test/command output > static
  checks > code reading. Lower tiers cannot prove higher-tier claims.
- Re-run after every commit, rebase, or merge that changes the head. Stale
  evidence is no evidence.
- In reports, include the commands, their outcomes, the SHA they apply to, and
  residual risk. If you cannot prove it, say so plainly.
