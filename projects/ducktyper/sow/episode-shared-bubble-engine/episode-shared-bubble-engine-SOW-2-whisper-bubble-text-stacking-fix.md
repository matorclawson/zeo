---
sow: episode-shared-bubble-engine
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
requested_by: "operator directive 2026-08-21 (dispatched as stream episode-whisper-bubble-text-fix, following rasa-episode's own 24-frame full-episode verification pass after episode-shared-bubble-engine Rev A merged at ducktyper@bfbfb076)"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/episode-whisper-bubble-text-fix
branch: stream/episode-whisper-bubble-text-fix
last_host: desktop
last_head_sow_repo: pending-this-commit
last_head_work_repo: e0bd324c
issue_first: true
restaufwand: 1
ledger:
  - claim: whisper-bubble-empty-text-root-cause-fix
    state: SHIPPED
    commit: ducktyper@b672cf48
    check: "make verify-whisper-bubble-text -> self-proof OK (present=0.1676 absent=0.0050 floor=0.02, ~30x real margin); 5/5 placement-based bubble styles (speech/thought/shout/whisper/ambient) OK, text painted-fraction >= floor for every style including whisper; test manually reverted to confirm it FAILS on the pre-fix code (self-proof step itself measures a text-present fixture at 0.0000, correctly refusing to trust any per-style result -- exit 2, fatal, not a silent pass) then re-confirmed green after restoring the fix"
    gate: "make verify-whisper-bubble-text (new Makefile target, standalone real-render check -- same non-dt-verify-wired discipline as verify-chrome-presence.mjs)"
  - claim: real-episode-moment-reproduction-and-fix-confirmed
    state: SHIPPED
    commit: ducktyper@b672cf48
    check: "none -- perceptual verdict (rendered PNG stills), same discipline as Rev A's own mirror-safety/chip-occupancy claims. Before: fresh dt episode-midpoints render at bfbfb076 (unmodified) of content/episodes/004-skill-tool-boundaries.md's aside-quackster-01 moment (12-aside-quackster-01.png) directly viewed by this seat -- correctly-shaped, correctly-positioned, dashed-outline whisper bubble with completely empty interior, cropped/zoomed confirms zero text, not merely low-contrast. After: same moment (same materialized IR, same hold-frame timestamp, frame 2010 via still src/episodeRoot.tsx) re-rendered against the fix -- bubble now shows the full authored line 'Speaking of boundaries you didn't draw. Tell him about the bank.' in the correct muted-italic whisper style, dashed-outline styling fully preserved, verified both via the isolated bubbleProbeRoot.tsx fixture and the real full-episode composition"
    gate: "none -- perceptual verdict (rendered PNG stills)"
  - claim: no-regression-on-existing-suites
    state: SHIPPED
    commit: ducktyper@b672cf48
    check: "npm run test -w @sa/comic-primitives -w @sa/core -> 402 + 205 tests, all green, zero regressions from the SpeechBubble.tsx change; npx dt lint-ci -> 0 errors 0 warnings full repo; npm run typecheck -w @sa/comic-primitives -w @sa/comic-episodes -> 0 errors; npx dt verify (full pre-push gate, including pre-push git hook re-run on push) -> exit 0 clean, twice independently (a first run hit an unrelated flaky test timeout in packages/covers/src/coverFrame/palette/castCoverage.test.ts under concurrent machine load from another stream's render -- confirmed pre-existing/unrelated by re-running that single test file in isolation, 5/5 green in 8.8s; a clean re-run of the full gate then passed end to end)"
    gate: "dt verify"
  - claim: transcript-gate-blind-spot-confirmed-and-documented
    state: FINDING
    commit: ducktyper@b672cf48
    check: "npx dt episode-transcript-gate --episode=004-skill-tool-boundaries -> 23/23 bubbles pass INCLUDING aside-quackster-01 (reveal=1.0000), run BOTH before and after this rev's render-layer fix with an IDENTICAL result both times -- direct proof the gate is IR-timing-and-text-resolution-only (bubbleDisplayText/resolveDisplay/computeReveal, zero rendering, zero pixels) and structurally cannot detect a defect that lives purely in the CSS stacking/paint layer (SpeechBubble.tsx/OrganicBubbleBody.tsx), which is exactly the class this whisper bug was. The IR-level bubble/voice data for aside-quackster-01 was ALWAYS correct (text/spoken both fully populated, wordTimings complete) -- confirmed by direct IR inspection before any fix -- so there was never a text-resolution defect for this gate to catch; the defect was entirely downstream of what this gate measures. Not a bug IN the transcript gate (it does exactly what RULING-342 specified: verify resolved text against script text) -- it is a real, confirmed SCOPE gap: text-resolution correctness and render-paint correctness are two different layers and this gate only ever covered the first. make verify-whisper-bubble-text (this rev's new check) is the render-layer complement that closes exactly this gap for the bubble family it covers (5 placement-based styles); the transcript gate itself is unchanged and does not need to be -- its own contract was never about pixels."
    gate: "none -- a documented scope finding, not a code change to the gate itself"
