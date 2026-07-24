---
sow: spoken-bubble
project: ducktyper
rev: d
n: "04"
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: c
status: HELD
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 83acc91
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: the-momentId-join-is-DECLARED-NOWHERE-in-the-schema
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      grep -rn "momentId" packages/episode-ir/src returns 12 hits in schema.ts, EVERY one a
      bare z.string() (lines 676, 859, 1150, 1157, 1165, 1175, 1183, 1193, 1200, 1240, 1364
      optional; 1136 is momentIds array). No relational constraint, no cross-reference check.
      The 54/54 totality measured at SPKB-RECON-24 is therefore an EMERGENT property of the
      compiler's emission, not a guaranteed one - the schema would accept an orphan bubble.
      This is the fact the A/B/C fork turns on. SPKB-READ-27 [6].
  - claim: BubbleEventSchema-is-strict-so-option-A-CANNOT-be-partially-built
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      sed -n '1010,1028p' packages/episode-ir/src/schema.ts - BubbleEventSchema ends .strict()
      (fields: stageEventBase, kind literal bubble, style, speaker, text, endMs, tailTarget?,
      organicBubble?, spikeRegularity?, tailDirection?). A strict Zod object REJECTS unknown
      keys, so under Option A the materializer cannot write a spoken field until the schema
      declares it: parts 1 and 2 are a single gated unit, not two. Option B touches no schema.
      SPKB-READ-28 [1][2].
  - claim: SpeechBubble-takes-a-STRING-not-an-episode-structure
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      sed -n '1,60p' packages/comic-primitives/src/SpeechBubble.tsx - SpeechBubbleProps opens
      `text: string; type: BubbleType;` with geometry/style options after. 788 lines total. The
      component is a self-describing primitive receiving a resolved string. Consequence for the
      fork: Option B's join could resolve in the CALLER and hand the component a string, leaving
      this props contract untouched - a position neither A nor B as filed captures. Recorded,
      NOT advocated; this stream's lean stays withdrawn. SPKB-READ-28 [3].
  - claim: RULING-053-s2-boundary-VERIFIED-AT-BYTES-not-inherited-from-the-charter
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      grep -rn "@sa/brand" packages/comic-primitives/src returns three hits, ALL of them
      @sa/brand-descriptor (brand/active.ts:14, brand/descriptor.ts:19 comment, :22 type
      import). Zero direct @sa/brand imports. SpeechBubble.tsx:24 imports colors/fonts from
      ./brand/active - the local adapter-fed shim, the sanctioned path. The engine-package
      boundary holds on the bytes. SPKB-READ-28 [4].
  - claim: sow-lint-0.11.0-green-is-CANNOT-GRADE-confirmed-by-differential-test
    state: FINDING
    commit: 83acc91
    check: >
      SPKB-VERIFY-19 (SOW-02: 6 entries, RULING-REQUESTED/ESCALATION) and SPKB-COMMIT-26
      (SOW-03: 7 entries, HELD/SELF-CORRECTION) produced BYTE-IDENTICAL output - the same 7
      governance currency lines and "1 passed - 0 failed - 0 cannot-grade", naming no file and
      grading no ledger. rc=0 both times. RULING-073 s3 confirmed operationally on 0.11.0
      rather than accepted from the ruling. This stream's keystone is its written checks.
---

# SOW - SPOKEN-BUBBLE - Rev D - recon COMPLETE, build FENCED, held on the A/B/C fork

> **Created:** 2026-07-24 - **Last-updated:** 2026-07-24 - **Status:** HELD (on the OPEN
> ruling-request filed in SOW-02, which only a RULING closes)
> ASCII-only by intent (s2 DELIVERY-CHANNEL). Session handover.

## A. WHERE THIS STREAM IS

Chartered tonight. Worktree provisioned and verified, baseline gate green, recon complete to
the byte, one fork escalated, one self-correction filed, nothing built. NO CODE WAS TOUCHED
in any repo - by design, not by stall: every build path is fenced behind the open fork, and
s7's SCOPE-REDUCTION-PROHIBITION and the ban on self-authorized redesign both put the choice
above this stream.

## B. THE OPEN QUESTION, AND WHAT IT NOW TURNS ON

SOW-02 escalated the fork; SOW-03 withdrew this stream's lean after reading the rulings it
had cited from charter prose. Rev D adds the schema facts. The fork restated with its ground:

OPTION A - additive-optional field on the stageTimeline bubble node, materializer-written.
  Cost now known: BubbleEventSchema is .strict(), so schema+materializer are ONE gated unit.
  Ground: RULING-081 s2 [BYTES-READ] - the IR must carry the verbalized string WHERE THE
  RENDERER CAN READ IT.
OPTION B - the component (or its caller) resolves momentId against the audioTimeline.
  Ground: the join is TOTAL across all 7 tracked IRs, 54/54, zero orphans; no schema change;
  every already-compiled IR gains the behavior with no recompile and no fallback to maintain.
  Cost now known: it rests on an invariant DECLARED NOWHERE (12 bare z.string() momentIds).
OPTION C - B plus declaring the momentId join in the schema/contract with a fail-closed guard
  on an orphan. Converts B's structural weakness into a checked rule. Named, not advocated.

THIS STREAM HOLDS NO LEAN. It withdrew one for cause and will not manufacture another. If
Master wants a recommendation rather than a fork, ask and this stream will file one with
grounds it has read.

## C. WHAT A FRESH CLAUDE INHERITS, EXACTLY

Worktree /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble on
feat/spoken-bubble at bcfbbe5a, clean, fully provisioned (.env byte-identical sha b564d7f3,
npm ci clean, 55 symlinks zero broken, 71 font faces, producers green, doctor green).
BASELINE: make verify GREEN rc=0 in 1m55s, six stages, 85 tests - so any future red is
attributable. Every finding in this chain reproduces from jq one-liners in the ledgers.
READ FIRST, all read to EOF this session: RULING-081 (86 lines, the ruling served),
RULING-053 (82), RULING-062 (99, incl. AMENDMENT A2 of 2026-07-24 which corrects A1).
UNREAD and next if the fork resolves toward A: the materializer's verbalize stage
(packages/episode-materializer/src/verbalize/to-spoken-form.ts, 326 lines) and the
05.55-no-raw-notation-in-rime guard whose shape part 4 would mirror.

## D. BOUNDARIES HELD ALL SESSION

SB's geometry (RULING-079): not touched, no defect found to file. comic-primitives engine
boundary (RULING-053 s2): verified at bytes, not inherited. ls-notation's speakMath
(RULING-081 s3): not wired, not read. ONE work_repo. No trunk push. No code edit.

## E. WHAT IS OWED AND UNRESOLVED

1. DURABILITY, RAISED THREE TIMES, UNANSWERED. SOW-02 (0c8d734), SOW-03 (83acc91), and this
   filing are LOCAL ONLY - `git branch -r --contains HEAD` returns empty. Trunk pushes are
   Master's (RULING-007) and this stream does not self-authorize one. BOOT-MASTER s8.1 records
   this exact gap: the rule has no path when the layer it defers to is absent. A charter-
   falsifying recon now exists on one laptop. THIS IS THE HIGHEST-VALUE UNRESOLVED ITEM HERE.
2. RULING-081 s4d MIS-CITES RULING-062 s3 (SOW-03 ledger). A landed ruling pointing at the
   wrong section of another landed ruling. Master's to amend; reported, never edited.
3. The heredoc paste-back truncates from the TOP at ~180 lines in this relay's display. Three
   filings hit it. The blocks ran correctly and were verified by parse, so this is a DISPLAY
   ceiling, not a write failure - but a stream that verified only by eye would have missed it.

## F. RESUME POINTER

Next act is Master's ruling on A / B / C. On A: episode-ir BubbleEventSchema gains one
additive-optional field (named for what it is, never brand-qualified - RULING-062 s3(i)),
schema+materializer as one gated unit because .strict() admits no partial build. On B or C:
no schema change; the resolution site (component vs caller) is itself a decision, and C adds
the invariant declaration plus its fail-closed guard. Under every option the DoD is unchanged:
the 925 fixture renders spoken sentences in bubbles with glyphs still on the full-frame
surface, gate green twice at FULL depth (make verify-full), stills to the operator. THE
PERCEPTUAL VERDICT IS THE OPERATOR'S AND THIS STREAM NEVER SELF-GRADES IT.

CHANNEL AUDIT: all decisions, findings, and ruling-requests this session are filed in this SOW
chain: yes. No exceptions. Four diary entries filed at
ducktyper/learnings/spoken-bubble/2026-07-24-spoken-bubble.md.
