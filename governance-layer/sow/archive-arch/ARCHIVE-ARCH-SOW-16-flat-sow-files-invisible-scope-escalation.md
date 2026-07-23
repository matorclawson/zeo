---
sow: archive-arch
project: governance-layer
rev: 16
n: 16
schema_rev: 16
seat: AUTHOR
created: 2026-07-23
updated: 2026-07-23
supersedes: 15
status: HELD
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 7b0c0bf
last_head_work_repo: 7b0c0bf
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-15-held-on-ds6-migrate-plus-topology-gap.md
ledger:
  - claim: falsifier-a-refuted-all-four-unrowed-projects-predate-the-census
    state: FINDING
    commit: 7b0c0bf
    check: "git log --format='%h %ad' --date=short --reverse -- <dir> | head -1 per project (AA-AUTH3-11 [S1]): quackresearch 10b3292 2026-07-02, openclawdaily a67bf03 2026-07-05, cosmovitral 9afe567 2026-07-09, zeo f32ab0d 2026-07-18. All precede SOW-06's created: 2026-07-21. The corpus-growth explanation is REFUTED. Falsifiable: re-run the four lines and compare to 2026-07-21."
  - claim: cause-b-convicted-the-board-projection-omits-24-on-disk-dark-files
    state: FINDING
    commit: 7b0c0bf
    check: "sow-lint --board regenerated STATE.md (AA-AUTH3-11 [T1]: 29 streams across 7 projects, 33 open, 25 ruled-maybe-unread, 16 ungraded). STATE.md:103 'Pre-schema, ungraded (16)' enumerates sixteen entries, EVERY one prefixed ducktyper/ ([T3]). grep -inE for the four project names over STATE.md returns exactly ONE line, :41 zeo | zeo-ledger ([T2]); cosmovitral, openclawdaily and quackresearch appear ZERO times while holding 24 frontmatter-less .md on disk (AA-AUTH3-04 [H2][H3]). The DEFECT is byte-read: the files exist and the projection does not name them. Falsifiable: grep the three names in a freshly written STATE.md."
  - claim: mechanism-hypothesis-flat-files-unreachable-by-a-stream-dir-walk-INFERRED
    state: FINDING
    commit: 7b0c0bf
    check: "[INFERRED - core.py's discovery path is UNREAD by me; this is a hypothesis handed to DS-6, not a verdict]. Correlation is 4-for-4: the three invisible projects hold their .md FLAT at <project>/sow/<file>.md (AA-AUTH3-04 [H2] paths), while zeo - the one visible as a stream row - does not. TOPOLOGY.md records the structure rule (operator-ruled 2026-07-19, executed 0c516ef): under any <project>/sow/ there are ONLY stream directories. Hypothesis: the pre-schema projection enumerates <project>/sow/<stream>/ dirs, so flat files are unreachable by construction. FALSIFIER for DS-6: read the board's stream-discovery path; a walk not keyed on directories refutes this."
  - claim: dark-denominator-is-130-not-106-if-the-three-are-in-scope
    state: FINDING
    commit: 7b0c0bf
    check: "SOW-06 census = 16 streams / 106 files, ducktyper-scoped by its own check line. The three flat projects add 24 (cosmovitral 2, openclawdaily 10, quackresearch 12 - enumerated at AA-AUTH3-04 [H2]). If in scope the RUN denominator is 130, not 106. RULING-060 s2.2 makes the DARK count the migration's PUBLIC burn-down meter, so the denominator is load-bearing, not cosmetic. Falsifiable: recount [H2]'s listing per project."
  - claim: self-correction-SOW-15-said-four-projects-the-invisible-set-is-three
    state: FINDING
    commit: 7b0c0bf
    check: "SOW-15 ledger claim 4 framed the gap as '24 dark files in four org-root projects'. Precise reading of AA-AUTH3-04 [H2]: the 24 live in THREE (cosmovitral 2, openclawdaily 10, quackresearch 12); zeo contributes ZERO dark files and IS board-visible at STATE.md:41. I over-counted the invisible set by one project. What stands unchanged: TOPOLOGY.md owes rows to all FOUR (grep returns 0). Falsifiable: grep -c zeo STATE.md returns non-zero; grep -icE the four in TOPOLOGY.md returns 0."
  - claim: the-24-are-not-homogeneous-sows-so-genre-precedes-scope
    state: FINDING
    commit: 7b0c0bf
    check: "AA-AUTH3-04 [H2] names, among the 24: findings-lane-1-llms, -2-gmail, -3-pandoc, -4-tool-authoring-and-runner, -5-install-packaging-config; Questions-for-Chad-fs-Refactor-Intent; fs-Refactor-Intent-Chad-Interviews-Rev1; quack_core-fs-Vision-Invariants-Brief; OpenCLAW-Daily-Production-Kanban and -Rev2; Format-Spec-v1 and -v2; an Authoring-Note. Stamping SOW frontmatter onto an interview record, a spec, or a kanban would be a wrong write under RULING-023's claimant-never-oracle rule and A1.2's no-unresolvable-identifiers clause. Whether these are migration targets AT ALL is a GENRE question that precedes the scope question. Falsifiable: read any named file and judge its genre."
