---
sow: archive-arch
project: governance-layer
rev: 7
n: 7
schema_rev: 14
seat: VERIFIER
created: 2026-07-21
updated: 2026-07-21
supersedes: 6
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 1e7570c
last_head_work_repo: 1e7570c
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-06-classa-sampling.md
ledger:
  - claim: item-2-classA-sampling-done-durable-and-master-approved
    state: FINDING
    commit: 1e7570c
    check: "git merge-base --is-ancestor 1e7570c origin/main -> true (AA-VER-24). SOW-06 filed the A1.1 Class-A sampling verdict (16 streams / 106 files, voice-cast miscount corrected, A/A-validated); RULING-041 s1 APPROVED it and adopted 16/106 as the operative RUN worklist. Falsifiable: git fetch then re-run the ancestor check; read RULING-041 s1 to EOF."
  - claim: item-3-author-rate-sampling-remains-GATED-at-1e7570c
    state: FINDING
    commit: 1e7570c
    check: "none - gate-state read off disk: git log --oneline since cfbae9c shows NO promote/backfill/migrate-run commit (grep -iE 'promote|backfill|migrate.?run' -> empty at this session); RULING-026 s2 names the --promote citation backfill queue-position-1, unlanded. RULING-041 s4 confirms GATED. Falsifiable: a git log showing the transactional backfill merged green lifts the hold - RE-VERIFY OFF DISK at resume, it may have moved."
  - claim: numbering-and-seat-schema-settled-by-RULING-041
    state: FINDING
    commit: 1e7570c
    check: "none - RULING-041 s3 read to EOF: one stream one chain, rev: and n: advance together across seats, seat: canonized org-wide as the incarnation marker, supersedes: points at prior n. This SOW-07 is filed under that rule (rev 7 / n 7 / supersedes 6 / seat VERIFIER). Falsifiable: re-read RULING-041 s3."
---
# ARCHIVE-ARCH SOW-07 - HANDOVER: the VERIFIER seat pauses at a clean queue boundary
> **Created:** 2026-07-21 · **Last-updated:** 2026-07-21 · **Status:** `HANDOVER` (lifecycle `HANDOVER`)
> **Seat: VERIFIER** (charter A1, second incarnation, session-resume). A session-pause handover -
> the seat does NOT stand down; queue item 3 remains, gated. This hands a fresh incarnation the
> whole session state from one file, and carries the successor spawn inline (tail) so it cannot be
> lost in a task dir - the BOOT-MASTER s0 failure that voided a prior boot doc.

A session HANDOVER, not a seat closeout - distinct from SOW-02 (the AUTHOR stand-down, seat
closing). The VERIFIER seat stays open with RULING-037 s4 item 3 unstarted-and-gated.

## What this session did (queue item 2, end to end)
Executed RULING-037 s4 item 2 - sampled SOW-01's inherited Class-A counts per RULING-023 A1.1 -
and filed the verdict as SOW-06 (`1e7570c`), durable on origin/main, Master-APPROVED (RULING-041
s1). Arc: settled the two-spawn conflict off disk (the SOW-05 handover is ground, the appended
Master spawn was a spent top-of-session order - SOW-04/-05 both on disk, item 1 done); read the
governing law to EOF including RULING-023 A1.1 direct (not via charter quotation); ground-truthed
the Class-A set two ways; caught the grep-vs-grade trap by A/A-validating the reconstructed
predicate against sow-lint's own boundary before letting its count supersede SOW-01's; filed
SOW-06, self-linted, corrected its own rev/supersedes defect pre-commit (AA-VER-23, ahead of
RULING-041 s3's review-cycle catch - see RULING-041 A1), committed both SOW + diary, pushed.

## The verified product (filed in SOW-06, approved in RULING-041 s1)
**Class-A wholly-pre-schema set: 16 streams / 106 files** (NOT SOW-01's 17 / ~120). The one real
error corrected: **voice-cast is schema-visible** (its SOW-01-recon-and-forks.md GRADES where a
genuine pre-schema file SKIPs), so it is not Class A; SOW-01's "~120" was a loose round-up (rows
summed to 107) inflated by that miscount. The sixteen: hud 16, platform 11, spokenform 11, seam 9,
phase-dg 9, T-10 9, d1 8, d2 8, T-6 5, notation-text 5, materializer-split 4, directional-facing 3,
fx-6 3, LS-00 2, T-5 2, render-quality 1. This is the operative RUN worklist (RULING-041 s1),
superseding SOW-01's table for all RUN planning.

## Queue status (RULING-037 s4)
1. Class-B refresh - DONE (SOW-04, prior session).
2. Class-A A1.1 sampling - DONE, filed, durable, approved (SOW-06 / RULING-041 s1). THIS SESSION.
3. Sample at the author's rate - GATED until the --migrate RUN lifts (RULING-026 s2 --promote
   backfill unlanded at `1e7570c`). Verifier samples; verifier does not run the migration.

