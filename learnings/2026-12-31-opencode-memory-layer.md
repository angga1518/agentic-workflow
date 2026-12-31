# 2026-12-31 — OpenCode memory layer (`opencode-mem`)

## Why a memory layer at all

A new agent session starts cold. Standing instructions in `AGENTS.md`
travel well, and the full session transcript is stored locally and can be
resumed, but neither one is a searchable memory the next session can query:
instructions are static rules, transcripts belong to one session, and a
compaction summary only serves the session that produced it. Without a
durable memory layer, the operator re-explains the same preferences and
project context in every session and every harness.

## What this package is — and is not

`opencode-mem` is a third-party OpenCode v2 plugin (MIT) that gives coding
agents persistent memory backed by an embedded local Turso/libSQL vector
database — no separate vector service to run. It is **not** built into
upstream OpenCode. Upstream persistence is instruction files, the local
session database, compaction summaries, and an experimental `home_memory`
flag that exposes a shared markdown workspace (`memory/`, `docs/`,
`scripts/`) with a daily maintenance sweep. None of those provides an
`add` / `search` / `profile` memory tool with cross-project recall;
`opencode-mem` is the layer added here to provide exactly that.

Why this package for a personal setup:

- **Local first.** The database is embedded and stored under a configured
  storage path; memory does not need a hosted account or a network service.
- **Hybrid recall.** Search combines vector similarity (exact cosine over
  stored content and tag vectors) with keyword ranking, which behaves
  better than keyword-only matching for the short, informal prompts an
  operator actually types.
- **Operator profile.** A cross-project profile is synthesized from
  explicit preferences, recurring patterns, and workflows, and injected
  into new sessions — so the Lead starts a direction already knowing the
  operator's communication style, approval habits, and working defaults.

## How it works

1. **Capture.** When a session goes idle, a background extraction turns
   recent turns into stored Request/Outcome entries. Automatic capture can
   be left on; manual `add` covers facts worth keeping verbatim.
2. **Store.** Entries live in per-project shards identified by a hash of
   the project path, with content, tags, type, timestamps, and embeddings.
3. **Recall.** Relevant memories and the operator profile are injected
   into model context automatically; the manual `memory` tool
   (`search`, `list`, `add`, `profile`, `forget`, `list-shards`,
   `migrate`, `export`, `import`, `help`) queries on demand.
4. **Scope.** `project` reads only the current shard; `all-projects`
   searches every shard. Shards are keyed by path, so a moved or renamed
   repo can orphan its shard — `list-shards` finds it and `migrate`
   rebinds it (dry-run first).
5. **Backup and sync.** Backup modes snapshot locally or preview a sync;
   writes that replace data require a preview token issued first and
   explicit operator confirmation before the same call is repeated.

## What the operator gains

The synthesized profile means basic working agreements do not have to be
re-stated per session: preferred language and brevity, plan first then
implement, explicit approval before commits, pushes, merges, or marking
work complete, and terse follow-up prompts that expect the Lead to expand
them into a scoped brief. The profile data itself stays in the local
memory store; this public note records only the mechanism. The kit-level
lesson is generic: keep a durable, searchable memory layer beside
`AGENTS.md`, and let the plan gate's context-gathering step search it
before asking the operator anything it should already know.

## Limits learned from real runs

- **Query wording matters.** Search favors technical English terms and
  tags; a casual-language query can return zero hits for memories that
  exist. Retry with alternate phrasings before concluding nothing is
  stored.
- **Scope misses happen.** Project-scoped search misses memories filed
  under another or a previous path; fall back to `all-projects`, then fix
  the shard with `migrate`.
- **Capture is inferred, not exact.** Extracted entries can compress or
  misread a turn. Treat memory as a recall aid, never as the source of
  truth: live state and fresh evidence win (see `evidence-gate`).
- **Secrets hygiene.** Automatic extraction is broad. Review the profile
  periodically, forget stale or wrong entries by id, and never rely on
  memory content being secret-safe.

## Rules of thumb

- Search memory during plan-gate context gathering, before asking the
  operator repeat questions.
- `add` explicit corrections and decisions worth keeping; let idle
  capture handle the routine trail.
- After moving a repo, run `list-shards` and `migrate` instead of
  rebuilding memory from scratch.
- Verify any recalled SHA, count, or status live before acting on it.

## Sources

- Plugin repository and configuration docs:
  https://github.com/tickernelz/opencode-mem
- Upstream experimental home memory workspace:
  https://github.com/anomalyco/opencode/blob/dev/packages/core/src/plugin/home-memory.ts
