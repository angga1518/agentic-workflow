---
name: autonomous-run
description: Use when a long task should be driven to completion without stopping — state a checkable exit predicate first, then loop: smallest change, verify, commit or discard, checkpoint, wake on schedule.
---

# Autonomous Run

Drive a long, well-defined task to completion in a loop that wakes on a
schedule or background completion instead of idling in one turn. The run owns
its **exit predicate** and never relaxes it to declare victory.

## Before iteration 1

1. Read repo instructions and verify live state (branch, dirty files, open PRs,
   existing work on the same files). Prior claims may have moved.
2. Write the **exit predicate** as something a command can check — a test name,
   a query result, a file count, an API status. One predicate is the target;
   guard predicates may protect invariants.
3. Record the predicate and current evidence (run it now; it must fail).
4. Choose the wake mechanism the host actually supports: a scheduled prompt, a
   background command notification, or a loop interval. A process you detach
   yourself and that nobody watches is not a wake mechanism.
5. Write the run header to the work trail (see `show-me-your-work`).

## The loop (one iteration)

1. **Read the latest evidence.** Start from the last verified state, not from
   memory of the last plan.
2. **Pick the smallest evidence-justified change.** One hypothesis or one step
   toward the predicate. Do not batch speculative edits.
3. **Verify against the predicate** using the exact command from the header.
   Run guard checks when the change touches protected behavior.
4. **Commit or discard.** Predicate/guards improved and diff is in scope →
   commit with the evidence pointer. Otherwise discard the change and record a
   superseding trail row with what you learned.
5. **Checkpoint.** Append the decision row (pointer evidence, not prose), then
   schedule the next iteration if the predicate is still unmet.
6. **Guard against reward hacking.** If the only way to pass is to weaken the
   check, alter fixtures, or widen scope, stop and report instead.

## Plateau and pivots

- Plateau is not completion and not automatically a stop. If N iterations show
  no predicate movement, revisit the hypothesis: instrument the blocker, change
  approach, or shrink the next step. Record the pivot in the trail.
- You may refine implementation details. You may **never** change the predicate
  without explicit approval; if it was wrong, stop and say why.

## Stop conditions

Stop the loop and report when any holds:

- Predicate passes at the current head with fresh evidence → declare done.
- Blocked by a decision, permission, credential, or unavailable resource.
- Repeated guard failures or a failed gate that needs a human.
- Budget, iteration count, or wall-clock limit is reached.
- Continuing risks destructive or irreversible action.

On stop, report: iterations run, final predicate output, commits, discarded
hypotheses, residual risks, and the next action for a human.

## Wake discipline

- Do not poll in a tight loop. Sleep until the next scheduled wake or
  background completion.
- Every wake starts by re-checking live state (git, CI, predicate) because
  things may have changed while asleep.
- A "keep going" from the user resumes the loop; it is not permission to
  change the predicate.
- For worked examples (data repair, PR babysitting), see
  `playbooks/autonomous-run-study-cases.md`.

## Provenance

- Upstream project: Lauren Tan, `pstack` in `cursor/plugins` (MIT).
- Based on: `autonomous-run` playbook —
  https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/autonomous-run.md
- Rewrite: generic host wake mechanisms instead of a product `/loop` command;
  added reward-hacking guard and wake discipline; study cases moved to this
  repo's `playbooks/`.
- Retrieved: 2026-12-26.
