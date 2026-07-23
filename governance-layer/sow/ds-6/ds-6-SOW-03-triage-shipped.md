---
sow: ds-6
n: 3
rev: 3
schema_rev: 16
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-07-23
updated: 2026-07-23
supersedes: 2
issue_first: true
requested_by: governance-layer/ruling/RULING-060-triage-grant.md
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: b9bdd42
last_head_work_repo: 2270723
ledger:
  - claim: triage-six-buckets-shipped-and-REACHES-THE-OPERATOR
    state: SHIPPED
    commit: sow-lint@2270723
    check: "cd <org> && sow-lint --triage  (installed shim, no uv, no path) prints all six buckets. Verified AFTER `make install-tool` moved the PATH wheel 0.10.0 -> 0.11.0 - the artifact was checked for the change before the claim, per the 0.9.0 stale-binary lesson."
  - claim: needs-successor-filter-applies-the-THREE-ruled-conditions
    state: SHIPPED
    commit: sow-lint@2270723
    check: "live on the real corpus: 34 rows -> 5 listed, 29 suppressed and DECLARED in the header line. make verify (154 tests) incl. test_the_named_defect_sfx_vault_at_SOW9_is_not_listed_at_SOW1 and test_HELD_alone_does_NOT_suppress_only_the_three_ruled_conditions_do."
  - claim: board-echoes-its-table-and-the-banner-states-the-real-version
    state: SHIPPED
    commit: sow-lint@2270723
    check: "sow-lint --board <org> prints the PROJECT/STREAM/LATEST/STATUS table to stdout, not a one-line digest; banner reads `sow-lint 0.11.0` from importlib.metadata. make verify: test_board_echoes_the_table_not_just_a_digest, test_the_banner_states_the_REAL_version_not_a_hardcoded_string."
  - claim: flat-dark-files-are-visible-so-the-burn-down-meter-stops-under-reporting
    state: SHIPPED
    commit: sow-lint@2270723
    check: "sow-lint --triage <org> DARK bucket now totals 52 and enumerates 29 flat files by name. make verify: test_flat_dark_files_sees_what_the_is_dir_walk_cannot, test_triage_dark_bucket_counts_flat_files_the_meter_must_not_under_report."
  - claim: archive-arch-SOW-16-hypothesis-CONFIRMED-at-core-py-796
    state: FINDING
    commit: sow-lint@2270723
    check: "SOW-16 ledger claim 3 filed [INFERRED] with the falsifier 'read the board's stream-discovery path'. Read: core.py:796 `for d in sorted(x for x in root.iterdir() if x.is_dir())`. find_sow_roots DOES reach all 7 projects, so root discovery is NOT the defect; the is_dir filter is. Their claim may be promoted to [BYTES-READ] citing that line."
---

# DS6-SOW-03 - the board answers the daily question: --triage + board-echo SHIPPED

> **Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** SHIPPED

Reception of RULING-060 (read to EOF off disk). Queue item 2 ships as one SOW, as
ruled. sow-lint 0.11.0, installed and verified on the operator's PATH.

