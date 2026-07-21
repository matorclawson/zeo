---
sow: archive-arch
project: governance-layer
rev: 6
n: 6
schema_rev: 14
seat: VERIFIER
created: 2026-07-21
updated: 2026-07-21
supersedes: 5
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 8f98dd0
last_head_work_repo: 8f98dd0
issue_first: true
requested_by: governance-layer/ruling/RULING-037-sow01-byte-review.md
ledger:
  - claim: class-A-pre-schema-set-verified-16-streams-not-17
    state: FINDING
    commit: 8f98dd0
    check: "sow-lint --board <org> (0.10.0, wheel-grounded on `uv tool list`; banner mislabels v0.4 per RULING-027 A2) writes STATE.md:91 '**Pre-schema, ungraded (16)**' listing exactly 16 ducktyper streams; each named stream's disk .md count (find ducktyper/sow/<s> -name '*.md') equals its STATE.md file(s) count, sixteen for sixteen: hud 16, platform 11, spokenform 11, seam 9, phase-dg 9, T-10 9, d1 8, d2 8, T-6 5, notation-text 5, materializer-split 4, directional-facing 3, fx-6 3, LS-00 2, T-5 2, render-quality 1 = 106. Falsifiable: re-run sow-lint --board and diff STATE.md:91 against `find ducktyper/sow -name '*.md'` per stream."
  - claim: voice-cast-miscategorised-in-SOW-01-classA-table-it-grades-not-skips
    state: FINDING
    commit: 8f98dd0
    check: "sow-lint ducktyper/sow/voice-cast/VOICE-CAST-SOW-01-recon-and-forks.md -> '1 passed · 0 skipped' (GRADES: schema-bearing, board-visible); vs A/A control sow-lint ducktyper/sow/hud/<file> -> '1 skipped (no frontmatter)' (genuine pre-schema). SOW-01's Class-A table lists voice-cast as rank-17 'wholly pre-schema (1 file)'; the file is schema-visible, so the true wholly-pre-schema set is 16 streams / 106 files, not 17 / ~120. Falsifiable: sow-lint on the named file; a SKIP verdict would refute."
  - claim: AA-predicate-validated-grep-present-iff-board-grades
    state: FINDING
    commit: 8f98dd0
    check: "A/A validation of the reconstructed predicate against sow-lint's own grading boundary before its count supersedes SOW-01's: known pre-schema (hud file) must SKIP -> did; grep-schema-bearing (voice-cast SOW-01) must GRADE -> did (1 passed); own schema-14 control (ARCHIVE-ARCH-SOW-01) must GRADE -> did (1 passed). Boundary matches predicate on all three, so the disk `pre_schema = total - grep(schema_rev:)` count is a valid proxy for the board's grading verdict on these streams. Falsifiable: a stream where grep-count and board-SKIP-count disagree breaks the predicate."
  - claim: item-3-author-rate-sampling-remains-GATED-at-8f98dd0
    state: FINDING
    commit: 8f98dd0
    check: "none — gate-state read off disk: `git log --oneline` since cfbae9c shows NO promote/backfill/migrate-run commit (grep -iE 'promote|backfill|migrate.?run' -> empty); RULING-026 s2 names the --promote citation backfill queue-position-1 'above everything', unlanded. Per charter A1 the verifier samples at the author's rate only once the gate lifts. Falsifiable: a git log showing the transactional backfill merged green lifts the hold."
---
# ARCHIVE-ARCH SOW-06 — VERIFIER FINDING: SOW-01's Class-A counts sampled per RULING-023 A1.1
> **Created:** 2026-07-21 · **Last-updated:** 2026-07-21 · **Status:** `FINDING` (lifecycle `RECON`)
> **Seat: VERIFIER** (charter A1, second incarnation, session-resume). This is queue item 2
> (RULING-037 §4): sample SOW-01's inherited Class-A counts before any drives a RUN decision.
> A verified reading of filed instruments against live bytes — it binds nothing and closes no
> question (not a ruling). It CITES RULING-037 and RULING-040 — one filing, both receipts.

