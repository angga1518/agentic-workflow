# Autonomous-run study cases

Two genericized runs of the `autonomous-run` loop. Details are illustrative;
no real project, client, host, or dataset appears here.

## Case 1 — Data repair against a checkable predicate

**Situation.** A table has inconsistent derived rows. A repair script exists
but is only partially applied. The run must converge on a consistent state
without guessing which rows are authoritative.

**Exit predicate (stated before iteration 1).** The verification script exits 0
and prints `rows_ok=N rows_bad=0`, where N is the expected total, and the
before-snapshot still matches for untouched columns.

**Guard predicates.**

| Id | Check | Purpose |
|---|---|---|
| P1 | Total row count equals expected N | No rows lost or invented |
| P2 | Primary keys and immutable columns match the backup snapshot | Repair touches derived columns only |
| P3 | Re-running the repair script reports `changed=0` | Converged, idempotent |
| P4 | Spot-check report prints errors=0 against the source of truth | Semantic correctness |
| P5 | Verification runs on a copy / disposable schema | No production writes in the loop |

**Loop adaptations.** Each iteration is one batch of rows:

1. Run the predicate and guards; capture counts.
2. Pick the smallest batch (for example one group key) explaining the current
   `rows_bad` count.
3. Apply the candidate repair to that batch in the disposable copy.
4. Run the full predicate plus all guards.

**Commit-or-discard table.**

| P1–P4 result | Action | Trail row |
|---|---|---|
| All pass, `rows_bad` decreased | Keep the batch as a commit; next batch | `kept` with commit SHA + counts |
| Any guard regressed | Discard batch; shrink scope or change join key | `discarded` with guard id + diff pointer |
| Predicate unchanged after two attempts on same batch | Escalate: inspect source-of-truth mapping | `blocked` with query + sample keys |
| All pass, `changed=0`, `rows_bad=0` | Stop; predicate met | `verified` + final script output |
| Pass only by editing the check or snapshot | Forbidden; stop | `blocked`: reward-hacking attempt |

**Outcome shape.** One commit per accepted batch, each message citing the
before/after counts; final report lists iterations, commits, discarded
hypotheses, and the final predicate output. A plateau with unchanged counts
triggers re-instrumentation (which mapping is wrong?), not relaxation of P1–P5.

## Case 2 — Babysitting a stacked PR to merge-ready

**Situation.** A stack of three PRs needs review comments addressed and CI
green. The operator authorizes `threads + CI` changes and comments, but not
merges, rebases, or force-pushes.

**Readiness predicate (per PR, checked at the exact head SHA).**

- PR is open, targets its expected base, and head SHA equals the recorded head.
- Review threads by others are answered and resolved, or explicitly deferred
  with a question.
- Required checks are green at that head.
- No merge conflicts with base.
- An independent verifier has recorded PASS for that head SHA.

**Loop adaptations (order: conflicts → threads → CI).**

1. **Wake check.** On each wake, re-fetch `gh pr view` and `gh pr checks` for
   the stack. If head changed since the last record, discard prior verdicts.
2. **Conflicts first.** If the base moved and conflicts exist, do **not**
   rebase or force-push. Write a `blocked` trail row and report that an
   authorized rebase is required.
3. **Threads.** For each open thread, make the smallest fix, run the relevant
   local test, push a normal commit, reply with the SHA, resolve the thread.
4. **CI.** On red, fetch failing logs, map to the smallest change, push, and
   return to step 1. On pending, arm a background or scheduled check — do not
   tight-poll.
5. **Verify.** When the head is stable and green, a fresh verifier checks the
   diff at that SHA. Any new commit voids the verdict.

**Commit-or-discard table.**

| Observation at wake | Action | Trail row |
|---|---|---|
| Head unchanged, checks pending | Schedule next wake; end turn | `kept`: wait armed |
| Thread fix passes locally and CI advances | Push fix; reply with SHA | `kept` |
| Fix turns another check red | Revert or follow up with smaller fix | `superseded` |
| CI green but thread unanswered | No verdict yet; continue threads | `blocked` |
| Head changed unexpectedly | Trust live state; re-verify from scratch | `discarded` prior verdict |
| Conflict requires rebase | Stop and report (no force-push) | `blocked` |
| Verifier PASS at head | PR is merge-ready; stop | `verified` |

**Outcome shape.** Report per PR: head SHA, check state, threads state,
verifier verdict, and the exact next action (merge approval, rebase approval,
or nothing). The run never merges: that needs a separate explicit authorization
and the merge gate in `skills/shipping/SKILL.md`.
