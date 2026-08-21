---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: intake/2026-08-21-openai-codex-migration-multi-tool.md
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "a seat is spawned against this stream and either ships the
  --codex bridge (per the charter's WRITE-SET, if recon confirms a
  thin-bridge fit) or files a design/ filing (RULING-286's fifth genre,
  if recon finds something genuinely doctrine-level) - this seed exists
  to make the stream VISIBLE to the board, nothing more"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger: []
next_three_acts:
  - "read CHARTER-codex-multi-tool-adoption.md in this dir to EOF before anything else"
  - "find and read Codex's own real, current documentation on how it discovers
     instructions/agent-definitions/permissions - do not guess from Cursor's shape
     alone, the charter explicitly does not know this yet"
  - "recon the existing --cursor bridge's real implementation (zero_employee's
     scaffold.py or wherever it actually lives) before proposing a --codex
     equivalent, then either build it (charter's WRITE-SET) or file a design/
     comparing approaches if it's not a mechanical fit"
---

# codex-multi-tool-adoption — SEED

This stream holds a CHARTER and no other SOW yet, which would make it
**invisible to the board** if left that way. This filing claims nothing and
ships nothing. It exists so `zeo --triage` can see the stream and a
successor Master can find its boot and delegate it to a stream.

## Why this exists

Operator directive, live in-session 2026-08-21
(`intake/2026-08-21-openai-codex-migration-multi-tool.md`): this org is
migrating some work to OpenAI Codex, likely today or tomorrow. Existing
multi-tool support is Claude Code (native) plus a thin Cursor bridge
(`.cursorrules` symlinked to `CLAUDE.md`, plus `.cursor/rules/000-governance.mdc`).
The ask: make Codex work smoothly too, and use the occasion to be genuinely
multi-tool across Claude Code, Cursor, and Codex — not patch Codex on as an
afterthought.

The charter beside this seed carries the actual job: investigate Codex's
real discovery/persona/permission conventions first (explicitly NOT assumed
or guessed from Cursor's shape), then either build a mechanical `--codex`
bridge directly (authorized in the charter's own WRITE-SET, mirroring the
existing `zeo bridges --cursor` flag) or file a `design/` filing if recon
finds something that would actually change shared doctrine.

Status HELD, not DRAFT: a chosen wait on a spawn, a RESTING state, per the
terminal-state rule this corpus already uses for exactly this shape (see
`github-workflow-adoption-SOW-1-seed.md`, same pattern, same day).

- GOVERNANCE Master, 2026-08-21
