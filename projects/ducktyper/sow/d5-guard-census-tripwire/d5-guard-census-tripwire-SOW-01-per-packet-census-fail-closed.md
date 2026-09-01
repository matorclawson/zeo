---
sow: d5-guard-census-tripwire
n: 1
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-d5-guard-census-tripwire
work_repo: same-as-sow_repo
branch: stream/dtm3-guardcensus/d5-guard-census-tripwire-20260901
last_host: rodbot-mac
last_head_sow_repo: b7abadb5e237707a64bd776a427ba01b54874d68
last_head_work_repo: b7abadb5e237707a64bd776a427ba01b54874d68
issue_first: true
requested_by: "DuckTyper Master dtm3 dispatch, binding master-ducktyper-dtm3-20260901-1200, citing Sparring PR #215 ruling (regex-vs-AST: acceptable STANDING LIMITATION with a mandated tripwire) as recorded in projects/ducktyper/sow/session-handover-2026-09-01-ducktyper-master/session-handover-2026-09-01-ducktyper-master-SOW-03-dtm2-resting-handover.md lines 144-148"
resume_cost: 0
standdown_cause: DOD-MET
standdown_ground: "The mandated per-packet occurrence census exists on the truth-table guard's own v2 instrument set, is fail-closed on unclassifiable occurrences (an UNCLASSIFIED bucket that is never assumed innocent and never silently miscounted as an offender), and is behaviourally proven with both a live-file injection (RED, file+line named, remedy stated) and a restore-to-green re-run, plus in-memory teeth/over-fire unit tests that are now a permanent part of the suite. Zero DuckTyper production bytes touched; v1 archive re-verified byte-identical; the reused ducktyper worktree verified clean with zero commits ahead of trunk throughout."
next_three_acts: ["Master/Sparring confirm the tripwire discharges the PR #215 refusal criterion (no guard-leaning packet dispatches before the tripwire lands) and clears any packets that were waiting on it", "no further action needed from this stream unless a future instrument gains a genuinely novel syntactic shape the census's classifier does not recognize -- that IS the named AST-escalation case per the ruling, to be handled by whoever extends the guard next, not pre-solved here", "if the census's three named buckets (OFFENDER / FIXTURE_CONSTRUCTION / PROSE_COMMENT) ever prove insufficient for a future packet's real corpus, that is a new named bucket to add via the same append-only pattern, not a silent widening of an existing one"]
ledger:
  - claim: per-packet-occurrence-census-added-to-v2-truth-table-guard
    state: SHIPPED
    commit: "same-as-sow_repo (instrument bytes live outside git, see gate)"
    gate: "new file instruments/occurrence-census.test.mts at the v2 durable root /Users/rodbot/evidence/ducktyper-d5p2-instruments-v2/instruments/, added per CLAUDE.md sec5 (adding a test to the v2 set in place is fine; no existing file rewritten). Enumerates every occurrence of a live PropKind name as a quoted string literal across the same file set the widened guard already checks (instrumentFiles(), self-excluding truth-table.test.mts and occurrence-census.test.mts identically), classifies each into OFFENDER / FIXTURE_CONSTRUCTION / PROSE_COMMENT / UNCLASSIFIED, and fails the census the moment any occurrence is UNCLASSIFIED -- never silently passed, never silently treated as an offender."
    check: "DUCKTYPER_REPO_ROOT=/private/tmp/ducktyper-d5-instrument-guard-widening-20260901 DUCKTYPER_D5P2_CONTRACT_PATH=/tmp/ducktyper-d5p2-contract-20260831/contract.md /Users/rodbot/evidence/ducktyper-d5p2-instruments-v2/run-suite.sh --reporter=json --outputFile=/Users/rodbot/evidence/ducktyper-d5p2-instruments-v2/receipts/census-added-v1.json -> exit 0; numTotalTests 63 (57 baseline + 6 new), numPassedTests 63, numFailedTests 0. Receipt receipts/occurrence-census-result-v1.json: total_occurrences 22, by_bucket {OFFENDER:0, FIXTURE_CONSTRUCTION:22, PROSE_COMMENT:0, UNCLASSIFIED:0} -- every real occurrence in the live corpus classifies, none unclassified, matching the widened guard's own existing zero-offender baseline."
  - claim: census-fails-closed-on-unclassifiable-behaviourally-proven-by-live-file-injection
    state: SHIPPED
    commit: "same-as-sow_repo (instrument bytes live outside git)"
    gate: "the hardening's own general rule (SOW-53 finding B, reused): an INJECTION proving teeth against a REAL scanned file, not just an in-memory unit test, plus RESTORE and re-prove green -- per this stream's charter's explicit instruction"
    check: "Planted, by this seat, into a REAL guarded file (instruments/transform-ordering.test.mts:44, a line the two prior hand-audited shapes never anticipated: `const censusInjectionProbe = Math.random() > 2 ? \"AtomicTree\" : \"RobotArm\";`, a ternary -- neither assertion/comparison position nor object-property/array/solo-argument fixture position). wc -l before 208, after 210 (grew, truncation guard clear). Re-ran run-suite.sh -> exit nonzero, 2 failed / 61 passed of 63, failure message: 'Census cannot classify 2 occurrence(s) -- escalate this packet to AST-based checking (Sparring PR #215 ruling): transform-ordering.test.mts:44: ...' -- file and quoted line named in the assertion failure itself, remedy stated inline. Restored the file from a pre-injection backup (diff against backup: identical, wc -l back to 208). Re-ran run-suite.sh --reporter=json --outputFile=receipts/census-restored-green-v1.json -> exit 0, numTotalTests 63, numPassedTests 63, numFailedTests 0."
  - claim: census-does-not-over-fire-on-legitimate-shapes-or-weaken-existing-offender-detection
    state: SHIPPED
    commit: "same-as-sow_repo (instrument bytes live outside git)"
    gate: "the hardening's general rule's other half: a passing control proving no over-fire, extended here to also prove the census does not REGRESS the two offender shapes the widened guard already hunts"
    check: "instruments/occurrence-census.test.mts's permanent PASSING CONTROL tests, part of the same 63-test green run above: (1) the three real legitimate fixture-construction shapes found by grepping the live corpus (object-property `kind: \"RobotArm\"`, array-literal member `[\"AtomicTree\", ...]`, solo positional-argument line `\"AtomicTree\",` at the exact case-harness.test.mts:122 shape) all classify FIXTURE_CONSTRUCTION; (2) the two known OFFENDER shapes (`toContain(\"X\")`, `kind === \"X\"`) still classify OFFENDER, not UNCLASSIFIED; (3) a PROSE_COMMENT occurrence classifies PROSE_COMMENT, not UNCLASSIFIED, proving the third named class is real and exercised, not a placeholder bucket nobody ever hits."
  - claim: zero-ducktyper-production-bytes-this-session
    state: FINDING
    commit: "n/a -- read-only session, no commit in ducktyper"
    gate: "RULING-383 first production gate, untouched by this seat, per this stream's binding refusal criterion"
    check: "In the reused ducktyper worktree /private/tmp/ducktyper-d5-instrument-guard-widening-20260901 (a completed, rested, clean worktree from the prior d5-instrument-guard-widening stream, at the pinned DuckTyper trunk, reused read-only as the DUCKTYPER_REPO_ROOT input rather than paying a second npm ci -- verified clean before and after this session): git status --short empty, git log origin/main..HEAD empty, git diff --name-only origin/main empty. git fetch + git rev-parse origin/main -> 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace, identical to git rev-parse HEAD and to the dispatch's pinned DuckTyper trunk -- unmoved across the whole session."
  - claim: accepted-d5p2-v1-archive-remains-byte-identical-and-untouched
    state: FINDING
    commit: "n/a -- verification only, no write"
    gate: "SOW-53 terminal acceptance / no accepted artifact modified; binding refusal criterion, never describe v1 as re-runnable"
    check: "cd /Users/rodbot/evidence/ducktyper-d5p2-instruments && shasum -a 256 -c file-inventory-sha256-promoted.txt -> 41 OK / 0 FAILED, all 41 manifest lines accounted for (wc -l file-inventory-sha256-promoted.txt -> 41). readlink instruments/node_modules -> /private/tmp/ducktyper-d5p2-20260831/node_modules, unchanged. Nothing under /Users/rodbot/evidence/ducktyper-d5p2-instruments/ was written by this stream; this SOW does not describe v1 as re-runnable anywhere -- only the v2 root, per the standing Sparring constraint."
