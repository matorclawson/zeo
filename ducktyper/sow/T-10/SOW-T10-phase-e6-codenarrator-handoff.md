# SOW — T10 · phase-e6 CodeNarrator + CodeBlock → **Anchored-Element Pacing & Presentation** — STATUS & HANDOFF

> **Rev: post-E6-9 first-render, presentation phase opened.** Continuation brief
> for a fresh session. Read top to bottom before touching the repo. **This
> document supersedes the original T10 §14 / E6 SOW** — where it disagrees with
> the spine spec, this wins. It reflects what is committed and `verify-full`-green
> on the repo, the three latent bugs found and fixed while getting the E6-9
> fixture to render, and the design the operator approved this session after
> eyeballing that first render.
>
> Repo: `sovereignagents-platform`, branch `feat/54-arxiv`, npm workspaces
> (`apps/*`, `packages/*`), zod 4.x (recon pinned `4.3.6`), Node ≥22, macOS,
> operator = riverar (the on-screen character is "Rod" = profrod).
> **Two working checkouts** — `/Users/rodrivera/repos/profrodai/sovereignagents/sovereignagents-platform`
> and `/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform`.
> Media vault `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`.
> Repo-root sentinel = `content-collections.ts`. Breadcrumb = `.sa-applied-tarballs.log`.

---

## 0. What this work is — and what just changed

T10/E6 added a **pedagogical code primitive** to the episode pipeline: an episode
moment can carry a `codeBlock` (syntax-highlighted source, tokenized by Shiki in
the compiler) that reveals in sync with a **generated** narration track. The
CodeNarrator (`05.4-narrate-code`, a two-pass LLM stage) *writes the spoken
script from the code itself* — the author never writes dialogue for these beats —
then the normal Rime (TTS) → Speechmatics (align) path word-times it, and the
`CodeBlockDispatcher` reveals lines against those word timings.

**The E6 spine (E6-1…E6-9) is built and renders end to end.** The `fixture-code-narrated`
episode (id 904) compiles, materializes (real Nebius + Rime + Speechmatics, cached
after first pay), and renders a 137s 9×16 MP4. By the letter of the original SOW,
T10/E6 is "done."

**But the first real render is a dud in four specific ways** (the whole point of a
live end-to-end fixture — see §2.3): the code panel bleeds off both edges and is
laid out horizontally on a vertical canvas; only the narrated lines ever appear so
every code block looks truncated; profrod's speech bubble renders the entire
~600-character generated transcript as a wall of text *over* the code; and the
music stops partway because the bed didn't loop.

**The reframe (operator-approved this session):** these aren't four bugs, they are
one missing layer. The pipeline can *place* an anchored visual and *narrate* it,
but it has no **presentation discipline** — no pacing budget, no caption windowing,
no continuity model for a concept that outlives one scene. Building that layer is
the next phase of work, and it is **not code-specific**: the operator generalized
the "code group" idea to an **anchored-element group** that covers code blocks,
images/source-cards, equations, and text boxes alike (§4). Rendering polish
replaces "it technically renders."

**Net effect:** E6 delivered the spine. The new work (Wave 1 closes the E6-9
acceptance; Wave 2 = the new general **E7 — Anchored-Element Pacing &
Presentation** phase) makes daily, watchable output possible. North star: **~70%
of Kurzgesagt quality, but generatable daily.**

---

## 1. Status at a glance

### E6 — CodeBlock + CodeNarrator spine (shipped this/prior sessions)

