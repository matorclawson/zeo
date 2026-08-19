---
sow: agent-alignment
project: ducktyper
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 1
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-agent-alignment
branch: feat/agent-alignment-doctrine-fixes
last_host: rodbot
last_head_work_repo: DERIVE-AT-DISPATCH
requested_by: "ruling: 302"
resolved_by: null
done_when: |
  Every ACCEPTED item in RULING-302 s2 lands, gated identically to any other
  ducktyper change (dt verify / make agent-smoke):
  (a) /CLAUDE.md exists, ~30-40 lines, first line @AGENTS.md, includes the
      dt-preference directive, the .claude/agents/ pointer, and the explicit
      negative instruction against ever creating claude-md/ in this repo.
  (b) All three .claude/agents/*.md: dangling @claude-md/CLAUDE.md import
      replaced (point at new root CLAUDE.md or drop once it's the auto-load
      entry point); corpus-relative imports (@roles/BOOT-*.md etc.) rewritten
      as explicit cross-repo prose pointers; derived: <org-path>@<sha> added
      to all three; zeo-master.md's permissions section corrected to state
      the REAL check-trunk-guard.sh behavior (push/merge-on-trunk hook-gated
      allowed; rebase-on-trunk/force-push/branch-delete denied).
  (c) .gitignore gains a .claude/ section covering settings.local.json and
      scheduled_tasks.lock; WORK-REPO.md's "make verify" corrected to
      "dt verify"; AGENTS.md's spec-reading list gains render-episode
      SKILL.md and COMIC_SCRIPTING_GUIDE.md; Makefile's episode-render and
      episode-render-fast targets forward --brand; dt doctor's
      SA_MEDIA_ROOT-unset message names .env.example and which commands
      actually need it.
  (d) Two new skills exist: .claude/skills/daily-post-authoring/SKILL.md
      (from docs/authoring/moments-markdown-SKILL.md) and
      .claude/skills/comic-slides-authoring/SKILL.md (from
      docs/COMIC_SCRIPTING_GUIDE.md), both pointing at their source doc
      rather than forking its content, same construction as render-episode.
  Every item verified against real bytes (a real session/command exercising
  the new import chain, the new Makefile flag, the new skill), not merely
  "the file exists" -- presence is not behavior, this repo's own standing
  discipline (RULING-202 s4-adjacent, this session's own repeated lesson
  across screenwriter/covers).
restaufwand: 4   # charter milestones: (1) CLAUDE.md + seat-doc hygiene
  # (a+b, the doctrine-correctness core), (2) the five smaller c-items,
  # (3) the two new skills (d), (4) real verification pass -- a fresh-session
  # style check that the new import chain actually resolves, not just that
  # the files exist. FLAT at introduction.
next_three_acts:
  - "read RULING-302 in full (binding), then agent-alignment-SOW-1 in full
     (the source proposal, exact file paths and line numbers already
     identified by the relay -- use them, don't re-derive)"
  - "item b4 first, alone, its own commit: fix zeo-master.md's stale
     permissions text against a fresh direct read of
     .claude/hooks/check-trunk-guard.sh -- this is the single most
     consequential item (a seat's own governing doc stating something false
     about its own permissions) and should land and be verifiable
     independent of everything else"
  - "then (a) CLAUDE.md, then the rest of (b), then (c), then (d) -- small
     checkpointed commits per RULING-302 s3's own instruction, not one
     giant patch"
ledger: []
---

# SOW — agent-alignment, Rev 2 (charter: implement RULING-302)

## Why this exists

A peer session (zero-employee's Master) proactively audited ducktyper for
agentic/doctrine-alignment gaps at the operator's direction and relayed a
verified proposal (`agent-alignment-SOW-1`). ducktyper Master independently
re-verified every checkable claim against real bytes (read
`check-trunk-guard.sh` in full, grepped all three seat docs' imports,
confirmed the `sow-authoring-SKILL.md` self-declared staleness, confirmed
the Makefile's `--brand` omission against `dt episode-render --help`'s real
flag list) before ruling. `RULING-302` accepted the proposal in full, per
item. This SOW charters the stream that implements it.

## The single most important item, named again so it isn't buried

`RULING-302` §2(b)4: `zeo-master.md`'s "MASTER PERMISSIONS DIFFER" section
currently states `.claude/settings.json` blanket-denies push/merge/rebase.
This is false against `check-trunk-guard.sh`'s real, current behavior (push
and merge-while-on-trunk are hook-gated-ALLOWED since 2026-08-16; only
rebase-on-trunk, force-push, and branch deletion remain denied). This is not
a hygiene nit — it is this seat's own governing document telling a future
Master something false about its own permissions. Land this one first,
alone, independently verifiable.

## Scope

Exactly `RULING-302` §2 (a) through (d), no more, no less. Do not expand
into fixing `docs/authoring/sow-authoring-SKILL.md`'s own staleness (named
explicitly as future, separate work), do not add new `dt` CLI commands, do
not touch `docs/BRAND-SEAM.md`/`docs/CONTENT_LINT.md`/`docs/agents/
overview.md`.

## Required reading, in order

1. `RULING-302` in full — binding, states exactly what's accepted and why.
2. `agent-alignment-SOW-1` in full — the source proposal, with exact file
   paths and line numbers already identified. Use them; re-verify them
   against current bytes (main may have moved since either Master last
   checked) rather than assuming they're still accurate to the line.
3. `.claude/hooks/check-trunk-guard.sh` — read in full before writing the
   corrected permissions text, not summarized from this SOW or the ruling.
4. `.claude/WORK-REPO.md`, `AGENTS.md`, `docs/CLI.md` — the docs this work
   touches or points into.

## Verification discipline

"The file exists" is not the bar. For the new `CLAUDE.md` and corrected seat
docs: confirm the `@AGENTS.md` import actually resolves (Claude Code's own
import mechanic, not assumed). For the Makefile `--brand` fix: run `make
episode-render-fast episode=<some real slug> brand=profrod` (or equivalent)
and confirm `SA_ACTIVE_BRAND` is actually set in the resulting process, not
just that the flag is textually forwarded. For the two new skills: confirm
each is genuinely a summary-and-pointer, not a fork, by diffing intent
against the source doc.

## Merge ritual

Standard: gate on branch (`dt verify` / `make agent-smoke`), file a SOW
stating ready-for-review, do not merge yourself — Master reviews and merges,
same discipline as every other stream this session.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
