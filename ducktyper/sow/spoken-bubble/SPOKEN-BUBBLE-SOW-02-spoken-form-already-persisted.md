---
sow: spoken-bubble
project: ducktyper
rev: b
n: "02"
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: a
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 7b9dfc8
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: charter-f1-HOLDS-no-spoken-field-on-the-moments-audio-node
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '[.. | objects | select((.text? // "" | tostring) | contains("$")) | keys_unsorted] | unique'
      .episode-cache/925-fixture-spoken-form-notation.ir.json -- the moments.N.audio key set is
      exactly the charter seven (kind, speaker, register, text, audioFile, durationMs, wordTimings);
      grep -c on the literal spoken key over the whole file returns 0. SPKB-RECON-14 [3], SPKB-RECON-15 [3].
  - claim: charter-f2-PARTLY-FALSIFIED-wordTimings-empty-on-audio-node-POPULATED-on-audioTimeline
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '[.audioTimeline[] | select(has("wordTimings")) | {momentId, wt:(.wordTimings|length)}]'
      on the 925 IR returns 15/24/14/15, NOT zero. The charter states wordTimings is empty; that is
      true of moments.N.audio (0 on all three notation nodes) and FALSE of the audioTimeline
      projection. SPKB-RECON-15 [4] vs SPKB-RECON-17 [1].
  - claim: charter-f3-FALSIFIED-the-spoken-form-is-ALREADY-PERSISTED-not-discarded
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '[.audioTimeline[] | select(has("wordTimings")) | .text]' on the 925 IR returns the
      VERBALIZED sentences (x squared / a dot product away / the summation from n equals two to
      five). The charter line 54 states the string is thrown away after Rime consumes it. It is in
      the compiled artifact. SPKB-RECON-16 [2], SPKB-RECON-17 [1].
  - claim: two-node-shapes-carry-the-same-line-and-the-BUBBLE-reads-the-latex-one
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '[.stageTimeline[] | select(.kind=="bubble") | {momentId, text}]' returns the AUTHORED
      LaTeX; the audioTimeline entry for the same momentId returns the spoken form. The bubble node
      also carries style/endMs/tailTarget, i.e. it is a RENDER projection, not the audio node.
      A field added to moments.N.audio alone would be invisible to the bubble. SPKB-RECON-17 [1][2].
  - claim: momentId-join-is-TOTAL-on-925-four-of-four-zero-orphans
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '{bubbles:[.stageTimeline[]|select(.kind=="bubble")|.momentId],
      speech:[.audioTimeline[]|select(has("wordTimings"))|.momentId]} | . + {orphanBubbles:
      (.bubbles - .speech)}' returns orphanBubbles []. SCOPE: proven on the 925 fixture ONLY.
      NOT yet proven across the other tracked IRs. SPKB-RECON-17 [3].
  - claim: the-persisted-string-is-the-CLEAN-dialect-not-the-RIME-dialect
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      jq -c '[.audioTimeline[]|select(has("debug"))|{momentId, textEqClean:(.text==.debug.cleanDialect),
      textEqRime:(.text==.debug.rimeDialect)}]' -- textEqClean true 4/4, textEqRime false 2/4.
      audioTimeline.text is the clean verbalized form; rimeDialect carries TTS pronunciation
      variants and must NOT reach an eye. Also: no audioTimeline.text matches a notation regex
      (empty result), so it is already notation-free. SPKB-RECON-17 [4][5].
---

# SOW - SPOKEN-BUBBLE - Rev B - the charter's finding 3 is falsified; the spoken form is already persisted

> **Created:** 2026-07-24 - **Last-updated:** 2026-07-24 - **Status:** RULING-REQUESTED
> Serves RULING-081. Supersedes the charter (Rev A) as the chain's current word.
> ASCII-only by intent: this body was delivered by heredoc and multibyte glyphs mangle (s2).

## A. THE FORK, STATED FIRST

The charter's part 2 reads: "the verbalize stage writes its spoken result into that field
INSTEAD OF DISCARDING IT." The bytes say it is not discarded. The verbalized, clean,
notation-free sentence is already persisted at `audioTimeline[].text`, keyed by `momentId`,
with populated `wordTimings` beside it and the verbalizer's ANCHOR persisted too at
`stageTimeline.12.notation.termBindings.0.anchor`.

The bubble does not read it. `stageTimeline[kind=bubble].text` carries the authored LaTeX.
Two projections of one line: the ear's copy is verbalized, the eye's copy is not.

So the build is NOT "compute and persist the spoken form." It is "get the already-persisted
spoken form to the eye's projection." Two shapes do that, and choosing between them is a
design decision above this stream:

**OPTION A - the charter's shape, corrected node.** Additive-optional field on the
stageTimeline BUBBLE node, populated by the materializer from the same clean string it
already writes to `audioTimeline[].text`. Parts 1-2 survive largely as chartered; part 3's
fallback and part 4's guard are unchanged.

**OPTION B - the join.** No schema change. The component resolves the bubble's `momentId`
against the audioTimeline and renders that text. Cheapest in bytes; zero IR churn; every
pre-existing tracked IR gains the behavior for free, with no recompile and no fallback path
to maintain.

