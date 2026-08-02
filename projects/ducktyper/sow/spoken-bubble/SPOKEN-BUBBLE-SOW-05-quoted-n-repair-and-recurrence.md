---
sow: spoken-bubble
project: ducktyper
rev: e
n: 5
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: d
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 0aa80cc
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: this-streams-whole-chain-was-INVISIBLE-to-the-board-and-is-now-visible
    state: SHIPPED
    commit: 0aa80cc
    check: >
      BEFORE: STATE.md line 42 read "| ducktyper | spoken-bubble | 1 | HELD | DESIGN-MEMO |
      2026-07-23 |" - the CHARTER, with revs 02/03/04 absent. AFTER unquoting n on those three
      and regenerating: line 42 reads "| ducktyper | spoken-bubble | 4 | HELD | HANDOVER |
      2026-07-24 |" AND line 105 now carries "OPEN - spoken-bubble SOW-2, asked 2026-07-24 ...
      SPOKEN-BUBBLE-SOW-02-spoken-form-already-persisted.md". Re-run: sow-lint --board <org>
      then grep -n -i spoken-bubble STATE.md. Behavioral, not a lint verdict. SPKB-BOARD-34.
  - claim: the-repair-changed-ONLY-the-n-line-on-three-files
    state: SHIPPED
    commit: 0aa80cc
    check: >
      Truncation guard: wc -l before and after IDENTICAL (179/177/151, 507 total). git diff
      --stat showed 3 files, 1 line each; git diff -U0 showed exactly six lines, the three
      -n: "0N" / +n: N pairs and nothing else. No prose, ledger, or claim byte moved.
      SPKB-REPAIR-33.
  - claim: THE-DEFECT-IS-STILL-LIVE-IN-THE-CORPUS-ten-plus-files-none-of-them-this-streams
    state: FINDING
    commit: 0aa80cc
    check: >
      grep -rn '^n: "' --include="*.md" . returns (head -20, capped at 10 shown):
      guide-sweep ALL SIX SOWs incl. GUIDE-SWEEP-SOW-04-request-for-relief.md; master
      MASTER-SOW-05-ep01-minutes-measurement.md; and THREE SOW files sitting in ./ruling/ at
      the repo root (MASTER-SOW-06, AUDIENCE-EVAL-SOW-01, DEP-LINT-SOW-01) whose ducktyper/sow/
      twins Master already repaired at bce3c0d. FOREIGN TO THIS STREAM - recorded, not touched
      (circle of control). The list may be longer than 10; the grep was capped. SPKB-PROBE-35.
  - claim: the-UNKNOWN-board-rows-are-NOT-all-this-defect-my-own-hypothesis-falsified
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      grep -c "^n:" ducktyper/sow/worldprops/*.md returns 0 for every file - no n field at all,
      i.e. the PRE-SCHEMA case (BOOT-LITTLE-CLAUDE s7, ~17 such streams, RULING-017 archaeology).
      This stream hypothesised the six UNKNOWN rows might share the quoted-n cause; that is FALSE
      for worldprops. Two distinct causes render the same UNKNOWN. SPKB-PROBE-35 [2].
  - claim: RECURRENCE-three-independent-actors-same-defect-same-day
    state: FINDING
    commit: 0aa80cc
    check: >
      Master (6 filings, bce3c0d, self-repaired), this stream (3 filings, 0aa80cc), guide-sweep
      (6 filings, unrepaired). Three actors, one of them the seat that OWNS the schema. sow-lint
      0.11.0 passes a quoted n silently - confirmed on this stream's own three filings at
      SPKB-VERIFY-19 and SPKB-COMMIT-26, both rc=0 with no mention. The linter's letter passes
      while the board renders UNKNOWN: an instrument green over a broken ground.
---

# SOW - SPOKEN-BUBBLE - Rev E - the quoted-n repair, and the recurrence it is evidence for

> **Created:** 2026-07-24 - **Last-updated:** 2026-07-24 - **Status:** HELD (unchanged: the
> SOW-02 fork is still OPEN and only a RULING closes it)
> ASCII-only by intent (s2 DELIVERY-CHANNEL).

## A. WHAT HAPPENED, AND WHY IT MATTERS MORE THAN A TYPO

This stream filed revs 02, 03 and 04 with `n: "02"` / `"03"` / `"04"`. Quoted deliberately -
reasoning about the YAML 1.1 octal trap (BOOT-MASTER s5: 016 parses as octal 14) and copying
the form from this stream's own charter. The reasoning is correct about YAML and IRRELEVANT
here (02 is not octal-ambiguous in a way that matters) and FATAL to the board's parser.

CONSEQUENCE, measured not assumed: the board rendered this stream as its CHARTER - rev 1,
DESIGN-MEMO - for the entire session. An open ruling-request escalating a FALSIFIED CHARTER
PREMISE, and a self-correction withdrawing this stream's own lean, were both invisible to the
board Master reads. The escalation could not have arrived. Filing it three times would not
have helped: the channel was silently broken, not slow.

## B. WHY THIS WAS AN IN-PLACE EDIT, AND THE PRECEDENT IT FOLLOWS

s5 append-don't-revert bans rewriting a filed SOW. This was an in-place mutation of three
committed SOWs, and it needs its ground stated rather than assumed:
1. `n:` is a machine-read IDENTITY field, not a claim, a ledger entry, or prose. No diff of
   substance is destroyed; the prior bytes live in git (0c8d734, 83acc91, 93dfb16).
2. Master established the precedent hours earlier at bce3c0d, unquoting n on six filings with
   the same stated reason. This stream followed that shape rather than inventing a variant.
3. The truncation guard proves the blast radius: line counts byte-identical, six diff lines.
If Master judges otherwise, a revert is clean and this record names the exact commits.

## C. WHAT THIS IS EVIDENCE FOR (the ask is a GATE, not a paragraph)

Three independent actors hit this on ONE DAY: Master (six filings, self-repaired), this stream
(three), guide-sweep (six, unrepaired, INCLUDING ITS REQUEST-FOR-RELIEF). One of the three is
the seat that owns the schema. Per s12 mechanize-then-compress and the learnings skill's
recurrence door, an adherence failure gets a GATE or a FRICTION-FIX, never a re-statement.
The gate is small and obvious: sow-lint FAILS (or at minimum WARNs) on a quoted `n:`, since
the field is declared an integer identity and a quoted value provably renders the row UNKNOWN.
THIS STREAM DOES NOT LEGISLATE. The observation is filed; the rule is Master's, the
implementation DS-6's or sow-lint's owner's.

## D. WHAT THIS STREAM DID NOT TOUCH

guide-sweep's six files, master's SOW-05, and the three SOW copies misfiled in ./ruling/ are
FOREIGN. Recorded here so they are findable; not edited, not renamed, not swept. Circle of
control (s7). guide-sweep's case is the sharpest and is flagged for Master's attention: a
stream may be asking for relief on a row nobody can see.

## E. STATUS UNCHANGED

HELD on the SOW-02 fork (A / B / C), which remains OPEN and is now VISIBLE at STATE.md line
105. Nothing built. No code touched in any repo. The DoD is unchanged and still ahead.

CHANNEL AUDIT: all decisions, findings, and ruling-requests this session are filed in this SOW
chain: yes. No exceptions. Five diary entries at
ducktyper/learnings/spoken-bubble/2026-07-24-spoken-bubble.md.
