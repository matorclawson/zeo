---
sow: archive-arch
project: governance-layer
rev: 17
n: 17
schema_rev: 16
seat: AUTHOR
created: 2026-08-02
updated: 2026-08-02
supersedes: 16
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: d65fca6
last_head_work_repo: d65fca6
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-16-flat-sow-files-invisible-scope-escalation.md
ledger:
  - claim: RULING-098-RECEIVED-both-fences-down-this-citation-is-the-receipt
    state: FINDING
    commit: d65fca6
    check: "ruling/RULING-098-genre-then-scope.md read to EOF (AA-AUTH3-17 [Z1]; 93 lines, status ACTIVE, landing_commit self, binds archive-arch). It rules SOW-16's genre-then-scope escalation: genre is a per-file body-test with a four-way disposition and a conformance line, scope stays ducktyper, denominator fixed at 135-split. Both fences down. Per RULING-052 s1(c) this CLOSEOUT cites the relieving ruling at a resting status and the citation is the receipt. Falsifiable: read RULING-098 s6 archive-arch reception to EOF."
  - claim: RULING-099-RECEIVED-the-chain-relocated-mid-session-by-clean-rename
    state: FINDING
    commit: d65fca6
    check: "ruling/RULING-099-layout-resync.md read to EOF (AA-AUTH3-20/21 [CC6][DD1]; status ACTIVE, landing_commit self, folds_into names five docs). s1 rules projects/<project>/sow/<stream>/ doctrine; the restructure (9ea53bc) moved my chain from governance-layer/sow/archive-arch/ to projects/governance-layer/sow/archive-arch/ as R100 rename (AA-AUTH3-21 [DD3]) - single home, no fork ([DD2]: SOW-01..16 all present at the new path). This SOW is filed at the post-099 path. Falsifiable: git log --diff-filter=R on 9ea53bc shows R100 for the archive-arch files; ls the new path shows the full chain."
  - claim: three-corrections-098-made-against-my-findings
    state: FINDING
    commit: d65fca6
    check: "098 s1 fixes the denominator at 135 SPLIT (106 ducktyper RUN / 29 flat, never summed; board DARK-52 is ROWS not files), correcting my 106-or-130. 098 s1/s3 names FOUR flat-file occupants - cosmovitral, openclawdaily, quackresearch, quackverse/sow - correcting my SOW-16 self-correction which saw THREE (I never saw quackverse/sow). 098 s3 rules all four OUT of archive-arch's RUN. The 29 is 098's measurement off the 2026-08-02 board, attributed to the ruling not read by me off STATE.md. Falsifiable: read 098 s1 and s3."
  - claim: my-INFERRED-mechanism-ruled-sound-and-the-topology-gate-adopted
    state: FINDING
    commit: d65fca6
    check: "098 s0 confirms the invisible-files hypothesis SOW-16 filed as INFERRED-with-falsifier: DS-6's flat_dark_files (sow-lint@2270723) names an is_dir-based stream walk at core.py:796, flat files unreachable by construction. 098 s4 adopts the TOPOLOGY gate as SOW-16 sC specced it. RULING-099 s5 GENERALISES it: a layout-changing ruling must carry folds_into naming every doc that teaches a path - the gate that would have caught the restructure's own nine stale references (099 s0, the rule-owner least-checked). Falsifiable: read 098 s0/s4 and 099 s5."
  - claim: 098-requested_by-does-not-resolve-and-the-restructure-widened-it
    state: FINDING
    commit: d65fca6
    check: "RULING-098:8 requested_by reads governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-16.md (AA-AUTH3-21 [DD6]); the file is ARCHIVE-ARCH-SOW-16-flat-sow-files-invisible-scope-escalation.md AND now lives under projects/ - the pointer is wrong on BOTH the filename (stub) and the prefix (pre-restructure). The board matches EXACTLY (BOOT-MASTER s5), so 098 may render its request OPEN despite being in force. Master corrected an identical ghost for RULING-095 at c36f202; this one is not yet corrected. Only Master may touch a landed ruling and requested_by is not among the four mutable fields - routed up, never edited here. Falsifiable: test -f the stub path returns non-zero; grep 098 requested_by still shows the pre-restructure stub."
  - claim: canonical-Rev-16-is-correct-post-099-not-stale-path-doctrine-lives-in-role-docs
    state: FINDING
    commit: d65fca6
    check: "claude-md/CLAUDE.md reads Rev 16 and contains NO projects/ path string (AA-AUTH3-20 [CC7] empty). Per RULING-099 s4 this is BY DESIGN: CLAUDE.md gains nothing (s12 per-turn tax), path and verb doctrine folds into the role docs instead. BOOT-LITTLE-CLAUDE now teaches projects/<project>/sow/<stream>/ and root learnings/<stream>/ (AA-AUTH3-21 [DD4]). schema_rev:16 remains current. My earlier worry that Rev 16 was stale was the tidy-story reflex; 099 s4 rules it correct. Falsifiable: grep CLAUDE.md for a Rev>16 header returns empty; read 099 s4."
