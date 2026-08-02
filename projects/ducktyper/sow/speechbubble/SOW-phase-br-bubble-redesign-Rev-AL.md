# SOW — Phase BR — Rev AL · PLACEMENT FIX APPLIED (BR-local HEAD_ANCHOR table + BOX_PAD_X), gates green, 918 rendered — AWAITING render calibration (cold-start handoff)

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree — cannot flip) · **Supersedes:** Rev AK + its scope addendum (immutable).
**Status:** The placement fix master ruled across AI→AK is **BUILT and APPLIED to the working tree** (not yet committed): a BR-local per-character `HEAD_ANCHOR` table replaces the brittle `HEAD_FRACTION`, plus a `BOX_PAD_X` breathing-room constant. tsc + `make lint` + **31/31 tests GREEN with ZERO golden re-bless** (the determinism design held). The 918 placement-coverage fixture compiled clean and rendered all 11 midpoint stills. **THE ONLY REMAINING STEP IS THE RENDER VERDICT** — read the 918 stills, calibrate the three head-anchor values + `BOX_PAD_X` by eye, confirm position-invariance, render a non-fixture control, then gated-commit. The session ended before the stills could be read together, so this rev is a COLD-START HANDOFF: a new Claude picks up at "read the 918 render and calibrate."

---

## 0. WHO/WHAT — read this first (self-contained context)
You are **Phase FX**, the BR (speech-bubble redesign) engineer on the `sovereignagents` comic-rendering platform.
- **You have NO direct repo access.** The operator (riverar, macOS/zsh) runs your copy-pasteable bash against the real repo and pastes back results + render PNGs. You prototype/verify in a sandbox, ship deterministic artifacts, and the operator applies them.
- **THE RENDER (the PNG stills) is the ONLY aesthetic verdict.** A green sandbox / tsc / lint / test can sit atop a render that fails. This has been proven repeatedly this phase — most importantly (V-d) and the `HEAD_FRACTION` saga (§2). When the instrument says green and the render says no, the render wins, and you ask WHY they disagree (that question surfaces the real bug).
- **"Master Claude"** makes binding rulings via long essays (relayed by the operator). You stay CONCISE, escalate scope/architecture decisions rather than self-directing shared-code changes, and build only what master rules.
- **The program's bar: ~70% of Kurzgesagt quality at DAILY output cadence.** This is load-bearing: placement (and everything) must be **correct-by-construction**, because at daily cadence no human tunes pixels per-episode. A knob that needs babysitting is incompatible with the premise. This is WHY the brittle `HEAD_FRACTION` was refused in favor of the per-character table.

**Repos/worktrees:**
- BR code: `~/repos/profrodai/sovereignagents/sovereignagents-br/` (branch `feat/br-bubble-redesign`).
- SOWs: `~/repos/profrodai/sovereignagents/sovereignagents-sows/sow/speechbubble/` (on `main`, tracks origin/main). **SOWs commit HERE, never to the code tree** (see §6 git doctrine — this was misfired twice and is a banked lesson).
- Platform/integration: `~/repos/.../sovereignagents-platform/` (branch `feat/54-arxiv`). Other tracks: `sovereignagents-hud`, `sovereignagents-wp` (each its own worktree/branch).

