# SOW — Phase BR — Rev AH · (V-c) COMMITTED + RENDER-VERIFIED · spiky-shout edge + spline carry + spoken-shout tail · `bce0b30e`

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree — cannot flip) · **Supersedes:** Rev AG (immutable).
**Status:** (V-c) is **COMMITTED `bce0b30e`** (EXACTLY 13 files, gated) and **render-verified on the 917 fixture
midpoints**. Three things landed as one cut: the **spiky shout edge** (sharp alternating-radial-spike starburst
with an authorable `spikeRegularity` ∈ [0,1] knob), the **carry** (the authored `bubble:` block now threads
content-collections → compiler → IR → dispatcher → `<SpeechBubble>`, so organic/spiky actually render instead of
falling back to CSS), and the **spoken-shout tail** (a spiky shout grows a downward tail spike aimed at its
speaker). All gates green: `lint:ci` + `type-check` + 31/31 tests. The render verdict is in (shout starbursts
render, regularity sweeps 0→0.4→1, tails connect to Quackster). **(V-c) is DONE.** Next: (V-d) variable-length
tail. This rev also banks the cut's two biggest lessons (the dual verdict; the null-carry the real fixture
caught) and a new doctrine (THE FIXTURE is the unit of done, not the harness).

---

## 0. ORIENTATION FOR A COLD START (read this first if you have no context)

**What BR is.** Phase FX (you) is the speech-bubble-redesign track on the `sovereignagents` comic-rendering
platform. The product is an *organic* bubble system: hand-drawn-looking spline balloons replacing the committed
CSS rounded-rects, with per-bubble-type edge treatments (smooth speech / spiky shout / cloud thought) and tails
that join the spline as one contour. The redesign ships as a sequence of small render-verified cuts
(V-0…V-e, §6).

**How you work (the protocol — load-bearing).** You have NO direct repo access. The operator (riverar,
macOS/zsh) runs your copy-pasteable bash against the real repo and pastes back results + render PNGs. You
prototype/verify in a Linux sandbox (`/home/claude/`) and ship deterministic artifacts. **THE RENDER (the PNG
stills) is the only aesthetic verdict** — every other check (tsc, lint, enclosure sweep, unit goldens) is
necessary but not sufficient. You stay CONCISE; "Master Claude" relays binding rulings in long essays, you do
not match that length.

**The iron rules (banked across the whole phase — violate none):**
1. THE RENDER is the only aesthetic verdict (Rev K). A green metric/structural test can sit atop a wrong picture.
2. **APPLY ≠ COMMIT** — ship deterministic artifacts; apply → verify → render → THEN gated-commit (Rev Q).
3. **Stage specific files, never `git add -A`** — other tracks live in the working tree (Rev W, the costliest incident).
4. **Worktrees isolate the working dir** — BR is permanently on `feat/br-bubble-redesign` in its own worktree;
   the branch cannot flip under you (Rev AB). Still: re-confirm HEAD at the start of every git action; reset only
   to explicit SHAs, never `HEAD~1` (Rev Z).
