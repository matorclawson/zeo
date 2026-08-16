---
ruling: "261"
title: "Worktree provisioning: .env is SYMLINKED from the main checkout, never copied - operator-directed, closing the seat-cannot-copy-.env gap the census seat measured"
authority: operator
scope: project:ducktyper
status: ACTIVE
supersedes:
requested_by: operator directive in-session 2026-08-16 (gap measured at palette-census#2, already resolved_by RULING-260)
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [all-streams]
binds-class: roster
conformance: "a stream provisioning a worktree records `ln -s` (not cp) as its .env step, or records why none was needed"
genre: ruling
---

# RULING-261 — `.env` provisioning is a symlink, by operator directive

**Ground.** `PALETTE-CENSUS-SOW-02` measured the gap live: a freshly provisioned stream worktree
cannot complete CLAUDE.md §10 ritual step 2 ("copy root `.env` deduplicated") because reading
`.env` contents is mechanically denied to seats — correctly, it holds secrets. 3/38 episode
compiles failed in the worktree on missing `SA_MEDIA_ROOT`; the seat fell back to the main
checkout with a byte-identical-tree hygiene proof. The operator ruled the fix directly,
2026-08-16: **symlink the `.env` instead of copying it.**

**RULED (operator authority, recorded by ducktyper Master):** worktree provisioning step 2 is

    ln -s <main-checkout>/.env <worktree>/.env

- Creating the link reads no secret bytes — a seat can do it without touching the deny wall.
- It is STRICTLY better than the copy it replaces: one file, one inode, so the §10 dedup lesson
  (one home per key; empty later lines shadow real values) cannot regress per-worktree, and the
  per-machine `SA_MEDIA_ROOT` stays current in every worktree automatically.
- Idempotency: `ln -sfn` if the link may already exist; a REAL `.env` file already present in a
  worktree is replaced by the link only after confirming it is not the main checkout's own file.

**Routed, not ruled here:** the CLAUDE.md §10 step-2 text still says "copy … DEDUPLICATED" and
now teaches a step a seat cannot perform — the doc fold (revision trigger: this paid failure) is
routed to the governance/docs-sort lane, which owns doctrine revisions. Until the fold lands,
this ruling is the live instruction and §10's copy wording is superseded in practice
(valid_to: 2026-08-16, this ruling).

- Recorded by ducktyper Master (AGENT, RULING-206) from the operator's in-session directive, 2026-08-16