| # | Tarball | Status |
|---|---|---|
| E6-1 | `phase-e6-codeblock-ir-schema` + `-ir-beats` | ✅ shipped, green. `CodeBlockVisualEvent`, `TokenLine`, `CodeNarration`, `GridMode` on `CompiledMoment`. |
| — | `phase-e6-ir-audiosource-const` / `-ir-fixture-v7-resync` | ✅ `SCHEMA_VERSION` now **7** (`audioSource` incl. `code-narrator`; fixtures resynced). |
| E6-2 | `phase-e6-codeblock-authoring-schema` (+ `phase-e6-authoring-code-narrated` ×3 lintfixes) | ✅ shipped, green. `codeBlock` authoring + `code-narrated` audio kind + E260–E264. |
| E6-3 | `phase-e6-codeblock-shiki-stage` | ✅ shipped, green. `resolve-code-blocks` tokenize-only stage (no ms). |
| E6-4 | `phase-e6-codeblock-emit` | ✅ shipped, green. `buildCodeBlockVisualEvents` + `gridMode` stamp. |
| E6-5 | `phase-e6-codeblock-core` | ✅ shipped, green. Pure `codeBlockLayout` fold + types (renderer-agnostic). |
| E6-6 | `phase-e6-codeblock-primitive` | ✅ shipped, green. `CodeBlock.tsx` Remotion shell + harness cases. |
| E6-7a | `phase-e6-codeblock-reveal-resolver` | ✅ shipped, green. Pure beats→ms `resolveCodeBlockReveal`. |
| E6-7 | `phase-e6-codeblock-dispatcher` | ✅ shipped, green. `CodeBlockDispatcher` (stable layer, fixed panel). |
| — | `phase-e6-code-narrator` / `-service` / `-stage` + `-narrate-provenance` | ✅ shipped, green. Two-pass `05.4-narrate-code` + `@sa/voice` code-narrator service. |
| — | `phase-e6-codeblock-tests-relocate` | ✅ shipped, green. |
| E6-8 | `phase-e6-jetbrains-mono-font` | ✅ shipped, green. JetBrains Mono NL woff2 + `MonoFont` delay-render gate; ligatures off. |
| E6-9 | `phase-e6-fixture-code-narrated` | ✅ shipped; **renders end-to-end** (id 904). The acceptance eyeball opened Wave 1. |

### This-session fixes (latent bugs surfaced by the first real render)

| Tarball | Status | What |
|---|---|---|
| `phase-e6-emit-audiosource` | ✅ shipped, green | `05-emit` dropped `audioSource` for everything but `"video"`, so code-narrator voice events emitted `audioSource:null` → `05.4` saw 0 code events → crash. Now copies any `audioSource`. |
| `phase-e6-render-bridge-assets` | ✅ shipped, green | `render.mjs` now auto-ensures the `packages/assets/public/{compiled,music,fonts}` → `$SA_MEDIA_ROOT/*` symlink bridges before the audio steps (convention over config; no manual `make link-*`). |
| `phase-e6-music-loop` | ✅ shipped, green | `MusicDispatcher` now passes `loop` to the BGM `SafeAudio` (the bed was cutting to silence at ~90s on a 137s episode). |

`make verify-full` is **green** as of this session.

### Wave 1 — render completion (closes the E6-9 acceptance) — TODO

| # | Tarball | Contents |
|---|---|---|
| i | `phase-e6-codeblock-reveal-allpresent` | DECIDED. Whole code block present from frame 1; narration drives active/dim only (not reveal-from-hidden). |
| ii | `phase-e6-paged-caption` | Windowed/paged speech bubble: only one page (~N lines / ~M words) on screen at a time, advancing with word-timing; consistent bubble size. Kills the wall of text. |
| iii | `phase-e6-anchor-layout` | Vertical panel sizing (narrow + tall, bounded, auto-fit font), deterministic panel rect, and feed that rect into `placeBubble`'s obstacle list so captions avoid the code. |

### Wave 2 — **E7: Anchored-Element Pacing & Presentation** (new, general) — TODO

| # | Tarball | Contents |
|---|---|---|
| iv | `phase-e7-pacing-lint` | Compiler `pacingReport` + `make episode-lint`: per-moment/per-act duration, word count, caption-page count. **Warn-only**, hard-fail only on extreme monologues. The authoring feedback loop. |
| v | `phase-e7-auto-variety` | Compiler stage auto-schedules subtle, *seeded/bounded* visual variety (camera drift, bg palette breathing, occasional pose shift) on long moments. Diverse-but-consistent, never random. Zero authoring. |
| vi | `phase-e7-anchored-group` | The continuity primitive: one anchored element persists across a group of moments while scene dressing + narration change per-moment. Generalizes code → image/equation/text-box. |

---

## 2. What happened this session (context for a fresh Claude)

