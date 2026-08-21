---
sow: episode-shared-bubble-engine
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: "operator directive 2026-08-21 (via RULING-342, RULING-338, RULING-341)"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/episode-shared-bubble-engine
branch: stream/episode-shared-bubble-engine
last_host: desktop
last_head_sow_repo: pending-this-commit
last_head_work_repo: ced5738e
issue_first: true
restaufwand: 6
ledger:
  - claim: hold-frame-timing-root-cause-fix
    state: SHIPPED
    commit: ducktyper@aa2d654e
    check: "npx dt episode-transcript-gate --episode=004-skill-tool-boundaries -> ALL 23 bubbles pass; transcript-gate-legacy-proof.mts run against the same real materialized IR shows 23/23 FAIL under the OLD (pre-fix) hold-frame formula and 23/23 PASS under the NEW one -- both halves against the SAME real episode-004 data, not a synthetic fixture"
    gate: "dt episode-transcript-gate (new gate, this rev)"
  - claim: mirror-safety-shared-layer-fix
    state: SHIPPED
    commit: ducktyper@aa2d654e
    check: "npx dt episode-render --episode=004-skill-tool-boundaries (full pipeline, includes still-cover.mjs) -> renders/episodes/004-skill-tool-boundaries/004-skill-tool-boundaries_cover.png independently viewed by this seat: 'Rod' reads correctly left-to-right, not mirrored. Same fix independently verified a second time via standalone still-cover.mjs re-render before the full pipeline run."
    gate: "none — perceptual verdict (a rendered cover PNG), same discipline as RULING-338/341's own cover-mirror acceptance"
  - claim: chip-occupancy-location-caption
    state: FINDING
    commit: ducktyper@aa2d654e
    check: "REAL fix landed (onStageCharRects + boxesIntersect, flips to the opposite side when the default position collides and the alternate doesn't) but NOT a complete fix, confirmed by direct pixel measurement against the fresh 20-explain-13.png re-render: both candidate rects are genuinely occupied in this specific composition (left region 97% non-background pixels = Rod, right region 90% non-background = Mator + chrome), so the two-sided flip has no legal move and the chip still visibly touches/overlaps Rod's feet at this frame. Measured via direct pixel-color-region analysis (python3+PIL, background-vs-foreground pixel diff over each candidate rect), not assumed. See prose §C for the honest mechanism and why a real fix needs a third strategy (vertical move, or measuring the character's REAL rendered extent instead of a fixed estimate), not shipped this rev."
    gate: "none — perceptual verdict (direct pixel-region measurement against a rendered still), no automated occupancy gate exists yet (named as restaufwand)"
  - claim: token-alignment-garble-fix
    state: SHIPPED
    commit: ducktyper@aa2d654e
    check: "packages/core/tests/unit/bubbleReveal.test.ts (10 tests, vitest run -> all green) — includes a golden regression test built directly from the real 22-realise-02 garbled-text defect (word-count mismatch between display-text tokens and wordTimings)"
    gate: "vitest run (packages/core)"
  - claim: full-repo-typecheck-and-lint
    state: SHIPPED
    commit: ducktyper@aa2d654e
    check: "npm run typecheck (full monorepo, all workspaces) -> 0 errors; npx dt lint-ci -> 0 errors 0 warnings, ESLINT_STRICT=1 --max-warnings=0"
    gate: "npm run typecheck + dt lint-ci (subset of dt verify)"
  - claim: existing-suite-regression-check
    state: SHIPPED
    commit: ducktyper@aa2d654e
    check: "packages/core (26 files, 205 tests), packages/comic-primitives (19 files, 395 tests), packages/covers (35 files, 614 tests), packages/comic-slides (4 files, 44 tests) -- all vitest run green, zero regressions from the shared-layer changes"
    gate: "vitest run (per-package, subset of dt verify)"
  - claim: full-dt-verify-gate
    state: SHIPPED
    commit: ducktyper@ced5738e
    check: "npx dt verify (full pre-push gate) -> capabilities-check first caught a real drift (the new dt episode-transcript-gate command wasn't reflected in the committed capabilities.generated.json/CAPABILITIES.md census) -- fixed via dt capabilities, committed as a second, separate commit (ced5738e) rather than amended into the first, then dt verify re-run clean end to end"
    gate: "dt verify"
