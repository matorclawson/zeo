---
sow: rasa-episode
project: ducktyper
rev: s
n: 19
schema_rev: 17
incarnation: 9aa1b417
created: 2026-08-21
updated: 2026-08-21
supersedes: r
requested_by: "rasa-episode#18 (Master directive: renderer fix episode-shared-bubble-engine merged to ducktyper@bfbfb076, independently verified by Master via a real transcript-equality gate and direct viewing of the three previously-broken frames, plus one disclosed non-blocking known finding (chip occupancy on explain-13). Rebase, re-materialize, re-render fresh with --brand=profrod per RULING-338, then check EVERY ONE of the 24 bubble frames against the source script -- not a sample -- and report back with real evidence and the exact final MP4 path)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 41e4849cd466255c23e0f47c255ecd68e2df08b5
last_head_work_repo: 25614407
issue_first: true
done_when: "either (a) the whisper-bubble-style empty-text defect is fixed (by whichever stream owns packages/render-remotion/packages/comic-episodes bubble rendering) and a fresh render shows real text in aside-quackster-01's bubble, verified directly, or (b) Master rules the whisper style is out of scope for this episode and authorizes a structural workaround (e.g. switching that one moment's bubbleStyle to something already proven, like the default speech style, with the tradeoff named honestly)"
restaufwand: 2
abweichung: DISCOVERED-WORK
ledger:
  - claim: rebase-remateralize-render-succeeded-real-mp4-produced
    state: SHIPPED
    commit: "ducktyper@25614407"
    check: "git rebase origin/main onto bfbfb076 (the merged episode-shared-bubble-engine fix) -> clean, 11 commits replayed, zero conflicts. dt episode-compile -> zero diagnostics. dt episode-materialize -> 23/23 voice clips cache-hit (audio text unchanged). dt episode-render --ratio=9x16 --quality=social --brand=profrod -> '✅ Render complete in 771.5s — 64.2 MB', companion cover PNG (1,354,930 bytes). ffprobe confirms valid h264(1080x1920)+aac, 158.378667s duration, 67,281,759 bytes -- a genuinely valid, non-corrupt, non-stub MP4"
    gate: "dt episode-compile; dt episode-materialize; dt episode-render; ffprobe stream decode"
  - claim: full-24-of-24-frame-check-run-not-a-sample-two-prior-bugs-confirmed-fixed
    state: SHIPPED
    commit: "ducktyper@25614407"
    check: "generated fresh dt episode-midpoints (24 hold-frame stills), read ALL 24 directly against the exact source text in content/episodes/004-skill-tool-boundaries.md (grep-extracted every text: field and every moment id first, to have a precise, complete checklist rather than working from memory or a sample). 22 of 24 frames: text matches the source exactly (accounting for legitimate hold-frame tail-reveal, i.e. a still captured mid/end-of-line correctly shows the LATTER portion of a longer line, not a truncation artifact -- distinguished by checking whether the shown fragment is a genuine SUFFIX of the authored line, which it was in every one of these cases). Both previously-broken frames from SOW-17 (explain-01's stray cut-off 'A', realise-02's 'travel travel' duplication) are CONFIRMED FIXED -- explain-01 now reads the correct tail 'one skill stays local.' and realise-02 now reads the correct tail 'reinvent both badly next time.' with no duplication anywhere in the line. The CTA URL fix is also confirmed landed AND non-overflowing: cta-02's banner now shows 'profrod.ai/classroom/skill-tool-boundaries' fully contained within the orange banner's edges, matching Master's second named concern resolving alongside the first"
    gate: "none -- direct visual inspection of all 24 stills against the source markdown's exact text, not a sample; the check itself IS the verification act, no automated visual-regression gate exists on this surface"
  - claim: known-chip-occupancy-finding-independently-reconfirmed-non-blocking
    state: FINDING
    commit: "ducktyper@25614407"
    check: "frame 20 (explain-13, hold=130260ms): the location/time chip ('PROF ROD'S LAB') visibly touches/overlaps Rod's head at the top-left of the composition, exactly as Master's own message disclosed in advance from the dedicated stream's own FINDING (both candidate chip positions genuinely occupied by the two-character composition). Independently re-observed, not merely trusted from the report -- matches the disclosed shape exactly, non-blocking as stated"
    gate: "none -- FINDING, re-confirms an already-disclosed, already-accepted-as-non-blocking known issue; not new information"
  - claim: new-previously-undiscovered-defect-found-whisper-bubble-style-renders-completely-empty
    state: BLOCKED
    commit: "ducktyper@25614407"
    check: "frame 12 (aside-quackster-01, hold=69380ms) -- the ONLY moment in this episode using bubbleStyle: whisper (content/episodes/004-skill-tool-boundaries.md line 280) -- renders a correctly-shaped, correctly-positioned whisper-style dashed-outline bubble with the character correctly posed, but the bubble contains ZERO text. Confirmed at high zoom on the still (cropped and re-inspected the exact bubble region: fully blank, no faint or mispositioned text) and independently re-confirmed against the REAL SHIPPED MP4 itself (not just the still-generator): extracted a raw frame from 004-skill-tool-boundaries_9x16_social.mp4 at the same hold timestamp via ffmpeg -- identical empty bubble, so this is a real defect in the actual video artifact, not a midpoints-tool-only rendering quirk. The authored line ('Speaking of boundaries you didn't draw. Tell him about the bank.') is present and correct in the source markdown -- this is not an authoring error. This is a genuinely NEW finding: Master's own independent verification (a real transcript-equality gate, 23/23 pass, plus direct viewing of the three PREVIOUSLY-KNOWN broken frames) did not surface this, most plausibly because whisper is the one bubbleStyle variant that does not appear in whatever fixture/reference set that gate or the direct-viewing spot-check covered -- this episode's own brief-history is the only place in this investigation's memory where a whisper-style moment was authored (aside-quackster-01, present since the original hand-authored freeze), so a transcript-equality check keyed to text CONTENT could plausibly still pass 23/23 if it is comparing rendered-vs-expected TEXT PRESENCE/CORRECTNESS on the moments that have MATCHING data in whatever reference set it uses, without that reference set including a whisper-style case at all -- this is inference about why the gate didn't catch it, not confirmed by reading that gate's own source, and is offered as a plausible lead for whoever fixes this, not asserted as certain"
    gate: "none -- direct pixel inspection of the still (cropped, zoomed) AND a raw ffmpeg frame extraction from the real shipped MP4 at the same timestamp, both showing the identical empty bubble; this is the strongest verification this stream can offer without reading the renderer's own source"