## Settled this session (was open, now closed - do not re-litigate)
- **Numbering + seat schema (RULING-041 s3):** one stream one chain; rev/n advance together across
  seats; `seat:` canonized org-wide as the incarnation marker; supersedes points at prior n. The
  twice-carried numbering fork is answered - file under it, do not re-raise.
- **SOW-01 amend vs standing-correction (RULING-041 s2):** SOW-01 left unamended; SOW-06 is its
  standing correction; the RUN reads the latest verifier verdict. Append-don't-revert.

## Open Master calls carried (surfaced, not self-decided)
- **Ledger reads-against vs landed SHA (observed, not directed):** SOW-06's ledger carries
  `commit: 8f98dd0` (reads-against HEAD) while the file landed at `48a4f5f`/`1e7570c`. Consistent
  with RULING-037 s2's reads-against framing, not flagged a defect by RULING-041 - recorded so a
  verifier sampling THIS chain later sees the divergence named, not silent.
- **Verifier-filings-on-trunk vs branch:** this session committed direct to `main` (archive-arch
  has no feat/ branch - single checkout); pushes were clean fast-forwards of my own single commits,
  guarded by `git log @{u}..HEAD` before each (a foreign Master commit landed mid-session at
  `7b5d67d` - normal with three Masters, fast-forwarded cleanly). RULING-007 reserves trunk pushes
  to Master; a feat/ branch for merge is a one-line change to the next commit ritual if wanted.

## Instrument caveats (register, RULING-026 s4.4 - record, never chase)
- sow-lint banner prints **v0.4**, wheel is **0.10.0** (ground on `uv tool list`, RULING-027 A2).
- **8 UNKNOWN rev-lettered chains** (STATE.md:23-39) are Class C / defect-c (resolver limitation,
  NOT pre-schema) - correctly absent from the sixteen; the RUN must not misclassify them as Class A.
- `Charter-*` / `genre: cosign` files hit the genre-skip class (RULING-026 s4.4(e)) - board
  under-counts there; known defect, not a Class-A concern.
- **BOOT-DOC DRIFT (third sighting, RULING-041 s4):** in-context boot docs + CLAUDE.md name the
  retired `sovereignagents-sows` / flat `ducktyper/ruling/` layout; live is `sovereignagents/org`
  with `governance-layer/` + top-level `ruling/` (TOPOLOGY.md). No commit reaches this - it is the
  operator's Project-copy refresh. The repo wins (s0); trust bytes over the boot docs' repo names.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes. One craft lesson banked
in learnings/ (the grep-present-vs-board-grades predicate trap; A/A-validate-before-supersede).

## Durability audit
`last_head_sow_repo: 1e7570c`, confirmed contained in origin/main (AA-VER-24). SOW-06 durable.
A resuming Claude's first ancestor check passes. STATE.md is derived (dirty-uncommitted by design);
it regenerates whole on the next `sow-lint --board` / boot.

## Resume pointer (one line)
archive-arch VERIFIER paused at a clean boundary: items 1 (Class-B) and 2 (Class-A A1.1) DONE and
durable (SOW-04, SOW-06), item 2 Master-approved (RULING-041 s1). NEXT: item 3 - sample migrated
frontmatter at the author's rate, GATED on RULING-026 s2 --promote backfill (unlanded at `1e7570c`;
RE-VERIFY OFF DISK before resuming - it may have moved). Resume from SOW-06 + this file.

ARCHIVE-ARCH-SOW-07-HANDOVER-AA-VER-25
====
SPAWN: archive-arch VERIFIER (next incarnation, session-resume)