### 2.1 The render works
First successful `make episode-render episode=fixture-code-narrated`: compile →
materialize (3 code-narrated beats narrated via Nebius, synth via Rime voiceId
`walnut`, aligned via Speechmatics — all cache hits after first pay) → render
(569.5s, 16.6 MB, 9×16 social crf18) → `…/SA_Media/renders/episodes/fixture-code-narrated/fixture-code-narrated_9x16_social.mp4`.
Expected-but-harmless log noise: `[voice-palette] narrator-v1 has 6 unfilled
voiceIds` (nothing routes to narrator — see §11); huge Speechmatics "estimate
drift" % on code-narrated beats (the compile estimate assumes empty text; the
generated narration is long — not a bug); `[BABEL] deoptimised … >500KB` SVG
notes (large character assets — cosmetic).

### 2.2 Three latent bugs fixed (the value of an end-to-end fixture)
1. **register-as-declared-key.** `register` is **not** free text — it is a key in
   the character's `content/definitions/characters/<id>/voice.yaml` `registers:`
   map (E209) / `narrator-palette.yaml` (E305). The fixture initially used
   descriptive strings → hard fail. Fixed by using profrod's declared registers
   (`default`, `explainer`, `reveal`, `warm-cta`, `challenge`).
2. **`05-emit` dropped `audioSource`** for non-`video` audio (shipped:
   `phase-e6-emit-audiosource`).
3. **Missing publicDir asset bridge** — the compiled-voice symlink was never
   created in this checkout, so preflight saw 0/4 clips though they were in the
   vault. Fixed by render.mjs auto-bridging (shipped: `phase-e6-render-bridge-assets`).
   *Lesson reinforced (binding doctrine):* **live bytes win over docs.** The
   bridge installer first anchored on `audio-generate-step`, which appears twice
   in the real `render.mjs` (header comment + section header) though the doc copy
   showed one; the `count == 1` guard correctly aborted. Re-anchored on the unique
   `const irCachePath = …` line. Always anchor on a provably-unique line and guard
   `count == N`.

### 2.3 The E6-9 acceptance eyeball — the four findings (root causes confirmed from live source)
1. **Code truncated.** `codeBlockLayout.ts` `buildLineReveals`: *"Lines covered by
   no cue stay hidden (atMs = Infinity)."* Any source line not inside a narration
   beat's `[from,to]` range never reveals. The Go fixture's closing braces (lines
   4–5) and the fib body (lines 6–8) are in the IR but never shown.
2. **Panel bleeds / not vertical.** `CodeBlock.tsx` is `display:inline-block`,
   `minWidth:480`, fixed `fontSize:28`, **no max-width** → grows to its widest
   line (~1100px) and overflows the 1080-wide frame. `CodeBlockDispatcher` pins it
   `left|right:4%, top:50%` with no width budget.
3. **Bubble wall-of-text over code.** Code-narrated bubble events emit with empty
   `text`; `BubbleDispatcher.bubbleDisplayText` falls back to the paired voice
   event's transcript (a fallback added in T5 for *video* characters). So the full
   ~600-char generated paragraph renders. And `placeBubble` only avoids character
   rects + other bubbles — it has no idea the code panel exists.
4. **Music ends early.** `MusicDispatcher` never passed `loop` (FIXED, §1).

### 2.4 A separate, deeper issue flagged (not yet fixed): beat→line accuracy
The CodeNarrator's generated beats carry line ranges that are roughly
*sequential-by-beat-index*, not semantic. In the fib beat the recursion line is
never even referenced; memoize covers lines 1–8 but the code is 12 lines. This is
why **all-present reveal (Wave 1.i) is the chosen behavior** — it shows correct,
complete code regardless of where the (currently unreliable) spotlight lands. The
beat→line accuracy fix lives in `05.4-narrate-code` and is its own follow-up (§11).

---

## 3. Locked decisions (this session)

Captured so a fresh Claude does not relitigate them:

1. **Code reveal = all-present + highlight/dim.** The whole function is on screen
   from the first frame of its window; narration drives only which line(s) are
   *active* vs *dimmed*. Not progressive reveal-from-hidden. (Rationale: polish,
   and it sidesteps the unreliable generated beat→line numbers — §2.4.)