---

# SOW -- rasa-episode Rev S -- full 24-frame check complete: both prior bugs fixed, CTA URL fix confirmed, one NEW whisper-bubble defect found

## What this rev did, in order

1. Rebased `stream/rasa-episode` onto `origin/main` (now including `bfbfb076`, the merged
   `episode-shared-bubble-engine` fix) -- clean, 11 commits, zero conflicts.
2. Re-compiled (zero diagnostics), re-materialized (23/23 voice clips cache-hit, no
   audio text changed), re-rendered (`--ratio=9x16 --quality=social --brand=profrod`,
   real render, never `-fast`, per RULING-338) -- succeeded: 64.2 MB MP4, 771.5s render
   time. `ffprobe`-confirmed valid, non-corrupt (h264 1080x1920 + aac, 158.4s).
3. Generated fresh `dt episode-midpoints` (24 real hold-frame stills, one per moment) --
   the prior stills were stale, from the pre-fix render.
4. Read **all 24** stills directly against the episode markdown's actual authored
   text -- built a precise checklist first (grepped every `text:` field and every
   moment `id` in source order) so the check was complete and traceable, not a sample
   and not from memory.

## Result: 22 of 24 correct, 1 already-known non-blocking finding reconfirmed, 1 NEW real defect found

### Both previously-broken frames: confirmed fixed

- **`explain-01`** (was: cut off mid-sentence with a stray disconnected "A") -- now
  reads the correct tail, "one skill stays local.", matching the source's "...A tool
  relevant to one skill stays local." exactly.
- **`realise-02`** (was: "Facts that should travel travel. Facts that shouldn't" --
  duplicated word, dropped comma, truncated) -- now reads the correct tail, "reinvent
  both badly next time.", matching the source's "...Try not to reinvent both badly next
  time." exactly, with NO duplication anywhere in the line.

### The CTA URL fix: confirmed landed AND no longer overflowing

`cta-02`'s banner now reads `profrod.ai/classroom/skill-tool-boundaries`, fully
contained within the orange banner's own edges -- both of Master's named concerns from
the prior rev (wrong URL, text overflow) are resolved together, and the shorter,
correct URL appears to have also resolved the overflow (consistent with Master's own
prediction that it "may partly resolve itself").

### The known chip-occupancy finding: independently reconfirmed, still non-blocking

`explain-13`'s location chip still visibly touches Rod's head -- exactly matching the
shape Master's own message disclosed in advance from the dedicated stream's own FINDING.
Not new information; re-observed directly rather than only trusted from the report,
and still non-blocking as already agreed.

### A genuinely NEW defect: the whisper bubble style renders with zero text

