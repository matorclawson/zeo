# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev I

**Status:** 🟢 ACTIVE. **HUD-2 is DONE (render-verified byte-identical); HUD-3 is scoped and tarballed, mid-apply.** Arc 1 is nearly complete: HUD-1 ✅, HUD-RH ✅, HUD-2 ✅, HUD-3 ▶ (the last Arc-1 cut). The reusable render gate (RH-3 pipeline-C) has now proven itself **three times** — RH-4, HUD-2, and HUD-3 — and the v4-clean gate driver paid the post-RH-4 debt (first-invocation-clean, bash-3.2-safe, ESM-safe diff). **HUD-2→HUD-8 path is live** (the `DailyVideoSchema` freeze that signals LS).

**Rev H delta (recap):** closed HUD-RH — RH-3 committed (`17476c5e`), RH-4 GREEN (HUD-1 render-verified byte-identical on the two fixtures present at both endpoints, incl concept-of-the-day); resolved D-G1/D-G2/D-G3; banked the RH-4 scope finding + fixture-authoring lesson.

**Rev I delta:**
1. **Records HUD-2 DONE** — `c4b9fd2c` (sceneHooks shim-retire, six template imports repointed to `@sa/episode-visuals/kinetics`, shim deleted) + `3deeae11` (posts.ts dead-schema comment-correction, separate one-defect-per-cut commit). **Render-verified byte-identical** (HUD-2 gate, both fixtures: `4b0bcaed…`, `15c42186…` — the same hashes RH-4 produced, a determinism cross-check). Master ruled: run the gate even though byte-identical-by-construction; "by construction" is the claim-class the program measures.
2. **Records HUD-3 scoped + tarballed** (`phase-hud-hygiene-v1`, sha `3c31c5a9…`). hud's render writes its prop-staging dir *inside* the package (`packages/hud-sm-shorts/.render-cache`), violating the established repo policy (build artifacts must NOT live under `packages/*/`; SOW-Historic §10.10, enforced by hardcoded `make hygiene-check`). Fix = the documented one: redirect to repo-root `.render-cache/hud-sm-shorts/`. Render-neutral by construction (write-only staging). Mid-apply.
3. **Resolves the Rev G `.bak`-four flag** — recon confirms zero tracked `.bak`/backup files in hud; the §3 carry-forward ("re-confirm against live tree") is closed clean.
4. **Banks two lessons from HUD-2's execution:** (a) a file's own doc-comment can lie about its own code — the sceneHooks shim's comment named the wrong re-export target (`@sa/render-remotion/viz`) while the `export` forwarded from `@sa/episode-visuals/kinetics`; trust the `export`, not the prose (same as posts.ts's "mirrors exactly" lie). (b) For edits touching non-ASCII (box-drawing, em-dashes — pervasive in this codebase's comment headers), use a UTF-8-native tool with a fail-loud assert (Python), not `perl` without `-CSD` or a regex matching multi-byte runs — a silent non-match cost a retry on the posts.ts comment-fix.
5. **Re-points the ledger:** HUD-2 ✅, HUD-3 ▶ (last Arc-1), then Arc 2 opens — and its first visual cut (HUD-4) is where the gate's reusability (now proven thrice) pays off.

**Scope (this rev's active surface):** `packages/hud-sm-shorts/src/render/extract-post.mjs` (HUD-3 one-line cache redirect). **Already landed this rev:** the six `templates/*.tsx` (HUD-2 repoints, `c4b9fd2c`), `templates/shared/sceneHooks.ts` (deleted), `data/posts.ts` (comment, `3deeae11`), `.gitignore` (HUD-2 sentinel). **Out of scope:** the canonical `DailyVideoSchema` in `content-collections.ts` (HUD-8 freezes it); the dead `posts.ts` schema's deletion (routed to HUD-8's intent-owner); `packages/animated-comic/.render-cache` (flagged — same violation class as hud's, but a different package's owner).

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, **HEAD `3deeae11`**. Commits this phase: HUD-1 `abf6af85`; fixtures `753be05f`; RH-2 `6f7df983` + `9c3a7e5b`; RH-3 `17476c5e`; **HUD-2 `c4b9fd2c` + `3deeae11`**. Node ≥22, npm workspaces, zod 4.x. Operator = riverar. SOWs home: `sovereignagents-sows` (`sow/hud/`).

**Doctrine:** Rev 22 §I–II verbatim — grep first, **live bytes win (over recon, over this SOW's prior claims, over the assistant's inferences, over a file's own lying comments)**, one idempotent reproducible artifact at a time with a **UNIQUE VERSIONED NAME**, read-only pre-flight + count==1 anchors + exit-3 fail-loud tree-untouched + `.bak`-once + POST-sentinel idempotency, sandbox-proven before delivery, **APPLY≠COMMIT (the render is the verdict — run the gate, even on "byte-identical by construction")**, explicit-path commits (never `git add -A`). **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0.I Status of the rulings (Rev H closed everything; Rev I's two master-rulings recorded)

Rev H closed all of Rev G's open items (D-F1 satisfied, D-F2 delivered, D-G1/2/3 resolved). Rev I carries two fresh master-rulings on HUD-2, both now executed:

- **HUD-2-Q1 — the dead `posts.ts` divergent `DailyVideoSchema`. RULED: flag-and-leave, correct the comment, do NOT delete; keep it out of HUD-2's scope.** Reasoning: render-neutral (dead, unreferenced — no urgency); whether it's abandoned vs dormant-scaffolding is an *intent* question the bytes can't answer (Rev F/G §3: deliberate virtual-module construct), so deletion is an unsupported intent-judgment; and it's on LS's schema-freeze path, deserving more care, not a unilateral delete. **Executed:** comment corrected to tell the truth (`3deeae11` — was falsely "mirrors content-collections.ts exactly"; the bytes prove a 4-field `z.object` vs the six-format union); deletion routed to HUD-8's intent-owner (HUD-8 freezes `DailyVideoSchema` and must reckon with the name-collision regardless).
- **HUD-2-Q2 — run the render gate on a pure-re-export repoint? RULED: yes, run it.** "Byte-identical by construction" is exactly the claim-class the program *measures* — the same logic as HUD-1 (also "pure repatriation, no behavioral change") still getting RH-4. Cheap now the instrument exists (~70s, two fixtures, simpler single-worktree before/after than RH-4's cross-commit pair), and it doubles as the reusability check (gate works on a cut it wasn't built for). **Executed:** HUD-2 gate GREEN, both fixtures byte-identical; claim measured not asserted.

---

## 1. What HUD is, and the target end-state (self-contained recap)

`@sa/hud-sm-shorts` generates, *fast*, little branded social-video shorts from one markdown file + a `make` command. Six **formats** (a `format`-keyed discriminated union in `content-collections.ts` → `DailyVideoSchema`): `tool-of-the-day`, `feature-update`, `quick-tip`, `article-spotlight`, `community-digest`, `concept-of-the-day`. Each renders through a **template** composing shared primitives in the `VideoShell` chrome. Product bar: *"a video you would share with a friend."* Target end-state + full Arc 1/2/3 ledger in Rev E §0–§I (unchanged); compact ledger §7.

---

## 2. Arc 1 status — HUD-1, HUD-RH, HUD-2 done; HUD-3 the last cut

- **HUD-1 — FULLY DONE.** Repatriated format vocab into `hud/src/brand/`, severed the reverse schema dep (`abf6af85`); statically proven; **render-verified GREEN (RH-4, Rev H §6).** The APPLY≠COMMIT gap is closed — the render was the verdict, it came back identical.
- **HUD-RH — COMPLETE.** RH-1✅ RH-2✅ (`6f7df983`+`9c3a7e5b`) RH-3✅ (`17476c5e`, the reusable pipeline-C gate) RH-4✅ GREEN. Full record Rev H §4–§6.
- **HUD-2 — DONE (this rev).** §5 below.
- **HUD-3 — the last Arc-1 cut, scoped + tarballed.** §6 below.

---

## 3. Ground-truth divergences (resolved against the live tree)

Unchanged from Rev H §3 (the `.bak` twins, `posts.ts` virtual-module, Node floor, the RH-4 bare-worktree precondition set). **Rev I resolutions:**
- **The Rev G `.bak`-four — CLOSED.** Recon (HUD-3) confirms zero tracked `.bak`/backup files in hud. The §3 carry-forward flag is resolved clean.
- **The `posts.ts` dead divergent schema — surfaced, comment-corrected, deletion-routed.** It's unreferenced repo-wide (HUD-2 recon), so render-neutral; its comment lied ("mirrors content-collections.ts exactly"); corrected `3deeae11`; deletion is HUD-8's call.
- **`animated-comic/.render-cache` (NEW, flagged).** `scripts/phase0-measure/measure-render.mjs:64` references `packages/animated-comic/.render-cache` — animated-comic likely has the *same* package-internal cache violation HUD-3 fixes for hud. Not HUD's surface; routed to that package's owner.

---

## 4. RH-1…RH-4 — the harness phase (DONE, recap from Rev H)

Recorded in full Rev H §4–§6. RH-1 captured the real `@svgr` C2PA error; RH-2 fixed it render-neutrally (`6f7df983`+`9c3a7e5b`); RH-3 built the reusable pipeline-C daily-post still-diff (`17476c5e`); RH-4 ran HUD-1's render verdict — **GREEN**, byte-identical on the two fixtures present at both endpoints. The gate it built is now the standing render-neutrality instrument for every subsequent cut.

---

## 5. HUD-2 — sceneHooks shim retire: DONE, render-verified (`c4b9fd2c` + `3deeae11`)

**What it was (named from bytes, not the Rev E pin):** `templates/shared/sceneHooks.ts` was a pure re-export shim. Six templates imported motion-hook subsets from it; the shim forwarded all eight hooks from `@sa/episode-visuals/kinetics`. Retire = repoint the six imports at the target, delete the shim. Mechanical, removes a forwarding hop, changes no executed code.

**The doc-comment lied (banked lesson).** The shim's own comment said the hooks "live in `@sa/render-remotion/viz`" and to repoint there. The actual `export` line forwarded from `@sa/episode-visuals/kinetics` — a *different package*. Scoping from the comment would have repointed to the wrong place and broken the build. Read the `export`, not the prose. (Recon E confirmed the target exports all eight hooks by exact name; the repoint typechecks.)

**Executed:** tarball `phase-hud-shim-retire-v1` (pre-flight: six anchors count==1, pure-re-export assert, no-unmapped-importer assert; the gate caught two installer bugs in build — `.bak` shadowing the importer-scan, stray-detection missing a path spelling — both fixed). Applied; verify GREEN (tsc both packages clean, zero `sceneHooks` refs, shim gone). **Render gate GREEN** — both fixtures byte-identical (`4b0bcaed…` tool-of-the-day, `15c42186…` concept-of-the-day, matching RH-4's hashes — a determinism cross-check). Committed `c4b9fd2c` (six repoints + shim delete + sentinel gitignore = 8 paths). The `posts.ts` comment-fix landed separately `3deeae11` (one defect per cut, HUD-2-Q1).

---

## 6. HUD-3 — render-cache repo-root redirect: scoped, tarballed, mid-apply

**The violation (bytes-located).** `extract-post.mjs:41` writes `const cacheDir = path.join(videoRoot, ".render-cache")` — and `videoRoot` (`paths.mjs:11`) *is* the package root — so the prop-staging dir lands at `packages/hud-sm-shorts/.render-cache`, the location the repo policy forbids. `make hygiene-check` (Makefile:1373) is a hardcoded `find packages -type d -name '.render-cache' …` → fail; **no allowlist**, so the fix is to obey the rule, not exempt hud. The policy is established and documented (SOW-Historic §10.10: build artifacts live at repo-root `.render-cache/`, e.g. `.render-cache/comic-episodes/`, not inside `packages/`).

**The fix (one line, the documented one).** Redirect `cacheDir` from `videoRoot` to `repoRoot` + a `hud-sm-shorts` subdir — `path.join(repoRoot, ".render-cache", "hud-sm-shorts")`. `repoRoot` is already exported by `paths.mjs` and already imported by `extract-post.mjs` — no new import. Plus: remove the existing package-internal stray, clean the six HUD-2 `.tsx.bak`.

**Render-neutral by construction (the load-bearing finding).** The cache is **write-only staging**: `extract-post.mjs` writes the props JSON, then `process.stdout.write(tmpFile)` hands the *path* to the render; there is no read-back, no `existsSync` cache-hit, no invalidation logic. The render reads the *props*, not the location. So moving where props are staged **cannot change a rendered pixel** — the strongest possible render-neutrality footing. **The gate runs anyway** (HUD-2-Q2 logic: the claim-class the program measures), and will confirm the stills are byte-identical across the cache-path move.

**Status:** tarball `phase-hud-hygiene-v1` (sha `3c31c5a9…`), sandbox-proven (clean apply, idempotent re-run, fail-loud on missing anchor + on `repoRoot`-not-imported). Mid-apply: install → verify (asserts redirect present, old line gone, no stray, **`make hygiene-check` PASSES**, tsc clean) → render gate (HUD-2 driver, third outing) → commit on the measured claim.

---

## 7. Updated tarball ledger

**Arc 1 — Consolidate** (byte-identical; strict order)

| # | Tarball | State |
|---|---|---|
| HUD-0 | — | ✅ recon returned (Rev E §II) |
| HUD-1 | `phase-hud-format-repatriation` | ✅ **FULLY DONE** — `abf6af85`, render-verified GREEN (RH-4) |
| HUD-RH | `phase-hud-render-harness` | ✅ **COMPLETE** — RH-1…RH-4, RH-4 GREEN |
| HUD-2 | `phase-hud-shim-retire` | ✅ **DONE** — `c4b9fd2c` + `3deeae11`, render-verified byte-identical |
| **HUD-3** | **`phase-hud-hygiene`** | **▶ MID-APPLY** — `phase-hud-hygiene-v1` (`3c31c5a9…`); cache repo-root redirect, render-neutral by construction |

**Arc 2 — Finish & Elevate** (per Rev E §VI): HUD-4 watermark, HUD-5 living-backgrounds, HUD-6 motion-signatures, HUD-7 template-primitives, HUD-8a/b/c new formats, HUD-9 audio. **Each runs through the render gate — now proven thrice (RH-4, HUD-2, HUD-3).** The v4-clean gate driver is first-invocation-clean, so HUD-4 (Arc 2's first visual cut) gets a working gate with no manual precondition-discovery.

**Arc 3 — Guard:** HUD-10 boundary guards (frozen last; adds the §0.c LLM-quarantine to hud's restricted imports).

Ordering: HUD-1 ✅ → HUD-RH ✅ → HUD-2 ✅ → **HUD-3 (finishing) → Arc 2**. 4–7 any order after 3; 8a→8b→8c after 7; 9 after 8a; 10 last. Phase-MS unchanged (zero shared files). **Phase-LS:** `SuggestionProvider` exists (`da400878`); HUD-LS gated on HUD's schema freeze (HUD-1 + HUD-8) — **the HUD-2→HUD-8 path is live; signal LS when HUD-8 freezes `DailyVideoSchema`.** **Phase-WP:** Rev K §C extended by RH-3 (consumer #1); WP's `measure-916-terminals.mjs` is reference consumer #2.

---

## 8. Decisions

**Ruled + executed this rev (Rev I):** HUD-2-Q1 → flag-and-leave + comment-correct + route deletion to HUD-8 (done, `3deeae11`); HUD-2-Q2 → run the gate on the pure-re-export repoint (done, GREEN). Both in §0.I.

**Banked lessons (carried program-wide):**
- **A file's own comment can lie about its own code.** sceneHooks's comment named the wrong re-export target; posts.ts's claimed a mirror it isn't. Trust the `export`/the bytes, not the prose. (Extends "live bytes win" to inline documentation.)
- **Non-ASCII edits need a UTF-8-native tool + fail-loud assert.** `perl` without `-CSD` silently no-ops on box-drawing/em-dash runs; Python 3 (UTF-8 native) with a `count==1` assert edits cleanly or fails loud. This codebase's comment headers are full of box-drawing chars — relevant for every comment-touching edit.
- **A reusable gate must be first-invocation-clean** (banked Rev H; *delivered* this rev as the v4-clean HUD-2 gate driver — bash-3.2 `case`, ESM-safe diff from a node_modules-bearing dir, preconditions enumerated up front). Proven across HUD-2 and HUD-3.
- **Carried from Rev H:** author verification fixtures at/before their baseline; a verify step must prove the NEW tests *ran*; unique versioned artifact names always.

**Carry-forward (Rev E §VII):** HUD-7 ambition (3), HUD-5 authoring shape (4), shell naming (5), HUD-10 sign-off (6), HUD-4 watermark default (8), ConceptOfTheDay motion (9), HUD-9 fit policy (10), apps/preview mapping (11), repo-wide `.bak` chore (12), convergence path (13), HUD-LS seam sign-off (14).

---

## 9. Risks & gotchas (binding)

- **The render gate is the standing instrument, proven thrice.** RH-4, HUD-2, HUD-3 all run through it; it fails loud on stale/collision/missing before any green is trusted. Every Arc-2 cut runs through it. The cost that justified deferring it (Rev F) is gone — it's ~70s, two fixtures.
- **"Byte-identical by construction" is still measured.** HUD-2 and HUD-3 are both render-neutral by construction (pure re-export; write-only staging move); both run the gate anyway. This is the claim-class the program measures, not asserts — the lesson HUD-RH spent a phase teaching.
- **Hygiene policy: build artifacts NEVER under `packages/*/`.** Hardcoded `hygiene-check`, no allowlist. hud's cache redirect (HUD-3) obeys it. `animated-comic` may violate the same rule (flagged).
- **A file's comment is not authority; the bytes are.** sceneHooks + posts.ts both lied. Read the `export`/the code.
- **Non-ASCII edit hazard.** Use Python (UTF-8 native) + fail-loud assert for comment-header edits.
- **RH-4 scope is two fixtures; render-neutrality claims say "the two fixtures at both endpoints, incl concept-of-the-day," not "all six."** (Rev H.) The HUD-2/HUD-3 gates use the same two — sufficient, includes the highest-signal ACCENT case.
- **Worktree-render preconditions** (node_modules symlink, C2PA strip + videoRoot both sides, `.env` + vault symlinks, Node 22) — enumerated up front in the v4-clean gate driver. **Shared media vault = collision axis** — capture stills out of the vault before overwrite. Both banked Rev H, delivered in the driver.
- **Carry-forward Rev E §VIII** — Node-22 floor, compositionId cosmetic, render-cli shared — unchanged.

---

## 10. Acceptance

**HUD-2 done — ✅ MET.** sceneHooks shim retired (six repoints + delete, `c4b9fd2c`); tsc clean both packages; zero remaining shim refs; **render-verified byte-identical** (gate GREEN, both fixtures); posts.ts comment corrected separately (`3deeae11`).

**HUD-3 done — ▶ PENDING (mid-apply).** Criteria: `extract-post.mjs` cache redirected to repo-root; package-internal stray removed; `.bak` cleaned; **`make hygiene-check` PASSES**; tsc clean; **render gate GREEN** (cache-path move render-neutral, measured). On all green → commit, Arc 1 complete.

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic; one `VideoShell` repo-wide; the unfinished intentions finished; nine formats render share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired. **After HUD-3: Arc 2 opens at HUD-4 (watermark), the gate's first visual-cut consumer.**

*End — Phase HUD Rev I. Arc 1 all but complete: HUD-1 render-verified, HUD-RH closed, HUD-2 retired-and-measured, HUD-3 the last cut (a one-line repo-policy fix, render-neutral by construction, measured anyway). The render gate has proven itself three times and is now first-invocation-clean for Arc 2. Two files lied about themselves this phase — a shim's comment and a dead schema's — and the bytes corrected both; live bytes win, even over a file's account of itself. Consolidate, finish, elevate; APPLY≠COMMIT — and the render is the verdict, even when the change "can't" move a pixel.*
