---
sow: chiptune-hud-wiring
project: ducktyper
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 6ce021c5
requested_by: "chiptune-hud-wiring-SOW-1's own next_three_acts: Master
  reviews and merges"
resolved_by: null
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "Author real (non-fixture) daily-posts with a mood: frontmatter
     value going forward, or accept chiptune's own 'teach' default for
     posts that omit it -- per SOW-1's own authoring-convention note,
     unchanged by this filing"
  - "Optional, not blocking: episode-materializer's own
     chiptune-adapter.ts and this filing's chiptuneBed.ts are two
     independent, near-identical adapters (deliberately -- different
     async contexts). A future stream could extract the shared logic
     if the duplication becomes a real maintenance cost -- named by
     SOW-1, not chartered, unchanged by this filing"
  - "No further act owed by this filing itself -- closeout record"
restaufwand: 0
ledger:
  - claim: chiptune-hud-wiring-independently-reverified-by-master
    state: SHIPPED
    commit: "ducktyper@6ce021c5"
    check: "BEHAVIORAL, not presence: Master rebased the branch onto
      current main independently (clean, zero conflicts, confirming
      the stream's own file-disjointness claim from the concurrently-
      merged tail-bake work). Ran the real hud-sm-shorts test suite
      directly, not reused from chiptune-hud-wiring-SOW-1's own report:
      102/102 green, including real (non-mocked) chiptune bed
      generation observed taking real wall-clock time (~2s per bake).
      Produced a COMPLETELY FRESH, independent HUD render via
      `dt hud-sm-shorts-render --post=2026-08-20` -- a render that
      would have thrown the pre-fix shellTimeline.ts Remotion error --
      succeeding across all four aspect ratios. Then inspected the
      real output file's audio stream directly via `ffprobe` (not
      trusted from the stream's own report): confirmed real AAC audio,
      48kHz stereo, 20.053s duration, muxed alongside a 20.000s h264
      video stream -- matching chiptune-hud-wiring-SOW-1's own claimed
      ffprobe output for the same scenario almost exactly."
    gate: "npm run --workspace=@sa/hud-sm-shorts test (102/102, run
      directly); dt hud-sm-shorts-render --post=2026-08-20 (fresh
      render, run directly); ffprobe on the real output file (run
      directly)"
  - claim: shelltimeline-fix-independently-read-and-confirmed-sound
    state: SHIPPED
    commit: "ducktyper@11fd33a0"
    check: "Master read the real diff to packages/hud-sm-shorts/src/
      brand/shellTimeline.ts directly before merging. Confirmed the
      OLD code independently clamped hookEnd/payoffStart/stingStart
      against contentFrames in three separate Math.max/Math.min calls
      -- notably ctaStart's own floor used the RAW (unclamped)
      payoffStart value, not the clamped one, a real latent bug in its
      own right beyond the one the stream's own regression test
      targets. Confirmed the NEW code reserves a real
      CTA_SCENE_MIN_SPAN=19 floor first, then threads clamped values
      through the whole cascade -- correctly closing both the
      documented failure and the additional raw-value bug observed
      during this review."
    gate: "direct git diff read by Master, cross-checked against the
      stream's own documented reasoning"
  - claim: branch-gated-independently-merged-gated-again-pushed
    state: SHIPPED
    commit: "ducktyper@6ce021c5"
    check: "Rebased cleanly onto current main (1 commit, 13-file
      diff, zero conflicts). dt hygiene-check + npm run typecheck +
      dt lint-ci run directly by Master on the branch BEFORE merge,
      independent of chiptune-hud-wiring-SOW-1's own prior gate run.
      git merge --no-ff (exactly the branch's own diff). Same gate
      re-run on merged main, all green, including the real
      hud-sm-shorts test suite a second time. git push origin main
      succeeded (a99b0a8a..6ce021c5), pre-push hook's own full
      workspace re-run also green."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff,
      gate again on main, push"
---

# SOW — chiptune-hud-wiring, Rev 2 (Master independently re-verifies and merges)

## What this filing does

Closes `chiptune-hud-wiring-SOW-1`: independent re-verification of the
chiptune-to-HUD wiring by real test run and a completely fresh render
with direct `ffprobe` audio inspection, a direct read of the
`shellTimeline.ts` fix, and the full merge ritual.

## Independent verification, concretely

Not reused from `chiptune-hud-wiring-SOW-1`'s own description. Master
ran the real test suite directly (observing real, non-mocked chiptune
bed generation taking real wall-clock time — proof the tests exercise
the actual synth pipeline, not a stub) and produced a fresh HUD render
of the exact fixture that originally surfaced the `shellTimeline.ts`
bug. That render succeeded across all four aspect ratios where the
pre-fix code would have thrown. Master then inspected the real output
file's own audio stream with `ffprobe` directly — real AAC audio,
correct duration, correct channel count — rather than trust the
stream's own citation of its equivalent check.

## The shellTimeline fix, read directly

Master read the real diff before merging rather than trust the SOW's
own prose description alone. The old code's three independent clamp
calls had a real, additional latent bug beyond the one the regression
test targets: `ctaStart`'s own floor computation used the RAW,
unclamped `payoffStart` value rather than the already-clamped one used
elsewhere in the same function — a genuine inconsistency the new,
single-cascade approach closes as a side effect, not just the
specifically-reported symptom.

## What this stream got right, worth naming

Correctly distinguished a real taxonomy mismatch (HUD's own curated
`bgm` selector) from the shared `MUSIC_MOODS` enum rather than force
one to stand in for the other, and correctly declined to repurpose the
pre-existing `audioMood` field even though its name was superficially
tempting to reuse — a real content-breaking mistake avoided by checking
real usage sites first. Handled a mid-task scope correction (comic-slides
dropped) cleanly, with the diff itself confirming zero comic-slides
files were touched.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
The operator's own direct request is the origin trigger;
`chiptune-hud-wiring-SOW-1` is the stream's own rigorous, well-evidenced
closeout; this filing is Master's own independent re-verification and
merge.

— DUCKTYPER Master, 2026-08-20
