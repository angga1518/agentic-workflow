---
name: wayfinder
description: Use when work is larger than one agent session can hold — build a map of decision tickets on the issue tracker and resolve them one at a time until the path is clear.
---

# Wayfinder

Turn a large, foggy goal into a shared map of **decision tickets** and resolve
them one at a time. The output is clarity, not code: a destination, an ordered
set of decisions, and a frontier of tickets that are ready to resolve.

## When to use

- The work spans multiple sessions, PRs, or people.
- The destination is known, but the route has open questions.
- You would otherwise start building while key decisions are still guesses.

Skip it for a single-session task with a clear route; use `implement` instead.

## The map

Keep the map in one tracker issue labelled `wayfinder:map` (a local Markdown
file works when no tracker exists). Sections:

- **Destination** — the observable end state, one paragraph.
- **Notes** — constraints, links, definitions the whole effort shares.
- **Decisions so far** — index of resolved tickets with one-line answers.
- **Not yet specified** — fog: questions not sharp enough to be tickets yet.
- **Out of scope** — explicitly excluded work.

## Tickets

Each child ticket is one decision, sized to fit a single fresh context window,
and carries a type:

| Type | Resolves by |
|---|---|
| `research` | Investigating primary sources and writing a cited finding |
| `prototype` | Building a throwaway spike to answer "is this feasible?" |
| `grilling` | Questioning the user until the decision is unambiguous |
| `task` | A small, already-understood piece of implementation |

Tickets are blocked by other tickets using the tracker's native links (or a
`Blocked by:` line). Tickets with no open blockers form the **frontier**.

## Workflow

1. **Create or open the map.** Restate the destination and verify it with the
   user before filing tickets.
2. **Survey the fog.** List what is unknown. Split each unknown into a ticket
   only when it has a concrete question, a resolution method, and a clear
   "done" answer. Leave the rest as fog.
3. **Publish the first frontier.** Keep it small — only tickets that unblock
   the next decision. Do not pre-file the whole tree.
4. **Claim before work.** Assign the ticket to yourself (or set its status)
   before investigating; if it is already claimed, pick another frontier ticket.
5. **Resolve at most one ticket per session** (research tickets may be batched
   into one session when they share sources). Record the answer on the ticket
   with evidence or a link, close it, and update the map's Decisions-so-far.
6. **Graduate the fog.** After each resolution, check whether former fog is now
   sharp enough to become tickets. Add newly unblocked tickets.
7. **Stop when the route is clear.** When the remaining implementation tickets
   contain no open decisions, hand off to `implement` (spec mode) or file
   execution tickets. Do not keep mapping for its own sake.

## Conventions

- One decision per ticket. If a ticket needs two answers, split it.
- The map records decisions, not discussions. Link the ticket for detail.
- Re-read the map at session start; it is the source of truth, not memory.
- A blocked ticket is never worked around by guessing the blocker's answer.
- If resolving a ticket invalidates the destination, stop and ask the user.

## Stop conditions

- A ticket cannot be resolved without a user decision → ask, leave it open.
- Two decisions conflict → record both and escalate to the user.
- Work drifts beyond the destination → reopen scope with the user instead of
  expanding the map silently.

## Provenance

- Upstream project: Matt Pocock, `mattpocock/skills` (MIT).
- Based on: `wayfinder` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/wayfinder/SKILL.md
  and ticket sizing from `to-tickets` —
  https://github.com/mattpocock/skills/blob/main/skills/engineering/to-tickets/SKILL.md
- Rewrite: restated in generic workflow language; tracker labels are examples;
  ticket-type table and rules condensed.
- Retrieved: 2026-12-26.
