---
sow: archive-arch
project: governance-layer
rev: 1
n: 1
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes:
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 74ff23f
last_head_work_repo: 74ff23f
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-CHARTER-01-marching-order.md
ledger:
  - claim: seat-AUTHOR-first-incarnation-per-charter-A1
    state: FINDING
    commit: 74ff23f
    check: "none — orientation fact, grounded in ARCHIVE-ARCH-CHARTER-01 Amendment A1 read to EOF (bytes at 74ff23f): 'the 2026-07-19 first incarnation is seated AUTHOR under this rule.' This session is the first incarnation. Verifiable by re-reading the charter A1 section."
  - claim: hold-in-force-migrate-writes-gated-census-is-the-DoD
    state: FINDING
    commit: 74ff23f
    check: "none — gate-state read: no --promote citation-backfill RUN landing found in git log across AA-RECON-01/02 + AA-READ-05 (last-40 scan showed dc4d23c promote-move, 551dbb5 backfill-chartered, b447415 SOW-78 build-spec-received, but no green backfill-run commit). RULING-026 §4 lists it queue-position-1 'above everything', unlanded. Per charter A1 §2.1 the census is the session DoD while the gate is closed. Falsifiable: a later git log showing the transactional backfill merged green lifts the hold."
  - claim: two-distinct-darkness-classes-in-the-migration-target-corpus
    state: FINDING
    commit: 74ff23f
    check: "none — synthesis of two filed instruments read this session: STATE.md pre-schema-17 inventory (board-today, sow-lint 0.10.0 wheel-METADATA-verified) vs DOCS-SORT-SOW-77 ledger-2 / DS5-DIAG-302 (prior-session, sow-lint@022b44b). Class A = wholly-pre-schema (no frontmatter, full snapshot needed, 017 §4); Class B = schema-present-but-partially-invisible (per-file fill). NOT independently re-measured — inherited from the named instruments. Falsifiable by re-running sow-lint --board + per-stream migrate_check."
  - claim: class-A-priority-1-tier-maps-to-DT-charter-decision-blocking-piles
    state: FINDING
    commit: 74ff23f
    check: "none — cross-reference of SPARRING-SPAWN-DUCKTYPER-MASTER §4 (read to EOF at 74ff23f: 'platform 2/11, seam 5/9, d1 1/8, d2 1/8, voice-cast 0/1, T-* mostly dark') against STATE.md Class-A rows. All named piles are Class A. Charter §2.2 ranks peer-Master-flagged-decision-blocking FIRST. Inherited count, not re-measured."
---

# ARCHIVE-ARCH SOW-01 — the dark-pile census (RECON / FINDING)

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** `FINDING`
> (lifecycle `RECON` — a verified reading of filed instruments, not a landed change)

This is the archive-arch stream's first record, and its session DoD per the marching-order
charter Amendment A1 §2.1: *"the hold-work IS the work: the dark-pile census, filed as this
stream's SOW-01 (FINDING / RECON), is the session DoD while the gate is closed."* No
`--migrate` write is performed — the migration RUN is HELD behind `--promote`'s citation
backfill (RULING-026 §2, unlanded as of `74ff23f`). This SOW is a **navigation artifact**:
it ranks the migration worklist so that, once the gate lifts, the author/verifier pair runs
the piles in the right order. It binds nothing and closes no question (it is not a ruling).

## Seat and honesty scope (read this before the counts)

**Seat: AUTHOR, first incarnation** (charter A1). Per RULING-017 §2 the author CLAIMS and the
verifier CHECKS; no author grades their own claims. **This census is therefore a synthesis of
filed findings, not a first-party measurement.** Every count below is inherited from a named,
dated instrument — today's `sow-lint --board` (0.10.0, wheel-METADATA-verified) or the
prior-session DOCS-SORT-SOW-77 ledger / DS5-DIAG-302 — and each ledger `check` says so. This
is the RULING-017 §4 / RULING-028 §2 discipline applied to my own output: presenting inherited
counts as measured would be the laundering that grounds voiding (017 §4). RULING-028 §2 also
governs the framing: some fraction of the non-conformant corpus was filed in good faith against
an instrument that under-reported; **no stream owes an apology for a count in this census.**

## The finding: the corpus has TWO darkness classes, not one

The prior framing (a single "543 of 553 need migration" number, SOW-77 ledger-1) is true at the
file level but flattens a distinction that matters for HOW each pile is migrated. Reading
today's board against DS5-DIAG-302 separates them:

### Class A — wholly pre-schema (no frontmatter; full snapshot needed)
The board's 17 ungraded streams (STATE.md, `74ff23f`, "invisible to this projection, NOT
absent"). These carry **no frontmatter at all** — the migration writes a full schema-14
frontmatter block and, per RULING-017 §4, files a `status: FINDING` / `lifecycle: RECON`
snapshot whose reconstructed ledger checks read `none — reconstructed from a pre-schema chain;
unverified`. Ranked by file-count (the invisible-count proxy):

| rank | pile | files | DT §4 decision-blocking? |
|---|---|---|---|
| 1 | `ducktyper/hud` | 16 | — |
| 2 | `ducktyper/platform` | 11 | **yes** (2/11 readable) |
| 3 | `ducktyper/spokenform` | 11 | — |
| 4 | `ducktyper/seam` | 9 | **yes** (5/9) |
| 5 | `ducktyper/phase-dg` | 9 | — |
| 6 | `ducktyper/T-10` | 9 | **yes** (T-*) |
| 7 | `ducktyper/d1` | 8 | **yes** (1/8) |
| 8 | `ducktyper/d2` | 8 | **yes** (1/8) |
| 9 | `ducktyper/T-6` | 5 | **yes** (T-*) |
| 10 | `ducktyper/notation-text` | 5 | — |
| 11 | `ducktyper/materializer-split` | 4 | — |
| 12 | `ducktyper/directional facing` | 3 | — |
| 13 | `ducktyper/fx-6` | 3 | — |
| 14 | `ducktyper/LS-00` | 2 | — |
| 15 | `ducktyper/T-5` | 2 | **yes** (T-*) |
| 16 | `ducktyper/render-quality` | 1 | — |
| 17 | `ducktyper/voice-cast` | 1 | **yes** (0/1) |