---

# SOW-01 -- the mandated per-packet occurrence census, fail-closed on unclassifiable

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** SHIPPED

## 0. Identity echo and scope discipline

Stream `d5-guard-census-tripwire`, chartered by DuckTyper Master (dtm3, binding
`master-ducktyper-dtm3-20260901-1200`) to build the tripwire Sparring's PR
#215 ruling made a condition of accepting regex-vs-AST as a standing
limitation on the truth-table guard: **"the disjointness hand-check becomes
the guard's own per-packet occurrence census, fail-closed on unclassifiable,
escalating that packet to AST"** (verbatim, reproduced independently at
`projects/ducktyper/sow/session-handover-2026-09-01-ducktyper-master/session-handover-2026-09-01-ducktyper-master-SOW-03-dtm2-resting-handover.md:144-148`,
read by this seat before building anything).

**This is an INSTRUMENT-SPACE stream. Zero DuckTyper production bytes were
read for mutation or written; RULING-383 is untouched.** No file under the
accepted v1 archive (`/Users/rodbot/evidence/ducktyper-d5p2-instruments/`) was
modified -- re-verified at closeout, see ledger. All new work lives inside
the existing v2 durable root
(`/Users/rodbot/evidence/ducktyper-d5p2-instruments-v2/`), as a NEW file
(`instruments/occurrence-census.test.mts`), per CLAUDE.md sec5's append-only
rule: adding a test file to the v2 set in place is explicitly permitted by
the charter ("Adding tests to the v2 set in place is fine; rewriting its
harness is not"); no existing v2 file's harness or logic was rewritten.

## 1. Ground reproduced before building anything

Read `d5-instrument-guard-widening-SOW-01` to EOF, per the dispatch's
instruction, before designing anything. It established:

- The v2 durable root's re-runnable pattern (`harness-paths.mts` +
  `run-suite.sh`, env-var-driven `DUCKTYPER_REPO_ROOT` /
  `DUCKTYPER_D5P2_CONTRACT_PATH`), already accepted and merged via PR #215.