`aside-quackster-01` -- the ONLY moment in this entire episode using `bubbleStyle:
whisper` -- renders a correctly-shaped, correctly-positioned dashed-outline whisper
bubble with the character correctly posed, but **the bubble is completely empty**. No
text anywhere inside it, confirmed at high zoom on the still (cropped the exact bubble
region, re-inspected -- genuinely blank, not faint or mispositioned). Independently
re-confirmed against the REAL SHIPPED MP4 itself, not just the still-generator tool: 
extracted a raw frame via `ffmpeg` at the same hold timestamp (69.0s) directly from
`004-skill-tool-boundaries_9x16_social.mp4` -- identical empty bubble. This is a real
defect in the actual video artifact that would ship, not a `dt episode-midpoints`-only
quirk.

The authored line ("Speaking of boundaries you didn't draw. Tell him about the bank.")
is present and correct in the source markdown -- confirmed this is not an authoring
error on this stream's part, the same discipline applied to the two now-fixed bugs in
SOW-17.

**Why Master's own verification likely didn't catch this, offered as a lead not a
certainty:** `whisper` is a distinct `bubbleStyle` from the default `speech` style used
by every other line in this episode, and this stream's own authoring history is the
only place in this whole investigation where a whisper-style moment was ever written
(`aside-quackster-01`, present unchanged since the original hand-authored freeze,
SOW-16). A transcript-equality gate keyed to text content could plausibly pass 23/23 if
its own reference/fixture set happens not to include a whisper-styled case, and a
direct-viewing spot-check of "the three previously-broken frames" would not surface a
FOURTH, different, never-previously-broken frame by construction. This is inference
about the mechanism, not confirmed by reading that gate's own source -- offered as a
starting point for whoever investigates, not asserted as the actual cause.

## What this stream did NOT do

Did not commit the freshly-regenerated cache/IR artifacts as a final freeze -- the
episode is not ready to ship with a real, silent content-loss defect present (a whole
line of dialogue rendering with no text is a real viewer-facing problem, not cosmetic
like the chip overlap). Did not attempt to work around the whisper-bubble defect
myself (e.g. quietly switching `bubbleStyle: whisper` to `speech` or removing the
override) without Master's direction -- that would be a real, silent quality
degradation of a deliberate authorial choice (the line is written as an aside,
conspiratorial delivery; whisper style was chosen on purpose, matching Quackster's own
voice.yaml `whisper` register used for that exact line's `register: deadpan` +
`bubbleStyle: whisper` pairing), not a neutral technical substitution, and this
investigation's whole discipline has been to name tradeoffs rather than quietly make
them.

## Discipline ledger (Rev S)

- Built a complete, source-grep-derived checklist before starting the visual check,
  rather than working from memory or checking a subset and assuming coverage.
- Distinguished legitimate hold-frame tail-reveal (a still showing the END of a longer
  line, which is correct behavior for a hold-frame capture) from a truncation defect,
  by checking whether the visible text is a genuine SUFFIX of the authored line in
  every single case -- not just assuming "partial text = bug" the way an incomplete
  check might.
- When a new defect was found, verified it two independent ways (the still, AND a raw
  frame extracted directly from the real shipped MP4) before reporting it as real,
  rather than trusting a single artifact.
- Offered a plausible mechanism for why the new defect wasn't caught by the prior
  verification, clearly labeled as inference rather than confirmed fact.
- Did not silently work around the new defect or ship past it -- reported it precisely
  and stopped, consistent with this entire investigation's standing discipline.

## Running tally across all nineteen revs

37 `brief-derive` attempts (0 episode files, abandoned in favor of the hand-authored
path per Master's SOW-15/16 authorization) + 3 full render cycles on the hand-authored
episode (SOW-16's original, SOW-17's killed-mid-flight retry, this rev's fresh
post-renderer-fix render). This rev's render is the closest to shippable yet -- 22/24
frames clean, one already-accepted non-blocking cosmetic finding, one new real defect
remaining.

## What is NOT done -- restaufwand: 2

1. The whisper-bubble empty-text defect -- fixed (by whichever stream owns the
   render-remotion/comic-episodes bubble system) or structurally worked around with
   Master's explicit direction.
2. A final, clean re-render + full 24-frame re-check once that's resolved, then the
   actual freeze-by-commit and merge-ready report.

## Resume pointer

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # currently: regenerated cache/IR artifacts uncommitted (safe,
                      # regenerable, not committed since the episode isn't ready to
                      # freeze with a real defect present)
# once a whisper-bubble fix lands, or Master authorizes a structural workaround:
git fetch origin && git rebase origin/main
npx dt episode-compile --episode=004-skill-tool-boundaries
npx dt episode-materialize --episode=004-skill-tool-boundaries
npx dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod
npx dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16
# re-check all 24 frames again, especially aside-quackster-01 (frame 12) -- confirm
# real, non-empty text in the whisper bubble this time -- then freeze by commit.
```

## Channel audit

All decisions across all nineteen revs are filed in this SOW chain. No side-channel
decisions this rev.