`seat: VERIFIER` - state it explicitly in your Message-1 handshake (charter A1). You CONTINUE the
seat; you are not a fresh AUTHOR and you do NOT run the --migrate RUN (the author's lane, and it
is gated regardless).

The handshake you echo first (BOOT-LITTLE-CLAUDE s8.2), before any block:
  Stream: `archive-arch` · Seat: VERIFIER (charter A1) · SOW: SOW-08 next (`n: 8`, continuing the
  ONE chain, seat recorded - RULING-041 s3 settled this; do not re-raise numbering) · DoD: <read
  the gate first, then fill - see below>

Your DoD is CONDITIONAL on a gate you must read off disk FIRST:
- If the --promote citation backfill has LANDED since `1e7570c` (check:
  `git log --oneline | grep -iE 'promote|backfill|migrate.?run'`, and read RULING-026 s2 to EOF
  off disk - it may have moved), item 3 is LIVE: sample migrated frontmatter at the author's rate
  as batches land, filing each verdict as a FINDING naming the sampled file + check.
- If it is STILL unlanded, item 3 stays GATED and there is no available verifier work on the seat's
  path. That is not a failure - an open gate fences one direction, it does not halt the stream
  (BOOT-LITTLE-CLAUDE s5). Say so plainly and hold; do not manufacture work.

First reads, to EOF, off disk (unread is UNKNOWN - do not build on a summary, including THIS one;
it is an instrument, the files are the ground - s0 binds every role):
- `governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-07-handover.md` (this file) - session state.
- `ARCHIVE-ARCH-SOW-06-classa-sampling.md` - the approved item-2 product you build on.
- `governance-layer/ruling/RULING-041-*.md` incl. Amendment A1 - your reception + the numbering/seat
  schema + the pre-satisfied-directive lesson. READ A1: the latest appended act governs (RULING-014 s3).
- `ARCHIVE-ARCH-CHARTER-01-marching-order.md` incl. A1 - your seat + verification rules.
- `ducktyper/ruling/RULING-023` incl. A1.1 - YOUR SAMPLING LAW, direct to EOF (do not rely on the
  charter's quotation of it).
- `governance-layer/ruling/RULING-037` s4 (queue), `RULING-040` s3, `ducktyper/ruling/RULING-017` s2
  (author claims / verifier checks), `RULING-026` s2 (the gate - RE-CHECK it is still unlanded off
  disk) and s4.4 (the caveat register).
- `TOPOLOGY.md` at the repo root - the fact table; boot from it, not from memory, not from stale
  boot docs (the drift below).

Method you inherit, proven twice and reusable (SOW-04 Class-B, SOW-06 Class-A): when a tool has no
per-item query mode, reconstruct its predicate by hand, then A/A-validate the reconstruction against
the tool's own aggregate boundary (a known-in item must grade, a known-out must skip) BEFORE any
count it yields supersedes a prior one. RULING-041 s1 flagged a --predicate-check mode as a worthy
toolsmith back-burner item - not yours to build (you sample; DS-6 is toolsmith).

Verify-don't-trust: sows repo is `sovereignagents/org` at
`/Users/riverar/repos/profrodai/sovereignagents/org` (NOT the retired sovereignagents-sows - your
context may carry stale boot copies naming it + a flat ducktyper/ruling/ layout; the repo wins, s0,
and this is a known third-sighting drift the operator refreshes out-of-band). `sow-lint` on PATH,
no flags, walks up from a path; banner reads `v0.4` but the wheel is 0.10.0 (RULING-027 A2 - ground
the version on `uv tool list`, not the banner). Shared trunk: HEAD moves between your blocks and
foreign Master commits are NORMAL - find your commit by path (`git log -- <your/path>`), and
`git log @{u}..HEAD` before every push. `last_head_sow_repo` to check durable: `1e7570c`.

Two honest limits on this handoff:
1. This spawn message is an INSTRUMENT, not the ground (s0 binds every role). Read the charter and
   rulings to EOF and trust those bytes over any line here; if they disagree, the files win and you
   report the drift.
2. The item-3 gate state is READ AS OF `1e7570c` and is the single thing most likely to have changed
   before you resume. Re-verify it off disk as your first substantive act after boot - do not build
   on this file's "GATED" claim.

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.
