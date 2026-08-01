---
sow: spoken-bubble
project: ducktyper
rev: h
n: 8
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: g
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: ca57f77
last_head_work_repo: d9bcd22b
issue_first: true
ledger:
  - claim: the-bubble-speaks-the-925-render-shows-spoken-form-with-frame-katex-intact
    state: SHIPPED
    commit: ducktyper@d9bcd22b
    check: >
      none - OPERATOR EYE VERDICT on the rendered artifact, the only verdict that counts for a
      perceptual claim. make episode-render episode=925-fixture-spoken-form-notation rc=0, 1203
      frames, 15.7MB, 308s, at SA_MEDIA_ROOT/renders/episodes/925-fixture-spoken-form-notation/.
      Operator viewed and confirmed: bubbles read "You hand it a question, the query matrix Q"
      where the BEFORE render read "You hand it a question $Q$"; frame KaTeX (orange Q, x-squared,
      Sigma-with-limits) unchanged and pre-dating this stream. Operator's words: "historically we
      weren't able to render the matrix Q in the speech bubble, we would instead have the money
      signs wrapping it." BEFORE stills at SPKB-RENDER-47, AFTER at SPKB-RENDER-86.
  - claim: schema-field-plus-routing-stage-plus-guard-land-as-one-gated-unit
    state: SHIPPED
    commit: ducktyper@166902b2
    check: >
      npm run typecheck/lint:ci/test --workspace @sa/episode-materializer on the merged tree:
      rc=0 / rc=0 / 29 files 191 tests passed. npm run typecheck --workspace @sa/episode-ir rc=0.
      Full `make verify` at SPKB-GATE-67 green through all six stages except the FOREIGN 902
      variant-coverage red (RULING-088, RULING-093 s4). BubbleEventSchema is .strict() so
      schema+materializer could not land partially - one unit by construction.
  - claim: the-dispatcher-prefers-spoken-so-sizing-paging-and-reveal-all-measure-what-renders
    state: SHIPPED
    commit: ducktyper@d9bcd22b
    check: >
      bubbleDisplayText() in packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx:301
      returns event.spoken before event.text. It is the SINGLE resolver for every bubble path -
      reveal (line ~331), paging (~356), render (~416/436) and sizing (~674) - so one preference
      governs all four. npm run typecheck/lint:ci/test --workspace @sa/comic-episodes all rc=0.
      comic-primitives was NOT edited: SpeechBubble still takes `text: string` and stays a dumb
      string-taker (RULING-053 s2 engine boundary held at bytes, SPKB-READ-28 [4]).
  - claim: the-guard-passed-on-real-data-not-merely-in-tests
    state: SHIPPED
    commit: ducktyper@166902b2
    check: >
      Post-materialize jq over the 925 IR: every notation-bearing bubble carries a non-empty
      `spoken` (inline-query-01, inline-sum-02, inline-power-03), and the independent query for
      notation bubbles WITHOUT spoken returns []. materialize rc=0, so 05.56 scanned and did not
      throw. `text` is unmutated on every node - the authored source is preserved, the spoken
      account is additive.
  - claim: FOREIGN-the-partition-merge-invalidated-the-voice-cache-costing-fresh-API-calls
    state: FINDING
    commit: ducktyper@be7ff8da
    check: >
      Materialize before the merge: "0 Rime calls (all cached), 0 Speechmatics calls (all cached)".
      After: "4 voice events, 0 cache hits, 4 Rime calls, 10.9s" and "4 Speechmatics calls, 13.9s".
      The merge changed packages/voice/src/adapters/tts-rime.ts (+57 lines, visible in the merge
      stat), which plausibly moved the cache key. FOREIGN to this stream and reported, not
      diagnosed: every stream re-materializing after the partition merge may pay Rime and
      Speechmatics again. For the materializer/voice owner.
  - claim: FOREIGN-the-reclaim-directive-about-THIS-stream-is-filed-in-SBs-chain
    state: FINDING
    commit: ca57f77
    check: >
      ducktyper/sow/speechbubble/sb-SOW-20-untracked-source-reclaim-directive.md carries
      `sow: sb` and sits at the end of SB's geometry chain (sb-SOW-13..19), but its
      work_worktree/branch are THIS stream's and its subject is this stream's untracked
      emit-spoken-bubble/ source. A reader walking SB's chain finds a directive about a worktree
      SB does not own; a reader walking THIS chain finds no trace of it. Reported, NOT moved -
      renaming another stream's filed artifact breaks citations (RULING-016 s5). Master's to
      correct or to rule as intended.
---

# SOW - SPOKEN-BUBBLE - Rev H - SHIPPED: the bubble speaks