## Reception (the citation I owe, filed first)
This SOW cites **RULING-037** (the byte-review that authorized this VERIFIER seat with its
queue) and **RULING-040 §3** (the AUTHOR stand-down; its receipt is the verifier's first FINDING
citing -040 alongside -037). One filing closes both. It also cites **RULING-023 A1.1** (the
sampling law this executes), **RULING-017 §2** (author-claims / verifier-checks — the seat
separation this FINDING instantiates), **RULING-026 §2** (the item-3 gate, re-verified unlanded),
and **RULING-028** (the CANNOT-GRADE / SKIP-by-declared-rule contract the board's pre-schema
verdict rests on).

## What was sampled, and the method (RULING-023 A1.1)
A1.1 read direct to EOF this session (prior incarnation had it only via charter quotation —
sufficient for the Class-B refresh, NOT for driving Class-A sampling; read the bytes before you
sample). A1.1: *verification is SAMPLED per stream at rest, MANDATORY at use; full-corpus
verification is explicitly NOT required.* SOW-01's Class-A table is an AUTHOR **synthesis** of
filed instruments (its own honesty scoping says so — every count attributed, none first-party).
The verifier's job (RULING-017 §2): check those inherited counts against ground before any drives
a RUN, and file the verdict as a FINDING **naming the sampled file and the check** — "sampled,
fine" without a named file+check is the assertion-without-a-check disease (charter §2.4).

The Class-B refresh (SOW-04) proved a reusable craft for a tool with no per-item oracle:
reconstruct the tool's predicate by hand, then **A/A-validate the reconstruction against the
tool's own aggregate boundary before any count it yields supersedes a prior one.** Class-A
sampling faced the same no-per-file-oracle shape and reused it.

## The finding: the Class-A set is 16 streams / 106 files, not 17 / ~120
Two instruments were read and made to agree file-for-file:
1. **The board's grading verdict** (sow-lint 0.10.0, the census's OWN instrument): STATE.md:91
   renders `**Pre-schema, ungraded (16)**` and lists exactly sixteen `ducktyper/` streams, each
   with its file count and "no frontmatter; snapshot needed."
2. **Disk ground truth** (`find ducktyper/sow/<stream> -name '*.md'`): every stream STATE.md
   names matches its board file-count exactly. The sixteen: hud 16, platform 11, spokenform 11,
   seam 9, phase-dg 9, T-10 9, d1 8, d2 8, T-6 5, notation-text 5, materializer-split 4,
   directional-facing 3, fx-6 3, LS-00 2, T-5 2, render-quality 1 — **106 files**.

SOW-01's Class-A table claims **17 streams, "~120 files"**, listing **voice-cast** as rank-17
("wholly pre-schema, 1 file"). That row is the one real error: **voice-cast is schema-visible.**
Its `VOICE-CAST-SOW-01-recon-and-forks.md` carries `schema_rev:` and *grades* (sow-lint → `1
passed`), where a genuine Class-A file SKIPs (hud control → `1 skipped, no frontmatter`).
voice-cast is therefore NOT wholly pre-schema; it does not appear in STATE.md:91's sixteen. With
it removed, the set is 16 streams and the true file total is 106 — the census's "~120" was both
a loose round-up (its own per-stream rows summed to 107, not ~120) and inflated by the
miscategorised stream.

### Why a grep-only pass would have been an invalid check (the trap avoided)
A first pass grepping `schema_rev:` across `ducktyper/sow/` flagged voice-cast, ep01, font-infra,
doctrine-recon et al. as "carrying schema" and looked like a mass refutation of the census.
That would have been the presence-vs-behavior error (§6): `grep -l` proves the *string is
present*, not that the file *grades* — and the census's counts came from sow-lint's *grading*
verdict, not a grep. Comparing a grep-count to a grade-count is two different instruments. The
A/A validation resolved it: on the sampled files the predicate `grep-present ⟺ board-grades`
holds (hud SKIPs, voice-cast GRADES, own SOW-01 GRADES), so those "schema-bearing" streams are
correctly schema-VISIBLE and correctly EXCLUDED from Class A. The census got the *set* right for
15 of 16; only voice-cast's row is wrong. The refutation is one stream, not a mass one — stated
at exactly its verified size, no larger.