2. **Captions are paged, like a movie subtitle / SNES textbox.** A bubble shows at
   most one **page** at a time (~N lines / ~M words), advancing with the audio;
   pages **replace**, never accumulate. This makes walls of text structurally
   impossible and keeps every bubble a consistent size.
3. **Presentation parameters stay flexible / render-config, never in the IR.**
   Page size, line count, panel fractions, font targets are render-time knobs.
   **Reason (operator):** a future, separate SOW will render the *same `moments`
   structure* as **social-media carousels** — pure images, no audio — so the
   rendered output differs per target. The IR must stay render-target-agnostic so
   one episode source produces video *or* carousel. Keep this in mind in every
   Wave-1/2 design; do not bake video-specific presentation into the compiler/IR.
4. **Pacing lint is warn-only.** Hard-fail reserved for extreme monologues only.
   Lean on auto-variety for the comfortable-but-longish middle.
5. **Auto-variety is diverse-but-consistent.** Seeded and bounded so it looks
   intentional and varied, never random. Big cuts are reserved for authored
   anchored-groups; everything shorter gets subtle auto-motion.
6. **The "code group" generalizes to an anchored-element group** (§4): code,
   image/source-card, equation, and text box are all "anchored elements" that can
   persist across multiple moments while the scene dressing and narration change.
   One mechanism, one way.
7. **Build order: Wave 1 (i–iii) first, then Wave 2 (iv–vi).** You get a visibly
   better video in one render before investing in the larger pacing system.

---

## 4. The big idea — the **Anchored-Element** model (the generalization)

An **anchored element** is a visual the viewer is meant to study while one or more
characters talk *about* it: a code block (have), an image / source-card (T6 — have),
an equation (notation/KaTeX primitive — exists), or a text box. Today an anchored
element lives on a single moment. The operator's insight: real explanations often
keep one element on screen across **several scenes** — the background changes,
profrod moves or changes pose/outfit, the narration advances — *but the element
itself is one continuous thing and must never be visually torn* (you cannot cut a
function in half, restart an equation, or re-pop an image mid-thought).

