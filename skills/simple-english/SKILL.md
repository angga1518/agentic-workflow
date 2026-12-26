---
name: simple-english
description: Use for technical reports, documentation, READMEs, guides, and error messages — write in ASD-STE100 Simplified Technical English so a tired non-native reader cannot misread an instruction. Also on triggers STE, "make this readable", "de-slop".
---

# Simple English (ASD-STE100)

STE is the controlled language aerospace uses for maintenance manuals. Its
rules exist so a tired reader who is not a native speaker cannot misread an
instruction. Write for that reader: each sentence must survive one read.
This skill is a pragmatic distillation for software text, not the full
standard (official wording: https://asd-ste100.org).

## Words

- **One item, one name.** Do not call it "config" here and "settings" there.
  Pick one term per item and keep it through the document.
- **One word, one meaning, one part of speech.** Use approved words only as
  the listed part of speech and only with the approved meaning.
- Domain vocabulary is legal as technical nouns ("webhook", "endpoint",
  "commit") and technical verbs ("deploy", "compile"). Do not use technical
  nouns as verbs ("webhook the event") or technical verbs as nouns.
- Multi-word nouns: three words or fewer; break longer chains with
  prepositions ("the timeout value for the connection pool").
- American spelling. No slang, regionalisms, or jargon nouns.

## Verbs and modals

- Active voice. Imperative for instructions ("Run the migration").
  Descriptive text explains; it does not instruct.
- Simple forms only: infinitive, imperative, simple present/past/future,
  past participle as adjective ("the cached response"). No present perfect
  ("has completed" → "is complete"), no "-ing" as a verb, no phrasal verbs
  ("set up" → "install"/"configure", "go down" → "decrease").
- Describe actions with verbs, not nominalizations ("compress the file",
  not "perform compression of the file").
- **Modals: can, will, must only.** Banned: should, would, may, might,
  could. A requirement becomes "must"; a suggestion is stated as a fact
  with its reason or deleted; possibility is "can".
- Part-of-speech traps: "test/check/work" are nouns ("do a test", "make
  sure that …"); "help" is a verb (noun: "aid").

## Sentences and structure

- Short, complete sentences. No contractions, no telegram style: keep
  articles and the word "that" ("Make sure that the file exists").
- Procedural text: max 20 words per sentence, one instruction per sentence,
  required condition before the command ("If the build fails, read the log").
- Descriptive text: max 25 words, one new fact per sentence, one topic per
  paragraph, max six sentences per paragraph.
- Vertical lists for complex text; connecting words ("Then", "As a result");
  an article or demonstrative before nouns.
- No semicolons: write two sentences. Code identifiers, numbers with units,
  abbreviations, and quoted text each count as one word toward the limit.

## Safety text

Start with the command or condition, then the risk: "CAUTION: Do not use
the `--force` flag against production. The flag deletes rows that do not
match the source." Never bury the instruction after the explanation.

## Substitutions (delete the word if it carries no fact)

| Instead of | Write |
|---|---|
| leverage, utilize | use |
| in order to / prior to | to / before |
| ensure | make sure that |
| it is worth noting, crucially, simply, just | (delete) |
| robust, powerful, comprehensive | (delete, or give the measurable property) |
| enables you to | you can |
| e.g. / i.e. / etc. | for example / that is / name the items |
| gracefully handles | say what it does ("retries three times, then stops") |
| out of the box / under the hood | by default / internally |
| and/or | pick one, or "X, or Y, or both" |

Consistency pass: collapse check/verify/confirm/validate/ensure,
config/configuration/settings, delete/remove/drop, error/issue/problem,
run/execute/invoke to one term per meaning.

## Untouchables and limits

Leave exact: code blocks, inline code, identifiers, CLI commands, flags,
file paths, quoted error/log lines, product and endpoint names, config
keys. Do not apply STE to marketing or brand voice — it deletes persuasion
by design; offer it for the docs instead.

## Provenance

- Based on the owner's private team copy of this skill (not linked
  publicly), itself a paraphrase of ASD-STE100 Issue 9 rules for software
  text. The official ASD dictionary is copyrighted and is not reproduced
  here; the mechanics above are generic.
- Rewrite: 53-rule catalog distilled to the rules agents actually break;
  rewritten and genericized for this public kit. MIT (this repository).
- Retrieved: 2026-12-26.