## 0.1 IRON RULES (the doctrines — follow all)
1. **THE RENDER is the only aesthetic verdict.** Green gates ≠ done. Dual verdict: the sweep/test proves structure (enclosure, determinism), the render proves it READS — both required.
2. **APPLY ≠ COMMIT.** Applying to the working tree is reversible and safe; committing writes shared history. Never conflate.
3. **Stage specific files, never `git add -A`** — other tracks live in the working tree (under worktrees, this is less acute, but the rule stands; `.gitignore *.sa-bak-*` is in place).
4. **Worktrees isolate the working dir; the danger is the TAB being in the wrong tree.** Verify `pwd` / prompt-branch (or `git log -1`) before any `git add`/`commit`. This session the tab slipped to HUD/WP/SOW repos repeatedly — ALWAYS `git log --oneline -1` before git ops.
5. **§0.1 determinism (the bubble geometry):** anything changing the spline `d` enters the seed; `BR_SEED_BASE=0x5b0bb1e` frozen. The seed key is `(normalizeBubbleText(text), maxWidthPx, edgeStyle[, clampedTailCenter when a tail renders])`. `estimateContentWidth` feeds box GEOMETRY (boxW), NOT the seed.
6. **Hard gates before any commit:** tsc + EXACT `lint:ci` (run via `make lint`) + the test suite. The gate checks branch + staged-set, NOT type-correctness — so tsc runs independently.
7. **`@sa/dynamics` Point has READONLY x/y — build NEW points, never mutate.** Drive `as` casts to ZERO (a structural fix beats betting on a plugin version).
8. **"fixed but still erroring" → `sed -n`/`grep -n` the ON-DISK file FIRST** before theorizing (cache, version, etc.). Disk truth first.
9. **THE FIXTURE** (a committed real fixture rendered the real way) is the unit of done, not a one-off harness. 918 is the placement fixture.
10. **Probe the real thing, don't reconstruct/approximate.** Measure, don't assume. This discipline found the placement bug (measured the anchor numbers), the sprite reality (measured the PNG opacity), and the schema scope (traced how `species` flows). It repeatedly overturned FX's own prior leans against the bytes — that is the discipline working.
11. **Structural-over-behavioral.** The phase has repeatedly replaced fudge/discipline with structure: worktrees (not "remember the branch"), `.gitignore` (not "don't commit backups"), the gated installer (not "name the right files"), and now the per-character `HEAD_ANCHOR` table (not a global fraction). When a fix needs babysitting, find the structural version.
12. **Patchers are idempotent, fail-closed, MARK-tagged, parse-checked (`node --check`) before shipping.** Request tight `sed -n`/`grep -n` spans, then STOP asking and SHIP code.

---

## 1. THE BUILD-ORDER STATE (master's Rev V sequence)
✅ (V-0) shadow [`c6523971`] → ✅ (V-a) smooth body [`f5397b8b`] → ✅ (V-b) tail-join [`7d87d6b9`] + lint [`7a96b7bc`] → ✅ (V-c) spiky edge + carry + spoken-tail [`bce0b30e`, the current committed BR tip] → ⚠️ (V-d) variable-length tail BUILT then RENDER-REVERTED (needle tails — surfaced the placement bug) → **▶ PLACEMENT FIX: BR-local HEAD_ANCHOR + BOX_PAD_X — APPLIED, gates green, 918 rendered, AWAITING CALIBRATION (this rev)** → (V-d) re-derived for the STACKING case on correct placement → (V-e) cloud-thought + stacked-oval tail.