---

# SOW — episode-shared-bubble-engine · Rev B (whisper-bubble-empty-text fix)

## Why this rev exists, and why it's this chain not a fresh one

Dispatched as stream `episode-whisper-bubble-text-fix`, directly following
`rasa-episode`'s own full 24-frame verification pass after Rev A
(`episode-shared-bubble-engine`, `ducktyper@bfbfb076`) merged. That
verification pass found a genuinely NEW defect Rev A's own scope never
touched: episode 004's only `bubbleStyle: whisper` moment
(`aside-quackster-01`) renders a correctly-shaped, correctly-positioned,
dashed-outline bubble with **completely empty text** — confirmed
independently by Master via direct still inspection and by two
independent extraction methods (a cropped/zoomed still, a raw `ffmpeg`
frame pull from the shipped mp4). This chain, not a fresh one, because
it's the same subsystem (`packages/comic-primitives/src/SpeechBubble.tsx`
/ `organicBubbleBody.tsx`, the shared bubble-rendering layer Rev A's own
§A/§B/§C already worked in) and Rev A's own resume-pointer prose already
named whisper-adjacent code as unexplored territory.

## Reproduction (confirmed directly, not trusted from the report)

Provisioned a fresh worktree at `bfbfb076` (unmodified), copied episode
004's content in from `stream/rasa-episode` (same discipline Rev A's own
§F used — `git show`, never checking out or modifying that branch;
`content/episodes/004-skill-tool-boundaries.md` and its derived caches
stay untracked on this branch, confirmed `??` at every commit), ran
`dt episode-compile` + `dt episode-materialize` (all cache hits — the
episode's real Speechmatics/Rime/ASR data was already materialized from
prior work) then `dt episode-midpoints --ratio=9x16` for a full real
24-still batch. Directly viewed `12-aside-quackster-01.png`: exactly the
reported defect — dashed whisper bubble, correct shape and position,
zero text. Cropped/zoomed confirms genuine absence, not low contrast.

IR data itself was checked FIRST and is clean: the bubble stage event
carries `text`/`spoken` both fully populated
(`"Speaking of boundaries you didn't draw. Tell him about the bank."`),
the paired voice event carries complete `wordTimings` (14 real timing
entries covering the whole line). This ruled out a data/timing bug from
the start and pointed the investigation at the render layer specifically.

## Root cause — a pure CSS stacking-order defect, not timing/data/geometry

Traced the full real call chain: `BubbleDispatcher.tsx` (dispatch,
per-bubble reveal/placement) → `BubbleRenderer.tsx` (the pipeline-agnostic
kernel) → `SpeechBubble.tsx`'s `WhisperBubble` sub-component → this file's
own `OrganicBubbleBody` (the dashed-outline SVG shape). Read
`packages/core/src/bubbleReveal.ts` in full (the shared reveal-timing
module Rev A just built) — confirmed it has NO whisper-specific branch
and nothing about it assumes anything false for whisper; `revealProgress`
resolves correctly to ~1.0 at the hold frame for this bubble, same as
every other style.

**Confirmed by direct component isolation** (the fastest, most conclusive
method — faster than reasoning about CSS stacking-spec ambiguity):
injected a visible debug style (`background: lime`, `border: 3px solid
blue`) onto `WhisperBubble`'s text `<p>`, re-rendered the real episode
still. With `OrganicBubbleBody` temporarily disabled (`{false && ...}`),
the debug-styled text rendered perfectly — correct string, `len=64`
confirmed. Re-enabling the SVG made the debug-styled `<p>` — background,
border, text, everything — vanish completely from the composited PNG.
This is decisive: not an opacity, color, or content defect (a background
color block would still show even if text color matched the background);
the `<p>` element was being fully occluded by its sibling SVG.

**The exact defect** (`packages/comic-primitives/src/SpeechBubble.tsx`,
`WhisperBubble`): `OrganicBubbleBody` renders as `position: absolute`,
explicit `zIndex: 0`, `width: 100%, height: 100%` (a full-cover,
positioned stacking context). `WhisperBubble`'s visible-text `<p>` had
**no `position` and no `z-index` set at all** — a plain `position:
static`, in-flow sibling. Every OTHER bubble style's own visible-text
layer already establishes a real stacking context of its own
(`SpeechBubbleInner`/`CaptionBox`/`NarratorBox`: `position: absolute` with
explicit top/left/right offsets). `WhisperBubble` was the one style whose
text layer never did — an unpositioned sibling loses to a positioned,
explicitly-stacked, full-cover SVG in the same containing block, so the
SVG's own opaque fill painted over it every time.