> **Created:** 2026-08-01 - **Status:** SHIPPED (CLOSEOUT-RECORD). Cites RULING-087 (mechanism),
> RULING-088 (variant-coverage hold), RULING-093 (the partition merge), RULING-094 (the reclaim
> directive - this citation is the receipt). ASCII-only (s2).

## A. WHAT SHIPPED

When a speech beat carries notation, the bubble now displays the SPOKEN form, sourced from the
same verbalized account the voice speaks - never a second implementation of that transform
(RULING-081 s1/s2). Four commits, all on origin:

- `166902b2` - `spoken` field on BubbleEventSchema (additive-optional, .strict()); the
  05.48-emit-spoken-bubble stage routing audioTimeline's clean account onto bubbles by momentId;
  the 05.56-no-raw-notation-in-bubble guard (the EYE sibling of 05.55's EAR guard); wiring; tests.
- `be7ff8da` - merge of main carrying the profrod/humanrod partition. Clean, zero conflicts.
- `d9bcd22b` - the dispatcher prefers `spoken`.

THE MECHANISM AS RULED (RULING-087): routing shared, sourcing per-kind, guard on
bubbles-that-should-speak. The `spoken` field is sourcing-agnostic; the guard checks PRESENCE,
not provenance; the renderer reads a field and joins nothing.

## B. THE OPEN QUESTION THE OPERATOR RAISED AT THE RENDER (undiagnosed, whose-it-is UNDETERMINED)

Operator, on watching the mp4: the narration pacing "feels odd at times when speaking out the
notation, and sometimes it is a bit off between the text in the speechbubble and the voice" -
and specifically NOT general: "this was not always the case, it was only when talking about the
summation."

WHAT THE BYTES SHOW, WITHOUT A DIAGNOSIS ATTACHED: materialize reported "Biggest estimate drift:
inline-sum-02 +1053.2%" and the episode retimed 8.6s -> 36.1s (+320%). The sum beat is the
extreme case - 24 word-timings against a compiled estimate built for a ~4-token glyph string.
A COHERENT HYPOTHESIS, EXPLICITLY NOT VERIFIED: the reveal may pace against a duration derived
from one string length while displaying another. This stream has NOT traced the reveal math
(wordDrivenReveal / stutterRevealProgress) and does not assert the cause.

WHY IT IS NOT CLAIMED HERE: if the reveal drives off wordTimings (real ASR data) the bubble and
voice should agree by construction and the drift is elsewhere. Until someone reads that path, the
question of WHOSE it is stays open: EDITORIAL (the verbalization is too wordy for the beat - a
taste fork for the operator, charter s F) or TIMING/GEOMETRY (SB's, RULING-079). One read-only
block would decide it. This stream did not run it rather than guess at a boundary.

## C. WHAT THIS STREAM DID NOT TOUCH

SB's geometry (RULING-079) - no sizing, wrapping, contour or tail edited; no geometry defect
found to file. comic-primitives (RULING-053 s2) - not edited at all; the engine boundary was
verified at bytes, not inherited from a summary. ls-notation's broader speakMath table
(RULING-081 s3) - not wired, not read; a `{spoken, source:"table"}` was noticed at
packages/narrative-author/src/notation-speech.ts:491 and left alone. The 902 variant-coverage red
(RULING-088, RULING-093 s4) - not fixed, not ground. assetRegistry's `rod: HUMANROD_ASSETS` -
deliberate per RULING-093 s4; not "fixed".

## D. THE SESSION'S OWN PAID LESSONS (diary entries owed, filed separately)

Beyond the four already banked: (5) a `make -C <package> verify` target that does not exist fails
in under a second with rc=2 and NO output - this stream cited that phantom gate as a check on
`166902b2` before catching it; the real green is the workspace npm scripts and the full
`make verify` at SPKB-GATE-67. (6) an INTERRUPTED &&-chain lands its early steps and silently
drops its late ones - a commit landed while its push did not, and re-running looked like failure
("staged nothing") when it was evidence of partial success; the tell was the prompt's ahead-count
disagreeing with this stream's mental model, and the fix is verifying against `git rev-parse
origin/<branch>`, never against a local ref or a push's own output.

## E. RESUME POINTER

The notation case is SHIPPED and operator-verified. Open, in order of value: (1) the pacing
question in s B - one read-only block decides whose it is; (2) the per-kind sourcing CONTRACT,
deliberately deferred to the third instance by RULING-087 s3, with SOW-07 s B as the record the
third-instance session reads; (3) the two FOREIGN findings in this ledger, for their owners.
Worktree at d9bcd22b, current with main, all work on origin.

CHANNEL AUDIT: all decisions, findings and ruling-requests this session are filed in this SOW
chain: yes. The reclaim directive that governed the durability half is filed in SB's chain, not
this one - recorded as a FINDING above rather than moved.
