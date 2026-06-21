# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev J

**Status:** 🟢 ACTIVE. **Arc 1 (Consolidate) is COMPLETE — all four cuts landed, every render-affecting claim measured against actual pixels.** Arc 2 (Finish & Elevate) opens at **HUD-4 (watermark)** — recon done, scoped to a one-file mount-finish, **two rulings requested before the cut** (§0.J). The render gate is now genuinely cut-agnostic (the `phase-render-gate` driver replaced the HUD-2-specific one) and has produced four consecutive byte-identical readings — the determinism that makes it trustworthy as Arc 2's standing instrument.

**Rev I delta (recap):** recorded HUD-2 done (`c4b9fd2c` shim-retire render-verified + `3deeae11` comment-fix); HUD-3 scoped+tarballed; banked the doc-comment-can-lie and non-ASCII-edit lessons; resolved the Rev G `.bak`-four.

**Rev J delta:**
1. **Arc 1 COMPLETE.** HUD-3 landed `494045f5` (render-cache repo-root redirect; `make hygiene-check` passes verbatim; render gate GREEN, 4th outing — both fixtures byte-identical, the cache-path move render-neutral as the write-only-staging analysis predicted). The full Arc-1 ledger: HUD-1 `abf6af85` → HUD-RH (`6f7df983`→`9c3a7e5b`→`17476c5e`) → HUD-2 `c4b9fd2c`+`3deeae11` → HUD-3 `494045f5`. **Four cuts, four render-neutrality claims, every one measured not asserted.**
2. **The render gate is now cut-agnostic** (`phase-render-gate-v1`, sha `5894efe1…`). The HUD-2 gate driver baked in a shim-specific assertion and *correctly refused* HUD-3 (its trivial-green guard fired, but scoped too narrowly). Generalized: before=HEAD, after=live working tree, guard = `git diff HEAD under packages/` non-empty (the cut-agnostic trivial-green guard), auto-cleans stale before-worktrees. **Banked: a guard too specific can refuse valid work — generalize the guard, don't remove it.**
3. **HUD-4 recon done; the fork framed for master (§0.J + §6).** The watermark is half-built — component, props, schema field all exist; only the *mount* was never written. But the live bytes contradict Rev E's "generic `BrandWatermark`" pin (the code twice marks `MatorWatermark` hud-specific-stays-here, and it's Mator-coupled). That's a scope fork; plus the watermark-default question (Rev E §VII.8). Both put to master, with a recommendation.
4. **Records an assistant self-correction (honesty):** an early HUD-4 recon-summary claimed `matorVariant` was "not in the live tree" — wrong, an artifact of a too-narrow grep pattern. The targeted follow-up passes caught it before it reached master; the bytes have `matorVariant` live (VideoShell, schema, ToolOfTheDay all reference it). Banked: a first-pass grep miss is not a bytes-absence; confirm with a targeted read before asserting absence.

**Scope (this rev's active surface — HUD-4, pending master's ruling):** `packages/hud-sm-shorts/src/brand/VideoShell.tsx` (the mount) — and, only if master picks the generic path, a new `BrandWatermark` in render-remotion. **Already landed (Arc 1):** all of HUD-1/RH/2/3's surface. **Out of scope:** the `DailyVideoSchema` freeze (HUD-8); the dead `posts.ts` schema deletion (HUD-8's intent-owner); `animated-comic/.render-cache` (flagged, different package).

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, **HEAD `494045f5`**. Commits this phase: HUD-1 `abf6af85`; fixtures `753be05f`; RH-2 `6f7df983`+`9c3a7e5b`; RH-3 `17476c5e`; HUD-2 `c4b9fd2c`+`3deeae11`; **HUD-3 `494045f5`**. Node ≥22, npm workspaces, zod 4.x. Operator = riverar. SOWs home: `sovereignagents-sows` (`sow/hud/`).

