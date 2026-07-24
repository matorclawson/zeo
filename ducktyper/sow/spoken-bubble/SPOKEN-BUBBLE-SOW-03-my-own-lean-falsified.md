---
sow: spoken-bubble
project: ducktyper
rev: c
n: "03"
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: b
status: HELD
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: ab42ebf
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: SELF-CORRECTION-rev-b-ground-1-misapplied-RULING-053-s2
    state: FINDING
    commit: ab42ebf
    check: >
      Read RULING-053-engine-split-phase-0.md to EOF (82 lines, SPKB-READ-22). s2 rules ONE thing:
      engine packages import no brand, brands import the engine, brand arrives via descriptor
      tokens. It says NOTHING about what IR structure a renderer may receive as a prop. Rev b
      cited it to argue a timeline-join widens the engine seam. audioTimeline is IR structure,
      not brand. The ground was a design preference of this stream wearing a ruling's authority.
      Re-runnable: grep -n "descriptor tokens" on that file; read s2 in full.
  - claim: SELF-CORRECTION-rev-b-ground-2-cited-a-section-that-does-not-say-it
    state: FINDING
    commit: ab42ebf
    check: >
      Read RULING-062 to EOF (99 lines incl. 2 re-mint notes + 2 amendments, SPKB-READ-23).
      s3 is THE THREE ENTITIES (ducktyper / sovereignagents / profrodai; naming, artifacts,
      documents). It contains no clause on registers, verbalization, or persistence mechanism.
      Rev b cited 062 s3 for "the persistence mechanism must be descriptor-fed". The
      mechanism-vs-taste substance is at 062 s2(b): the linter FRAMEWORK is engine, the tuned
      VALUES are the brand's. Even correctly cited it does not separate the two options: both
      are engine mechanism and neither touches a taste threshold. Ground fully dead.
  - claim: SELF-CORRECTION-rev-b-ground-3-falsified-by-measurement-join-is-TOTAL-corpus-wide
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c over .episode-cache/*.ir.json computing bubble momentIds minus speech momentIds:
      7 tracked IRs, 54 bubbles, 54 speech entries, orphans [] in EVERY file (001-memory 8/8,
      915 10/10, 924 5/5, 925 4/4, attention-overlay 5/5, e2-paper-anchor 0/0, why-meetings
      22/22). Rev b claimed totality was proven on one fixture only and that Option B had no
      defined orphan behavior. There are no orphans in the tracked corpus. SPKB-RECON-24 [2].
  - claim: RULING-081-s4d-MIS-CITES-RULING-062-s3-a-defect-in-a-landed-ruling-reported-not-fixed
    state: FINDING
    commit: ab42ebf
    check: >
      RULING-081 line 71 reads "descriptor-fed per RULING-053 s2 and RULING-062 s3". Read 062
      s3 at bytes: it is the three-entity separation and carries no taste-threshold clause. The
      substance is at 062 s2(b). This stream inherited the mis-citation via its charter and
      propagated it into SOW-02. Rulings are Master's to amend; this is a report, not an edit.
  - claim: this-streams-OWN-instrument-was-narrower-than-its-claim-and-is-corrected
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      SPKB-RECON-17 [4] tested the regex "\\$|\\\\\\\\", whose second alternative matches TWO
      literal backslashes, not one - so the LaTeX-backslash half never ran and its empty result
      supported a narrower claim than it appeared to. Re-run with the character class [$\\] at
      SPKB-RECON-24 [4]: still empty, now for the right reason. The presence-vs-behavior
      disease (s14) inside this stream's own probe, caught and re-proven rather than carried.
  - claim: audioTimeline-speech-text-is-notation-free-across-the-WHOLE-tracked-corpus
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '[.audioTimeline[]?|select(has("wordTimings"))|select(.text|test("[$\\\\]"))|.momentId]'
      over .episode-cache/*.ir.json returns [] for all 7 files / 54 entries. The property part 4's
      guard would assert already holds empirically. A guard would FENCE it, not establish it.
      SPKB-RECON-24 [4].
  - claim: the-change-fires-on-a-REAL-episode-not-only-the-fixture
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c over the corpus selecting bubbles whose text matches [$\\]: 925-fixture carries 3
      (inline-query-01, inline-sum-02, inline-power-03) and 924-mas-gpt-one-inference carries 2
      (explain-02, explain-03). The other five tracked IRs carry none. 924 is authored content,
      so this is not a fixture-only behavior change. SPKB-RECON-24 [3].
---

# SOW - SPOKEN-BUBBLE - Rev C - SELF-CORRECTION: all three grounds of rev B's lean are falsified

> **Created:** 2026-07-24 - **Last-updated:** 2026-07-24 - **Status:** HELD (build fenced behind
> the rev-B fork, which remains OPEN; reading continues)
> ASCII-only by intent: heredoc delivery, multibyte glyphs mangle (s2 DELIVERY-CHANNEL).

## A. WHAT I GOT WRONG, PLAINLY

Rev B filed a lean for OPTION A (schema field) on three grounds. I have now read the two
rulings I cited, to EOF, and measured the third claim across the corpus. All three fail.

Grounds 1 and 2 were taken from the CHARTER'S PROSE, not from the rulings. That is the
BOOT-MASTER s0 failure exactly - a ruling cited from a summary - and it is the one this org
has paid for most visibly (a Master citing RULING-012 twice as settled precedent when its file
did not exist). It cost nothing here only because it was caught before Master ruled on it.
Under RULING-013 those two grounds were [INFERRED] and rev B labelled them as neither.

Ground 3 was mine and byte-grounded, and measurement killed it: the join is total across all
7 tracked IRs, 54/54, zero orphans.

## B. THE FORK RESTATED, HONESTLY WEIGHED

The fork is unchanged and still Master's: OPTION A, an additive-optional field on the
stageTimeline bubble node written by the materializer; or OPTION B, the component resolves
the bubble's momentId against the audioTimeline and renders that text.

WHAT NOW FAVOURS B (measured, not argued): the join is total corpus-wide; no schema change;
no recompile; every already-compiled IR gains the behavior immediately; no fallback path to
maintain. Rev B's stated counter-argument to its own lean was exactly this, and it survived.

WHAT STILL FAVOURS A, reduced to what the bytes support:
1. [BYTES-READ] RULING-081 s2: "the persisted IR must carry the verbalized string WHERE THE
   RENDERER CAN READ IT." The ruling this stream serves describes a value the renderer's own
   node carries. A join has the renderer reach for a sibling timeline instead.
2. [INFERRED - this stream's judgement, NOT a ruling] the join's correctness rests on a
   momentId 1:1 invariant that is EMPIRICALLY total (54/54) but, as far as this stream has
   read, DECLARED NOWHERE. episode-ir's schema.ts is unread. An emergent property is not a
   contract; a self-describing node needs no invariant.

OPTION C, named because the recon suggests it and this stream does not choose it: adopt B AND
declare the momentId join an invariant in the schema/contract with a guard that fails closed
on an orphan. That converts A's remaining structural objection into a checked rule and keeps
B's zero-churn benefit. Whether this is elegance or scope creep is Master's call, not mine.

THIS STREAM NO LONGER HOLDS A LEAN IT CAN DEFEND. Rev B's lean is WITHDRAWN. If Master wants a
recommendation rather than a fork, say so and this stream will read schema.ts and the
SpeechBubble component first and file one with grounds it has actually read.

## C. STATUS AND WHY HELD

HELD, not RULING-REQUESTED: the request is SOW-02's and only a RULING closes it (BOOT-MASTER
s5) - filing this rev does not close it and is not intended to. HELD names that wait and keeps
the chain's last word RESTING at this committed pause (s5 TERMINAL-STATE, Rev 16). FENCED: any
schema, materializer, or component EDIT. UNFENCED and next: read episode-ir's schema.ts
(including the narrate additive-optional precedent at :736), the SpeechBubble component, and
the adapter-fed shim seam-2 landed.

## D. A CONSTRAINT ON PART 1 THAT SURVIVED THE READING

RULING-062 s3(i), binding every stream from its next filing: no engine package, path, type or
doc carries a brand or identity name. Under OPTION A the field is named for what it is
(spoken form), never for its consumer or for a brand - which converges with the charter's own
"name it for what it is, not for its consumer". Recorded so it is not re-derived at build time.

## E. CARRY-FORWARD

- DURABILITY, RAISED AND UNRESOLVED: SOW-02 (commit 0c8d734) and this rev are LOCAL ONLY.
  `git branch -r --contains` returns nothing. The org main is a shared trunk and trunk pushes
  are Master's (RULING-007); this stream does not self-authorize one. BOOT-MASTER s8.1 records
  this exact gap - the rule has no path when the layer it defers to is absent. Raised twice to
  the operator in session; unanswered at filing. The findings falsifying a charter exist on one
  laptop.
- RULING-014 s3 in practice: RULING-062 carries AMENDMENT A2 dated 2026-07-24 which CORRECTS
  A1 - the profrod Master's corpus lives in its own repo profrodai/org, not a project dir in
  org/. Foreign to this stream; recorded because a summary would have flattened it.
- Two diary entries owed at closeout (kind: gotcha): a ^-anchored grep silently misses every
  ANSI-coloured gate-log line (24 in the baseline log, ground SPKB-BASE-10); a diagnostic block
  written with && loses its sentinel when a legitimately-zero-match grep exits 1.
- The heredoc paste-back at SPKB-FILE-18 displayed TRUNCATED FROM THE TOP (~120 lines lost from
  display; the block itself ran correctly). Filings are now split to stay under that ceiling.

## F. RESUME POINTER

Nothing built. No code touched. Baseline `make verify` green rc=0 1m55s at bcfbbe5a. A fresh
Claude reproduces every finding above by running this ledger's jq one-liners against
.episode-cache/ in the work_worktree. The next act is Master's ruling on A / B / C. This
stream's own lean is WITHDRAWN and it will not re-state one without reading schema.ts and the
component first.

CHANNEL AUDIT: all decisions, findings, and ruling-requests this session are filed in this SOW
chain: yes. No exceptions. Both self-corrections are recorded here rather than left in chat.
