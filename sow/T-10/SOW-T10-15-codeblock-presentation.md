# SOW — T10 · §15 — Code-Block Presentation: Wave-1 as-built & Wave-2 plan

**Status:** As-built handoff. Wave 1 (presentation polish) is **shipped and eyeball-passing** on episode 904 (`fixture-code-narrated`) across both checkouts; Wave 2 (three tarballs) is **specced, not built**. This section is written so a Claude arriving on either the presentation track (§15) or the content track (§14, `CodeNarrator`) has the real current state, not inference.

**Relationship to the other T10 docs:**
- **`phase-e6-code-block` SOW (Rev 1/2)** — the spine + primitive + dispatcher + grid + font + fixture (E6-0…E6-9). That chain is **substantially built and rendering**: episode 904 compiles and renders code panels with characters, bubbles, and reveal. §15 is the *presentation polish* layered on top of that working render.
- **`CodeNarrator` §14 (Rev A/B)** — the *content* pipeline that generates the didactic beats from code (two-pass: explain → deliver). §15 *consumes* the output of that track (the `narrations[]` beats) and is otherwise orthogonal. The two tracks meet at exactly two seams — the dispatcher and the fixture — called out in §15.7.

**Governing doctrine:** SOW Rev 21 §I (Grep First / File Set First / Sandbox proves mechanics / live bytes win over docs / When in doubt, ASK) and §V (tarball installer contract). §15.3 adds five hard-won amendments to the installer/verify doctrine that **every future tarball should adopt**.

**Recon basis (grounded, not inferred):** five eyeball rounds on the real rendered episode 904; the operator's live-gate runs on both checkouts (`/Users/rodrivera/…` and `/Volumes/RodStorage/…`, branch `feat/54-arxiv`); the operator-pasted bytes of `@sa/core/bubblePlacementUtils.ts` and `@sa/comic-primitives/SpeechBubble.tsx`; the shipped E6 spine + the presentation tarballs listed in §15.1.

---

## 15.0 Map of the whole T10 code-block effort (orient here first)

Three tracks run under T10's code-block umbrella. Keep them distinct or they collide:

| Track | Owns | Doc | State |
|---|---|---|---|
| **Spine** | IR schema, authoring, Shiki tokenize, emit, the pure `codeBlockLayout` core, the `CodeBlock` primitive | `phase-e6-code-block` Rev 2 | E6-1…E6-6 built & rendering |
| **Content** (`CodeNarrator`) | generating didactic beats from code (two-pass explain→deliver), the `05.4-narrate-code` stage, beat→ms resolution | §14 Rev B | E6-1′/E6-3.5a shipped; E6-2′, E6-3.5b, beat→ms half of E6-7 **not built** |
| **Presentation** (this doc) | how the code panel + character + bubble are laid out on screen, font legibility, reveal *feel*, pacing | §15 | **Wave 1 shipped**; Wave 2 specced |

**The boundary that matters:** the IR is **presentation-neutral**. Everything §15 does lives in the renderer (the dispatchers + the pure layout cores in `@sa/episode-visuals/code` + the bubble primitive). No §15 decision (grid choice, font, cell math, reveal feel) is allowed to leak into the IR. This is the same discipline §14 keeps (beats carry `{text, lines}`, never ms) and the same seam `phase-r` needs. If a presentation change tempts you to add an IR field, that is the signal to stop.

---

## 15.1 What shipped in Wave 1 (as-built)

Wave 1 took episode 904 from "70% there, not shareable" (eyeball-3: huge empty panel, ~7px pale font on mobile, bubble clipping the code) to shareable. Tarballs, in order, each green on its own (`.sa-applied-tarballs.log` breadcrumb per the §V convention):

| Tarball | What it did |
|---|---|
| `phase-e6-music-loop` | bed-music loop over the episode |
| `phase-e6-codeblock-reveal-allpresent` | **reveal model decision** (§15.2): show all lines, highlight/dim the active beat — not progressive line-appear |
| `phase-e6-paged-caption` | paged hard-cut typewriter captions, `captionMaxWords 12` |
| `phase-e6-anchor-layout` | first anchored code-panel geometry + the explicit `codeblocks/index.ts` barrel + `CodeBlockProps` budget |
| `phase-e6-anchor-fit` | fixed FLASH (panel used voice window, not the stale 800 ms `durationMs`), header overlap, and tiny-panel |
| **`phase-e6-grid`** | **the dynamic grid** — the headline of Wave 1 (below) |

### The dynamic grid (`phase-e6-grid`) — the mechanism

