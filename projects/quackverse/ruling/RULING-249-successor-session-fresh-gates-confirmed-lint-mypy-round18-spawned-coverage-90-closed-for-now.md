---
ruling: "249"
title: "Successor session opens RULING-248's handover: all four gates re-measured live on main @ 1010e9ee, byte-identical to RULING-248's claim (lint GREEN, test-fast 1968/4, coverage 90.06 percent, typecheck 391/97). quackverse-track-B's NEEDS-MASTER board rows (SOW-4/5/9) are stale board noise, not a live question -- the chain closed at SOW-11 CLOSEOUT under RULING-229, already ruled. coverage-90 stays CLOSED, no new charter authorized -- pushing past 90 percent is not chartered by this ruling. lint-mypy-backlog round18 is spawned fresh off origin/main toward the named github/utils/api.py cluster."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/ruling/RULING-248-session-handover-coverage-gate-closed-typecheck-substantially-advanced-read-this-first.md (a RULING, not a SOW -- no n: field exists for this genre; its own s7 poses the three open acts RULING-249 answers)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- lint-mypy-backlog round18's first SOW cites RULING-249"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-249 — successor session opens RULING-248's handover

## 0 — first act: re-measured, not trusted

Per RULING-248 s7 and CLAUDE.md's TEXTUAL-vs-BEHAVIOURAL rule, every number in RULING-248
was re-run live on the actual committed `main` tip before any decision below — a SOW/ruling
saying a gate passed is not the experiment.

`[BYTES-READ: fresh `make lint`, `make test-fast`, `make test`, `make typecheck`, this
session, on `main` @ `1010e9ee` — verified in sync with `origin/main` first via `git fetch`.]`

| gate | RULING-248 claim | live re-measure, this session | match |
|---|---|---|---|
| `make lint` | GREEN, 0 errors | GREEN, 0 errors | yes |
| `make test-fast` | 1968 passed / 4 skipped | 1968 passed / 4 skipped | yes |
| `make test` (coverage) | 90.06% | **90.06%** | yes |
| `make typecheck` | 391 errors / 97 files | 391 errors / 97 files | yes |

Ground holds exactly. `quackverse` repo tree is clean, HEAD matches `origin/main`.

## 1 — the `track-B` board rows are stale, not a live NEEDS-MASTER item

`sow-lint --triage` (`zeo --triage`) listed `quackverse-track-B SOW-4/5/9` (2026-07-10/11) as
NEEDS MASTER — the oldest open items on the whole board. Read to ground before ruling on
them (§0 discipline: before you cite a filename, `find` and read it):

- `SOW-4`, `SOW-5`, `SOW-9` each do carry `status: RULING-REQUESTED` in their own frontmatter.
- But the chain **continues past them**: `SOW-10` (`status: SHIPPED`, "RATIFIED by Master"),
  `SOW-11` (`status: CLOSEOUT`), `SOW-12` (`status: FINDING`, archaeology-recon).
- `RULING-229-track-b-remaining-rows-close-on-the-same-terminal-state-ground-070-used.md`
  already rules this shut, and `RULING-070-track-streams-questions-disposed.md` disposed the
  underlying questions.

**Ruling: no action owed.** This is the board's own documented failure mode
(TOOL-RUNBOOK: "39 OPEN is the CEILING, not the truth") — superseded revs still carrying a
WORKING status get counted by a scan that doesn't walk the chain to its tail. Not a defect in
this session's charter to fix; named here so a successor does not re-open it a third time.

`editorial-recon SOW-1` (ducktyper, NEEDS MASTER bucket) is the same shape: the real files are
`EDITORIAL-RECON-SOW-01-findings-rev-*.md` (a-z), and `RULING-067-rev-p-sfx-disposal.md`
already answers it — also listed correctly under "NEEDS A SUCCESSOR, ruled, maybe unread."
Ducktyper-scoped, outside this ruling's `scope: project:quackverse`; named for completeness,
not acted on here.

## 2 — decision: `coverage-90` stays closed

RULING-248 s3 already established the chain's own charter (90% coverage) is MET and named
real remaining low-coverage surface as a *future* option, not an inherited obligation
(`pandoc/operations/md_to_docx.py` 80%/37 missed, `modules/protocols.py` 68%/24 missed,
`registry.py` 87%/24 missed, `tools/base.py` 42%, `tools/context.py` 70%,
`tools/mixins/env_init.py` 72% — confirmed present in this session's own live `make test`
run, `[BYTES-READ]` above, same file:line shape as `SOW-10` s386-390 named).

**Ruling: no new charter.** Pushing past 90% is a new ask for a future session to make
explicitly (RULING-248 s6 already said this; restated here as the successor's own act, not
inherited passively). `coverage-90`'s chain remains at `SOW-11` CLOSEOUT; nothing spawned.

## 3 — decision: `lint-mypy-backlog` round 18 spawned

The chain is healthy, resume-ready, byte-identical to `main` at pause (`SOW-43`, `n:43`,
`status: HELD`). RULING-234's own target — typecheck clean, 0 errors — is not yet met
(391 remain). No blocker named in `RULING-248` s5 prevents a fresh round.

**Ruling: spawn `quackverse-lint-mypy-backlog` round 18** (next SOW `n: 44`, `supersedes: 43`,
per `zeo --locate` read live this session), fresh worktree off current `origin/main`
(containing `1010e9ee` at minimum), same standing instructions as round 17 carried forward:
- rebase onto `origin/main` at the start of every round (RULING-244's binding lesson, followed
  without exception across eight sub-rounds last session);
- check `make test`'s coverage number alongside lint/typecheck every round, not only at merge
  time (RULING-248 s4's NEW lesson — the floor is live and binding now, a defensive guard can
  drop it);
- first target: the deferred `github/utils/api.py` 8-finding cluster (SOW-42 s2 / SOW-43),
  needing a shared-guard design decision plus its own new coverage in the same pass, per
  RULING-248 s5.

## 4 — what this ruling does not do

- Does not re-litigate `RULING-232`'s mint collision, the duplicate `LLMIntegration` class
  question, or the `log_level: int | str` signature mismatch — all named in RULING-248 s5,
  none blocking, none actioned here.
- Does not authorize anything beyond RULING-234's original "typecheck runs clean" target.
- Does not touch the `org` repo's uncommitted working-tree changes observed this session
  (`branch-lifecycle-and-parallel-seats` charters, a `DRAFT-RULING-NNN`) — three concurrent
  `zeo-master` processes were confirmed live via `ps aux` this session; that work belongs to a
  sibling Master seat and is left untouched, per the shared-trunk doctrine (CLAUDE.md, "you
  are not the only writer").

- MASTER (quackverse), 2026-08-16
