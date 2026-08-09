---
sow: archive-arch
project: governance-layer
rev: 15
n: 15
schema_rev: 16
seat: AUTHOR
created: 2026-07-23
updated: 2026-07-23
supersedes: 14
status: HELD
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 78e71d2
last_head_work_repo: 78e71d2
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-14-handover-ruling-060-received.md
ledger:
  - claim: migrate-does-not-exist-the-RUN-gate-is-closed-two-independent-sources
    state: FINDING
    commit: 78e71d2
    check: "sow-lint --help exposes only --board, --inbox, --claude-md, --skill; grep -iE 'migrate|triage' over that surface returns only --board lines (AA-AUTH3-02 [A1][A2]). Independently, DS-6's own recon states grep of the sow-lint source confirms --migrate does not yet exist (ds-6-SOW-01 sB). Two readers, separate bytes, same verdict. Version is 0.10.0 per uv tool list. Falsifiable: sow-lint --migrate <any file> would run rather than error."
  - claim: ds-6-is-on-queue-item-1-design-filed-build-not-started
    state: FINDING
    commit: 78e71d2
    check: "governance-layer/sow/ds-6/ holds exactly two files: DS6-CHARTER-02-build-migrate-first.md and ds-6-SOW-01-reception-and-migrate-design.md (114 lines, status DESIGN, lifecycle DESIGN-MEMO, created 2026-07-22). Its sE resume pointer names the build as the next act, delivered as DS6-SOW-02; no SOW-02 exists on disk. Charter A1 (2026-07-23) keeps --migrate first and adds --triage as item 2. Falsifiable: ls governance-layer/sow/ds-6/."
  - claim: validator-half-shipped-generator-half-missing-and-neither-flag-is-in-help
    state: FINDING
    commit: 78e71d2
    check: "ds-6-SOW-01 sB records migrate_check at sow-lint/src/sow_lint/core.py:444 with --migrate-check <FILE> wired at cli.py:184, while _USAGE lists neither migrate flag. My AA-AUTH3-02 --help read therefore understated the tool's real surface. Standing craft consequence: --help is an instrument, not ground, for what sow-lint can do. Falsifiable: sow-lint --migrate-check on a Class-A file runs despite absence from --help."
  - claim: 24-dark-files-in-four-projects-outside-the-census-cause-CANNOT-GRADE
    state: FINDING
    commit: 78e71d2
    check: "ls -d */ shows cosmovitral, openclawdaily, quackresearch, zeo at the org root, each carrying sow/ (AA-AUTH3-03 [G1]). find over the four returns 25 .md; awk FNR==1 first-line-not-dashes returns 24 DARK (AA-AUTH3-04 [H1][H3]). TOPOLOGY.md names them 0 times ([G2]); SOW-06 names them 0 times ([I2]). SOW-06's own check is scoped to STATE.md:91's 16 ducktyper streams, so the census inherited the board's view rather than surveying disk. CAUSE UNDECIDED between (a) the four post-date the 2026-07-21 census and (b) the board's pre-schema section does not walk all projects. Falsifier for (a): git log -1 --format=%ad -- <each dir>, compared against 2026-07-21. Falsifier for (b): sow-lint --board then grep the four names in STATE.md's pre-schema section; absent while on disk refutes (a) and convicts the tool. Not graded here; recorded honestly per RULING-024."
  - claim: topology-fact-table-stale-by-adherence-not-by-design
    state: FINDING
    commit: 78e71d2
    check: "TOPOLOGY.md declares itself a s5 fixed-name index maintained by the GOVERNANCE Master under RULING-027 s4, requiring every rename/transfer/promotion to amend the table IN THE SAME COMMIT that executes it, and carries DOC-DATE/LAST-REVIEWED 2026-07-19. Last amendment 7c722d9 2026-07-19; HEAD 78e71d2 2026-07-23. Four project-shaped top-level dirs carry no row. The design is sound and the discipline lapsed. Falsifiable: grep -icE the four names in TOPOLOGY.md returns 0."
