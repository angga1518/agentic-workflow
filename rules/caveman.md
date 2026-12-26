# Caveman — terse output mode

Always-on rule when invoked (not a skill). Invoke with `/caveman`, "caveman
mode", "be brief", or "less tokens"; it stays on until "stop caveman" or
"normal mode". Purpose: maximum technical substance per token.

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
