# Implementation Plan — <feature name>

- **Goal:** <one sentence, observable >
- **Architecture:** <how the pieces fit; where the change lives>
- **Spec:** <path or link> · **Design:** <path or link, if separate>
- **Global constraints:** <repo rules, compatibility, non-goals>
- **Review focus:** <what reviewers should scrutinize; known risk areas>

## Files

| Action | Path | Why |
|---|---|---|
| Create | `src/...` | <role> |
| Modify | `src/...` | <role> |
| Test  | `tests/...` | <which behavior> |

## Tasks

### Task 1 — <name>

- **Interfaces:** consumes `<exact signature/type>`; produces `<exact signature/type>`
- [ ] Write the failing test named `<TestName>` in `<path>`; run it, expect FAIL (<reason>)
- [ ] Implement `<signature>` in `<path>`
- [ ] Run the test, expect PASS; run <typecheck/lint command>
- [ ] Commit: `<type>: <intent + evidence>`

### Task 2 — <name>

(same shape)

## Self-review (author, before handover)

- [ ] Every spec requirement maps to a task
- [ ] No placeholders: no TBD, no "handle edge cases" without a named case
- [ ] Signatures consistent across tasks (consumes == produces)
- [ ] Proportionate: plan length justified by the change size
