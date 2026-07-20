---
sow: archive-arch
project: governance-layer
rev: 1
n: 5
schema_rev: 14
seat: VERIFIER
created: 2026-07-20
updated: 2026-07-20
supersedes:
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: cfbae9c
last_head_work_repo: cfbae9c
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-CHARTER-01-marching-order.md
ledger:
  - claim: sow-04-classb-refresh-filed-and-durable
    state: FINDING
    commit: 53bea60
    check: "git merge-base --is-ancestor 53bea60 origin/main -> true (AA-VER-11); SOW-04 carries the 135 invisible / 47 visible / 182 total refreshed count, A/A-validated against sow-lint 0.10.0 skipped-boundary. Falsifiable: git fetch then re-run the ancestor check."
  - claim: queue-item-1-done-item-2-next-item-3-gated
    state: FINDING
    commit: 53bea60
    check: "none - queue-state read against RULING-037 s4: item 1 (Class-B refresh) satisfied by SOW-04 ledger 1; item 2 (Class-A A1.1 sampling) unstarted; item 3 gated on RULING-026 s2 --promote backfill, unlanded at cfbae9c. Falsifiable: a git log showing the transactional backfill merged green lifts item 3."
---
# ARCHIVE-ARCH SOW-05 - HANDOVER: the VERIFIER session pauses at a clean queue boundary
> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** `HANDOVER` (lifecycle `HANDOVER`)
> **Seat: VERIFIER** (charter A1, second incarnation). Session-pause handover - the seat does NOT stand down; queue items remain.

A session HANDOVER, not a seat closeout - distinct from SOW-02 (the AUTHOR stand-down, seat closing). The VERIFIER seat stays open with RULING-037 s4 items 2-3 unstarted. This record hands a fresh incarnation the whole session state from one file, and carries the successor spawn inline (tail) so it cannot be lost in a task dir - the BOOT-MASTER s0 failure that voided a prior boot doc.

## What this session did (queue item 1, end to end)
Executed RULING-037 s4 item 1 - the Class-B refresh - superseding DS5-DIAG-302's stale counts with a first-party, reproducible, instrument-validated measurement, filed as SOW-04 (`53bea60`), durable on origin/main. Arc: read the two authorizing rulings + charter + census to EOF (AA-VER-03/04/05); confirmed authorization has bytes after an ls-scare (AA-VER-02 - the rulings live under governance-layer/ruling/, missed by the first ls); measured 135/47/182 with a sha-pinned script (AA-VER-07); A/A-validated the discriminator against sow-lint's own skipped boundary after a VOID first attempt (AA-VER-08 void -> AA-VER-09 clean); self-linted and filed (AA-VER-10/11).

## The refreshed count (the product, filed in SOW-04)
speechbubble 58/62 (0 delta) · llmals 38/53 (+1 vs stale, unattributable to a file) · arch-sep 20/46 (0) · editorial-recon 19/21 (pins "near-0" to exactly 2). Denominators byte-identical to DS5-DIAG-302, so deltas are clean. "Invisible" = not board-gradeable (no parseable frontmatter), validated as the tool's own boundary.

## Queue status (RULING-037 s4)
1. Class-B refresh - DONE, filed, durable (SOW-04).
2. Sample SOW-01's inherited Class-A counts per RULING-023 A1.1 - NEXT, unstarted. The ~120-file, 17-stream ducktyper pre-schema set. Sampled at rest; MANDATORY before any count drives a RUN.
3. Sample at the author's rate - GATED until the --migrate RUN lifts (RULING-026 s2 --promote backfill unlanded at `cfbae9c`). Verifier samples; verifier does not run the migration.