Convention over configuration: the renderer picks the layout **per beat**, by whether the code reads legibly at ⅔ width.

- **TALL (3×2)** — code ~⅔ width pinned to its authored side; character at the bottom of the free column; **bubble above the character, tail down, bottom-aligned just above them.** Chosen when the fitted font ≥ `LEGIBLE_FLOOR_PX` (26). Example: the python `fib` beat → 29 px.
- **WIDE (2×3)** — code full-width across the top rows; character in the bottom row on its side; **bubble beside the character with a sideways tail.** Chosen when long lines need the full width. Example: memoize / rust-diff / go beats → 24–29 px (≈ double the old ⅔-width fit).

Both the layout choice, the shrink-wrapped panel rect, and the bubble's cell come from **one pure function pair** (`codeGridLayout` / `codeBubbleCell` in `codePanelLayout.ts`), so the box the code renders into and the box the bubble must avoid can never drift apart.

**Architecture invariant — no font crosses the module boundary.** `codeGridLayout`'s chrome/gutter/aspect constants are aligned to `CodeBlock`'s *real* render metrics, so `CodeBlock` recovers the identical font from the shrink-wrapped rect via its existing fit. There is **no `fontPx` prop** and there must never be one. Round-trip verified: python→29, memoize→24.

**Liveness tracks the voice window, not `durationMs`.** The code-panel obstacle and the bubble cell are gated on the moment's **voice window** (`voiceEndForMoment`; `windowEnd = voiceEnd ?? e.startMs + e.durationMs`), because `codeBlockVisual.durationMs` is a stale 800 ms placeholder for code beats (§15.5). This was the root cause of the eyeball-3 bubble overlap (the old obstacle expired 0.8 s into the beat).

### Files the presentation track owns (grep targets)

Owned whole-file (drift-guarded on `T10-anchor` | `T10-grid`):
- `packages/episode-visuals/src/codeblocks/codePanelLayout.ts` — `codeGridLayout`, `codeBubbleCell`, `anchorPanelRect`, `fitCodeFontPx`, `codeContentCols`, the `PanelFractions`/`CodeGridLayout`/`BubbleCell` types. Sentinel `T10-grid`.
- `packages/episode-visuals/tests/unit/codePanelLayout.test.ts` — 13 goldens. Sentinel `T10-grid`.
- `packages/episode-visuals/src/codeblocks/CodeBlock.tsx` — dim 0.55, fit band 22–44, base weight 500, gutter `String(lineCount).length + 1`.
- `packages/comic-episodes/src/dispatchers/CodeBlockDispatcher.tsx` — positions via `codeGridLayout(...).panel`.
- `packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx` — `liveCodePanel` (voice-window), `codeBubbleCell`, passes the cell to `placeBubble`.

Anchored apply-scripts (count==1, transactional, sentinel `T10-grid-cell`):
- `@sa/core/src/bubblePlacementUtils.ts` — `placeBubble` gains an optional `cell` param + `placeInCell` (down-tail **bottom-aligns** so the bubble sits just above the speaker; this was the eyeball-4 fix). Plus `TailDir` widened with `"left"`/`"right"`.
- `@sa/comic-primitives/src/SpeechBubble.tsx` — side-tail render extracted into a single `resolveTail` helper (keeps `SpeechBubbleInner` cognitive-complexity ≤ 15).
- `packages/episode-visuals/src/codeblocks/index.ts` (barrel) — re-export `codeGridLayout`/`codeBubbleCell`/`CodeGridLayout`/`CodeGridMode`/`BubbleCell` (sentinel: presence of `codeGridLayout`).

### Eyeball history (the feedback loop that shaped it)

- **eyeball-3** → "70%, not shareable": empty void, pale ~7 px font, bubble overlap. Drove the whole grid.
- **eyeball-4** → wide layout correct; **tall layout had a comical vertical gap** (bubble pinned to row 1, character in row 3, tail stretched across an empty row 2). Root cause: `placeInCell` top-aligned the down-tail bubble inside a region spanning the whole column. Fix: bottom-align (`y = clampY(region.y + region.h - h)`) so the bubble sits just above the character. Verified numerically (bubble bottom 1212 px, 28 px above the character at 1240).
- **eyeball-5** → "it worked and now it looks good." Wave 1 closed.

---

## 15.2 Decisions locked (presentation)