---
# ARCHIVE-ARCH SOW-16 - the CANNOT-GRADE fork settled: the board omits 24 on-disk dark files; scope and genre escalated
> **Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** `HELD` (lifecycle `ESCALATION`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-15. RESTING per RULING-052 s1: a session pausing on an
> open request files HELD naming the request. Two fences now, both named in sD.

## A. The fork SOW-15 recorded CANNOT-GRADE is settled, and I settled it rather than shipping it on
SOW-15 named two falsifiers and I held the commands to run both. Running them was mine, not my
successor's. Result: (a) REFUTED - all four projects predate the census by 3 to 19 days. (b) CONVICTED -
the board's pre-schema projection names sixteen ducktyper streams and omits 24 frontmatter-less files
that are on disk right now. The mechanism is a hypothesis, labelled INFERRED in the ledger and handed
to DS-6 with its falsifier; I did not read the discovery path and I will not assert a cause I did not read.

## B. THE ESCALATION - two questions, and the genre one comes first
Neither is mine to answer; both change what my RUN migrates.
1. **GENRE, first.** Several of the 24 are not SOWs: lane findings, an interview record, a
   Vision-Invariants Brief, two production kanbans, two format specs. RULING-023 forbids the model
   from inventing what it cannot resolve; a SOW schema stamped onto an interview record is a wrong
   write that lints GREEN. A migration engine cannot decide genre - that is a ruling.
2. **SCOPE, second.** If some are SOWs, are cosmovitral / openclawdaily / quackresearch in
   archive-arch's RUN at all? Charter A1 and the SOW-06 census are ducktyper-scoped. The DARK count is
   RULING-060 s2.2's public burn-down meter, so answering "130 or 106" is answering what the meter means.
**My lean, stated so a ruling can reject it cheaply:** rule GENRE first and narrowly - only files whose
own body is a work-record migrate; the rest get a separate disposition (or none). Then scope by project
with an explicit denominator, so the burn-down meter has one honest number rather than a moving one.

## C. Routing (I record, I do not fix)
- **DS-6:** the projection omits on-disk dark files; hypothesis + falsifier in ledger claim 3. This is
  the same presentation family SOW-12 filed, and it silently under-reports the meter RULING-060 relies
  on. A projection that cannot see non-conformant files reports GREEN where it should report a
  violation - RULING-024 bans exactly that silent downgrade.
- **GOVERNANCE Master:** TOPOLOGY still owes four rows (SOW-15 sC, unchanged). Additionally, three
  projects violate the 0c516ef structure rule with flat files under sow/ - the violation is what makes
  them invisible, so the TOPOLOGY gap and the board gap are one condition seen from two sides.

## D. Fences (both open; neither halts me, both fence a direction)
1. **DS-6's --migrate build** - the RUN cannot start. Unchanged from SOW-15.
2. **The genre/scope question above** - the RUN's denominator and worklist are undetermined.
Per s7 an open question fences a direction, it does not halt a stream; there is no other archive-arch
work that does not run through one of these two fences, which is why this chain rests rather than continues.

## E. Channel audit / durability / resume
**Channel audit:** all decisions, findings and requests this session are filed in the SOW chain: yes.
**Durability:** authored against `7b0c0bf` (the diary commit, pushed, verified ancestor of origin/main).
SOW-15 landed `e976f1b`, durable. Note for the successor: the trunk moved under me mid-session -
`ec1af6a` is a speechbubble commit, a CONCURRENT stream in this same worktree. Foreign untracked files
and a moving base are NORMAL here; my push guard found zero foreign commits in my own range both times.
**Recurrence note [INFERRED from a commit subject line only, not from reading their diary]:** speechbubble's
`ec1af6a` banks "a correcting summary is still a summary" the same day I banked "retracting a
predecessor's warning needs the same bar as making a claim". If those are the same lesson, that is two
independent streams in one session - material for the distiller's recurrence door. Worth a read; not my call.
**Resume pointer:** SOW-11 sH + SOW-14 sE + SOW-15 sE stand. This rev adds: the re-baseline is no longer
optional homework - it is a filed escalation, and batch 1 does not open until it is ruled.

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.
ARCHIVE-ARCH-SOW-16-HELD-ESCALATION-AA-AUTH3-12