## Item 3 remains GATED (re-verified off disk this session)
`git log --oneline` since `cfbae9c` shows no promote / backfill / migrate-run commit. RULING-026
§2 names the `--promote` citation backfill as queue-position-1 "above everything," unlanded. Per
charter A1, the verifier samples at the author's rate only once that gate lifts. Item 3 stays
HELD; this is not a blocker on the seat (an open gate fences one direction, it does not halt the
stream — the item-2 work above was the available work and is done).

## Carry-forward (banked, not acted — circle of control)
- **The voice-cast row is a census datum, not my edit.** SOW-01 is the AUTHOR's filed record;
  append-don't-revert governs. This FINDING records the correction; whether SOW-01 is amended
  (frontmatter/table-only, the sanctioned fresh-correction) or left with this FINDING as its
  standing correction is the AUTHOR's / Master's call, not the verifier's. The RUN worklist
  should use **16 streams / 106 files** regardless — the corrected number is the operative one.
- **Instrument caveats fired, recorded not chased** (register: RULING-026 §4.4): (a) sow-lint
  banner prints **v0.4** while the wheel is **0.10.0** — grounded on `uv tool list`, RULING-027
  A2; (b) **8 UNKNOWN rev-lettered chains** (STATE.md:23–39: guide-sweep, llmals-hud, worldprops,
  rebase-coord, +4 cross-project) are Class C / defect-c, a resolver limitation NOT pre-schema —
  correctly absent from the sixteen, must not be misclassified as Class A by the RUN; (c)
  `Charter-*` files under master/ and char-assets/ carry `schema_rev:` and hit the `genre:
  charter` skip class (RULING-026 §4.4(e)) — noted, not a Class-A concern.
- **BOOT-DOC DRIFT (for the next reviser).** My in-context boot docs (BOOT-LITTLE-CLAUDE,
  BOOT-MASTER, BOOT-SPARRING) and CLAUDE.md name the retired **`sovereignagents-sows`** repo with
  a flat `ruling/` + `ducktyper/ruling/` layout. Live repo is **`sovereignagents/org`** with the
  `governance-layer/` project and top-level `ruling/` (TOPOLOGY.md). The bytes won (§0); the stale
  copies were treated as instruments, not ground. Flagged so the boot-doc set gets re-synced —
  not archive-arch's to edit (circle of control).
- **SOW-NUMBERING remains an open Master call** (carried since SOW-04). This filed as `n: 6`,
  continuing the single archive-arch chain with `seat: VERIFIER` recorded per-SOW (charter A1
  implies one chain). RULING-040 §2 established "a new decision takes a new number" for RULINGS;
  whether the VERIFIER warrants a distinct SOW chain vs continuing the AUTHOR's is a Master call,
  surfaced here rather than baked into a different guess. Master overrides freely.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes. One craft lesson
banked in learnings/ (the grep-present-vs-board-grades predicate trap — presence≠behavior at the
instrument-comparison layer; the A/A-validate-before-supersede fix reused from SOW-04).

## Durability audit
`last_head_sow_repo: 8f98dd0`, the sows HEAD this FINDING's reads were made against, confirmed
`origin/main` at boot. This SOW is committed by explicit path immediately (§SOW-COMMIT) and
pushed under RULING-007 standing clearance; a resuming Claude's first ancestor check
(`git merge-base --is-ancestor 8f98dd0 origin/main`) passes. STATE.md is derived (dirty by
design); it regenerates whole on the next `sow-lint --board`.

## Resume pointer (one line)
archive-arch VERIFIER, item 2 (A1.1 Class-A sampling) DONE and filed: Class-A verified **16
streams / 106 files** (voice-cast miscount corrected), A/A-validated against sow-lint's grading
boundary. Item 3 (author-rate sampling) GATED on RULING-026 §2 `--promote` backfill, unlanded at
`8f98dd0` — re-verify off disk before resuming. NEXT: once the gate lifts, sample migrated
frontmatter at the author's rate as batches land. Resume from SOW-05 + SOW-04 + this file.

ARCHIVE-ARCH-SOW-06-CLASSA-SAMPLING-AA-VER-19