## 2. HOW WE GOT HERE (the AI→AL arc — the reasoning a new Claude must inherit)
- **AI:** (V-d) variable tail built + sandbox-proven (77/0), but the 917 RENDER REJECTED it (needle tails). That surfaced a PRE-EXISTING bug: speech bubbles float a FRAME-HEIGHT from their speakers. Root cause (MEASURED): `placeBubble` anchors at `speakerRect.y − 4` = the TOP of an oversized ~500px square character box; the head sits ~half a box lower → 514–622px gap. (V-d) reverted. Master ruled: placement fix is its OWN cut; Option A (head-tighten the speaker rect in `BubbleDispatcher`).
- **AJ:** FX built Option A as a global `HEAD_FRACTION` knob and calibrated on 918 — the RENDER proved it **brittle by construction**: 0.2 fixed top/mid but left bottom ~500px too high; 0.6 (to reach bottom) BROKE everything (top bubbles off-frame into the title, tail detached). The fraction is a global scalar fighting a per-character reality, non-orthogonal to the 5-mechanism placement system (box, scoring, clamp, obstacles, fraction). Master ruled disposition (2): HOLD, build a real head-anchor, never commit the fraction; recon WHERE the head metric lives first.
- **AK + scope addendum:** FX recon'd the sprites (MEASURED): they're PNG rasters base64-embedded in an SVG wrapper, **fully opaque** (figure on a solid background, no transparency), NO head metadata anywhere. So "derive the head from the asset automatically" has no signal (alpha finds the whole canvas; a color-scan is fragile per-asset across ~25 variants). This FLIPPED FX's lean: **DECLARE a per-character head-anchor is the ROBUST path** (one number per character, eye-measured once, like `voice.yaml` declares voice). Scope recon: the "bible" (the char source-of-truth that supplies `species`) is SCHEMA-THREADED through `@sa/episode-ir` + the compiler — so a bible-home for headAnchor would be a cross-track schema change. Master ruled **(ii): a BR-LOCAL `HEAD_ANCHOR` table** keyed by characterId — because headAnchor is STATIC ART-METADATA whose only consumer is `BubbleDispatcher` (which already has characterId), so it needs neither the per-episode pipeline nor the shared validation. The rule master named: "does the data need the shared surface" (it doesn't) — NOT "smaller is always better." Migratable to the bible if a future IR consumer ever needs it.
- **AL (this):** the BR-local table + `BOX_PAD_X` are BUILT and APPLIED. Gates green, 918 rendered. Awaiting calibration.

## 3. WHAT IS APPLIED TO THE WORKING TREE RIGHT NOW (not committed)
Two patchers applied clean (the operator ran them; they are idempotent/fail-closed, MARK-tagged):
- **Placement** (MARK `phase-br-bubble-anchor`, `packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx`, 2 edits):
  - A BR-local table + helper, after `rectForCharacter`:
    ```
    const HEAD_ANCHOR: Record<string, number> = {
      rod: 0.16,        // compact human
      mator: 0.18,      // chunky robot
      quackster: 0.24,  // wizard duck — TALL POINTED HAT is headroom above the real head → lower
    };
    const DEFAULT_HEAD_ANCHOR = 0.18; // safe fallback for an unmeasured character
    function headRect(box: Rect, characterId: string): Rect {
      const f = HEAD_ANCHOR[characterId] ?? DEFAULT_HEAD_ANCHOR;
      const drop = box.h * f;
      return { x: box.x, y: box.y + drop, w: box.w, h: box.h - drop };
    }
    ```
    (Full static-art-metadata + migratable-to-bible comment is in the applied code.)
  - The dispatcher loop split: `allCharRects.push(r)` keeps the FULL box (obstacle/collision needs the whole body); `speakerRects.set(s.characterId, headRect(r, s.characterId))` stores the per-character head-tightened rect (anchor). **This obstacle-vs-anchor split is load-bearing — do not collapse it.**