**Fix**: gave the text `<p>` `position: "relative"` + `zIndex: 1` — no
offset needed, `position: relative` alone is enough to establish a real
stacking context that composites above `zIndex: 0`. Verified the fix
holds with the dashed-outline styling fully intact (the visual distinction
`organicBubbleBody.tsx`'s own `(SB5 step-3)` comment names as deliberate)
— confirmed via the isolated probe fixture, the real episode moment
re-rendered end to end, and the regression test below.

## Regression test — the gap that let this ship unnoticed

Confirmed **zero pre-existing tests** covered `SpeechBubble.tsx`,
`BubbleRenderer.tsx`, or `organicBubbleBody.tsx`'s actual rendered output
(only the pure geometry helpers in `organicBubbleBody.test.tsx` and the
timing module in `bubbleReveal.test.ts` had coverage) — almost certainly
why this shipped through Rev A's own work unnoticed, exactly as the
dispatch suspected.

`SpeechBubble.tsx` transitively imports `@sa/comic-primitives/brand/
active.ts`, which resolves a virtual module
(`virtual-active-brand.brand.yaml`) only available under a real bundler
(Remotion/Playwright) — confirmed by hitting this directly (a plain
`vitest run` against a throwaway probe test failed on module resolution).
This is a pre-existing, deliberate, already-documented boundary in this
codebase (`packages/comic-primitives/src/brand/chromeSpec.test.ts`'s own
header, `packages/covers/scripts/verify-chrome-presence.mjs`'s own
header): components on this import path can only be tested via a real
render, never a plain vitest unit test.

Followed the established precedent exactly rather than inventing a new
pattern:
- **`packages/comic-episodes/src/bubbleProbeRoot.tsx`** (new) — a minimal
  standalone Remotion composition rendering ONE `BubbleRenderer` in
  isolation (400×220px, no episode IR/dispatcher/placement machinery),
  same shape as the existing `coverArchetypeRoot.tsx` precedent (a
  purpose-built probe root sitting beside `episodeRoot.tsx`, neither
  replacing the other). Renders in ~seconds vs. a full episode
  materialize+render.
- **`packages/comic-episodes/scripts/verify-whisper-bubble-text.mjs`**
  (new) — follows `verify-chrome-presence.mjs`'s own pattern closely:
  real `remotion still` renders + a real pixel-region check ("was text
  actually painted"), not a markup snapshot. **Self-proves its own
  detector first** (mirrors `selfProofDetectorWorks`): renders the SAME
  whisper fixture once with the real script line and once with an empty
  string, and refuses to trust any per-style result unless the pair
  diverges across a real measured floor. Checks all 5 placement-based
  bubble styles (`speech`/`thought`/`shout`/`whisper`/`ambient` — the
  family sharing `OrganicBubbleBody`'s rendering path this bug lives in;
  `caption`/`narrator` are edge styles on a different `BubbleRenderer.tsx`
  branch, out of scope for this specific stacking defect).
- Wired as `make verify-whisper-bubble-text` — **standalone, NOT folded
  into `dt verify`'s fast test loop**, same discipline
  `verify-chrome-presence`/`verify-no-panel-containers` already establish
  for real-render checks (confirmed by checking neither of those is
  referenced from `packages/cli/src/commands/gates.ts` — they're
  Makefile-only, deliberately excluded from the merge-gate hot path).

**Proved the test is real, not cosmetic**: manually reverted the fix,
ran the check — the self-proof step itself measured its own "text
present" fixture at `0.0000` (the bug affects that fixture too) and threw
a `FATAL` error (exit 2) rather than silently reporting a false pass —
arguably a stronger signal than a simple per-style FAIL, since it caught
the regression at the most fundamental level (the detector's own control
fixture). Restored the fix, re-ran clean: `self-proof OK: present=0.1676
absent=0.0050 floor=0.02` (a real ~30x margin), all 5 styles OK.

One real methodology miss caught and fixed during authoring: the first
`TEXT_REGION` sampling rect was too loose and captured the dashed
border's own high-contrast edge, which alone produced enough non-modal
pixels to stay above the floor even on a genuinely-broken (empty-text)
render — a false pass that would have shipped a test proving nothing.
Caught by directly inspecting the buggy PNG pixel-by-pixel rather than
trusting the first numeric result, tightened the region to sit clearly
inside the text paragraph's own real position (away from the border),
re-verified the tightened region correctly fails on the buggy code and
passes on the fix.

## Transcript-equality gate — checked for the same blind spot, found a real one, documented (not "fixed," because there is nothing to fix)

Per the dispatch's explicit ask: ran `dt episode-transcript-gate
--episode=004-skill-tool-boundaries` BOTH before and after this rev's
render-layer fix. **Identical result both times: 23/23 pass, including
`aside-quackster-01` at `reveal=1.0000`.** This is not the gate being
broken — it is a real, confirmed **scope boundary**. The gate
(`transcript-gate.mts`) operates ENTIRELY on IR text/timing data
(`bubbleDisplayText`, `resolveDisplay`, `computeReveal` — zero
rendering, zero pixels, by explicit design per its own header: "no
rendering, no OCR, no pixel inspection... the renderer knows what it
drew"). The whisper bug's IR-level data was ALWAYS correct — confirmed
by direct inspection before any code was touched — so there was never a
text-RESOLUTION defect for this gate's contract to catch. The defect
lived entirely in a layer this gate was never built to see: CSS
paint/stacking order. RULING-342's own framing ("the renderer knows what
it drew") is exactly the assumption this bug breaks — the renderer
*computed* the correct text and reveal fraction, it just didn't
*composite* it visibly.

**Judgment call, stated plainly**: I did not modify `transcript-gate.mts`
itself. Its contract (IR-level resolved-text-equals-script-text) is
sound and unchanged by this finding — extending it to also assert
pixel-level paint would blur it into duplicating
`verify-whisper-bubble-text.mjs`'s own job rather than complementing it.
The two checks now cover two genuinely different, both-necessary layers:
transcript-gate proves the RIGHT text was resolved; verify-whisper-
bubble-text proves resolved text actually PAINTS. Named here explicitly
per the dispatch's own instruction to document this rather than silently
assume the existing gate covers it.

## Discipline ledger

- `dt verify`'s own `capabilities-check` caught the new
  `verify-whisper-bubble-text` Makefile target missing from the committed
  census — same drift-gate Rev A's own `ced5738e` hit. Fixed via `dt
  capabilities`, committed separately (`ducktyper@e0bd324c`), never
  amended into the fix commit.
- A first `npx dt verify` run hit a genuine timeout in an entirely
  unrelated test (`packages/covers/src/coverFrame/palette/
  castCoverage.test.ts`, a 5000ms default vitest timeout against an
  8.8s-real-runtime palette fixture, flaking under concurrent machine
  load from another stream's active render at the time). Did not assume
  this was caused by my change — re-ran the single test file in
  isolation (5/5 green, 8.8s) to confirm it was pre-existing/unrelated
  before re-running the full gate clean.
- Initial `bubbleProbeRoot.tsx` failed `npm run typecheck` on Remotion's
  known `<Composition>` generic-inference gap for a plain TS interface —
  fixed with the same `& Record<string, unknown>` widening
  `coverArchetypeRoot.tsx`'s own header already documents as the standard
  fix for this exact class of error.
- `git stash` was correctly refused by this repo's own guard (shared
  `.git` dir across worktrees) when I reached for it to temporarily
  revert the fix for a regression-test proof — used a manual Edit
  revert/restore instead, per the guard's own suggested alternative.

## Restaufwand

**1** — everything RULING-342 asked for and Rev A's own §D already named
as deferred (wall-board info prop, world density, cover
style-class/ChromeSpec absorption, per-beat expression, full
`bakeBubble`/`solveSlide` adoption) remains untouched by this rev, which
was scoped narrowly to the one new confirmed defect (whisper-bubble-
empty-text) plus the transcript-gate blind-spot check the dispatch
explicitly asked for. No new restaufwand introduced by this rev itself —
the fix, its regression test, and the gate-scope finding are all
complete and verified.

## Resume pointer (if this chain continues)

The chip-occupancy gap Rev A's own resume pointer named (two-character
compositions where both left/right flip candidates are occupied) is
still open and untouched by this rev — out of scope here, was already
Rev A's own restaufwand, not something this dispatch touched. Everything
in Rev A's own §D remains the real remaining chartered scope.

## Channel audit

All decisions and the one judgment call this session (not extending
`transcript-gate.mts` itself, documenting the scope boundary instead) are
filed in this SOW; no chat-only decision, no ruling-request needed — the
judgment call is a reasoned, stated-honestly scope decision within
normal implementation discretion, not a genuine design fork requiring
escalation.