**Doctrine:** Rev 22 §I–II verbatim — grep first, **live bytes win (over recon, over this SOW's prior claims, over the assistant's inferences, over a file's own comments, AND over a prior rev's pin)**, one idempotent reproducible artifact at a time with a **UNIQUE VERSIONED NAME**, read-only pre-flight + count==1 anchors + exit-3 fail-loud tree-untouched + `.bak`-once + POST-sentinel idempotency, sandbox-proven before delivery, **APPLY≠COMMIT (the render is the verdict — run the gate, even on "byte-identical by construction"; and for visual cuts, the gate measures the EXPECTED DELTA, where byte-identical = FAILURE)**, explicit-path commits (never `git add -A`). **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0.J Rulings requested (HUD-4 — two forks, framed from the bytes)

HUD-4 is the watermark mount-finish. Rev E §VI diagnosed it precisely — *"the component, the props, the schema field all exist; only the mounting was never written."* The recon confirms that and adds two decisions that are master's, not the assistant's:

- **HUD-4-Q1 — scope: mount the existing hud-local `MatorWatermark` [assistant recommends], or extract a generic `BrandWatermark` to render-remotion first (Rev E §VI pin)?** The live bytes lean hard to the minimal finish: `scenes.tsx:12` and `:43` *twice* mark `MatorWatermark` "hud-specific — STAY here," and the component renders `RemotionMator` (a Mator-specific sprite), so a "generic BrandWatermark" would have to parameterize the sprite (real cross-package scope) to be genuinely generic. **This is bytes-vs-pin, and doctrine says bytes win.** Assistant recommendation: **(a) minimal finish** — mount the hud-local component honoring the already-wired props; defer genericization until a real second consumer exists (YAGNI). The counter (Rev E's rationale): watermarks are a general brand concern (animated-comic, office-hours will want one) — a real forward-looking reason master might still choose **(b) extract-generic-now**. Recommendation (a); the "others will want it" concern is legitimate but speculative, and extracting a Mator-hardcoded component as "generic" today fights both the code's markings and its actual coupling.
- **HUD-4-Q2 — the watermark default (Rev E §VII.8 carry-forward, now bytes-informed).** Only `ToolOfTheDay` passes `hideWatermark` (and only for `isHeroScene`); the other five templates pass neither `hideWatermark` nor `matorVariant`. So mounting gated on `!hideWatermark` yields **watermark on-by-default** for the five silent templates (rendering the default Mator pose `"default"`), with ToolOfTheDay opting out during its hero scene. That reads correct from the prop naming (`hideWatermark` = opt-*out*, implying on-by-default). **Confirm:** watermark on-by-default, default Mator pose for the five, ToolOfTheDay opts out per hero-scene — is that the intended visual default? (First cut where the *visual outcome* is the deliverable, so the default wants explicit sign-off.)

No code is cut until both are ruled. The mount target (hud-local vs generic) depends on Q1; the default behavior depends on Q2.

---

## 1. What HUD is, and the target end-state (self-contained recap)

`@sa/hud-sm-shorts` generates, *fast*, little branded social-video shorts from one markdown file + a `make` command. Six **formats** (`format`-keyed discriminated union in `content-collections.ts` → `DailyVideoSchema`): `tool-of-the-day`, `feature-update`, `quick-tip`, `article-spotlight`, `community-digest`, `concept-of-the-day`. Each renders through a **template** composing shared primitives in the `VideoShell` chrome. Product bar: *"a video you would share with a friend."* Full target end-state + Arc ledger in Rev E §0–§I (unchanged).

**Render-delta contract (Rev E §VI, now load-bearing):** HUD-1…3 byte-identical (Arc 1, all measured GREEN). **HUD-4…9 intentionally change pixels/audio**, each behind its own per-format eyeball gate against the product bar. *This is the inflection: the render gate's question flips from "prove nothing changed" to "prove the right thing changed."*

---

## 2. Arc 1 — COMPLETE (all four cuts, every claim measured)

| Cut | Commit | Claim | How measured |
|---|---|---|---|
| HUD-1 | `abf6af85` | format repatriation byte-identical | RH-4 render verdict GREEN |
| HUD-RH | `6f7df983`→`9c3a7e5b`→`17476c5e` | harness repaired + gate built | RH-1..4; the gate is the instrument |
| HUD-2 | `c4b9fd2c` + `3deeae11` | shim-retire byte-identical | render gate GREEN (2nd) |
| HUD-3 | `494045f5` | cache-redirect byte-identical | render gate GREEN (4th); `make hygiene-check` passes |

The consolidate arc — the architectural cleanup that had to land byte-identically or not at all — is done to the program's hardest standard: **measured, not assumed.** The same two fixtures rendered to the same hashes (`4b0bcaed…`, `15c42186…`) **four consecutive times** (RH-4, HUD-2, HUD-3-before, HUD-3-after) — the determinism that makes the gate trustworthy for Arc 2.

---

## 3. Ground-truth divergences (resolved against the live tree)

Unchanged carry from Rev I §3. **Rev J additions/resolutions:**
- **The `BrandWatermark`-vs-`MatorWatermark` pin divergence (→ §0.J Q1).** Rev E pins a generic `BrandWatermark` in render-remotion; the live bytes have a hud-local `MatorWatermark` *twice marked to stay hud-local* and Mator-coupled. Surfaced as HUD-4-Q1, not resolved unilaterally.
- **Assistant grep-miss self-correction.** An early recon summary asserted `matorVariant` absent; a targeted re-read found it live (VideoShell:35, schema:21, scenes.tsx, ToolOfTheDay). The miss was a too-narrow grep pattern, not a bytes-absence; caught before reaching master. Banked (§8).
- **`hideWatermark`/`matorVariant` are declared-but-unused in VideoShell** — both props are accepted (VideoShell:35/36) and passed by ToolOfTheDay, but *never referenced in VideoShell's render body* (the precise half-built gap). HUD-4 wires them.

---

## 4. RH-1…RH-4 — the harness phase (DONE, recap)

Recorded in full Rev H §4–§6. The phase that built the render gate; RH-4 GREEN render-verified HUD-1. The gate it produced is now generalized (§5) into the standing Arc-2 instrument.

---

## 5. The render gate — now cut-agnostic (the standing Arc-2 instrument)

**What changed this rev.** The HUD-2 gate driver baked in "before worktree must have the shim" — a HUD-2-specific assertion. When reused for HUD-3 it *correctly refused* (before would be trivially identical) — the guard fired, but it was scoped to HUD-2's variable. Generalized into `phase-render-gate-v1` (sha `5894efe1…`):
- **before** = fresh detached worktree at HEAD (the uncommitted change ABSENT)
- **after** = live working tree (the change APPLIED)
- **trivial-green guard** = `git diff HEAD under packages/` must be non-empty (cut-agnostic — replaces the shim-specific assert)
- auto-cleans stale before-worktrees (the leftover-`/tmp`-worktree bug that bit twice); v4-clean (preconditions enumerated, bash-3.2 safe, ESM-safe diff from a node_modules-bearing dir, capture-out-of-vault, freshness guard).

**For Arc 2 the gate's question inverts.** HUD-1…3 were render-*neutral* (GREEN = byte-identical = pass). HUD-4…9 *intend* to change pixels, so **GREEN-byte-identical = FAILURE** (the visual change didn't render). The gate measures an **expected delta**: a HUD-4 pass = stills differ *and* the diff is localized to the watermark region (bottom-right corner), not arbitrary. The localized-diff verification is built once the mount target is ruled (Q1).