## Open Master calls carried (surfaced, not self-decided)
- SOW-numbering: filed n:4/n:5 continuing one archive-arch chain with `seat:` recorded per-SOW (charter A1 implies one chain; RULING-040 s2's "new number" is the ruling layer). Master overrides if a distinct verifier chain is wanted.
- Verifier-filings-on-trunk vs branch: this session committed direct to `main` (archive-arch has no feat/ branch - single checkout). RULING-007 reserves trunk pushes to Master; the pushes were clean fast-forwards of my own single commits. A feat/ branch for merge is a one-line change to the next commit ritual.
- Visible-but-nonconformant Class-B files (SOW-04 ledger 3): a slice of "visible" files grade but FAIL (sb-SOW-13: project-missing + schema_rev:13<14). A distinct state from invisible and clean; a docs-conformance matter for those streams, not archive-arch's to fix (circle of control).

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes. Two lessons banked in learnings/ (the s2 rc-pipe recurrence; the discriminator-validation craft).

## Durability audit
`last_head_sow_repo: cfbae9c`, confirmed contained in origin/main. SOW-04 (`53bea60`) confirmed on origin (AA-VER-11). A resuming Claude's first ancestor check passes. STATE.md is derived (dirty-uncommitted by design); it regenerates whole on the next `sow-lint --board` / boot.

## Resume pointer (one line)
archive-arch VERIFIER paused at a clean boundary: item 1 (Class-B refresh) DONE and durable in SOW-04. NEXT: item 2, sample SOW-01 Class-A counts per RULING-023 A1.1 (read A1.1 to EOF first - see spawn). Item 3 gated on RULING-026 s2. Resume from SOW-04 + this file. `last_head_sow_repo: cfbae9c`.
ARCHIVE-ARCH-SOW-05-HANDOVER-AA-VER-12
====

SPAWN: archive-arch VERIFIER (next incarnation, session-resume)
`seat: VERIFIER` - state it explicitly in your spawn message (charter A1). You continue the seat; you are not a fresh AUTHOR and you do not run the --migrate RUN.

First reads, to EOF, off disk (unread is UNKNOWN - do not build on a summary, including this one):
- `governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-05-handover.md` (this file) - session state.
- `ARCHIVE-ARCH-SOW-04-classb-refresh.md` - the filed Class-B result you build on.
- `ARCHIVE-ARCH-SOW-01-dark-pile-census.md` - the Class-A counts you sample next (the "Class A" table).
- `ARCHIVE-ARCH-CHARTER-01-marching-order.md` incl. A1 - your seat + verification rules.
- `ducktyper/ruling/RULING-023` incl. A1.1 - YOUR SAMPLING RULE. Read it DIRECT to EOF: this session had A1.1 only via quotation inside the charter, sufficient for the Class-B refresh but NOT for driving the Class-A sampling method. Read the bytes before you sample.
- `governance-layer/ruling/RULING-037` s4 (queue), `RULING-040` s3 (the citation you owe), `ducktyper/ruling/RULING-017` s2 (author claims / verifier checks), `RULING-026` s2 (the gate - re-check it is still unlanded off disk; it may have moved).

Queue (RULING-037 s4, item 1 done):
2. Sample SOW-01's inherited Class-A counts per RULING-023 A1.1 - sampled at rest now, MANDATORY before any Class-A count drives a RUN. File the verdict as a FINDING naming the sampled file + check (charter s2.4). "Sampled, fine" without a named file+check is the assertion-without-a-check disease.
3. Then sample at the author's rate, once the --promote gate lifts (RULING-026 s2, unlanded as of `cfbae9c` - VERIFY off disk).

Method you inherit, proven this session and reusable: when a tool has no per-item query mode, reconstruct its predicate by hand, then A/A-validate the reconstruction against the tool's own aggregate boundary (a known-in item must grade, a known-out must skip) BEFORE any count it yields supersedes a prior one. Class-A sampling will face the same no-per-file-oracle shape.

Verify-don't-trust: sows repo is `sovereignagents/org` at `/Users/riverar/repos/profrodai/sovereignagents/org` (NOT the retired sovereignagents-sows - your context may carry stale boot copies; repo wins, s0). `sow-lint` on PATH, no flags, walks up from a path; banner reads `v0.4` but the wheel is 0.10.0 (RULING-027 A2 - ground the version on `uv tool list`, not the banner). `last_head_sow_repo` to check durable: `cfbae9c`.

The handshake you echo first (BOOT-LITTLE-CLAUDE s8.2):
Stream: `archive-arch` · Seat: VERIFIER (charter A1) · SOW: SOW-06 next (continuing the one chain, seat recorded - unless Master ruled a distinct verifier chain; check) · DoD: sample SOW-01's Class-A counts per RULING-023 A1.1 and file a FINDING citing RULING-040 + -037.

Two honest limits on this handoff:
1. This spawn message is an INSTRUMENT, not the ground (s0 binds every role). Read the charter and rulings to EOF and trust those bytes over any line here; if they disagree, the files win and you report the drift.
2. The SOW-numbering for the verifier chain remains a genuine open Master call (carried since SOW-04). I filed n:4/n:5 as one continuing chain; surface it in your handshake rather than bake a different guess - it is a Master call, not a stream call.