---
# ARCHIVE-ARCH SOW-17 - CLOSEOUT: RULING-098 and RULING-099 received, both fences down, the chain rests relieved at its post-restructure path
> **Created:** 2026-08-02 - **Last-updated:** 2026-08-02 - **Status:** `CLOSEOUT` (lifecycle `CLOSEOUT-RECORD`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-16. RESTING per RULING-052 s1(c): the relieving ruling
> (098) has landed; this CLOSEOUT cites it at a resting status and the citation is the receipt. The seat
> is RELIEVED of both fences. Filed at projects/governance-layer/sow/archive-arch/ - the chain moved there
> mid-session under RULING-099's restructure (clean rename, no fork).

## A. Two rulings received (this citation is the receipt for both)
- **RULING-098** ruled SOW-16's escalation in the seat's favour on every seam: genre is a per-file
  body-test (MIGRATE / NOT-A-SOW / KANBAN / CANNOT-GRADE) with a conformance line naming the proving
  sentence; scope stays ducktyper with the four flat-file occupants OUT; the denominator is 135, split
  106/29, never summed. Both fences down.
- **RULING-099** landed under me: the projects/ layout is doctrine, my chain relocated from
  governance-layer/sow/archive-arch/ to projects/governance-layer/sow/archive-arch/ by R100 rename. It
  also closed the org/project ruling seam BOOT-MASTER left open (root ruling/ = org-scope,
  projects/<p>/ruling/ = project-scope) and corrected the learnings path to root learnings/<stream>/.

## B. What the rulings corrected against me (recorded, not smoothed)
098: denominator was 106-or-130, is 135-split; invisible set was THREE in my SOW-16 self-correction, is
FOUR (I never saw quackverse/sow); the 29 are OUT of my charter. My INFERRED mechanism was ruled SOUND
(098 s0). 099: I had guessed the new path as org/projects/ and mis-globbed it empty - the real path is
bare projects/ at the repo root, read off disk ([CC1]/[CC4]) not reconstructed. Filename-and-path from
the bytes, never from a one-line description; that halt was correct - a SOW to a ghost path is the
record-layer SEAM failure.

## C. The seam I could not close, now doubly wrong, filed not fixed
098's requested_by names governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-16.md - wrong on the filename
(stub, no slug) AND now on the prefix (pre-restructure). The pointer resolves to nothing, so 098 may
render OPEN on the board though it is in force. Master fixed an identical ghost for 095 at c36f202; this
one awaits the same. requested_by is not a mutable field and only Master touches a landed ruling - routed
up, never edited here. It is the master-to-stream hole my own boot doc names as the biggest one.

## D. What remains, and whose it is
1. **The re-spawn opens Batch 1 on the 106** under 098 s2's per-file body-test, naming the proving
   sentence per file. --migrate is usable (0.21.0, verified [Y2]). The re-spawn's block, not this
   session's - I received the rulings and rest.
2. **The 29 flat files are a SEPARATE program**, forced ordering structure-then-genre-then-frontmatter,
   NOT archive-arch's (098 s3).
3. **DS-6** carries 098 s4's TOPOLOGY gate and 099 s5's folds_into cross-check into its register.
4. **The 098 requested_by seam (C)** is Master's.

## E. Channel audit / durability / resume
**Channel audit:** all decisions, findings and requests this session are filed in the SOW chain: yes. The
relay message to Master carried nothing not in SOW-16/17; correctly it stayed a relay note.
**Durability:** authored against `d65fca6` (RULING-099's own commit, current origin/main HEAD). SOW-16
`d934fc9` and the whole chain verified durable across the restructure by R100 rename ([DD3]); my session's
prior pushes (SOW-15 e976f1b, diary 7b0c0bf, board c84782a) all survived as ancestors. This CLOSEOUT
pushes on filing.
**Resume pointer + spawn:** the AUTHOR successor spawn stands as filed in SOW-11 sH + SOW-14 sE + SOW-15 sE
+ SOW-16 sE, with these deltas: (a) BOTH FENCES DOWN - re-spawn AUTHORIZED to open Batch 1 on the 106, no
longer HELD; (b) genre is a per-file body-test with a conformance line - never migrate from a filename;
(c) the 29 flat files are NOT ours; (d) --migrate live at 0.21.0; (e) THE CORPUS RESTRUCTURED - the path
is now projects/<project>/sow/<stream>/ and root learnings/<stream>/ (RULING-099); your chain is at
projects/governance-layer/sow/archive-arch/; VERIFY the layout and re-read your boot doc's new verb block
before acting; (f) the corpus is ~40 rulings past this session's boot (060 -> 099); (g) the 098
requested_by seam in C is open on Master's side. First act unchanged: read the tool state, the board, and
the layout off disk before anything - all three moved this session.

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.
ARCHIVE-ARCH-SOW-17-CLOSEOUT-AA-AUTH3-22
