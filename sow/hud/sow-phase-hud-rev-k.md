# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev K

**Status:** 🟢 ACTIVE. **HUD-4 (watermark) is DONE — `9eac9e24`, the first Arc-2 cut, render-verified via the INVERTED gate.** Arc 1 complete; Arc 2 underway. The inverted-gate workflow (byte-identical = FAILURE; pass = expected delta localized to the changed region) is now proven end-to-end on a real visual cut — the pattern HUD-5…9 inherit. Two gate-TOOLING bugs surfaced during HUD-4's gate run and are banked (§8) as fixes-before-HUD-5; neither touched the cut itself, which landed clean first-try.

**Rev J delta (recap):** Arc 1 marked COMPLETE (HUD-3 `494045f5`); render gate generalized to cut-agnostic `phase-render-gate`; HUD-4 recon + scope/default forks framed for master.

**Rev K delta:**
1. **HUD-4 DONE — `9eac9e24`.** Master/operator ruled (b) relocate-not-import-up; executed as three edits (relocate `MatorWatermark` to `brand/` byte-faithfully, delete-block-and-fix-stale-comment in `scenes.tsx`, import+mount in `VideoShell` gated on the `hideWatermark` opt-out). tsc clean (orphaned move broke no imports). **Render-verified via the inverted gate:** 2026-05-27 (silent → on-by-default) = LOCALIZED DELTA (watermark bottom-right, frame-complement byte-identical, no ripple); 2026-02-28 (hero scene) = byte-identical (the `hideWatermark` opt-out correctly suppressed it). Both mechanism paths demonstrated on the render; operator confirmed the on-by-default watermark reads as polished branding (master's Q2 — visual ruled on the render).
2. **The inverted-gate workflow is proven end-to-end.** Arc 1 measured "nothing changed" (byte-identical = pass) four times; HUD-4 measured "the right thing changed" — a delta localized to the watermark region, with both the change-rendered and no-ripple halves checked by the new `hud4-localized-diff` comparator. This is the Arc-2 instrument's first real outing.
3. **Two gate-tooling bugs banked (§8), both fixes-before-HUD-5.** (a) The gate driver's stale-before-worktree auto-clean checks `git worktree list`, which misses a leftover bare `/tmp` dir that git no longer tracks — so `git worktree add` dies on "already exists." Fix: `rm -rf` the dir unconditionally before add, don't gate on the worktree-list check. (b) The localized-diff comparator's `catch` reported "sharp not resolvable" for ANY import failure — masking the real `ERR_MODULE_NOT_FOUND` (ESM resolves bare specifiers from the FILE's location, not the cwd; the comparator must be copied into a node_modules-bearing tree). The lying error sent the debug down the wrong path for several rounds. Fixed: honest `catch (e) { die(e.message) }` + README note (re-cut as `phase-hud-watermark-v2`, comparator-only; the applied cut is unchanged).

**Scope (this rev — landed):** `brand/VideoShell.tsx` (mount), `brand/MatorWatermark.tsx` (relocated, new), `templates/shared/scenes.tsx` (block removed + comment fixed), `.gitignore` (sentinel). **Out of scope (unchanged):** `DailyVideoSchema` freeze (HUD-8); dead `posts.ts` deletion (HUD-8); `animated-comic/.render-cache` (flagged).

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, **HEAD `9eac9e24`**. Phase commits: HUD-1 `abf6af85`; fixtures `753be05f`; RH-2 `6f7df983`+`9c3a7e5b`; RH-3 `17476c5e`; HUD-2 `c4b9fd2c`+`3deeae11`; HUD-3 `494045f5`; **HUD-4 `9eac9e24`**. Node ≥22, npm workspaces, zod 4.x. Operator = riverar. SOWs home: `sovereignagents-sows` (`sow/hud/`).