**THIS STREAM'S LEAN: A.** Three grounds, all falsifiable.
1. RULING-053 s2 makes comic-primitives an ENGINE package. Option B requires SpeechBubble to
   walk a sibling timeline it is not given -- it would need the whole audioTimeline as a prop,
   not a self-describing bubble node. That widens the engine seam to import episode structure.
2. RULING-062 s3 (Directive 4) requires the persistence MECHANISM be engine and descriptor-fed.
   A named field on the node a renderer already receives is parameterizable; a join hardcodes
   knowledge of our IR's timeline layout into the renderer.
3. Option B's correctness rests on join totality, which is proven on ONE fixture (4/4, zero
   orphans) and NOT across the corpus. Option A degrades to the authored text on a miss;
   Option B has no defined behavior for an orphan bubble.
The counter-argument A must answer, stated honestly: B makes every already-compiled IR work
immediately, where A leaves every pre-part-1 IR on the fallback until it recompiles.

## B. WHY THIS IS AN ESCALATION AND NOT A DECISION

s3 charter-cause-is-an-instrument (Rev 13): a charter's stated PROBLEM is real, its stated
CAUSE is a hypothesis, and the executing stream grounds the diagnosis. The problem
(bubbles show LaTeX) is real and unchanged. The cause (the string is discarded) is
falsified. s7 SCOPE-REDUCTION-PROHIBITION and the ban on self-authorized redesign put the
choice with Master. Building either option now would produce a diff no one chartered.

## C. WHAT THIS STREAM DOES WHILE THE QUESTION IS OPEN

An open question fences ONE DIRECTION; it does not halt the stream (s5 of the little-Claude
boot doc). FENCED: any schema edit, any materializer edit, any component edit. UNFENCED and
in progress: read RULING-081/079/082/053/062 to EOF; read the SpeechBubble component and the
adapter-fed shim seam-2 landed; read episode-ir's schema.ts:736 `narrate` additive-optional
precedent; prove or falsify join totality across the other tracked IRs.

## D. BOUNDARIES REAFFIRMED

SB owns bubble GEOMETRY and is on Fix A (RULING-079) -- this stream does not touch sizing,
wrapping, contour, or tails, and files any geometry defect to Master rather than fixing it.
comic-primitives is an ENGINE package (RULING-053 s2): brand arrives through the adapter-fed
shim, never `@sa/brand`. ls-notation's broader speakMath table stays unwired (RULING-081 s3).
The charter's section F overflow risk is now MORE likely under either option, since the
verbalized sum sentence is materially longer than its glyphs -- if it proves editorial rather
than geometric it is a taste fork for the operator, filed not decided.

## E. PROVISIONING RECORD (all verified this session)

Worktree cut from origin/main at bcfbbe5a, branch feat/spoken-bubble, host ENG-UK-0006.
.env copied byte-identical to root (sha b564d7f3..., 191 lines, no dedup: the four duplicate
keys are set-over-set, not the empty-shadows-real trap the ritual's dedup targets, so a
keep-first pass would have CHANGED the effective DATABASE_URL). npm ci clean on a fresh tree
-- the first proof bcfbbe5a's lockfile reconciliation holds. 55 symlinks zero broken, 71 font
faces verified. Producers green. make doctor green. BASELINE `make verify` GREEN rc=0 in
1m55s, six stages, 85 tests, all 8 error-markers benign (negations, test filenames, and
deliberate failure-path fixtures). The documented type-starvation condition did NOT fire.

## F. CARRY-FORWARD

- Join totality across the non-925 tracked IRs: UNPROVEN. Required before Option B is viable.
- `moments.3.audio` (plain-closer-04) is a notation-free control case for the fallback path.
- Two paid lessons owed to the diary at closeout: a `^`-anchored grep silently misses every
  ANSI-coloured gate-log line (24 such lines in the baseline log); a diagnostic block written
  with `&&` loses its sentinel when a legitimately-zero-match grep exits 1.
- Voice-cast's bb40ae91 records E305 red against a stale path, escalated in their SOW rev c.
  Foreign to this stream; noted so a red E305 is not misattributed here.

## G. RESUME POINTER

A fresh Claude resumes by reading this ledger's six checks against
`.episode-cache/925-fixture-spoken-form-notation.ir.json` in the work_worktree above -- they
are jq one-liners and reproduce in one block. Nothing is built. No code is touched. The next
act is Master's ruling on A vs B; on A, the first build step is episode-ir's additive-optional
field on the stageTimeline bubble node, gated alone.

TERMINAL-STATE NOTE (Rev 16 s5): RULING-REQUESTED is a WORKING status, filed here so the
board renders this as an OPEN QUESTION -- which is what a ruling request is for. If this
session ends with the question still open, this stream owes a further rev at a RESTING status
(HELD naming this request) so the chain's last word is readable as live-not-abandoned.

CHANNEL AUDIT: all decisions, findings, and ruling-requests from this session are filed in
this SOW chain: yes. No exceptions. The six findings above were stated in chat first and are
recorded here in full; the fork was never ruled in conversation.