- The widened guard (`truth-table.test.mts`'s `findStringDomainOffenders`)
  scans every `.mts` file in `instruments/` except itself for a live
  PropKind name appearing in an **assertion/comparison position**
  (`toBe(`/`toEqual(`/`toContain(`/`===`/`==` immediately wrapping the
  literal), and asserts zero such offenders. The boundary between that
  shape and legitimate fixture construction (`{ kind: "X", ... }`) was
  established **once, by hand**, at authoring time -- the SOW's own sec4
  says so explicitly: "this seat grepped every quoted occurrence... by
  hand... and found the two syntactic shapes are lexically disjoint in this
  corpus."

That one-time hand audit is exactly what Sparring's ruling requires
mechanized: a permanent, every-run classifier that never assumes a third
shape won't appear, and fails closed the moment one does.

Re-derived independently, not inherited: ran the v2 suite unmodified before
touching anything --
`DUCKTYPER_REPO_ROOT=/private/tmp/ducktyper-d5-instrument-guard-widening-20260901
DUCKTYPER_D5P2_CONTRACT_PATH=/tmp/ducktyper-d5p2-contract-20260831/contract.md
./run-suite.sh --reporter=json --outputFile=receipts/baseline-census-20260901.json`
-> exit 0, 57/57, matching the prior SOW's own recorded number exactly.

**Reused worktree, stated plainly.** The prior stream's own ducktyper
worktree (`/private/tmp/ducktyper-d5-instrument-guard-widening-20260901`) was
still present: a completed, rested (SHIPPED/CLOSEOUT), clean checkout at the
pinned DuckTyper trunk (`3234da3e...`), with `node_modules` already
installed. This is a **read-only input** to the harness (production source
is only ever read; `run-suite.sh` only creates a symlink pointing at its
`node_modules`) -- reusing it avoided a redundant `npm ci` and was verified
clean before this session's first read and again at closeout (ledger). This
is distinct from the org-repo worktree hazard the charter warns about (two
seats editing/committing in one checkout): nothing was ever written here,
and the "cut your own worktree" instruction is honoured in full for the
sow_repo side, where this stream actually commits.

## 2. Design -- three named buckets, grounded in the live corpus, not guessed

Before writing a single classifier rule, every quoted occurrence of a live
PropKind name across the guarded corpus (all `.mts` files except
`truth-table.test.mts` and the new `occurrence-census.test.mts` itself, same
exclusion the widened guard already applies) was enumerated by direct grep
and read by hand:

```
case-harness.test.mts:122      "AtomicTree",
case-harness.test.mts:123      { kind: "AtomicTree", ... } as unknown as PlacedProp,
... (22 total occurrences, all in case-harness.test.mts and transform-ordering.test.mts)
transform-ordering.test.mts:87 const kinds = ["AtomicTree", "RobotArm", "AutomationWorkshop", "OperatorDesk"];
```

This surfaced a shape the prior SOW's own prose taxonomy named but the
widened guard's regex never had to distinguish because it only looks for
OFFENDERS, not for an exhaustive classification: `case-harness.test.mts:122`
is a **bare positional argument to a non-matcher helper function**, one
string literal alone on its own line inside a multi-line `run(...)` call --
neither an object property nor an array member. All 22 real occurrences,
verified by a standalone classifier probe run against the live files (not
assumed), sort into exactly one bucket, **FIXTURE_CONSTRUCTION**, with zero
OFFENDER and zero UNCLASSIFIED -- consistent with the widened guard's own
existing zero-offender green state.

**The four buckets `classifyOccurrence()` in `occurrence-census.test.mts`
produces**, checked in this order so a comment line can never be
miscounted as a real assertion or a real fixture:

1. **OFFENDER** -- immediately inside `toBe(`/`toEqual(`/`toContain(`, or
   immediately after `===`/`==`. Unchanged from the widened guard's own
   definition -- the census generalizes it, does not redefine it.
2. **PROSE_COMMENT** -- the line (trimmed) starts with `//`, `*`, or `/*`.
   Not present anywhere in the live corpus today (checked), but a real,
   checkable class the classifier recognizes rather than misfiling as
   UNCLASSIFIED the moment a future instrument's comment cites an example.
3. **FIXTURE_CONSTRUCTION** -- three concrete syntactic shapes, each found
   in the live corpus, not invented: (a) object-property value (`key:
   "X"`), (b) array-literal member (immediately after `[` or immediately
   before `]`), (c) a bare positional argument sharing a comma boundary
   with adjacent content, OR alone on its own line (`^"X",?$` trimmed) --
   the exact `case-harness.test.mts:122` shape.
4. **UNCLASSIFIED** -- anything matching none of the above. **This is the
   fail-closed default.** An occurrence is never assumed innocent because
   it isn't an OFFENDER; failing to match a KNOWN-GOOD shape is itself the
   failure this tripwire exists to catch.

The census test (`CENSUS: every domain-value occurrence...`) runs this
classifier over every occurrence in the guarded file set, every run, and
throws -- naming every offending file and exact quoted line in the failure
message itself, not just in a JSON receipt -- the moment
`unclassified.length > 0`, stating the exact remedy the ruling specifies:
*"escalate this packet to AST-based checking (Sparring PR #215 ruling)"*.

## 3. Behavioural proof -- both required controls, plus a live-file injection

Per this stream's charter (echoing SOW-53's own general rule, which the
prior SOW already applied): an injection proving teeth, and an over-fire
control proving the guard doesn't fire on legitimate construction. This
stream adds a THIRD requirement the charter names explicitly -- proving the
NEW fail-closed behavior specifically, not just re-proving the OLD
offender-detection behavior:

- **In-memory INJECTION** (permanent unit test): a ternary --
  `someFlag ? "AtomicTree" : "RobotArm"` -- classified. Neither an
  assertion/comparison, nor any of the three fixture shapes. Asserted
  `UNCLASSIFIED` for both literals. This is a genuinely novel fourth
  syntactic shape neither the original by-hand audit nor the widened
  guard's regex was ever asked about, because it was never in the corpus at
  authoring time -- exactly the case this tripwire exists to catch when it
  DOES eventually appear.
- **In-memory PASSING CONTROLS** (permanent unit tests, three of them): the
  three real legitimate shapes classify FIXTURE_CONSTRUCTION; the two known
  offender shapes still classify OFFENDER (proves the census generalizes
  the guard, does not weaken it); a PROSE_COMMENT line classifies
  PROSE_COMMENT (proves the third named class is exercised, not a
  placeholder).
- **Live-file INJECTION, per this stream's explicit charter instruction**
  ("plant an unclassifiable occurrence -> census goes RED, offender named
  by file and quoted line" + "Restore after injecting and re-prove green"):
  planted `const censusInjectionProbe = Math.random() > 2 ? "AtomicTree" :
  "RobotArm";` into a REAL scanned file,
  `instruments/transform-ordering.test.mts`, at line 44 (`wc -l` 208 -> 210,
  grew, truncation guard clear). Re-ran the full suite:

  ```
  FAIL instruments/occurrence-census.test.mts > ... > CENSUS: ...
  Error: Census cannot classify 2 occurrence(s) -- escalate this packet to
  AST-based checking (Sparring PR #215 ruling):
    transform-ordering.test.mts:44: const censusInjectionProbe = Math.random() > 2 ? "AtomicTree" : "RobotArm"; // PLANTED ...
    transform-ordering.test.mts:44: const censusInjectionProbe = Math.random() > 2 ? "AtomicTree" : "RobotArm"; // PLANTED ...
  Test Files  1 failed | 7 passed (8)
       Tests  2 failed | 61 passed (63)
  ```

  File and exact quoted line named in the failure output itself, remedy
  stated inline -- exactly the teeth the charter demanded. Restored the file
  from a pre-injection backup (`diff` against the backup: byte-identical,
  `wc -l` back to 208). Re-ran: `receipts/census-restored-green-v1.json` ->
  exit 0, `numTotalTests 63, numPassedTests 63, numFailedTests 0`.

## 4. What was NOT escalated, and why

- **A genuinely novel syntactic shape appearing in a FUTURE real
  instrument** would be the actual AST-escalation case the ruling names --
  not pre-solved here, correctly. Today's live corpus has zero such
  occurrences (verified); the census's job is to catch the day one exists,
  which the injection test proves it does.
- **Whether `occurrence-census.test.mts` should eventually be merged into
  `truth-table.test.mts` rather than living alongside it** was considered
  and left as a separate file: the charter's append-only naming guidance
  explicitly distinguishes "adding tests to the v2 set in place" (fine)
  from "rewriting its harness" (not fine); a new file achieves the former
  with zero risk to the 57 already-green tests. Not escalated -- a design
  choice within scope, not a fork needing a ruling.
- **Production bytes / v1 archive:** never touched (ledger, sec1/sec0).

## 5. Discipline ledger (gaps a gate caught, honestly)

- First classifier draft treated ANY line ending in a bracket/comma as
  fixture construction without checking the assertion/comparison shapes
  FIRST -- would have misclassified an offender adjacent to a comma (none
  exist in the corpus today, but the check-order matters for correctness,
  not just today's data). Reordered so OFFENDER and PROSE_COMMENT are
  checked before the three FIXTURE_CONSTRUCTION shapes, and covered by the
  dedicated offender-shape passing control (sec3) so a future edit that
  reorders the checks again would be caught.
- The `wc -l` truncation guard was run on `transform-ordering.test.mts`
  both immediately after the injection AND immediately after the restore,
  not just once -- confirms the restore was exact (208 -> 210 -> 208), not
  merely "close enough."

## 6. Resume pointer

This chain is at rest (SHIPPED / CLOSEOUT-RECORD, DoD met, `restaufwand:
0`). The next act belongs to Master/Sparring: confirming this tripwire
discharges the PR #215 refusal criterion so any packet that was waiting on
it ("no guard-leaning packet dispatches before the tripwire lands") can
proceed.

**Channel audit:** all decisions and findings from this session are filed in
this SOW; no ruling-request was raised (no escalation trigger fired, sec4);
no decision was left in chat.