1. **Dynamic grid, convention over configuration.** Renderer picks tall vs wide per beat; no authoring knob. Legibility floor 26 px; font band 22–44.
2. **Reveal = all-present + highlight/dim the active beat**, *not* progressive line-appear. Eyeball-driven (the operator loved the highlight/dim cue). **Consequence for §14:** the all-present model *sidesteps* precise per-beat line-reveal timing — beats drive **highlight**, not appearance. The §14 beat→ms resolution still matters for *which* beat is active (highlight) and for caption sync, but a mis-timed beat degrades to "wrong line highlighted," not "line missing." Lower-stakes than §14 Rev B assumes; see §15.7.
3. **Presentation params are RENDER CONFIG, never IR.** The grid choice, fonts, cell geometry all live in the renderer. The IR stays presentation-neutral. Non-negotiable (aligns with §14 and `phase-r`).
4. **No font crosses the module boundary** (the recover-from-rect invariant in §15.1). No `fontPx` prop, ever.
5. **Bubble owns a cell from the same layout.** `codeBubbleCell` returns `{region, tail}`; tall→above (tail down, bottom-aligned), wide→beside (sideways tail). The bubble can never overlap the code because both come from one function.
6. **Liveness = voice window**, not `codeBlockVisual.durationMs`.

---

## 15.3 Doctrine amendments (adopt these in every future tarball)

These cost real round-trips this wave; bake them in.

1. **The live gate is the only real check.** Stubs and sandboxes mask cross-package failures. Two slipped past a clean stub-typecheck and were caught only by the operator's `verify.sh` live gate: (a) the `codeblocks/index.ts` barrel used an *explicit* named-export list, so the new grid symbols weren't re-exported even though the source file exported them — downstream typecheck failed with `TS2305`, and the 23 `no-unsafe-*` lint errors were a *consequence* (unresolved import → `error` type); (b) `SpeechBubbleInner` blew the cognitive-complexity budget (24 > 15). `verify.sh` must run typecheck / lint:ci / test **per touched workspace**, guarded by `command -v npm && [ -d node_modules ]`. If you can't run it, say so explicitly.
2. **eslint `--cache` masks cross-file *type* changes.** It keys on each file's own hash/mtime and does not track cross-file type dependencies, so a barrel/type fix leaves stale `unsafe-*` results cached against unchanged importers. `verify.sh` now `rm -rf $ROOT/node_modules/.cache/eslint` before the live gate. **Corollary:** clearing the cache also surfaces *pre-existing* errors the cache had been masking (this wave: a `no-unnecessary-type-assertion` in `NotationDispatcher.tsx`, a file we never touched). A "new" lint failure after a cache clear may be pre-existing and out of scope — diagnose before owning it.
3. **Self-heal install for corrected same-named tarballs.** Plain sentinel-idempotency makes a corrected re-issue *skip* (the sentinel is already present), so the fix never lands. Pattern: `run_apply` takes a per-target **fresh-marker**; if the sentinel is present but the fresh-marker is absent, an older build is on disk → restore the pristine `.bak` and re-apply. This let the operator re-run `install.sh` with no manual revert. (Used here for the `resolveTail` SpeechBubble and the bottom-align `placeBubble`.)
4. **`.bak` is the pristine first-touch original** and `backup_once` never overwrites it, so it survives revert→reapply and is the substrate for self-heal. Ship a `revert.sh` too (restore every `.bak`, drop the breadcrumb) for full rollback.
5. **A whole class of bug is invisible to typecheck/lint/goldens** — spatial collisions like the tall-mode gap. Only an eyeball or a *cell-claim* check catches them. That is the entire motivation for Wave-2 (iv).

Plus the unchanged staples: deterministic pack (`tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner`); exact-string anchors with `count==1` + POST-verify, no regex; sentinels that aren't substrings of existing identifiers.

---

## 15.4 Current standing

- **Green** across `@sa/core`, `@sa/comic-primitives`, `@sa/episode-visuals`, `@sa/comic-episodes` (typecheck / lint:ci / test) on both checkouts; `make verify-full` passed.
- Episode 904 renders: dynamic tall/wide grid, legible mobile font, bubble in its own cell, highlight/dim of the active beat, paged captions, music loop.
- The one out-of-scope lint finding (`NotationDispatcher.tsx` `no-unnecessary-type-assertion`, auto-fixable) is pre-existing and belongs to whatever track owns that file — flagged, not folded in.

---

## 15.5 Deferred / flagged (do not silently absorb)