**Doctrine:** Rev 22 §I–II verbatim — grep first, **live bytes win (over recon, over this SOW's prior claims, over the assistant's inferences, over a file's own comments, over a prior rev's pin)**, one idempotent reproducible artifact at a time with a **UNIQUE VERSIONED NAME**, read-only pre-flight + count==1 anchors + exit-3 fail-loud tree-untouched + `.bak`-once + POST-sentinel idempotency, sandbox-proven before delivery, **APPLY≠COMMIT — the render is the verdict; for VISUAL cuts the gate measures the EXPECTED DELTA, byte-identical = FAILURE**, explicit-path commits (never `git add -A`). **An error message must report the real error, never a guess (a lying error is the same class as a lying comment).** **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0.K Status of the rulings (Rev J's HUD-4 forks, both resolved + executed)

- **HUD-4-Q1 (scope) — RULED (b) relocate, executed.** Master ruled, operator confirmed directly (the recon settled the evidence — orphaned, zero template-deps, render-target `RemotionMator` itself brand-layer → brand chrome misfiled in templates; (a) import-up inverts the brand→templates layering, (b) relocates with zero ripple). Executed in `9eac9e24`: relocate + comment-fix + mount, tsc clean.
- **HUD-4-Q2 (watermark default) — RULED two-part, executed.** Mechanism confirmed (gate on `hideWatermark` opt-out, on-by-default, default Mator pose for the five silent templates, ToolOfTheDay hero-scene opt-out). Visual ruled on the render, not the prop naming: operator eyeballed the on-by-default still (2026-05-27) and confirmed it reads as polished branding against the product bar. On-by-default ships.

No open rulings. Arc 2 continues at HUD-5/6/7 (any order).

---

## 1. What HUD is, and the target end-state (self-contained recap)

`@sa/hud-sm-shorts` generates, fast, little branded social-video shorts from one markdown file + a `make` command. Six formats (`format`-keyed discriminated union → `DailyVideoSchema`). Each renders through a template composing shared primitives in the `VideoShell` chrome. Product bar: *"a video you'd share with a friend."* Full end-state + Arc ledger Rev E §0–§I.

**Render-delta contract:** HUD-1…3 byte-identical (Arc 1, all GREEN). **HUD-4…9 intentionally change pixels** — each behind the inverted gate (expected delta, localized to the changed region) + a per-format operator eyeball against the bar. HUD-4 is the first, now done.

---

## 2. Arc 1 — COMPLETE (recap); Arc 2 — UNDERWAY

**Arc 1 (Consolidate): ✅** HUD-1 `abf6af85` → HUD-RH (`6f7df983`→`9c3a7e5b`→`17476c5e`) → HUD-2 `c4b9fd2c`+`3deeae11` → HUD-3 `494045f5`. Four cuts, every render-neutrality claim measured byte-identical. Detail Rev J §2.

**Arc 2 (Finish & Elevate): underway.** HUD-4 `9eac9e24` done (§6). HUD-5…9 pending (§7).

---

## 3. Ground-truth divergences (resolved against the live tree)

Carry from Rev J §3. **Rev K resolutions:**
- **The `BrandWatermark`-vs-`MatorWatermark` pin divergence — RESOLVED** to the bytes (hud-local `MatorWatermark`, relocated to `brand/`), per HUD-4-Q1(b). Rev E's "generic in render-remotion" pin was superseded by the bytes; genericization deferred to a real second consumer.
- **The `scenes.tsx:12` "stays here" comment — fixed as part of the relocation** (it would have become a lying comment once `MatorWatermark` moved; corrected in the same cut, not left for later — the lying-comment class applied forward).

---

## 4. RH-1…RH-4 — the harness phase (DONE, recap)

Rev H §4–§6. Built the render gate (RH-4 GREEN render-verified HUD-1). The gate, generalized in Rev J (§5), is now the inverted Arc-2 instrument.

---

## 5. The render gate — cut-agnostic + now inverted-capable (the Arc-2 instrument)

The cut-agnostic driver (`phase-render-gate`, Rev J §5) renders HEAD vs live working tree. **Arc 2 adds the inverted verdict** via `hud4-localized-diff.mjs` (shipped in `phase-hud-watermark`): a visual cut passes when the before/after stills DIFFER **and** the diff is LOCALIZED to the expected region (the watermark corner), catching both failure modes — change-didn't-render (byte-identical) and change-rippled (out-of-region drift). Proven on HUD-4 (localized delta on the on-by-default fixture; correct byte-identical suppression on the hero-scene fixture).

**Two tooling bugs found in this first inverted run (banked §8, fixes-before-HUD-5):**
- the driver's stale-worktree auto-clean checks `git worktree list` (misses leftover bare `/tmp` dirs git no longer tracks) → fix: `rm -rf` unconditionally before `git worktree add`;
- the comparator's `catch` masked the real ESM `ERR_MODULE_NOT_FOUND` behind a guessed "sharp not resolvable" message → fixed to report the real error; the comparator must live in a node_modules-bearing tree (ESM resolves bare specifiers from the file's location, not the cwd).