- **Breathing room** (MARK `phase-br-bubble-pad`, 3 edits across `organicBubbleGeometry.ts` + `organicBubbleBody.tsx`):
  - `export const BOX_PAD_X = 32;` sibling to `PAD_Y=24` (32 = 16px each side, matching the committed div's "12px 16px").
  - imported into `organicBubbleBody.tsx`; `boxW = Math.min(maxWidthPx, estimateContentWidth(...) + BOX_PAD_X)`.
  - **`estimateContentWidth` is UNTOUCHED** — it's a CALIBRATION LOCK (its test freezes 5 Chromium-measured CONTENT widths to fail loud on font drift). Padding is a BOX property added where boxW is built, mirroring `estimateBoxHeight = content + PAD_Y`. This is why **ZERO goldens moved** (the `d`-tests pass literal boxW; the lock is untouched).

**Gates (all green, this session):** `npx tsc -p packages/comic-episodes --noEmit && npx tsc -p packages/comic-primitives --noEmit` clean; `make lint` clean; `npm test -w @sa/comic-primitives` = **31/31, no re-bless**. 918 compiled clean and rendered 11 midpoint stills.

## 4. ▶ THE IMMEDIATE NEXT STEP — READ THE 918 RENDER + CALIBRATE (where a new Claude starts)
The stills exist at `~/Documents/SA_Media/renders/episodes/918-fixture-bubble-placement-coverage/midpoints/01..11`. Ask the operator to attach them. Read the dual verdict:
- **CALIBRATION (beats 01-06, 10 — bottom & mid speakers):** does each character's bubble now hover JUST ABOVE its head, tail reaching the head? The three values (rod 0.16, mator 0.18, quackster 0.24) are EYE-MEASURED STARTING POINTS from composited stills — the 918 render is the real calibration. **Because the table is per-character with NO global interaction, adjust ONE character's value without touching the others** (this is the whole point — the brittleness that detonated 0.6 is gone). If quackster's bubble sits high, bump ONLY quackster's 0.24; re-render; done. The constants live at the top of the `HEAD_ANCHOR` table in `BubbleDispatcher.tsx` — a one-line `sed -i ''` edit each (macOS/BSD sed: `sed -i '' 's/old/new/'`).
- **POSITION-INVARIANCE (the structural proof):** each character appears at top/mid/bottom in 918. If rod's value puts the bubble on rod's head at ALL THREE positions, the per-character value captured the REAL head (which doesn't move with screen position) — confirming master's reasoning that per-character is correct where a global fraction structurally couldn't be.
- **NO-REGRESSION (beats 07-09 — top speakers, quackster):** the bubble must be above the head, NOT on the face. (At a too-large value a top-* bubble could push onto the face — watch for it.)
- **BREATHING ROOM (`BOX_PAD_X=32`):** do bubbles have comfortable space around the text now? If still tight, bump `BOX_PAD_X`; if too loose, drop it — one constant in `organicBubbleGeometry.ts`.
- **STACKING SEED (beat 11 — two close speakers):** both bubbles placed without colliding? (This is the (V-d) re-derive seed, not blocking the placement commit.)

## 5. AFTER CALIBRATION — the remaining steps to land the cut
1. **NON-FIXTURE CONTROL render** (master's standing condition from AI, still owed): 918 covers positions exhaustively, but a REAL (non-9xx) episode with speech beats must confirm no-regression on the shared placement surface (this fix changes where EVERY episode's bubbles anchor). Ask the operator to name a recent real episode with dialogue; render its midpoints; confirm bubbles sit right and nothing regressed. The "render the control" discipline.
2. **Gated commit** as ITS OWN cut (master ruled the placement fix is separate from BR/(V-d)). Stage EXACTLY: `BubbleDispatcher.tsx`, `organicBubbleGeometry.ts`, `organicBubbleBody.tsx`, the 918 fixture (`content/episodes/918-fixture-bubble-placement-coverage.md` + its staged `packages/assets/public/episodes/918-*.actions.json`; the `.ir.json` is gitignored). Verify `git diff --cached --name-only` shows exactly those. Commit message names the cut (BR-local HEAD_ANCHOR + BOX_PAD_X placement fix). Confirm `git log -1` shows the BR branch FIRST (the tab slipped repeatedly).
3. **Write Rev AM** recording the committed placement fix + the calibrated values, and commit it to the SOW repo.

## 6. GIT DOCTRINE (banked lessons — a new Claude MUST follow)
- **SOWs commit to the SOW repo** (`~/repos/.../sovereignagents-sows/sow/speechbubble`), NEVER the code tree. This was misfired twice (a copied command block inherits whatever worktree the tab sits in). ALWAYS `cd` to the SOW repo and `git log --oneline -1` to CONFIRM you're there (it should show a SOW commit like `baf1aad`/`e0f8c0e`, not a code commit like `6d68efbf`) BEFORE `cp`/`add`/`commit`.
- **Confirm the worktree before EVERY git action** via `git log --oneline -1` / prompt-branch. The tab slipped to HUD/WP/SOW repos many times this session; the `cd` usually landed correctly but the habit of confirming is the guard.
- **Stage specific files, never `-A`.** Verify the staged set before commit.
- **APPLY ≠ COMMIT.** The placement fix is currently APPLIED (working tree) but NOT committed — that's deliberate; it commits only after the render calibration passes.

## 7. STATE / ARTIFACTS
- **Working tree: the placement fix + BOX_PAD_X are APPLIED, NOT committed.** BR is otherwise at `bce0b30e`/`6d68efbf`. The 918 fixture is in `content/episodes/` (untracked) + its compiled IR/actions staged into `packages/assets/public/episodes/`.
- **The patchers** (`apply-cut-placement2.mjs`, `apply-cut-pad.mjs`) and the 918 fixture were in `/mnt/user-data/outputs` last session — **but this session cannot carry files forward; a new session starts fresh.** The CODE IS ALREADY APPLIED to the working tree, so a new Claude does NOT need to re-apply — it reads the on-disk result (`grep -n "HEAD_ANCHOR\|BOX_PAD_X\|phase-br-bubble-anchor\|phase-br-bubble-pad"` across the three files) to confirm the applied state, then proceeds to calibration. If the tree was somehow reset, the patchers' content is fully specified in §3 above and can be re-created.
- **Nothing committed since `6d68efbf`** on the code branch. SOW repo has AH(`f191d3f`)→AI(`fed125a`)→AJ(`762e874`)→AK(`baf1aad`)→scope-addendum(`e0f8c0e`); this Rev AL commits next.
- **(V-d) patcher** (`apply-cut-vd.mjs`) approach is preserved in the AI/AL record — reusable for the STACKING re-derive once placement commits (re-point the length source at the stacking offset, reuse the geometry).

## 8. OPEN NOTES (carried — non-blocking)
1. Scenic tailless spiky shout (`effects.sfxText`) routing through spiky geometry — unconfirmed (Rev AH note 1).
2. Authored `tailDirection` carried to IR but not yet consumed (placement-derived tailDir wins) (Rev AH note 3).
3. Harness tail-attach probe reads old CSS-tail position (Rev AF §4) — bundle with the re-derived (V-d).
4. `@sa/render-diagnostics` video-determinism failure owned by render-pipeline owner (Rev S §4).
5. `HEAD_ANCHOR` values are eye-measured STARTING points — the 918 calibration may adjust them; record the final calibrated values in Rev AM.

---

**For master / the next Claude, in one line:** the placement fix master ruled across AI→AK is BUILT and APPLIED to the working tree — a BR-local per-character `HEAD_ANCHOR` table (rod 0.16, mator 0.18, quackster 0.24, DEFAULT 0.18; the obstacle rect stays the full box, only the anchor rect head-tightens) replacing the brittle `HEAD_FRACTION`, plus a `BOX_PAD_X=32` breathing-room constant (added where boxW is built, `estimateContentWidth` untouched so its calibration lock holds and ZERO goldens moved) — with tsc + `make lint` + 31/31 tests GREEN and the 918 fixture rendered (11 stills); the ONLY remaining step is the RENDER VERDICT: read the 918 stills, calibrate the three per-character values + `BOX_PAD_X` by eye (per-character means NO global interaction — adjust one without breaking others, the brittleness that detonated 0.6 is structurally gone), confirm position-invariance across top/mid/bottom (the proof the per-character table is correct where the fraction wasn't) and no-regression on top-* faces, then render a NON-FIXTURE control episode (master's standing condition — this changes every episode's bubble anchor), then gated-commit the placement fix + 918 fixture as its OWN cut and write Rev AM with the calibrated values; the session ended before the stills could be read, so a new Claude starts at "attach the 918 stills and calibrate," following all doctrine (THE RENDER is the only verdict; APPLY≠COMMIT; confirm the worktree via `git log -1` before any git op; SOWs commit to the SOW repo not the code tree; measure don't assume; structural-over-behavioral; the per-character table is correct-by-construction because the head genuinely varies per character, which the daily-Kurzgesagt bar requires).