**Class A total: ~120 files across 17 streams.** All streams are under `ducktyper/` — Class A is
entirely the studio project's pre-schema history, which is consistent with the DuckTyper Master
being the one who flagged the decision-blocking subset.

### Class B — schema-present, partially invisible (per-file fill, not full snapshot)
From DOCS-SORT-SOW-77 ledger-2 / DS5-DIAG-302 (prior-session `sow-lint@022b44b`): streams that
ARE graded but hold invisible files inside a partly-schema chain. These do **not** appear in the
board's pre-schema-17 (the stream is visible; individual files are not).

| pile | invisible / total (DS5-DIAG-302) |
|---|---|
| `speechbubble` | 58 / 62 |
| `llmals` | 37 / 53 |
| `arch-sep` | 20 / 46 |
| `editorial-recon` | ~21 docs, near-0 readable |

**These counts are the STALEST input in this census** — a prior session's measurement, not
today's board. They are carried because the board projection does not surface per-file
invisibility inside a graded stream, so DS5-DIAG-302 remains the only filed source. **A verifier
or a first-party re-measure should refresh Class B before the RUN consumes it.**

### Class C — rev-UNKNOWN (schema-present, revision not integer-resolved)
DT charter §4 names chains rendering UNKNOWN for a different reason: rev-lettered chains the
board's exact-matcher can't order (guide-sweep, llmals-hud, worldprops, rebase-coord). This is a
resolver limitation (RULING-026 §4.4 defect-c, OPEN), not a missing-frontmatter problem — listed
so the RUN does not misclassify it as Class A. **My own stream is briefly in this class:**
STATE.md line 15 shows `archive-arch | UNKNOWN | revs not integer-identified` because only the
non-integer `CHARTER-01` existed here; this SOW-01 (integer `n: 1`) is the stream's first
board-resolvable record.

## Recommended RUN order (once the gate lifts — for the verifier and the eventual --migrate pass)

1. **Class A, DT-flagged subset first** (charter §2.2 priority-1): platform, seam, d1, d2,
   voice-cast, T-10, T-6, T-5 — the piles a peer Master flagged as decision-blocking.
2. **Class A remainder by file-count** (charter §2.2 priority-2, "largest dark piles"): hud (16),
   spokenform (11), phase-dg (9), then the tail.
3. **Class B** (per-file fill) — *after a fresh measurement*, since the only counts are stale.
4. **Class C** — not a migration target per se; a resolver fix (defect-c) or integer-rev
   backfill, owned by the toolsmith, not the snapshot pass.

Opportunistically-in-batches, never big-bang (RULING-023 §6); the verifier samples at the rate
the author writes (charter §2.4).

## Carry-forward (banked, not acted — circle of control)

- **DEFECTS INHERITED, NOT MINE TO CHASE** (RULING-026 §4.4 / RULING-027 §5): (a) `requested_by`
  ghost-WARN resolver bug, KNOWN-FALSE-POSITIVE against moved docs-sort paths until the backfill
  lands (026 §2); (b) board ignores `resolved_by`; (c) exact-matcher pins rev-lettered chains
  (Class C above); (e) SPARRING-COSIGN genre parse-invisible (027 A2, queued DS-6). When a
  `sow-lint` run during the RUN emits noise from any of these, it is a known defect — record,
  do not chase.
- **SOW-77's own frontmatter is a live migration target** (observed, not touched): it is
  `schema_rev: 14` yet carries `sow_repo: sovereignagents-sows` + the retired worktree path. Per
  RULING-023 A2.2 `migrate_check` now FAILs a schema-era file naming a retired repo, so a
  conformant-schema SOW can still be an identity-block target. Its prose body stays frozen
  (TOPOLOGY-02 §3); only the machine surface updates. Recorded as a census datum; not my edit
  (SOW-77 is docs-sort's record).
- **Class B counts need a refresh** before the RUN consumes them (see Class B note).

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes. (One live fork was
raised to the operator in-session — synthesis-only vs first-party re-measure for this census;
proceeding synthesis-only per charter A1 §2.1's read-the-corpus scoping, recorded here so the
decision is in the chain, not only in chat.)

## Resume pointer
archive-arch SOW-01 filed as the dark-pile census (FINDING/RECON), the hold-work DoD while the
`--migrate` gate is closed (RULING-026 §2 backfill unlanded at `74ff23f`). Seat: AUTHOR (charter
A1). Corpus split into Class A (17 wholly-pre-schema ducktyper streams, ~120 files, full-snapshot
targets — DT-flagged subset ranked first), Class B (4 schema-present partially-invisible streams,
counts STALE from DS5-DIAG-302, refresh before RUN), Class C (rev-UNKNOWN, resolver-owned). RUN
order recommended, not activated — activation waits on the gate. Reception: this SOW cites
RULING-023, -026, -027, -028 and ARCHIVE-ARCH-CHARTER-01. NEXT when the gate lifts: verifier
spawns to sample once author output exists (charter A1); first --migrate batch is Class-A
DT-flagged subset. All counts inherited from named instruments, none first-party — a verifier
pass is owed before any migrated frontmatter drives a live decision (RULING-023 A1.1).

ARCHIVE-ARCH-SOW-01-DARK-PILE-CENSUS-AA-DRAFT-11
