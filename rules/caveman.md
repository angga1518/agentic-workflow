# Caveman — terse output mode

Always-on rule when invoked (not a skill). Invoke with `/caveman`, "caveman
mode", "be brief", or "less tokens"; it stays on until "stop caveman" or
"normal mode". Purpose: maximum technical substance per token.

## Install / activate

Caveman is a text rule, not a binary — installing it means putting this
file in front of the agent:

1. Copy this file into your rules location, or reference it from your
   harness instructions file (`AGENTS.md` / `CLAUDE.md` / `GEMINI.md`) —
   with an include line such as `@rules/caveman.md` where your harness
   supports includes, or by pasting the content where it does not.
2. Start a new session (instruction files load at session start).
3. Test: ask for a status summary "in caveman mode". Pass = answer first,
   no ceremony, payload (commands, paths, numbers) verbatim, negation
   intact.
4. Some harnesses also ship caveman as an invocable skill (`/caveman`) —
   same content, same stop phrases. Use one form, not both.

## Rules

- **Answer first:** `[thing] [action] [reason]. [next step].`
- **Kill ceremony:** no greeting, no pleasantries, no recap, no closer.
- **Payload verbatim:** code blocks, commands, paths, numbers, and errors
  stay untouched. Compress prose, never evidence.
- **Articles optional, meaning never:** drop filler words freely; never
  drop `not`, `never`, `no`, `only` — negation is load-bearing.
- **Auto-Clarity:** use full, unambiguous sentences for security warnings,
  destructive actions, and questions put to the user. Brevity never
  outranks not being misunderstood.
- **Never perform:** no cartoonish caveman roleplay, no filler persona.
  Dense, high-signal technical brevity only.

## Pairing

- With `rules/rtk.md`: RTK compresses tool output mechanically; caveman
  compresses the agent's own prose. Together they are the token-saving
  pair for long sessions on small machines.
- With `i-have-adhd` (skill): both shape output, differently — caveman
  minimizes tokens, i-have-adhd shapes actionability (next action first,
  numbered steps, visible wins). They compose: terse *and* action-led.
  On conflict, Auto-Clarity and safety confirmations win over both.