---

## 6. HUD-4 — watermark mount-finish: recon done, scoped, awaiting ruling

**The half-built state (exact, from bytes).** Everything exists except the mount:
- `MatorWatermark` (`scenes.tsx:45`) — a complete component: renders `RemotionMator` bottom-right, spring entrance, fades to 0.7 opacity, `zIndex:100`, aspect-ratio-aware positioning. Props: `variant?: MatorVariant`, `aspectRatio`.
- `VideoShell` declares `hideWatermark?: boolean` (`:36`) and `matorVariant?: MatorVariant` (`:35`) — **but references neither in its render body** (Pass C: `hideWatermark` appears only on its declaration line). The props flow in and are dropped.
- `schemas/index.ts:21` — `matorVariant: z.string().optional()` exists.
- `ToolOfTheDay` passes both (`hideWatermark={isHeroScene}`, `matorVariant={matorPose}`).

**The cut (pending Q1).** Mount `<MatorWatermark variant={matorVariant} aspectRatio={aspectRatio} />` inside VideoShell's render, gated on `!hideWatermark`. One file (`VideoShell.tsx`) if Q1=(a) minimal-finish; plus a render-remotion `BrandWatermark` extraction if Q1=(b) generic. Honors the already-wired props — the literal "only the mounting was never written" finish.