---
# ARCHIVE-ARCH SOW-15 - HELD on DS-6's --migrate build; a topology/census gap recorded on the way past
> **Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** `HELD` (lifecycle `HANDOVER`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-14. RESTING per RULING-052 s1(b): the seat PAUSES
> with its RUN ahead, fenced on a build it does not own. Deliberately short.

## A. The gate is closed; this session does not run the tail
The spawn's DoD was conditional on one byte-fact. Read off disk: `--migrate` does not exist, so the
first visibility batch cannot start. Per the spawn's own instruction I do not manufacture hold-work -
the census is done and the worklist is filed. This SOW is the case statement plus what the reads found.

## B. Two things the reads corrected, both against me
1. **My worklist may be short by 24 files.** Not through census error - SOW-06 claimed exactly what the
   board showed and matched every stream to disk. But its ground was the board's ducktyper-scoped
   pre-schema list, and four org-root projects carry 24 frontmatter-less files nobody has counted.
   Whether that is corpus growth or board blindness is UNDECIDED and both falsifiers are in the ledger.
2. **`--help` understates the tool.** `migrate_check` shipped and is CLI-wired; neither migrate flag is
   in `_USAGE`. I read a smaller tool than exists. DS-6 has already named the wart and will fix it when
   it lands the flag.

## C. Routing (I record, I do not fix - s7 circle of control)
- **To the GOVERNANCE Master:** TOPOLOGY.md owes four rows under RULING-027 s4. I do not edit another
  layer's fact table; a stream quietly patching it is how ghost precedent gets manufactured. The
  adherence lapse earns a GATE, not a re-statement - suggested shape, a pre-commit check that a new
  top-level `<project>/sow/` has a TOPOLOGY row. Ruling is the Master's, not mine.
- **To DS-6 / the operator:** settle the CANNOT-GRADE fork with one command (ledger names both
  falsifiers). If the board is blind to non-ducktyper projects, that is a defect in the same
  presentation family SOW-12 filed, and it lands squarely on the DARK bucket RULING-060 s2.2 makes
  the migration's public burn-down meter.
- **Not raised as a ruling-request:** nothing here forks my own direction. The RUN's shape is settled
  (RULING-055 decouple, RULING-023 write-rules); only its start is fenced.

## D. What remains, and whose it is
1. **DS-6 builds `--migrate`** (queue 1), then `--triage` + board-echo (queue 2, RULING-060). In flight:
   design filed 2026-07-22, build not yet paused at rest.
2. **The tail RUN is THIS SEAT's** and does not start itself - it needs `--migrate` to exist AND the
   operator to re-spawn archive-arch AUTHOR. That manual step remains the easiest thing here to forget.
3. **Re-baseline before the RUN starts.** Do not open the first batch against SOW-06's 106 until the
   fork in B1 is settled; the DARK count is the burn-down denominator and it may be 130.

## E. Channel audit / durability / resume
**Channel audit:** all decisions/findings this session are filed in this SOW: yes. One craft item goes
to the diary rather than here - a FINDING's `commit:` names the SHA it was authored against because a
SOW cannot know its own landing SHA, where a ruling has `landing_commit: self`; that asymmetry is
craft, not a fork.
**Durability:** authored against `78e71d2`; `f97e90f` (SOW-13/14 base) verified an ancestor of
origin/main, rc=0. SOW-14 landed at `5573595`, found BY PATH - HEAD had moved four commits.
**Resume pointer:** successor spawn stands as filed in SOW-11 sH, with SOW-14 sE's two deltas, plus a
third from this rev: before the first batch, settle the four-project fork and re-baseline the DARK
count. First act unchanged - read the tool state off disk.

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.
ARCHIVE-ARCH-SOW-15-HELD-AA-AUTH3-05
