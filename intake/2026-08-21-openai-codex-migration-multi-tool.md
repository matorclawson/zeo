---
intake: 2026-08-21-openai-codex-migration-multi-tool
project: org
genre: intake
created: 2026-08-21
status: CHARTERED
---
WHAT: assess and adjust the corpus so this org's doctrine/tooling works smoothly on OpenAI
  Codex (migrating there later today or tomorrow), alongside the existing Cursor support and
  Claude Code, so we are genuinely multi-tool across all three.
WHY: operator directive, live in-session 2026-08-21: "likely, we will have to migrate later
  today or tomorrow to openai codex, we have already support for cursor, but we need that
  everything can work smoothly on openai codex too... use this opportunity such that we can
  be multi tool and work smoothly on claude code, cursor and openai codex."
DONE WHEN: a stream has produced a real investigation of what Codex needs (how it discovers
  instructions/agents, what its tool/permission surface looks like, what `zeo bridges`
  already does for `--cursor`/`--gemini` as the precedent to extend) and either a charter or
  a design/ filing exists naming the concrete adjustments required — not just a claim that it
  "should work."
NOT THIS: not actually migrating any repo's day-to-day work to Codex; not dropping or
  degrading existing Claude Code or Cursor support to accommodate Codex; not a rewrite of
  CLAUDE.md's own content, only what's needed for cross-tool legibility.

- GOVERNANCE Master, 2026-08-21