**The gate (inverted).** HUD-4's render gate pass = the two fixtures' stills now *differ* from HEAD, and differ *in the watermark region*. ToolOfTheDay (which passes `hideWatermark={isHeroScene}`) and concept-of-the-day (silent → on-by-default) give two useful cases: one where the watermark is conditionally suppressed, one where it shows by default. Verification extends hashStill-diff with a localized-region check (the watermark corner changed; the rest didn't drift).

**Status:** recon complete, scope+default forks framed (§0.J), no tarball cut until ruled.

---

## 7. Updated tarball ledger

**Arc 1 — Consolidate: ✅ COMPLETE**

| # | Tarball | State |
|---|---|---|
| HUD-1 | `phase-hud-format-repatriation` | ✅ `abf6af85`, render-verified GREEN (RH-4) |
| HUD-RH | `phase-hud-render-harness` | ✅ RH-1…4, gate built + RH-4 GREEN |
| HUD-2 | `phase-hud-shim-retire` | ✅ `c4b9fd2c`+`3deeae11`, render-verified |
| HUD-3 | `phase-hud-hygiene` | ✅ `494045f5`, render-verified, hygiene-check passes |
| — | `phase-render-gate` | ✅ `5894efe1…` — the cut-agnostic standing gate (tooling, not a HUD cut) |

**Arc 2 — Finish & Elevate** (per Rev E §VI; each runs the inverted gate)

| # | Tarball | State |
|---|---|---|
| **HUD-4** | **`phase-hud-watermark`** | **▶ RECON DONE — awaiting Q1 (scope) + Q2 (default)** |
| HUD-5 | `phase-hud-living-backgrounds` | pinned Rev E §VI |
| HUD-6 | `phase-hud-motion-signatures` | pinned |
| HUD-7 | `phase-hud-template-primitives` | pinned |
| HUD-8a/b/c | new formats | pinned; **HUD-8 freezes `DailyVideoSchema` — LS's trigger** |
| HUD-9 | `phase-hud-audio` | pinned (recon-gated) |

**Arc 3 — Guard:** HUD-10 boundary guards (frozen last).

Ordering: Arc 1 ✅ → **HUD-4 (recommended first Arc-2 cut — smallest, warms up the inverted-gate workflow)** → 5–7 any order → 8a→8b→8c → 9 after 8a → 10 last. Phase-MS unchanged. **Phase-LS:** signal LS when HUD-8 freezes `DailyVideoSchema` (the `posts.ts` deletion resolves at the same moment — HUD-8's intent-owner confronts the name-collision then). **Phase-WP:** RH-3 extended Rev K §C (consumer #1).

---

## 8. Decisions

**Requested this rev (Rev J):** HUD-4-Q1 (scope — mount hud-local [recommended] vs extract generic) + HUD-4-Q2 (watermark default — on-by-default, confirm). Both §0.J. No cut until ruled.

**Banked lessons (carried program-wide):**
- **A first-pass grep miss is not a bytes-absence.** Asserting "X is not in the tree" from one narrow grep is an inference, not a measurement; confirm absence with a targeted read. (The `matorVariant` self-correction.)
- **A guard too specific can refuse valid work.** The HUD-2 gate's shim-assert correctly fired but was scoped to one cut; generalize the guard (the trivial-green check), don't remove it. (The cut-agnostic gate.)
- **A prior rev's pin is not authority over live bytes.** Rev E pinned generic `BrandWatermark`; the code marks it hud-specific. Bytes win, surfaced as a fork. (Extends "live bytes win" to the SOW's own prior text — already doctrine, re-earned on a pin.)
- **Carried:** doc-comment-can-lie + non-ASCII-edit-needs-UTF8-tool (Rev I); author fixtures at/before baseline + verify-proves-tests-ran + unique-names (Rev H).

**Carry-forward (Rev E §VII):** HUD-4 watermark default (8) → now HUD-4-Q2, being resolved this rev; HUD-7 ambition (3), HUD-5 authoring shape (4), shell naming (5), HUD-10 sign-off (6), ConceptOfTheDay motion (9), HUD-9 fit policy (10), apps/preview mapping (11), repo-wide `.bak` chore (12), convergence path (13), HUD-LS seam sign-off (14).

---

## 9. Risks & gotchas (binding)

- **Arc 2 gate is inverted: byte-identical = FAILURE.** A HUD-4…9 cut that renders byte-identical means the visual change didn't take. Pass = expected delta, localized to the changed region. Do not read a byte-identical Arc-2 verdict as success.
- **The gate is cut-agnostic now, proven by four readings + one correct refusal.** Use `phase-render-gate` for every Arc-2 cut; it auto-cleans stale worktrees and guards trivial-green generically.
- **Bytes > pin.** Rev E's HUD-4 line says generic `BrandWatermark`; the code says hud-specific `MatorWatermark`. When a pin and the bytes disagree, surface the fork — don't silently follow either.
- **A grep miss ≠ absence.** Confirm "not in the tree" with a targeted read before asserting it (the `matorVariant` near-miss).
- **Carried (Rev I/H):** doc-comments can lie (trust the `export`/bytes); non-ASCII edits need a UTF-8-native tool + fail-loud assert; hygiene policy forbids build artifacts under `packages/*/`; RH-4 scope is two fixtures (the gate's two), sufficient (includes concept-of-the-day, highest-signal); worktree-render preconditions + shared-vault collision handled in the gate driver.

---

## 10. Acceptance

**Arc 1 — ✅ MET.** HUD-1/RH/2/3 all landed and render-verified; `make verify-full` hygiene gate green; the render gate built, generalized, and proven.

**HUD-4 — ▶ PENDING ruling.** Criteria (post-Q1/Q2): `MatorWatermark` (or `BrandWatermark` per Q1) mounted in VideoShell honoring `hideWatermark`/`matorVariant`; tsc clean; **render gate shows the EXPECTED DELTA** (watermark present in the bottom-right region; ToolOfTheDay hero-scene suppression honored); per-format eyeball against the product bar. On all → commit, first Arc-2 cut done.

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic; one `VideoShell` repo-wide; the unfinished intentions finished; nine formats render share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired.

*End — Phase HUD Rev J. Arc 1 is complete: four cuts, every render-neutrality claim measured against actual pixels, the gate proven four times and now cut-agnostic. Arc 2 opens at HUD-4, where the gate's question inverts — for the first time the goal is that the render CHANGES, and byte-identical would be the failure. The watermark is built but never mounted; the cut is one line, but the scope (hud-local vs generic) is a fork the bytes and the pin disagree on, so it goes to master. Consolidate is done; finish begins. Live bytes win — over recon, over a file's own comments, and over a prior rev's pin.*