Neither touched the cut; both cost debug rounds and are worth fixing before HUD-5's gate run.

---

## 6. HUD-4 — watermark mount-finish: DONE (`9eac9e24`)

**The half-built state (recap):** `MatorWatermark`, the `hideWatermark`/`matorVariant` props, and the schema field all existed; `VideoShell` never mounted the component (props flowed in, were dropped). The literal "only the mounting was never written" finish.

**The cut (ruled (b), executed):** three edits in one cut — (1) relocate `MatorWatermark` from `templates/shared/scenes.tsx` to `brand/MatorWatermark.tsx` by byte-faithful move (carrying the `AR_916`/`CLAMP` consts it references — moved, not retyped, so no drift); (2) delete the block from `scenes.tsx` and correct the now-stale "stays here" comment (don't create a lying comment); (3) import + mount in `VideoShell` gated on the `hideWatermark` opt-out, passing `matorVariant`. Brand chrome moved to where it dependency-belongs (zero template deps, `RemotionMator` was itself brand-layer), avoiding the brand→templates layer-inversion that import-up would have caused.

**Render-verified (inverted gate):**
- **2026-05-27 concept-of-the-day** (silent → on-by-default): **LOCALIZED DELTA** — watermark rendered bottom-right, frame-complement byte-identical (no ripple). The watermark appeared exactly where expected, disturbing nothing else.
- **2026-02-28 tool-of-the-day** (hero scene): **byte-identical** — `hideWatermark={isHeroScene}` correctly suppressed the watermark during the hero scene. (For this fixture/frame, byte-identical = correct opt-out, not a no-op — the suppression path working.)

Both mechanism paths demonstrated on the render. tsc clean. **Operator eyeballed the on-by-default still and confirmed polished branding** (master's Q2). Committed `9eac9e24`.

---

## 7. Updated tarball ledger

**Arc 1 — Consolidate: ✅ COMPLETE** (HUD-1, HUD-RH, HUD-2, HUD-3 — Rev J §7).
**Tooling: ✅** `phase-render-gate` (cut-agnostic gate), `phase-hud-watermark-v2` (comparator error-message fix).

**Arc 2 — Finish & Elevate** (each: inverted gate + operator eyeball)

| # | Tarball | State |
|---|---|---|
| HUD-4 | `phase-hud-watermark` | ✅ **DONE** — `9eac9e24`, inverted gate verified, on-by-default shipped |
| HUD-5 | `phase-hud-living-backgrounds` | next-eligible (any order 5–7) |
| HUD-6 | `phase-hud-motion-signatures` | next-eligible |
| HUD-7 | `phase-hud-template-primitives` | next-eligible |
| HUD-8a/b/c | new formats | after 7; **HUD-8 freezes `DailyVideoSchema` — LS's trigger** |
| HUD-9 | `phase-hud-audio` | after 8a (recon-gated) |

**Arc 3 — Guard:** HUD-10 last.

Ordering: Arc 1 ✅ → HUD-4 ✅ → **5–7 any order** → 8a→8b→8c → 9 after 8a → 10 last. **Before HUD-5:** apply the two gate-tooling fixes (§5/§8). **Phase-LS:** signal LS when HUD-8 freezes `DailyVideoSchema` (the `posts.ts` deletion resolves there too). Phase-MS/WP unchanged.

---

## 8. Decisions

**Ruled + executed this rev:** HUD-4-Q1(b) relocate; HUD-4-Q2 mechanism-confirmed + visual-ruled-on-render (§0.K). Both done in `9eac9e24`.

**Banked lessons (carried program-wide):**
- **An error message must report the real error, never a guess.** The comparator's `catch` claimed "sharp not resolvable" for an ESM `ERR_MODULE_NOT_FOUND` — a lying error message, the same class as a lying comment, and it cost several debug rounds chasing the wrong cause. Catch-and-report-the-actual-error, never catch-and-guess.
- **ESM resolves bare specifiers from the FILE's location, not the cwd.** A standalone `.mjs` that imports a package must physically live in a node_modules-bearing tree (copy it into the worktree before running). Banked partially during the gate work ("diff from a node_modules-bearing dir") but mis-generalized as a cwd rule; the full rule is file-location. (This recurrence is itself a lesson: a partially-learned lesson recurs — bank the precise rule, not an approximation.)
- **A guard must check the real condition, not a proxy.** The stale-worktree auto-clean checked `git worktree list` (a proxy) instead of the directory's existence (the real condition), so it missed leftover bare dirs. Check the thing itself.
- **Carried:** a grep miss is not a bytes-absence (Rev J); a guard too specific can refuse valid work (Rev J); doc-comments can lie + non-ASCII edits need a UTF-8 tool (Rev I); fixtures at/before baseline + verify-proves-tests-ran + unique names (Rev H).

**Carry-forward (Rev E §VII):** HUD-4 default (8) → RESOLVED this rev. Remaining: HUD-7 ambition (3), HUD-5 authoring shape (4), shell naming (5), HUD-10 sign-off (6), ConceptOfTheDay motion (9), HUD-9 fit policy (10), apps/preview mapping (11), `.bak` chore (12), convergence (13), HUD-LS seam (14).

---

## 9. Risks & gotchas (binding)

- **Arc 2 gate is inverted: byte-identical = FAILURE** — *except* where a fixture legitimately suppresses the change (HUD-4's hero-scene opt-out makes 2026-02-28 correctly byte-identical). So the verdict is per-fixture: byte-identical = failure UNLESS that fixture is expected to suppress. Read the gate against the fixture's expected behavior, not a blanket rule.
- **Apply the two gate-tooling fixes before HUD-5** (§5): unconditional `rm -rf` of the before-dir; honest comparator errors. Both cost debug time on HUD-4; don't re-pay.
- **An error/guard must check the real thing.** Lying errors (the sharp message) and proxy guards (the worktree-list check) both mislead — report/check the actual condition.
- **Bytes > pin** (HUD-4 resolved Rev E's watermark pin to the bytes). **A grep miss ≠ absence.** **Doc-comments can lie; fix them in the same cut that invalidates them** (the relocation fixed the stays-here comment rather than leaving it to rot).
- **Carried (Rev I/H/J):** non-ASCII edits need a UTF-8-native tool; hygiene policy forbids build artifacts under `packages/*/`; the gate's two fixtures are the render-neutrality sample (sufficient, includes the highest-signal concept-of-the-day); worktree-render preconditions + shared-vault collision handled in the gate driver.

---

## 10. Acceptance

**Arc 1 — ✅ MET** (Rev J §10). **HUD-4 — ✅ MET:** `MatorWatermark` relocated to `brand/` + mounted in `VideoShell` honoring `hideWatermark`/`matorVariant`; tsc clean; inverted gate verified (localized delta on-by-default + correct hero-scene suppression); operator eyeball confirmed polished branding; committed `9eac9e24`.

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic; one `VideoShell` repo-wide; the unfinished intentions finished; nine formats render share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired.

*End — Phase HUD Rev K. HUD-4 is done: the first Arc-2 cut, the first time the gate's verdict was "the right thing changed" rather than "nothing changed." The watermark was built but never mounted; the cut relocated it to where it dependency-belonged, fixed the comment that would have lied once it moved, mounted it, and the inverted gate measured a delta localized to its corner — with the hero-scene fixture proving the opt-out by rendering identical. Two tooling bugs (a proxy guard, a lying error message) cost debug rounds and are banked as fixes-before-HUD-5; both are the same lesson in different clothes — check and report the real thing, not a proxy or a guess. Arc 1 proved nothing-changed four times; Arc 2 has now proved the-right-thing-changed once. Consolidate is done; finish is underway.*
