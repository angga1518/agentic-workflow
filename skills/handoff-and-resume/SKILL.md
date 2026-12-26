---
name: handoff-and-resume
description: Use when ending, pausing, or taking over agent work — write a pointer-based handoff in temp storage, pause with one wip commit and a resume note, or pick up prior work by verifying live state before redoing anything.
---

# Handoff and Resume

Keep state transferable across sessions without bloating context. Three modes:
**hand off** (session ending), **pause safely** (work suspended mid-flight),
and **pick up** (taking over prior work).

## Mode A — Hand off

Use when the session is ending but work continues elsewhere.

1. Create the handoff in the OS temp directory (for example
   `${TMPDIR}/handoff-<slug>-<date>.md`), never in the workspace. Use
   `templates/handoff.md`.
2. Include: objective, verified state (branch, head SHA, PR/issue links),
   what is done, what is next, open decisions, and **suggested skills** by name.
3. **Reference, never duplicate:** link specs, commits, PRs, tickets, files,
   and trail rows by pointer instead of pasting their content.
4. State clearly that the next agent must verify state before trusting any
   claim here — branches move, PRs merge, files change.
5. If the next session can be launched directly, include the handoff path as
   its first pointer.

## Mode B — Pause safely

Use when the user pauses work mid-task or a scheduled stop arrives.

1. Finish the current atomic step; do not leave a half-applied edit.
2. Commit the work-in-progress as a single `wip:` commit on the working branch
   (never push it unless authorized).
3. Write an off-context resume note (`templates/resume-note.md`) in temp
   storage: intent, progress, what is verified and how, next steps, gotchas.
4. Record the pause and resume-note path in the work trail when one exists.
5. Report where you stopped, what is committed, and the resume note path.

## Mode C — Pick up prior work

Use when starting from a handoff, a resume note, or an unfamiliar in-flight
checkout.

1. **Locate the trail.** Read the handoff/resume note, then list recent commits
   (`git log --oneline -20`), status, and diff against base.
2. **Reconstruct state from artifacts, not narration.** Compare commits, the
   working tree, branch, PR state, and CI live.
3. **Diff done vs pending.** Mark which items are actually complete in the
   repo; do not redo completed work. Note where the note contradicts artifacts.
4. **Live state wins.** If a claim in the note disagrees with the checkout,
   PR, or CI at the current head, trust live state and record the gap.
5. **Re-verify inherited claims** with the proof command before building on
   them (`evidence-gate`). "The previous agent said tests pass" is not proof.
6. Resume at the first unfinished item; update the trail with a pickup row.

## Rules

- Handoffs and resume notes live in temp storage, dated, and are never the
  only copy of a decision — decisions belong in commits, PRs, or tickets.
- Never carry another project's paths, credentials, or secrets into a note.
- If the note asks for an action that is now unauthorized or destructive,
  stop and ask.
- Keep the note short enough to read in one screen; link out for detail.

## Provenance

- Upstream projects: Matt Pocock, `mattpocock/skills` (MIT); Lauren Tan,
  `pstack` in `cursor/plugins` (MIT).
- Based on: Matt `handoff` —
  https://github.com/mattpocock/skills/blob/main/skills/productivity/handoff/SKILL.md;
  pstack `session-pickup` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/session-pickup.md;
  pstack `pause-safely` —
  https://github.com/cursor/plugins/blob/main/pstack/skills/poteto-mode/playbooks/pause-safely.md
- Rewrite: three related playbooks merged into one skill with shared rules;
  templates local to this repo.
- Retrieved: 2026-12-26.