**The convention (proposed, "one way"):** ride the existing **`act`** grouping.
Moments already derive an `act` by stripping the `-NN` suffix from the moment id
(`bigfn-01`, `bigfn-02`, `bigfn-03` all belong to act `bigfn`; confirmed in the
fixture IR's `debug.acts`). An **anchored group** = the moments of one act that
share one anchored element:

- The element (e.g. `codeBlock`) is declared **once** for the group (on the first
  member, or promoted to an act-level field — decide in recon, §6/§10).
- Each member moment carries only its own **scene dressing** (scene, camera,
  character position/variant/outfit, background) and its **slice of narration**.
- The renderer keeps **one persistent element instance** across the whole act:
  for code, the all-present panel stays mounted and the highlight continues across
  scene changes; for an equation, the step progression continues; for an image,
  the same sticker persists (optionally re-anchoring to the opposite side when the
  character crosses the frame).
- **Invariant:** the anchored element is never re-mounted, re-popped, or torn
  within a group. This is the *only* sanctioned way to split a long anchored
  concept across scenes. Everything shorter than the pacing budget never splits —
  it gets auto-variety (§5.v) instead.

So the author's rule is dead simple: **write the moment; if the pacing lint says
it is too long, either tighten the script or promote it to an anchored group** (by
giving consecutive moments the same act prefix and the shared element). Never
hand-juggle scenes for pacing.

This is the load-bearing generalization for Wave 2 and the thing most worth getting
right; it is also the seam the future carousel SOW will reuse (one anchored element
across N "slides").

---

## 5. The system Wave 1 + Wave 2 build

**i — All-present code reveal (`phase-e6-codeblock-reveal-allpresent`).** Change
the pure core `codeBlockLayout.ts` `buildLineReveals` so every line is present from
`tMs ≥ 0`; the narration cues drive `active`/`dimmed` only (when `dimPrevious`).
Pure, golden-testable, no IR change. Keep `all-at-once` semantics as the limit case.

**ii — Paged caption (`phase-e6-paged-caption`).** In `BubbleDispatcher`, segment
the display text into pages of a configurable size, pick the active page from
`voiceEvent.wordTimings`, and render only that page. `placeBubble` already does
dynamic shape optimization (`findBestDimensions` targets a landscape aspect), so
feeding it one short page fixes bubble *shape* for free; `wordDrivenReveal` already
maps `relMs → fraction`, so paging is "which page is the active fraction in." For
code-narrated beats this becomes a compact, consistent bottom-caption so the code
owns the frame. **Page size / line count are render config (decision 3).**

**iii — Anchor layout + caption avoidance (`phase-e6-anchor-layout`).** Bound the
`CodeBlock` panel to a target fraction of the frame, auto-fit the font, let it grow
tall (vertical). Introduce a single source-of-truth `anchorPanelRect(panel,
canvasW, canvasH, fractions)` helper used by **both** `CodeBlockDispatcher` (to
size/place the panel) and `BubbleDispatcher` (to push the panel rect into
`placeBubble`'s `otherBubbleRects` obstacle list, so captions dodge it). Starting
split to tune: code ≈ 58% width / 80% height; character + caption in the rest.

**iv — Pacing lint (`phase-e7-pacing-lint`).** Compiler emits a `pacingReport`
(per-moment + per-act: real post-materialize duration, word count, caption-page
count, anchored-element line/step count). `make episode-lint episode=X` prints it;
**warns** past a comfort budget (~10–12s/dressing), **hard-fails** only on the
absurd (≥~45s single moment). Runs coarse at compile (word estimate) and precise
post-materialize. This is what lets an authoring Claude iterate a `.md` *before*
spending ~9.5 min on a render.

**v — Auto-variety (`phase-e7-auto-variety`).** A deterministic compiler stage adds
subtle motion to long moments: slow camera drift, background palette breathing,
occasional pose shift — seeded by moment id, bounded in magnitude, never touching
the anchored element or caption. Diverse-but-consistent.

**vi — Anchored group (`phase-e7-anchored-group`).** The §4 model: shared element
across an act, persistent instance, continuity invariant, generalized across
element types. Biggest unit; last.

---

## 6. Build sequencing & rationale

Wave 1 first (i → ii → iii): each is independently shippable and verifiable, and
together they produce a visibly correct render in **one** pass — fixing reveal,
text, layout, and (already) music. ii and iii are coupled (the caption must know
the panel rect), so ship ii then iii. Wave 2 (iv → v → vi) is the larger,
general investment, better validated once the visuals are right and the fixture
looks good. vi depends on the pacing concepts in iv and is the riskiest, so it goes
last. Each tarball: faithful sandbox fixtures from REAL bytes → `tsc --strict` →
typed eslint (cognitive-complexity ≤15, no-duplicate-string threshold 3,
no-unnecessary-assertion) → runtime/golden proof → clean-room
install/verify/idempotent → `present_files`. Operator runs `verify-full` + one
render at the end of Wave 1.

**Recon to pin before each tarball** (live bytes, per doctrine):
- ii/iii: `BubbleRenderer` (in `@sa/comic-primitives`) — does it accept a maxWidth
  / page already? `characterStatesAt` + `resolveCharacterAnchorPx` coordinate space.
- iii: re-confirm `CodeBlockDispatcher` + `CodeBlock.tsx` live bytes haven't drifted.
- iv: where the materialized durations land (`05.8-retime`) and the cleanest place
  to attach a report; the `make` target convention (mirror `episode-render`).
- v: the camera/background event vocabulary (`environment`, `camera`, `state`
  StageEvents) and how `characterStates` reads pose/variant.
- vi: **how `act` is derived and whether `codeBlock` can be promoted to act-level**;
  whether `CodeBlockDispatcher`'s per-event `<Sequence>` can be made to span an act
  without re-mounting. This is the key unknown.

---

## 7. Binding as-built contracts (grounded this session; reuse, do not re-derive)

- **IR:** `SCHEMA_VERSION = 7` (`packages/episode-ir/src/constants.ts`).
  `StageEventSchema` is a flat `z.discriminatedUnion("kind", […])`;
  `CodeBlockVisualEventSchema` (`kind:"codeBlockVisual"`) carries `lines:
  TokenLine[]`, `mode` (`annotated|diff`), `theme` (`vitesse-dark|vitesse-light`),
  `panel` (`left|right`), `dimPrevious`, `skipLines?`, `narrations?` ({text|anchor,
  lines:[from,to]}), `durationMs`, + base (`startMs`, `momentId`, `sourceLine?`).
  `VoiceEventSchema` carries `wordTimings: {word,startMs,endMs}[]` + `momentId` +
  `audioSource` (incl. `"code-narrator"`). `AudioSourceSchema` includes
  `code-narrator`. `CompiledMoment` carries `gridMode` (`default|3x2`). Moments
  carry `act` (derived by stripping `-NN` from id; `MOMENT_ID_PATTERN =
  /^[a-z]+(-[a-z]+)*-\d{2}$/`).
- **Pure layout core** (`packages/episode-visuals/src/codeblocks/`):
  `codeBlockLayout.ts` (`buildLineReveals` → per-line reveal map; **uncovered lines
  = Infinity = hidden** ← the i fix target), `codeBlockTypes.ts`,
  `codeBlockReveal.ts` (`resolveCodeBlockReveal`, beats→ms). Renderer-agnostic,
  zero remotion/react. `CodeBlock.tsx` is the thin Remotion shell
  (`inline-block`, `minWidth:480`, fixed `fontSize:28`, no max-width ← the iii
  target; `MONO_FONT_STACK` prefers JetBrains Mono NL, ligatures off via
  `fontFeatureSettings`). `index.ts` is `export {}` — code stays behind its own
  import path; do not re-export from the barrel.
- **Dispatchers** (`packages/comic-episodes/src/dispatchers/`):
  `CodeBlockDispatcher.tsx` — stable overlay layer, `zIndex:72`, per-event
  `<Sequence>`, `PANEL_STYLE` pins `left|right:4%, top:50%`. `BubbleDispatcher.tsx`
  — `bubbleDisplayText` falls back to `voiceEvent.text` when bubble text empty (the
  ii wall-of-text cause); calls `placeBubble(d, speakerRect, allCharRects,
  otherBubbleRects, canvasW, canvasH, fontSize)` — **`otherBubbleRects` is the
  obstacle list** the iii panel rect feeds into. `MusicDispatcher.tsx` — now loops
  the BGM `SafeAudio` (`T10-bgm-loop`).
- **placeBubble** (`packages/core/src/bubblePlacementUtils.ts`):
  `findBestDimensions` optimizes (fontSize, maxW) for `TARGET_ASPECT = 1.8`;
  scores candidates against speaker/char/other-bubble overlap + offscreen;
  `W.bubbleOverlap = 800`. Feeding it one short page (ii) + the panel rect (iii) is
  the whole fix.
- **SafeAudio** (`packages/render-remotion/src/SafeAudio.tsx`): null-safe `<Audio>`
  wrapper; already supports `loop`, `volume` (number | fn), `playbackRate`.
- **Render entry** (`packages/comic-episodes/src/render/render.mjs`): auto-bridges
  `packages/assets/public/{compiled,music,fonts}` → `$SA_MEDIA_ROOT/*` via
  `ensureAssetBridge` before audio steps (idempotent, never clobbers a real dir).
  `preflight-audio.mjs` checks the public bridge. publicDir =
  `Config.setPublicDir(path.resolve(process.cwd(),"..","assets","public"))`.
- **Voice/narrator:** profrod registers (`content/definitions/characters/profrod/voice.yaml`):
  `default`, `explainer`, `reveal`, `warm-cta`, `challenge`; voiceId `walnut` (Rime).
  `content/definitions/voices/narrator-palette.yaml` registers are **all
  `TODO-fill-after-audition`** → the narrator path (E305) is unusable until a real
  audition is recorded; code-narrated supports `speaker: narrator` but every fixture
  beat uses profrod. CODE_BLOCK_LANGS (`packages/episode-ir/src/constants.ts`):
  typescript, tsx, javascript, jsx, python, rust, go, bash, json, yaml, sql, diff
  (E263 otherwise). CHARACTER_IDS: mator, profrod, quackster, rod.
- **Two-phase compile** (binding, the reason for render-time reveal resolution):
  `compile()` (stages 01–05) emits voice events with **empty** `wordTimings`; the
  materialize stages (`05.4-narrate-code`, `05.5-translate`, `05.6-synth`,
  `05.65-extract-video-audio`, `05.7-align`, `05.8-retime`) run **after** and mutate
  the IR. The compiler cannot resolve anchors→ms; the dispatcher does it at render.

---

## 8. Doctrine & installer contract (BINDING — reuse exactly)

Doctrine: **Grep First / Sandbox proves mechanics / live bytes win over docs /
When in doubt, ASK.** Every change ships as a `.tar.gz` patch tarball, never loose
edits:

```
<name>/
  README.md  install.sh  verify.sh        # at ROOT
  payload/
    files/<repo-mirrored-paths>            # verbatim NEW files
    lib/apply_*.py                         # one stdlib edit-script per edited file
```

- **install.sh:** `set -euo pipefail`; TTY colors; `--check` / `--repo DIR` /
  `--help`; `find_root` walks up for `content-collections.ts`; preflight `grep -qF`
  fail-loud; `.bak` on first touch (kept on real edit, restored on failure);
  breadcrumb appended once to `.sa-applied-tarballs.log` as
  `<iso8601-utc>\t<name>\t<short-sha|nogit>` (dedup by `\t<name>\t`).
- **apply_*.py:** pure stdlib, **no regex in edit logic** — exact-string anchors,
  **`count == 1`** (fail loud otherwise — this caught the `audio-generate-step`
  ambiguity this session), POST-sentinel idempotency skip, `fail()`→`exit 3`,
  POST-verify the change took, JSON stays valid JSON, indent-robust inserts.
  **Anchor only on provably-unique lines.**
- **verify.sh:** `set -uo pipefail`; `--repo`; independent `grep -qF` assertions
  incl. negative checks; `FAILS` counter; exit 0 iff 0; LIVE GATE (typecheck /
  lint:ci / test per touched workspace, guarded by `command -v npm && [ -d
  node_modules ]`).
- **Content files** (fixtures): update-in-place — marker present + bytes differ →
  update with `.bak`; identical → skip; foreign (no marker) → fail.
- **Deterministic packaging:** `tar --sort=name --mtime='UTC 2020-01-01'
  --owner=0 --group=0 --numeric-owner -czf`.
- **Substring trap:** never anchor on a bare component name (`OverlayDispatcher` ⊂
  `VideoOverlayDispatcher`); full unique line/block only.
- **Parallel track:** `phase-ms-*` (episode-materializer align/extract/retime) edits
  some of the same files; preflights must fail loud on drift.
- Real-repo tsconfig is **strict:true only**; `lint:ci = ESLINT_STRICT=1 eslint .
  --max-warnings=0` (sonarjs/no-duplicate-string fires on 3+ ≥~10-char literals;
  cognitive-complexity ≤15). Sandbox proves with `tsc` strict + type-aware eslint;
  for TSX, esbuild parses (proved the music-loop edit this session); the operator's
  `verify-full` proves reality.

---

## 9. Operator environment quirks (learned the hard way)

- **`find` is aliased to `fd`** — use `/usr/bin/find` in diagnostic blocks.
- **Compound shell blocks** with stray leaked text → zsh `parse error near '\n'`
  and the WHOLE block silently no-ops. Run `git log` / `git status` as **separate**
  pastes (a blank result usually means the block didn't run, not an empty repo).
- **`set -u` + one-line `local a="$1" b="$DIR/$a"`** trips "unbound variable" —
  split `local` onto separate lines.
- **`make … | grep` under `pipefail`** when make exits non-zero masks a passing
  grep — capture to a var first.
- Operator likes **recon-to-/tmp** (sed/grep piped to `/tmp/*.txt`, pasted back).
  Have them paste inline sections **and** upload the file; sanity-check freshness.
- **Two checkouts** (`/Users/rodrivera/repos` and `/Volumes/RodStorage`). Renders
  have run from both; both currently carry the bridge + music-loop fixes. Don't
  assume which is "the" repo — the installer's `find_root` handles either.

---

## 10. Open questions / decisions still needed

- **Anchored-group authoring shape (gates vi).** Is the shared element declared on
  the first moment of the act, or promoted to an act-level field? Can
  `CodeBlockDispatcher` span an act without re-mounting (one `<Sequence>` across
  the group)? Recon `act` derivation + dispatcher windowing before designing vi.
- **Equation / text-box as anchored elements.** The notation/KaTeX primitive exists
  (E6-0 recon); confirm its render path before generalizing the group to it.
  Source-card (T6) is already an anchored visual — fold it in.
- **Pacing thresholds (iv).** Confirm the comfort budget (~10–12s/dressing) and the
  hard-fail cap (~45s) once the lint exists and the operator sees real numbers.
- **Caption page size default (ii).** Start ~2 lines / ~12 words; keep configurable
  (decision 3). The carousel SOW will pick its own.

---

## 11. Deferred / out of scope (flagged, not blocking)

- **Beat→line accuracy in `05.4-narrate-code`** (§2.4). Generated beat line ranges
  are sequential-by-index, not semantic; with all-present reveal the *highlight*
  can land on the wrong line. Highest-value correctness follow-up; its own piece.
- **Narrator audition** — fill real Rime voiceIds in `narrator-palette.yaml` (human
  task; do NOT fabricate voiceIds). Until then narrator path (E305) is unusable; the
  "6 unfilled voiceIds" render warning is harmless noise. Once done, fixture beat 02
  can flip `speaker: profrod → narrator` (one line).
- **Right-panel character mirror.** On `position:right` beats profrod's sprite is
  flipped and the "Rod" label reads backwards even with IR `flip:false` (looks like
  auto-face-inward also mirroring the label). Pre-existing, outside E6; confirm
  whether to fix when touching layout (iii).
- **`focus` / `lang` enrichment.** Authored `focus` is captured through
  authoring→validate→resolve but the compiled `codeBlockVisual` doesn't carry it;
  `05.4` passes neutral lang. Inert until wired.
- **Social-media carousel renderer** — a *separate* SOW. Same `moments` structure,
  image-only output. Keep the IR render-target-agnostic now (decision 3) so it drops
  in later.
- **Camera-aware split-screen/grid placement** for the anchor panel (beyond
  fixed-fraction) — later.

---

## 12. Gates

- The real bar is the **workspace** gate, not per-package green:
  `make verify-full` (clean + install + brand + tokens + content-gen +
  prisma-generate + verify[hygiene + lint:ci + typecheck + test +
  viz-discovery-audit + verify-variant-coverage] + build) **plus** an actual
  `make episode-render episode=fixture-code-narrated` exercising the runtime path.
- `make verify-full` is **green** as of this session.
- Per-package green HIDES cross-package breakage (the `@sa/image` exports bug in T6
  is the cautionary tale).

---

## 13. Immediate next actions for a fresh Claude

1. Confirm state (separate pastes): `git log --oneline -15`, `git status`,
   `grep -c . .sa-applied-tarballs.log`. Sweep stray `.bak`:
   `/usr/bin/find packages content -name '*.bak' -delete` (do not commit).
2. **Ship Wave 1 in order**, each sandbox-proven then operator-applied + one render
   at the end of the wave:
   - i `phase-e6-codeblock-reveal-allpresent` (pure core; golden tests) — ready now.
   - ii `phase-e6-paged-caption` (recon `BubbleRenderer` first).
   - iii `phase-e6-anchor-layout` (`anchorPanelRect` helper → both dispatchers +
     `placeBubble` obstacle).
3. Operator renders `fixture-code-narrated` once after iii; eyeball: complete code,
   vertical panel, paged caption clear of the code, unbroken music.
4. **Then Wave 2 (E7)**, one tarball at a time: iv `phase-e7-pacing-lint` →
   v `phase-e7-auto-variety` → vi `phase-e7-anchored-group` (recon §10 first).
5. Keep the carousel-future constraint (decision 3) and the anchored-element
   generalization (§4) front-of-mind in every design.

*End — T10 phase-e6 → E7 handoff. Single source of truth as of this session;
supersedes the prior T10/E6 spine SOW.*