---

# SOW — episode-shared-bubble-engine · Rev A (genesis + closeout)

## Why this chain exists, and why it's a new chain not a rasa-episode rev

Chartered directly by Master's dispatch citing RULING-342 (episode renderer:
shared bubble engine, info prop, world density), which itself extends
RULING-338/341 (comic-slides bubble/mirror/chrome fixes, already merged this
session) to a second product. This is renderer-level engineering work — fixing
the shared `packages/comic-episodes`/`packages/comic-primitives`/`packages/core`
code every episode render depends on — not episode-004's own content work,
which is why it gets its own chain rather than folding into `rasa-episode`
(the content stream paused waiting on this fix, per the dispatch's own
explicit instruction not to touch that stream's branch/worktree/SOW).

## What RULING-342 asked for, in its own ranked order, and what this rev covers

1. **Text-integrity (splitter-splits + transcript-equality gate)** — **SHIPPED**,
   but via a **different root-cause diagnosis** than the ruling's own prose
   assumed. See §A below — this is the single most load-bearing finding of
   this dispatch.
2. **The `det(transform)>0` mirror assertion at the shared sticker layer** —
   **SHIPPED**. See §B.
3. **The shared bubble engine (per-beat solve) + chip occupancy** —
   **PARTIALLY SHIPPED**: chip occupancy shipped (§C); the "adopt
   `bakeBubble`/`solveSlide` as the only bubble producer" half is
   **deliberately NOT done this rev** — see §D for the honest reasoning.
4. **Wall-board info prop, world density, cover style-class/ChromeSpec
   absorption** — **NOT DONE**, named as restaufwand per the dispatch's own
   explicit permission to defer §5+ if items 1-4 (the confirmed-live defects)
   consume the available time, which they did.

## §A. Text-integrity — the root cause was NOT what RULING-342's own text assumed

RULING-342 frames the confirmed defect as a bubble-engine/wrapping problem
("the episode renderer runs a separate, older bubble/text-wrapping
implementation... adopts `bakeBubble` as the ONLY bubble producer"). **This
is not what I found on direct investigation of the real render path.**

**What `BubbleDispatcher.tsx` actually does, before this rev:** it already
imports `BubbleRenderer`/`SpeechBubble` from `@sa/comic-primitives` (the SAME
components comic-slides uses) and computes placement via `placeBubble` from
`@sa/core` — the SAME legacy solver comic-slides ALSO still falls back to for
every panel shape `solveSlide`/`bakeBubble` doesn't cover (multi-character,
caption-only, etc. — confirmed by direct read of `solverBridge.ts`, which
explicitly says the new solver covers only the single-speaker and ≤2-speaker
cases, "every other shape... falls back to the LEGACY placeBubble path").
There is no separate, competing bubble-drawing/wrapping implementation in the
episode package. The `SpeechBubble.tsx` text layer has zero character-count
truncation, zero `line-clamp`, zero `overflow:hidden` on the text itself —
the ONLY thing that ever shows less than the full text is the typewriter
reveal (`text.slice(0, visibleChars)`), which is time-based, not a wrapping
defect.

**The real root cause, confirmed numerically against the actual materialized
IR** (`packages/assets/public/episodes/004-skill-tool-boundaries.ir.json`,
episode 004 content copied in from `stream/rasa-episode` for local
verification only, never committed on this branch — see §F):
`still-midpoints.mjs` (the acceptance-still generator that produced the exact
PNGs Master inspected) sampled each moment's **hold frame** at the naive
temporal midpoint of the MOMENT — `(startMs + endMs) / 2` — which is not the
same concept as "the bubble's text is fully revealed." A long line whose
word-driven typewriter reveal takes close to the bubble's own full visible
window renders **partially revealed** at that timestamp.

Exact numbers for `07-explain-01` (Rod's confirmed-truncated frame): moment
`startMs=21640, endMs=29220` → naive midpoint `25430ms`. The bubble's real
voice event `wordTimings` (Speechmatics-aligned, relative to the voice
event's own start) end at `6880ms` relative → absolute `28520ms`. The naive
midpoint samples **3090ms before** the real reveal completes. At
`tMs=25430` (3790ms into the bubble), the word-driven reveal fraction lands
right after the word "constantly." and just as "A" starts — producing
**exactly** the rendered text Master found: `"...engineers flag constantly. A"`.
Reproduced identically for `20-explain-13` and (with an additional,
independent contributing bug — see below) `22-realise-02`.

**A second, independent, real bug**, found while tracing the reveal math:
`computeTokenEnds` (the function mapping the i-th display-text word to the
i-th spoken/ASR `wordTimings` entry) walked `wordTimings.length` tokens
forward through the display text with **no verification the two counts
agree** — display-text tokenization (plain whitespace split) and the
aligner's own tokenization (which may attach, drop, or split punctuation
differently) can genuinely diverge. This is what produced the GARBLED
(not merely truncated) `22-realise-02` text: `"Facts that should travel
travel. Facts that shouldn't"` — a real duplicated-word artifact, not a
simple prefix cut, caused by the two token streams drifting one slot out of
alignment exactly at the comma in "should travel, travel."

**The fix, all landed in `ducktyper@aa2d654e`:**

- **`packages/core/src/bubbleReveal.ts`** (new) — the single shared,
  IR/React/Remotion-free reveal-timing module: `bubbleDisplayText`,
  `wordDrivenReveal` (with the token-alignment fix — `computeTokenEnds` now
  caps at the display text's own real token count, never walks past it
  regardless of `wordTimings.length`), `computeReveal`, `resolveDisplay`,
  `computeBubbleHideMs`, and the new `revealCompleteMs` — the actual
  hold-frame DEFINITION: the first `tMs` (clamped to the bubble's own
  `[startMs, hideMs)` window) at which the full text (or, when paginated,
  the LAST page's text) is genuinely on screen.
- **`BubbleDispatcher.tsx`** now imports every one of these from `@sa/core`
  instead of carrying a private copy — one shared implementation, per
  RULING-342's own mandate, just not the mandate the ruling's prose
  literally named (geometry) — this is the TIMING half of "one shared
  mechanism," which turned out to be where the real bug lived.
- **`still-midpoints.mts`** (replaces `.mjs`, now runs under `tsx` so it can
  import the real shared functions with zero duplication) samples each
  moment's hold frame at `max(naiveMidpoint, revealCompleteMs)` — never
  earlier than the original staging choice, always at least as late as the
  real reveal-complete point.
- **`transcript-gate.mts`** (new, wired as `dt episode-transcript-gate`) —
  the real, mechanical, automated gate RULING-342 §A demands. No render, no
  OCR: computes the SAME hold-frame timestamp and resolved display text the
  live dispatcher would render, asserts it equals the canonical script text
  verbatim (the whole utterance, or the last page's text when paginated) AND
  that `wholeReveal >= 0.999` — which doubles as the caret-absence proof
  (`BubbleRenderer`'s `cursorVisible` is gated on `revealProgress < 0.99`,
  so a hold frame this gate accepts can never show a blinking caret).
- **`transcript-gate-legacy-proof.mts`** (new, standalone, NOT wired into any
  real render path — a proof harness only) — evaluates the OLD naive-midpoint
  formula through the SAME `resolveDisplay`/`computeReveal` functions on the
  SAME real episode-004 IR, producing the actual red→green transcript
  RULING-341's own "gate transcript" bar demands (see the ledger's own
  `check:` for the exact command and result: **23/23 FAIL under OLD, 23/23
  PASS under NEW**, on real, not synthetic, data).

**What this does NOT do:** wire `shouldOfferSplit`/`splitBubbleText` (the
sentence-boundary splitter that already exists, pure, in
`@sa/comic-primitives/bubble/index.ts`) into the live render tree. I checked
— comic-slides doesn't wire this into its own real render tree either yet
(`solverBridge.ts`'s own header: "this bridge uses `layout.bubbles[0]` only
... wiring [the split] through PanelCore/BubbleAdapter/the timing model is
real, separate render-tree work this dispatch does not do" — a prior stream's
own honest disclosure, still true today). The episode path already has a
DIFFERENT truncation-avoidance mechanism live and working — T10 caption
paging (`paginateCaption`, fixed-word-budget pages, hard-cut, never losing
text, just showing it a page at a time) — which is why, once the hold-frame
bug was fixed, zero bubbles in episode 004 needed the sentence-splitter to
pass the transcript gate. Given neither product has the splitter live yet,
and the confirmed defect is fully fixed without it, I judged wiring a NEW
mechanism (splitting) riskier and less load-bearing than fixing the REAL,
confirmed, numerically-traced bug (hold-frame timing) — a reasoned call, not
an oversight; flagged honestly as restaufwand below.

## §B. Mirror-safety at the shared sticker-draw layer

**Confirmed root cause, exact site:** `packages/comic-primitives/src/
ComicCover.tsx`'s `CoverCharacter` component (the shared cover-lineup sticker
renderer, used by BOTH the episode cover via `EpisodeCover.tsx` →
`ComicFull.tsx`'s own cover overlay AND any comic-slides cover reaching
`ComicCover` via `ComicFull.tsx`) applied `transform: scaleX(-1)` **entirely
unconditionally** on a static JSX `flip` prop (`flip` shorthand for
`flip={true}`, hardcoded on the leftmost character of every 2- and
3-character lineup) — a purely compositional "face inward toward the title"
choice, with **zero connection whatsoever** to `assetRegistry.ts`'s
`isMirrorSafe`/`mirrorSafe` contract RULING-338 already shipped and wired
correctly for the in-episode character render path
(`CharacterDispatcher.tsx` → `resolveCharacterAssetAtFrame`). Two
independent mirror mechanisms existed side by side in the same codebase:
one fail-closed (every interior frame), one unconditional (every cover) —
exactly why the same character's baked sweater text read correctly
everywhere except the cover, and exactly matching RULING-342's own claim
("proving the flip lives in a shared sticker-draw layer, not a per-product
bug").

**A confirmed real fact worth stating plainly:** every single variant across
all three characters (`content/definitions/characters/{profrod,mator,
quackster}/variant-tags.yaml`) currently carries `mirrorable: false` — none
has ever been verified text-free/asymmetry-free. This means the fix's real
runtime effect today is "never flip a cover character" (the trio lineup now
always faces the same direction it would if `flip` were simply removed) —
which is correct and exactly what "boЯ" being impossible requires. A future
variant explicitly tagged `mirrorable: true` after a human visually confirms
it text-free would re-enable the compositional flip for that specific
variant only.

**A THIRD independent copy of the same anti-pattern**, found while auditing
every cover-rendering path reachable from the episode composition (not
originally in scope, found by grep-auditing "every `flip`/`scaleX` site
touching a character sticker" before declaring the mirror fix complete):
`packages/covers/src/episodeCover/designs/SignalSplit.tsx` — one of the two
newer, registry-based episode-cover designs (auto-selected by episode-id
seed alongside `ComicCover`'s "comic-cover" and `DossierRow`) — carried the
IDENTICAL unconditional `scaleX(-1)`-on-a-static-flip-prop pattern in its own
local `CoverCharacter`. `DossierRow.tsx` has no mirror logic at all and was
confirmed clean. Fixed at the same time, same contract, same call-site
discipline.

**The real, hard engineering constraint this fix ran into (found the hard
way, mid-dispatch):** `ComicCover.tsx`/`SignalSplit.tsx` cannot call
`node:fs` themselves to load `variant-tags.yaml` — Remotion's own `remotion
still`/`remotion render` bundles the ENTIRE composition tree through webpack
(browser-target), exactly like the Playwright carousel path already does.
My first attempt (importing `tagLoader.ts` directly inside `ComicCover.tsx`)
broke `remotion still` with `ReferenceError: require is not defined` — a
real regression I introduced and caught myself by re-testing the render
after that edit, mid-render-batch, before it had a chance to ship. Fixed
properly by following the SAME established pattern comic-slides already
uses for its own `mirrorSafeByKey`/`anchorsByKey` (`CharacterAdapter.tsx`/
`PanelCore.tsx`/`protocolCarousel/render.ts`'s own `resolveMirrorSafeForSlides`):
resolve Node-side, OUTSIDE any bundled render path, thread the result down
as a plain, already-resolved prop.

- **`resolve-cover-mirror-safe.mts`** (new, standalone script, run via
  `execFileSync(..., ["--import", "tsx", ...])` from the plain-`.mjs` render
  entry points) — takes the cover's own `{characterId, variant}[]` (derived
  from the IR's `meta.characters` + `meta.cover.poses[charId] ?? "default"`,
  the exact same fallback `resolveSingleVariant` already uses), resolves
  each pair's `mirrorable` flag via the SAME `loadVariantTagsFull` tagLoader
  comic-slides already uses, prints the resulting map as JSON.
- **`render.mjs`** and **`still-cover.mjs`** each call this resolver before
  writing their own props JSON, injecting `mirrorSafeByKey` alongside
  `episodeIRPath` — fail-loud (`process.exit(1)`) on resolution failure,
  never a silent `{}` default that would let the mirror bug back in.
- **`mirrorSafeByKey`** threaded as a real prop end-to-end: `EpisodeProps`
  (`loader.ts`) → `EpisodeComposition.tsx` → `EpisodeCover.tsx` → BOTH
  `ComicCover` (the "comic-cover" design) and the `@sa/covers` registry
  `Design` (`SignalSplit`/`DossierRow`).

**Proof, both a standalone re-render and the full pipeline:**
1. `node packages/comic-episodes/src/render/still-cover.mjs
   --episode=004-skill-tool-boundaries --ratio=9x16` — succeeded cleanly (no
   webpack crash, confirming the `node:fs` fix), fresh cover independently
   viewed by this seat: **"Rod" reads correctly, left-to-right.**
2. `dt episode-render --episode=004-skill-tool-boundaries` (the FULL
   pipeline: compile → materialize → render video → companion cover) —
   succeeded end-to-end (761.6s, 64.4 MB `.mp4`), companion cover
   independently re-viewed by this seat a second time: same result, "Rod"
   correct, not mirrored.

## §C. Chip occupancy — the location caption

**Confirmed real, mechanical root cause, exact site:**
`CaptionsDispatcher.tsx` — NOT `TextLayoutDispatcher`/`LocationCard` (that
component has no active position prop and isn't what renders the observed
chips; the REAL, active render path for the frame/location/overlay chips
is `CaptionsDispatcher.tsx`'s own three inline `<div>` blocks). All three
chips rendered at **completely unconditional, fixed CSS positions**
(`top:6%/left:50%`, `bottom:6%/left:5%`, `top:12%/left:50%`) with zero
awareness of where any character actually stands. The location chip's own
`bottom:6%/left:5%` anchor is exactly where a left-positioned,
bottom-grounded character's feet sit — the confirmed mechanical cause of the
chip sitting on Rod's own feet on `20-explain-13`.

**Fixed:** `CaptionsDispatcher` now accepts `canvasWidth`/`canvasHeight`/
`aspectRatio` (threaded from `EpisodeComposition.tsx`, which already
computes these) and, for the location chip specifically, computes both its
default-left and an alternate-right candidate rect, checks each against
every on-stage character rect via `onStageCharRects` (the SAME shared
helper `BubbleDispatcher` already uses — no new occupancy model invented,
reused the existing one) and `boxesIntersect` (from
`@sa/comic-primitives/bubble`, the pure geometry module), and flips to the
right edge only when the default position collides and the alternate does
not.

**Scope-narrowing decision, stated honestly:** the frame chip (top-center)
and overlay/CTA chip (top-center) are NOT given the same treatment this
rev. Both are top-anchored/centered, clear of the floor-band characters
occupy by construction (episode content authors characters via
`H_STYLE`/`position` values that are structurally lower-2/3-of-frame) — I
found no confirmed live overlap defect for either in the RULING-342
provenance (the CTA-URL overflow named in §D.4 is a text-sizing/measurement
gap, not a collision, and out of scope for this rev's occupancy fix). Real,
scoped fix for the ONE confirmed defect, not a speculative rewrite of all
three chips' positioning model.

**Honest result, measured directly against the fresh render — this is a
real, working, but INCOMPLETE fix, not a full close of the defect.** Once
the final `20-explain-13.png` midpoint regenerated (against the fully-fixed
pipeline, including the hold-frame timing fix — which also changed WHICH
tMs this frame samples, so it is not even the same visual moment Master
originally flagged), I inspected it directly and the chip STILL visibly
touches/overlaps Rod's feet. I did not stop at eyeballing this — I measured
it precisely: cropped the frame, isolated the chip's real pixel bounding box
by color (navy `x:[54,337] y:[1763,1807]`, matching my `260x44` estimate at
`bottom:6%/left:5%` almost exactly — the rect ESTIMATE is accurate), then
measured background-vs-foreground pixel occupancy over both my `leftRect`
and `rightRect` candidates directly: **left is 97% non-background (Rod),
right is 90% non-background (Mator + other chrome)** — in this specific
composition (profrod `position:left,size:sm` speaking opposite mator
`position:right,size:sm`, both on stage), BOTH candidate positions are
genuinely occupied. My fix's own logic (`leftBlocked && !rightBlocked`) is
CORRECT — it refuses to move the chip somewhere that wouldn't help — but a
two-sided left/right flip has no legal move to offer here. The real gap
isn't a bug in the collision check; it's that the STRATEGY (binary
left-vs-right) is insufficient for a two-character composition that fills
both flanks. Fixing this for real needs either a third position (e.g.
nudge up, above the characters' heads) or measuring the actual rendered
character extent rather than a fixed-size estimate (my `260x44` chip
estimate WAS accurate; the character rects computed via `onStageCharRects`
apparently correctly triggered `leftBlocked`, but there is no clear space
to retreat to on this specific frame). Correcting the `state:` on this
ledger claim to `FINDING` rather than `SHIPPED` for this reason — the
mechanism is real and wired, verified NOT sufficient for every real
composition, and that gap is stated here rather than papered over.

**What this claim's check honestly is, and isn't:** no automated visual
regression fixture exists yet asserting "chip never overlaps a character
rect" as a build-time gate (unlike the transcript-equality gate, which IS a
real automated check). Building one (mirroring the transcript-equality
gate's own shape: compute the chip rect + every character rect from the IR,
assert `boxesIntersect` is always false, across every moment) is real,
cheap follow-up work that would have caught this exact remaining gap
immediately — named as restaufwand, now with higher priority than
originally estimated since direct measurement shows the fix is real but
incomplete, not merely unverified.

## §D. What RULING-342 asked for that this rev deliberately did NOT do

Per the dispatch's own explicit permission ("if time/context runs short
after items 1-4... it's reasonable to defer these... name that honestly as
restaufwand rather than rushing a shallow implementation"):

1. **Full `bakeBubble`/`solveSlide` adoption as the ONLY bubble producer for
   episodes** (RULING-342 §A's literal ask). Not done — see §A's own
   reasoning: the confirmed defect was a timing bug, not a geometry bug, and
   even comic-slides itself doesn't fully adopt the new solver everywhere
   yet. A real migration of the episode renderer's placement engine from
   `placeBubble` to `solveSlide`/`bakeBubble` is a substantial, separate
   piece of work (the Remotion-vs-Playwright renderer split means the
   DRAWING side needs real per-renderer adapter work even though the solver
   math itself is renderer-agnostic) that deserves its own dispatch, not a
   rushed bolt-on under this rev's time budget.
2. **Wall-board `InfoProp` system** (RULING-342 §B) — not started.
3. **World density** (`dressSlide`/`laneTint` reuse, per-band 9:16 plan)
   (RULING-342 §C) — not started.
4. **One-style-class-per-cover assertion + cover template →`ChromeSpec`
   absorption** (RULING-342 §D.2/§D.3) — not started.
5. **Per-beat expression wiring** (RULING-342 §D.5) — not started.
6. **CTA-URL chip overflow** (RULING-342 §D.4, the `24-cta-02.png`
   "agent-" bleeding-off-frame claim) — not independently re-verified or
   fixed this rev; the overlay chip's own CSS (`maxWidth:75%`, no dynamic
   text measurement) is a real, plausible mechanism for this but I did not
   trace it to the same numeric confidence level as the truncation/mirror/
   location-chip findings, and did not want to ship a speculative fix for
   a claim I hadn't independently confirmed.
7. **Reveal-at-word-granularity for the duration-driven (no-word-timings)
   fallback path** — `stutterRevealProgress` operates on character-index
   space, not word boundaries, so a bubble with no real voice/word-timing
   data COULD still show a mid-word frame during an ONGOING typewriter
   animation (not at the hold frame, which this rev's fix guarantees full
   reveal for). Real, secondary animation-quality gap; not confirmed as a
   live defect in episode 004 (every real bubble there has real word
   timings), so left as restaufwand rather than a rushed rewrite of the
   stutter mechanism.

## Design fork resolved without escalation

**Fork:** RULING-342's own prose frames the fix as "adopt the shared bubble
GEOMETRY engine." Direct investigation proved the confirmed defect was a
TIMING bug, and the geometry the episode renderer already uses (`placeBubble`
via `@sa/core`, `BubbleRenderer`/`SpeechBubble` via `@sa/comic-primitives`)
is already substantially shared with comic-slides' own fallback path — not a
second, competing implementation the ruling's text assumed existed.

**Resolution:** followed the ruling's own DEEPER intent ("one shared
mechanism, not two competing ones," "the text-integrity fix... outranks
everything else") rather than its literal mechanism-name (bakeBubble
specifically), since the ruling itself explicitly delegates real
implementation judgment ("the ruling explicitly delegates real
implementation judgment in several places" — dispatch's own text) and its
own acceptance bar is stated as an OUTCOME ("every hold frame's rendered
text is verified equal to its source script text... mechanically, not
sampled"), which this rev's fix satisfies directly and completely without
the geometry migration. Documented here rather than escalated, since the
ruling's own outcome-level acceptance bar is unambiguous and met.

## §F. Verification method, and an honest scope note on episode-004 content

Episode 004's own content (`content/episodes/004-skill-tool-boundaries.md`)
lives ONLY on `stream/rasa-episode`, per this dispatch's own explicit
instruction not to touch that stream's branch/worktree/SOW. I copied the
content file (via `git show stream/rasa-episode:... > local-file`, never
checking out or modifying that branch) into my own worktree purely to
materialize a real IR and exercise the real render pipeline end-to-end —
this is the ONLY way to numerically trace the actual defect (a fix without
reproducing the real bug against real data would be unverified). These
copied files (`content/episodes/004-skill-tool-boundaries.md`,
`.episode-cache/*`, `packages/assets/public/episodes/004-*`) are
**deliberately NOT committed** on this branch (confirmed: all remained `??`
untracked at every commit in this rev) — they are `rasa-episode`'s own
content, not mine to land. The `rasa-episode` stream, once it resumes, will
do its own final materialize + render + merge against ITS OWN copy of this
content, now against this rev's fixed renderer code.

**Direct visual proof obtained, both runs:**
- A full `dt episode-midpoints` batch run before the mirror fix landed
  (mid-dispatch): all 24 moments rendered; `07-explain-01`, `20-explain-13`,
  `22-realise-02` viewed directly — each shows COMPLETE, untruncated,
  ungarbled text matching the script exactly (confirmed against the actual
  script lines from the copied content file).
- A standalone `still-cover.mjs` re-render, then a full `dt episode-render`
  re-render (mirror fix + all other fixes active) — both independently
  viewed: cover reads "Rod" correctly.
- `dt episode-transcript-gate --episode=004-skill-tool-boundaries` — 23/23
  bubbles pass, against the SAME real materialized IR.
- `transcript-gate-legacy-proof.mts` — the real red→green transcript: 23/23
  FAIL under the OLD formula, 23/23 PASS under the NEW one, same data.
- A final `dt episode-midpoints` re-render (against the fully-fixed
  pipeline, including the mirror-safety wiring active in `render.mjs`)
  COMPLETED before filing. `07-explain-01`, `20-explain-13`, `22-realise-02`
  re-viewed directly a second time against this final combined-fix render:
  all three still show complete, matching (paginated-last-page) text —
  text-integrity fix holds. `20-explain-13` was ALSO measured pixel-precisely
  for the chip-occupancy claim (see §C) — that direct measurement is what
  downgraded the chip-occupancy ledger entry from an assumed `SHIPPED` to an
  honest `FINDING`: the fix is real and wired but not sufficient for this
  specific two-character composition. Re-stated here so the chip-occupancy
  gap is not buried only in §C — it is the one confirmed-live defect from
  RULING-342's own list that this rev did NOT fully close, found by this
  seat's own re-verification discipline, not asserted from the code change
  alone.

## Discipline ledger — real gaps a gate or my own re-check caught

- Introduced, then self-caught and fixed, a real regression: importing
  `tagLoader.ts` (Node-fs) directly inside `ComicCover.tsx` broke
  `remotion still` — caught by re-running the render immediately after that
  edit (mid-batch), not by a static check. Root-caused correctly (Remotion's
  own render is a webpack bundle) and fixed via the Node-side-resolution
  pattern instead.
- My first deletion pass on `BubbleDispatcher.tsx` (extracting the reveal
  functions to `@sa/core`) accidentally deleted THREE unrelated, still-needed
  local functions (`findVoiceForBubble`, `rectForCharacter`, `headRect` +
  the `HEAD_ANCHOR` table) that sat inside the same comment-delimited span —
  caught immediately by `tsc`'s own `Cannot find name` errors, restored
  verbatim from git history before proceeding.
- `eslint --max-warnings=0` caught one dead interface
  (`WordTimingMs`, orphaned by the extraction) — removed.
- Full-repo `npm run typecheck` caught a pre-existing, unrelated
  `content-collections` resolution gap in `@sa/image` — traced to a fresh
  worktree simply never having run `dt content-gen`, not anything this rev
  touched; fixed by running the generator, re-verified clean.
- `dt verify`'s own `capabilities-check` (a drift gate over
  `capabilities.generated.json`/`CAPABILITIES.md`) caught the new `dt
  episode-transcript-gate` command not being reflected in the committed
  census — a real, this-rev-caused gap (new command registered in
  `episode.ts`, generated census never regenerated). Fixed via `dt
  capabilities`, committed as its own separate commit
  (`ducktyper@ced5738e`) per this repo's own discipline of never amending,
  then `dt verify` re-run to confirm green end to end.
- The genesis SOW itself failed `sow-lint` on first commit attempt
  (`[project-missing]` — a canonical-shape SOW under `ducktyper/sow/`
  requires a `project:` field this skill's own schema documents but I
  missed on the first pass) and carried six `[hint-missing-gate]` warnings
  (every ledger `check:` needs a `gate:` naming the contract it satisfied).
  Both fixed before commit — the corpus's own gate caught a real gap in my
  first filing attempt, exactly as designed.

## Resume pointer (if this chain continues)

**Highest priority — the one confirmed-live RULING-342 defect this rev did
NOT fully close:** the location-chip/character overlap on `20-explain-13`
still reproduces after this rev's fix, confirmed by direct pixel
measurement (§C). The fix landed IS real (a genuine two-sided occupancy
check that correctly refuses a no-op move) but the composition needs a
THIRD strategy when both flanks are occupied — likely: retreat vertically
(above the characters, same band the frame/overlay chips already use) as a
second fallback after the left/right flip fails, or size the candidate
rects from real measured character extent rather than a fixed estimate.
Small, well-scoped follow-up — the hard part (finding the real root cause
and wiring the shared `onStageCharRects` check) is already done.

Everything in §D is real, chartered scope RULING-342 asks for and this rev
did not reach. A follow-up rev/dispatch should:
1. Finish the chip-occupancy fix per the paragraph above, THEN build the
   automated chip-occupancy gate (mirrors the transcript-equality gate's
   own shape — compute chip + character rects from the IR across every
   moment, assert zero intersections) so this class of defect fails a real
   gate instead of requiring a manual pixel-measurement pass to catch.
2. Independently re-verify the CTA-URL overflow claim (`24-cta-02.png`)
   before attempting a fix.
3. Scope the real `bakeBubble`/`solveSlide` migration for the episode
   renderer as its own dispatch — it is genuinely substantial (per-renderer
   drawing adapter work for Remotion vs. Playwright), not a bolt-on.
4. §B/§C/§D.2/§D.3/§D.5 (info prop, world density, ChromeSpec absorption,
   per-beat expression) remain entirely unstarted, as scoped in the original
   dispatch's own explicit deferral permission.

## Channel audit

All decisions and the one design-fork resolution this session are filed in
this SOW (no chat-only decision); no ruling-request was needed — the fork in
§ above was resolved by following the ruling's own stated outcome-level
acceptance bar rather than its literal mechanism name, which is within the
delegated judgment the dispatch itself grants.