5. **`.gitignore *.sa-bak-*`** is in place — backup artifacts can't be committed even under add-A (Rev X). The
   commit step should be as structurally guarded as the apply step (drive the commit from the cut's exact file list).
6. **§0.1 determinism:** anything that changes the spline `d` MUST enter the seed key, or it's a determinism hole
   (a `d` varying by an unseeded input is `createRng(undefined)` in disguise). `BR_SEED_BASE = 0x5b0bb1e` is frozen.
7. Hard SHA gate before extract/apply when shipping tarballs; reset-to-clean-base before re-apply; **tsc + the
   EXACT `lint:ci` (`ESLINT_STRICT=1 eslint . --max-warnings=0 --cache`) run before any gated commit** (Rev AG).
8. **`@sa/dynamics` `Point` has READONLY x/y — build NEW points, never mutate** (Rev AF). Drive version-sensitive
   constructs (e.g. `as` casts that trip `no-unnecessary-type-assertion`) to ZERO so a rule can't fire at any
   plugin version (Rev AG).
9. "fixed but still erroring" → `sed -n '<line>p'` the on-disk file FIRST, before theorizing (cache/version).
10. **THE FIXTURE is the unit of done, not the one-off harness** (NEW, Rev AH §3) — see below.
11. **Probe the machine/the real thing; don't reconstruct** (Rev N) — extended to your own verification (Rev R).
12. When you need a peek at repo code, request TIGHT spans (`sed -n` / `grep -n`), not whole files; but STOP
    asking after enough rounds and SHIP code (Rev AH process note).

**Current build state (the one-liner):** (V-0) shadow, (V-a) smooth body, (V-b) tail-join, **(V-c) spiky-shout +
carry + spoken-tail** are ALL committed and render-verified. **(V-d) variable-length tail is next.** The carry
plumbing now exists end-to-end (this was (V-c)'s hidden half), so authoring new bubble options is cheap from here.

---

## 1. LINEAGE
… → AD ((V-a) committed `f5397b8b` + render-verified smooth; SHA-gate + delivery doctrine) → AE ((V-b) built +
shipped) → AF ((V-b) committed `7d87d6b9` + render-verified ×5; tsc-readonly-Point + delivery incidents) → AG
((V-b) lint follow-up `7a96b7bc`; `lint:ci`-verbatim + local-mirror-can-lie banked) → **AH ((V-c) committed
`bce0b30e` + render-verified; spiky edge + carry + spoken-tail; dual-verdict + null-carry + fixture-is-the-unit
banked)**. Rev D–AG immutable.

---

## 2. WHAT LANDED — `bce0b30e` (13 files, +720/−40), three coupled pieces

### 2a. The spiky shout EDGE (geometry — `organicBubbleGeometry.ts`, `SpeechBubble.tsx`)
The "spiky" `edgeStyle` is a genuinely different geometry from smooth: `buildSpikyAnchors` lays
`SPIKY_SPIKES=13` × 2 anchors alternating outer-spike / inner-valley; `emitSpikyControlPoints` makes SHARP
corners (handles on the chord at 1/3, 2/3 → straight segments, NOT Catmull); `reEncloseSpiky` scales the whole
hull 1.04 about centre until enclosed. **`spikeRegularity` ∈ [0,1]** is the authorable knob: 0 = even starburst
(committed shout look), 1 = seeded-jittered angles/lengths/valleys (hand-drawn jagged); default 0.4. It is a
SEED term (folded into the key only when spiky), with a sibling golden (0 ≠ 1).

ENCLOSURE re-proven on spiky's OWN terms: an inward spike can pierce the box BETWEEN corners where a corner-only
test is blind, so `spikyEnclosureTargets` adds edge-midpoints + quarter-points. First sweep found 2158 pierces
there; the 1.04 reflow fixed it → 0 pierces across 38400 checks. Spike LENGTH is additive (aspect-independent,
no horizontal "nose" on wide boxes); spike COUNT ~13 (a starburst needs more than the smooth k≈10). Both were
render-exposed defects (enclosure-green but eye-rejected) — the dual verdict (§3).

### 2b. The CARRY (the hidden half — five compiler/IR/render files)
This is what made (V-c) actually appear on screen, and the lesson is §3. The authored `bubble:` block
(`organicBubble` / `spikeRegularity` / `tailDirection`) was admitted by content-collections (the FIRST gate) but
**died at the compiler's own `validate/moment.ts`**, whose return is an explicit whitelist that drops unknown
keys — so the IR carried `bubble: null` and every organic/spiky beat fell back to CSS. The episode renderer reads
the **`BubbleEvent` stage event** (emitted at `05-emit.ts`), NOT `CompiledMoment` — so the load-bearing carry is
onto the BubbleEvent, not the moment. The cut threads the field through:
- `episode-ir/src/schema.ts` — `BubbleEventSchema` gains `organicBubble` / `spikeRegularity` (min0max1) /
  `tailDirection` (enum). The TS type auto-infers (`type BubbleEvent = z.infer<…>`) — no `types.ts` edit.
- `episode-compiler/src/stages/validate/types.ts` — `ValidatedMoment` interface gains `bubble?` (a DECLARED
  interface, so the field needs a typed home or both producer and consumer fail tsc — see §4 incident).
- `validate/moment.ts` — admits `bubble` onto the validated moment (light cast, trusts the content-collections gate).
- `04-resolve.ts` — `ResolvedMoment` carries `bubble` (interface + push).
- `05-emit.ts` — writes `organicBubble`/`spikeRegularity`/`tailDirection` onto the `BubbleEvent` (the load-bearing one).
- `BubbleDispatcher.tsx` → `BubbleRenderer.tsx` → `<SpeechBubble>` — read off the event, forward on the placement branch.

### 2c. The spoken-shout TAIL (geometry — `organicBubbleGeometry.ts`, `SpeechBubble.tsx`)
**The tail rule (banked):** a shout *bubble* is ALWAYS spoken — `05-emit` only pushes a `kind:"bubble"` event for
`audio.kind === "speech" | "voiceOnly"`, and already sets `tailTarget`. So a spoken spiky shout grows a tail; the
scenic tailless "POW" is the SEPARATE `effects.sfxText` path, never a bubble. No new discriminator needed — only
geometry. Implementation: `spikyControlPoints` now takes a `tail: DownTail | null`; when present, the bottom
outer-spike nearest `tail.center` is relocated straight down to `(tail.center, boxH + SPIKY_TAIL_DROP)` and
elongated past the burst (flanked by the burst's own valleys → count-preserving, 3k+1 holds). `reEncloseSpikyTailed`
scales only the BODY spikes and re-rides the tail at constant aim each pass (the spiky analogue of the smooth
path's `reEncloseTailed` — the tail is never scaled). The consumer (`ShoutBubble`) mirrors the smooth body
verbatim: `resolveDownTail(tailAnchorX ?? boxW/2, boxW)`, resolved against `estimateContentWidth` (the same boxW
the spline is built at, so clamp-space == spline-space). Smooth path + tailless-spiky path proven BYTE-IDENTICAL
(hashes `80894d02` smooth, `2bba2543` tailless-spiky reg-0.4 — unchanged from pre-(V-c)).

---

## 3. THE BANKED LESSONS (Rev AH payload)

### 3a. THE DUAL VERDICT — the sweep proves enclosure, the render proves it READS (both required)
The spiky burst passed 38400 enclosure checks while an early version looked wrong to the eye (wrong spike count,
a horizontal nose on wide boxes); the tail passed every numeric check (deterministic, aimed, 0 pierces) before
the render confirmed it connects to the speaker. **The enclosure sweep judges whether the spline ENCLOSES; the
render judges whether it READS as a starburst / whether the tail connects. They are different verdicts and you
need both.** This is the Rev R/S "every layer's failure looks like success below it" doctrine, now with a
positive structural form: keep BOTH instruments, neither is sufficient.

### 3b. THE NULL-CARRY — the real fixture caught what the standalone harness was blind to
The organic-shout harness (`scripts/render-organic-shout.mjs`) rendered spiky bubbles PERFECTLY for the whole
build — because it calls the geometry directly. The REAL pipeline silently dropped spiky to CSS (the null carry,
§2b) and NO standalone harness could see it, because the gap was in the compiler stages the harness bypasses.
Only the **917 fixture** — real moments through the real content-collections → compiler → `SpeechBubble` —
surfaced it. **The render is the only verdict that catches INTEGRATION gaps (null-carry, detachment) the
enclosure-sweep and the harness are both blind to.**

### 3c. THE FIXTURE IS THE UNIT OF DONE, not the harness (NEW iron rule)
The committed real fixture (`917-fixture-speech-bubble-coverage.md`, 6 bubble types × organic/spiky ×
regularity, rendered end-to-end and committed) is the artifact that proves a cut. The one-off harness is tooling
(it commits separately, to the media vault, never the repo). When the harness and the fixture disagree, the
fixture is the truth, because it exercises the real pipeline.

### 3d. DETACHMENT was the fixture's authoring, not the engine
917's bubbles first rendered detached (floating high above lone speakers in an empty 9×16 frame). The decisive
test was rendering an EXISTING 2-character control fixture (920) — its bubbles glued fine, so `placeBubble` was
not regressed. The fix was authoring 917's speakers `bottom-*` (the way real episodes author glued beats), not
touching `@sa/core`. **Render the control before surgery on a shared subsystem.** (One whole cut avoided.)

---

## 4. INCIDENTS BANKED (process, this cut)

### 4a. A DECLARED type needs the field, not just the value (the gate fail)
First `type-check` after the carry threw `TS2339`/`TS2353` at the resolve consumer and the validate producer:
`'bubble' does not exist on type 'ValidatedMoment'`. `ValidatedMoment` is a DECLARED interface (the validator's
return is checked against it), so adding `bubble:` to the returned object literal is not enough — the field must
exist on the interface. The cast handled the value, not the type. Fix: one edit adding `bubble?` to the
`ValidatedMoment` interface (`validate/types.ts`), proven by a synthetic two-file reproduction that threw the
EXACT two errors before the edit and zero after. **Lesson: when a carried field fails tsc at both producer and
consumer, the field is missing from a DECLARED type, not from the object literal.**

### 4b. The stale download (re-banked from AD/AF — it recurred)
The first `apply-cut-a` run printed 6 edits, not 7 — the operator's `~/Downloads/apply-cut-a.mjs` was the prior
copy without the gate-fix edit, so the same two errors came back unchanged. **Tell: the apply output's edit
count is the OLD count.** Fix was a one-line hand-edit (the marker comment makes the patcher idempotently skip it
later). The structural guard remains: unique artifact names per re-ship, and read the apply confirmation before
believing it landed.

### 4c. STOP asking for files; SHIP code (process)
This cut took several rounds of `grep`/`sed` peeks before shipping. The right cadence: request TIGHT spans, but
once you have the anchors, write the whole patcher and verify it in the sandbox against SYNTHETIC fixtures
carrying the exact pasted anchors (apply + idempotency + transpile) before handing over — don't open another
peek round.

---

## 5. WHAT EXISTS NOW (so a cold start knows the surface)

- **Authoring:** a moment may carry `bubble: { organicBubble?: bool, spikeRegularity?: 0..1, tailDirection?:
  down-left|down-right|up-left|up-right|left|right }`. Validated by content-collections AND the compiler; carried
  to the `BubbleEvent`; consumed by `<SpeechBubble>`.
- **Geometry (`organicBubbleGeometry.ts`, pure/React-free):** `boxOrganicPath({seed, boxW, boxH, edgeStyle,
  spikeRegularity, tail, lean, …})` → `d`; `organicSplineFor({text, maxWidthPx, fontSize, boxHpx, edgeStyle,
  spikeRegularity, tail, lean})` → `{d, boxW}` (the §0.1 seed-wiring in one place). edgeStyle ∈ smooth|spiky|cloud
  (cloud not yet built). Smooth = correlated low-freq harmonics + Catmull; spiky = sharp radial spikes + own
  enclosure (edge-mids/quarters) + optional downward tail spike. Tail via `resolveDownTail(requestedCenter,
  boxW)` → `DownTail{suppressed,center,xL,xR,effW}`, boxW-space clamp + shrink/suppress.
- **Render path (episode):** `md` → content-collections (gate 1) → episode-compiler (02-validate → 03-cross →
  04-resolve → 05-emit) → materialize (Rime TTS + Speechmatics ASR, cached) → Remotion. The renderer reads the
  `stageTimeline` `BubbleEvent`s, NOT `CompiledMoment`. Dispatcher: `BubbleDispatcher.tsx` (filters kind:"bubble",
  computes placement via `placeBubble` from `@sa/core`, inline `BubbleNodeIR` adapter → `BubbleRenderer` →
  `SpeechBubble`). Slide path uses the legacy `Dialogue` via `BubbleAdapter.tsx` (no bubble options; untouched).
- **The fixture:** `content/episodes/917-fixture-speech-bubble-coverage.md` — 12 beats, all 6 types, organic
  on/off A/B, spiky reg 0/0.4/1, speakers `bottom-*`. `make episode-midpoints episode=917-fixture-speech-bubble-coverage
  ratio=9x16` is the acceptance render. Its `actions.json` companion is tracked; the `ir.json` is gitignored.
- **Goldens:** `organicBubbleBody.test.ts` — 31 tests incl. the `(V-c) spiky shout edge` block (single closed
  contour, determinism, spikeRegularity hash term 0≠1, spiky≠smooth, enclosure across fixtures×regularity).
- **Tooling:** `scripts/render-organic-shout.mjs` (the organic-shout render gate; media-vault output; commits
  separately as tooling, NOT part of the cut).

---

## 6. BUILD ORDER — current
✅ (V-0) shadow [`c6523971`] → ✅ (V-a) smooth body [`f5397b8b`] → ✅ (V-b) tail-join [`7d87d6b9`] + lint
[`7a96b7bc`] → ✅ **(V-c) spiky-shout edge + carry + spoken-shout tail [`bce0b30e`, render-verified]** →
**(V-d) variable-length tail [NEXT]** → (V-e) cloud-thought edge + stacked-oval tail. Then the deferred
continuity sweep on the finalized tail. type→shape map: speech = committed-rect / smooth-spline; shout =
spiky-spline (tailed when spoken); thought = cloud.

---

## 7. NEXT — (V-d) variable-length tail
Currently the tail length is fixed (`TAIL_H=46` smooth; `SPIKY_TAIL_DROP = VALLEY_MARGIN+SPIKE_LEN+28` spiky).
The Dredd reference (Rev V) wants tails of varying length so a bubble reaches its speaker across a gap without
colliding. The axis is tail LENGTH (the base center is already aimed via `tailAnchorX`). Per §0.1 it becomes a
seed term with a sibling golden. Likely shape: `resolveDownTail` (or the spiky tail) gains a length parameter
derived from the bubble→speaker gap (from `placeBubble`'s geometry), clamped to a readable range. **Open render
questions (the render decides):** does a longer spiky tail read as a tail or as a stray spike (may need to widen
the base as it lengthens)? does the smooth folded tail stay a clean fold at length? `SPIKY_TAIL_DROP` (+28 past
the burst) is already a one-constant tune if a tail reads too short/long. Build it the established way:
sandbox-verify (geometry diverges by length + encloses + 3k+1 + the eye on a rasterized preview) → idempotent
fail-closed patcher → apply → `lint:ci` + `type-check` → render the fixture → gated commit. The render is the verdict.

## 8. OPEN NOTES (carried, non-blocking)
1. **Scenic tailless spiky shout** (`effects.sfxText`) — whether SFX text routes through spiky geometry is
   UNCONFIRMED; investigate before claiming "scenic spiky" coverage. May be its own small task.
2. **Tail reaches the speaker only partway** across the full-frame gap (it points unmistakably but doesn't bridge
   the whole distance — same as the speech tails). `SPIKY_TAIL_DROP` is the knob; (V-d) variable length is the
   real fix.
3. **Authored `tailDirection`** is carried to the IR but not yet consumed (placement-derived `tailDir` wins);
   revisit if authors need to override geometry.
4. **Harness tail-attach probe** still reads the old CSS-tail position for the in-contour tails (Rev AF §4) —
   re-point it at the lowest spline vertex; bundle with (V-d).
5. The `@sa/render-diagnostics` video-determinism failure remains owned by the render-pipeline owner (Rev S §4).

---

**For master, in one line:** (V-c) is COMMITTED `bce0b30e` and render-verified on the 917 fixture — the spiky
shout edge (authorable `spikeRegularity` 0→1, own edge-mid/quarter enclosure, 0 pierces / 38400) plus the carry
that was its hidden half (the authored `bubble:` block threads content-collections → validate(+`ValidatedMoment`
typed field) → resolve → emit-onto-`BubbleEvent` → dispatcher → `<SpeechBubble>`, fixing the null-carry that
silently dropped every organic/spiky beat to CSS) plus the spoken-shout tail (a bottom spike relocated straight
down to the resolved `tail.center` and re-ridden at constant aim through the reflow; the rule is "a shout bubble
is always spoken, so it's tailed — the scenic POW is the separate sfxText path"); all gates green (`lint:ci` +
type-check + 31 tests; smooth + tailless-spiky byte-identical), staged exactly 13 files no add-A. Three lessons
banked: the DUAL VERDICT (sweep encloses, render reads — both required), the NULL-CARRY the real fixture caught
that the standalone harness was blind to (so THE FIXTURE is the unit of done, not the harness), and detachment
was the fixture's bottom-anchoring not the engine (caught by rendering the 920 control before any @sa/core
surgery). Next is (V-d) variable-length tail.