- **★ `codeBlockVisual.durationMs` is an 800 ms placeholder for code beats** — `apply_emit.py:83` stamps it from compile-time timing and it's never back-patched post-materialize. The presentation track sidesteps it everywhere via the voice window. **Owned by the materializer / `CodeNarrator` track** (`phase-ms-*` / §14 `05.4-narrate-code`). Wave-2 (iv) *wants* real durations — see §15.6.a for how to stay correct without waiting on the back-patch.
- **Right-panel character mirror** — characters authored on `position: right` render their label mirrored ("boЯ"). Visible in the tall python beat (image 3). Deferred; cosmetic.
- **Beat→line accuracy in `05.4-narrate-code`** — the all-present reveal model (§15.2 #2) sidesteps it, but §14's per-beat highlight still wants accurate `lines`.
- **`narrator-palette.yaml` voiceIds** — TODO; do not fabricate.
- **`phase-ms-*` owns `episode-materializer` — do not touch from a presentation tarball.**

---

## 15.6 Wave 2 — three tarballs (specced, recon-gate each before cutting)

Recommended order **iv → v → vi**: iv locks in the win and is lowest-risk (it reuses the cell math already shipped); v is independent visual upside; vi is the most IR-involved and benefits from §14's beat work landing first.

### 15.6.a `phase-e7-pacing-lint` — turn the eyeball passes into a gate

**Goal.** The tall-gap bug (eyeball-4) was invisible to every automated check and needed a human eyeball. This tarball makes that class of bug fail a gate.

Two pieces:
1. **`pacingReport`** — a pure report over the compiled timeline: per moment/beat, the duration, words-per-second, code-line count, and font px. Surfaces pacing problems (a beat too fast to read, a panel too dense) as data, not vibes.
2. **`make episode-lint` (warn-only)** running the report **plus a GRID-COLLISION lint**: feed each presentation element (code panel, character, bubble) through the *existing* `codeGridLayout`/`codeBubbleCell` to get its claimed cell, then assert on a 3×3 claim grid — (a) no two elements claim the same cell, and (b) **no tail crosses an unclaimed gap** (exactly the tall-gap signature). This is a **pure function check** over the layout outputs — no render, golden-testable — which is the point: it would have caught eyeball-4 in CI.

**Recon (gate before cutting):** where the Makefile defines lint targets; how to read per-moment duration *correctly* (see dependency below); the exact `codeGridLayout`/`codeBubbleCell` signatures (already in `codePanelLayout.ts` — reuse, don't reinvent — they are the source of truth for cell claims).

**Dependency / the durationMs trap.** Pacing numbers for code beats are wrong if read from the 800 ms placeholder (§15.5). **Recommendation: read the voice-window duration the presentation already trusts** (`voiceEndForMoment`, the same source `BubbleDispatcher` uses), so pacing-lint is correct *today* without waiting on the materializer back-patch — and gets strictly better when `durationMs` is fixed. Do **not** block iv on the back-patch.

**Acceptance:** the collision lint flags a synthetic tall-gap fixture and passes the shipped episode 904; `make episode-lint` is warn-only (never blocks a build); pure-function goldens for the cell-claim check.

### 15.6.b `phase-e7-auto-variety` — seeded camera / background / pose drift

**Goal.** Every beat currently frames Rod in the same spot, same pose (visible across the screenshots). Introduce **deterministic, seeded** drift in camera framing, background, and character pose so beats don't look identical — the move from "correct" toward the Kurzgesagt feel.

**Constraints.** (1) **Deterministic** — seed from `momentId`/beat index so renders stay byte-reproducible (font/render determinism is a standing concern; see the `phase-r` SOW). (2) **Variety lives *within* the grid's slots** — it perturbs camera/bg/pose inside the cell the grid already assigns; it must never move the code panel or bubble out of legibility. Auto-variety is strictly downstream of the grid.

**Recon:** where camera, background, and character pose are set per moment (the placement resolver, `EpisodeComposition`, the character dispatcher); which knobs are safe to vary; confirm the seed source is stable across recompiles.

**Acceptance:** consecutive beats visibly differ in framing/pose; re-render is byte-identical; the code panel and bubble cells are untouched (legibility preserved).

### 15.6.c `phase-e7-anchored-group` — declare a code panel once per act

**Goal.** Let an author **declare a `codeBlock` once on an act's first moment** and have it persist (anchored) across the act's beats, instead of re-declaring it per moment. This is the bridge to multi-beat code explanation: one panel, many narration beats walking it — and it is where §15 and §14 most converge (the beats are §14's narration; the anchored panel is what they explain).

**Recon (gate hardest — this is the only Wave-2 item that may touch the IR/authoring surface):** how moments group into acts; whether the IR already has an act/group concept; how to carry a panel across moments without re-emitting it per moment (a group-level element vs the current per-moment `codeBlockVisual` event). **If it needs an IR field, stop and confirm** — that crosses the §15.0 boundary and must be coordinated with the spine + §14 (and a `SCHEMA_VERSION` bump, which invalidates cached IR).

**Acceptance:** an act-spanning code panel declared once renders across its beats with the grid + highlight intact; the authoring convention is documented; no per-moment re-declaration required.

---

## 15.7 Relationship to the §14 `CodeNarrator` track (the two shared seams)

§15 (presentation) and §14 (content) are orthogonal except at two points. State them so neither track surprises the other:

1. **The dispatcher (E6-7).** §14 Rev B lists E6-7 as owning *both* "beat→ms resolution" *and* "grid/panel/mount." **In the as-built repo those are two halves with different owners:** the **grid/panel/bubble layout** half is **built and shipped by §15** (`CodeBlockDispatcher` + `BubbleDispatcher` + the layout cores). The **beat→ms resolution** half (subsequence-matching beat words against `wordTimings`) is **§14's and is not built.** A Claude implementing §14's E6-7 should expect the dispatcher to already exist and be wired for grid/bubble — they are adding beat→ms resolution *into* a working dispatcher, not building it from scratch.

2. **The reveal model softens §14's timing stakes.** §15 decision #2 (all-present + highlight/dim, not progressive reveal) means a mis-timed beat highlights the wrong lines for a moment — it does **not** make lines appear/disappear wrongly. So §14's beat→ms accuracy drives *highlight* and *caption sync*, not *visibility*. The ±1-frame acceptance in §14 is still worth keeping, but a miss degrades gracefully (wrong highlight, self-corrects on the next beat) rather than breaking the panel. The robustness §14 Rev A built (subsequence match, never throw, fold-to-final) is more than enough.

3. **The fixture.** Episode 904 (`fixture-code-narrated`) is the shared eyeball surface. §14's E6-9 ("eyeball beats for didactic quality *and* delivery") and §15's eyeball rounds use the same episode. When §14 lands real generated beats, the §15 grid/highlight should render them unchanged (the presentation consumes `narrations[]` shape-agnostically).

4. **Sequencing across both tracks.** §14's natural order is E6-2′ → E6-3.5b → (E6-7 beat→ms) → E6-9. §15's Wave 2 is iv → v → vi. They're independent until **vi (`anchored-group`)**, which pairs naturally with §14's "declare codeBlock once on the act's first moment" — build vi *after* §14's multi-beat narration exists, so there are real beats to anchor.

---

## 15.8 Quick reference — sentinels & anchors (so the next Claude greps right)

- Presentation sentinels: `T10-grid`, `T10-grid-cell`, `T10-anchor-layout`, `T10-anchor-fit`.
- The grid layout source of truth: `codeGridLayout` / `codeBubbleCell` in `packages/episode-visuals/src/codeblocks/codePanelLayout.ts`. **Reuse these for any cell/collision logic (iv) — do not re-derive cell geometry.**
- Voice-window duration source (use instead of `durationMs` for code beats): `voiceEndForMoment` in `BubbleDispatcher.tsx`.
- The barrel that must re-export any new `codePanelLayout` symbol: `packages/episode-visuals/src/codeblocks/index.ts` (explicit named-export list — add names by hand or downstream typecheck fails; this was a live-gate catch).
- `.sa-applied-tarballs.log` breadcrumb is TSV `ISO8601\tname\tshort-sha`, dedup by `\t<name>\t`.
- Two checkouts, both must be installed: `/Users/rodrivera/repos/profrodai/sovereignagents/sovereignagents-platform` and `/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform`. `find_root` sentinel: `content-collections.ts` at repo root.

---

## 15.9 Acceptance (Wave 2, additive)

1. **iv:** the grid-collision lint flags a synthetic tall-gap fixture and passes episode 904; `make episode-lint` warn-only; pacing read from the voice window (correct without the `durationMs` back-patch); pure-function goldens.
2. **v:** consecutive beats visibly differ (camera/bg/pose); re-render byte-identical; code panel + bubble cells untouched.
3. **vi:** an act-spanning panel declared once renders across its beats; authoring convention documented; IR boundary respected (no new IR field without spine + §14 coordination and a `SCHEMA_VERSION` bump).
4. Across all three: `tsc -b`, `lint:ci` (`--max-warnings=0`, cache cleared), `make verify`/`verify-full`, `make viz-discovery-audit` green on **both** checkouts; the §15.3 doctrine amendments honored (live gate per workspace, self-heal install, `revert.sh`, deterministic pack); E6-5/E6-6 and the shipped Wave-1 surface unchanged and still green.