## A. WHAT SHIPPED
`sow-lint --triage [path]` - six buckets to stdout: NEEDS MASTER, NEEDS A SUCCESSOR,
PAUSED, BLOCKED, DARK, RESTING. Plus SOW-12 sE's three presentation defects: --board
echoes its table, the banner reads the real version, and --help gained --triage,
--migrate, --model, --migrate-check (060 s1's usage sweep, done here as ruled).
ASSEMBLY, NOT CONSTRUCTION, exactly as SOW-13 sB argued: --triage calls board_rows,
awaiting_ruling and ungraded_streams. One new classifier only (flat_dark_files, sC).

## B. THE DEFECT THE FIRST LIVE RUN CAUGHT - in the mandated filter itself
My first working --triage reproduced VERBATIM the over-reporting RULING-060 s2.1
mandates against: `sfx-vault SOW-1/2/3/6` listed while the stream sits at SOW-9 -
SOW-13's named example, reproduced by the tool built to fix it. Measured: **29 of 34
rows were streams that had already moved on.** Worse, my docstring CLAIMED the filter
was applied while the output falsified it - presence-not-behavior at the doc layer.
I had called awaiting_ruling() (presence) and asserted the mandate satisfied
(behavior) without measuring. The suite was green and proved nothing about it.
**THE FIX AND WHY IT LIVES AT THE PROJECTION:** awaiting_ruling deliberately does NOT
exclude on `n < high[sid]` - core.py's own comment records that doing so hid docs-sort
SOW-63/66 behind SOW-67, "the operator's exact complaint coded into the detector built
for it." A ruling-request is closed by a RULING, never by the stream moving on. But
NEEDS-SUCCESSOR asks a different question - has this stream ALREADY ACTED? - and there
a later SOW IS evidence. Two buckets, two semantics, one data source. So
`needs_successor()` filters at the projection and leaves open-question semantics
untouched.
**SCOPED TO ITS RULING:** the three conditions 060 s2.1 names - higher n, CLOSEOUT, or
valid resolved_by - and nothing broader. My throwaway measurement script had used "any
resting status", which would have silently hidden six HELD streams the ruling never
authorised. A filter broader than its ruling is an unruled invention; there is a test
pinning HELD as non-suppressing.
The instrument DECLARES its suppression ("29 suppressed as already-acted") rather than
silently shrinking 34 to 5 - same discipline as the inbox coverage line and --migrate's
UNGROUNDED flag.

## C. A CROSS-STREAM CONFIRMATION, OFFERED TO archive-arch
SOW-16 filed [INFERRED]: "the pre-schema projection enumerates <project>/sow/<stream>/
dirs, so flat files are unreachable by construction. FALSIFIER for DS-6: read the
board's stream-discovery path." **Read, and CONFIRMED: core.py:796 walks
`if x.is_dir()`.** One correction to their diagnosis: find_sow_roots DOES reach all
seven projects, so root discovery is not implicated - the is_dir filter alone is.
**And the count is 29 in FOUR projects, not 24 in three:** cosmovitral 2,
openclawdaily 10, quackresearch 12, **quackverse 5** (QuackVerse-Execution-Kanban,
-Master-Document Rev1/Rev2, -Custom-Linter-Strategy, -Kanban-Rev3). quackverse was
missed because it also holds normal stream dirs, so the project never looked dark.
This is the same 29 my SOW-02 rider measured as `missing: sow` migrate blockers -
their finding and mine are ONE defect seen from two sides. DARK now counts them, so
RULING-060 s2.2's burn-down meter reads 52 rather than 23.

## D. A HOLE IN WHAT I SHIPPED IN SOW-02, found by archive-arch not by me
SOW-16 sB.1 is correct and it lands on --migrate: several of those 29 are NOT SOWs -
an interview record (Questions-for-Chad-fs-Refactor-Intent), a Vision-Invariants
Brief, two production kanbans, two format specs, five lane findings. **v1 --migrate
would stamp SOW frontmatter on all of them and migrate_check would PASS it, because
the gate grades CONFORMANCE, NOT GENRE.** A SOW schema on an interview record is a
wrong write that lints green.
core.py's `discriminate()` reads the `genre:` FIELD - which a Class-A file by
definition does not have. So the existing discriminator is blind on exactly the corpus
--migrate targets. **This is structural, not an oversight.**
v1 is safe only because a HUMAN AIMS IT at one file at a time. **Batch mode aims it by
glob, so the genre fence must exist BEFORE batch does.** The genre RULING is Master's
(SOW-16 sB.1); the FENCE is mine and it is queued ahead of batch. Recorded so no one
reads SOW-02's green as license to point --migrate at a directory.

## E. TOOL FINDINGS (raised as toolsmith)
- **check_rev still does not exist** (SOW-02 sE, unchanged, now more urgent: --migrate
  emits `rev:` across the corpus).
- **A fork filed in a SHIPPED SOW is INVISIBLE to the board.** Measured twice: via
  awaiting_ruling directly, and on the regenerated STATE.md (0 of 24 OPEN rows name
  ds-6). The board keys openness on `status: RULING-REQUESTED`; RULING-052 forbids that
  as a resting tail; 061 s3 named SHIPPED. So a stream pausing CORRECTLY makes its own
  fork unfindable. That is a collision between two rulings, not a bug in either, and it
  is the purest instance of the question --triage exists to answer. **My SOW-02 fork
  (the filename catch-22) is currently invisible by this mechanism.**

## F. QUEUE + resume pointer
Items 1 and 2 SHIPPED. Next per DS6-CHARTER-02 as amended by RULING-060: **--promote**
(the transactional move-with-citation-rewrite), then OPEN-TAIL + untracked-SOW,
--next-ruling, the register. **Ahead of any of them if batch is wanted: the --migrate
GENRE FENCE (sD).**
**THE RUN STILL CANNOT START, and "shipped" must not be read as "ready":** --migrate is
SINGLE-FILE (batch is transactional per RULING-026 s1, its own SOW, not built); the
Class-A corpus is fenced on SOW-02 sB's filename catch-22, unruled; and SOW-16's
genre/scope escalation is open. archive-arch's batch-ready flag is therefore NOT
raised. Their SOW-12 sG stands: re-spawning archive-arch AUTHOR is a manual act nobody
has performed.
**Operator act, per RULING-060 s2.3:** with the flag shipped and verified on PATH,
`~/board-triage.sh` is superseded and the ruling says the operator deletes it. Not mine
to touch.
Channel audit: all decisions/ruling-requests this session are filed in the SOW chain:
yes - with sE's caveat that the board cannot render a fork filed in a SHIPPED SOW.
Defect register (back-burner, filed not forgotten): a pre-commit hook in sow-lint so a
red gate is unreachable (my 87a21a7 discipline failure); check_rev; the genre fence.
