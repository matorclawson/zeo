# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev H

**Status:** 🟢 ACTIVE. **HUD-RH is COMPLETE and HUD-1 is FULLY DONE.** RH-3 landed the reusable daily-post fixture-diff (`17476c5e`); **RH-4 ran HUD-1's render verdict and it is GREEN** — the repatriation is render-byte-identical on the two fixtures present at both endpoints, including `concept-of-the-day` (the highest-signal ACCENT-rewire case). HUD-1's `abf6af85` "(render byte-identical)" claim is **earned retroactively** (D-F1 satisfied). **HUD-2 is unblocked.**

**Rev G delta (recap):** recorded master's D-F1…D-F5 rulings; RH-1/RH-2 executed (C2PA strip + videoRoot, still renders); corrected two Rev F assertions the live bytes disproved; re-scoped RH-3/RH-4; flagged D-G1 (comparator arch) and D-G2 (Mator/sprite naming).

**Rev H delta:**
1. **Records RH-3 executed and committed** (`17476c5e`) — pipeline-C daily-post still-diff, one spine / one new `hashStill` leaf, fails-closed proofs running in-suite (8 files, 84 tests). Resolves **D-G1**: master ruled **frame-hash byte-identity, NOT the PNG-bbox core** — refined in build to a `hashStill` leaf because the live frame-hash is mp4-only.
2. **Records RH-4 executed — the verdict is GREEN.** Two-throwaway-worktree render-and-diff at the exact `aaffb5cd`↔`abf6af85` pair; both fixtures byte-identical by decoded-pixel sha256. Earns HUD-1's claim. Three fake-green vectors closed (orthogonality, collision, staleness); the collision one (shared media-vault, not distinct worktree roots) was caught before it could fake-green.
3. **Records the RH-4 scope finding (honest, load-bearing):** the verdict covers **two** fixtures, not six. The four authored at `753be05f` postdate both endpoints and structurally cannot form before/after pairs. The two that exist are tool-of-the-day and concept-of-the-day — the latter is the most diagnostic case (ACCENT rewire), so the scope is **sufficient**, not degraded. **Banked lesson:** author verification fixtures at or before the baseline they verify against.
4. **Resolves D-G2** (Mator/sprite naming — confirmed original/correct, render-neutral-orthogonal, outside mandate; RH-4 green confirms character-neutrality by measurement) and **flags D-G3** (the malformed unanchored `render-diagnostics/` gitignore, fixed in `17476c5e`).
5. **Re-points the ledger:** HUD-RH ✅ complete; HUD-1 ✅ fully done; **HUD-2 unblocked** — and the HUD-2→HUD-8 path that freezes `DailyVideoSchema` (the LS signal) is now live.

**Scope (this rev's active surface):** `@sa/render-diagnostics/**` (RH-3 pipeline-C, committed `17476c5e`); RH-4 render driver (out-of-tree, `/tmp` throwaway worktrees — touched nothing tracked, hud stayed at `17476c5e`). **Unchanged scope (Arc 1/2/3 per Rev E):** `@sa/render-remotion`, `@sa/episode-visuals`, `@sa/atmospherics`, `content-collections.ts`, Makefile/verify glue. **Out of scope:** comic-episodes/comic-slides source, episode IR/compiler/materializer internals, character-asset content correctness (D-G2, flagged).

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, cut from `feat/54-arxiv@aaffb5cd6b8ec5dc33f431e102082832740964d2`. Commits this phase: HUD-1 `abf6af85`; fixtures `753be05f`; backups-gitignore `21a3d019`; RH-2 `6f7df983`; videoRoot `9c3a7e5b`; **RH-3 `17476c5e`** (pipeline-C + gitignore anchor). zod 4.x, Node ≥22, npm workspaces. Operator = riverar. SOWs home: `sovereignagents-sows` (`sow/hud/`).

**Doctrine:** Rev 22 §I–II verbatim — grep first, **live bytes win (over recon, over this SOW's own prior claims, over the assistant's inferences)**, one idempotent reproducible artifact at a time with a **UNIQUE VERSIONED NAME** (a same-named stale file silently shadows the new one — earned again this phase, RH-3 v1→v5 and RH-4 v1→v3), read-only pre-flight + count==1 anchors + exit-3 fail-loud + `.bak`-once + POST-sentinel idempotency, sandbox-proven before delivery, APPLY≠COMMIT (the render is the only verdict — **now run, and green**), explicit-path commits (never `git add -A`). **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0.H Status of the rulings (everything Rev G put to master, now resolved)

Rev G ruled D-F1…D-F5 and flagged D-G1/D-G2 open. All are now closed; D-G3 added and resolved.

- **D-F1 — render verdict deferred-not-waived to RH-4. ✅ SATISFIED.** RH-4 ran; it is **GREEN**. HUD-1 is "landed, statically proven, **render-verified**." The hard gate before HUD-2 is cleared. The static proof *strongly implied* byte-identity; RH-4 *measured* it — the affine-fit-looks-perfect prediction replaced by the validation, exactly as D-F1 intended.
- **D-F2 — build the reusable daily-post analog. ✅ DELIVERED.** RH-3 is the pipeline-C extension of `@sa/render-diagnostics` (`17476c5e`), reusable for every Arc-2 visual gate.
- **D-F3/D-F4/D-F5 — banked (Rev G).** Principle banked (gate must not swallow its errors — re-earned in RH-4's own driver, §6); separate explicit-path commits held; pushed claim left, now earned by RH-4.
- **D-G1 — RH-3 comparator → frame-hash byte-identity, NOT PNG-bbox. ✅ RULED + BUILT.** Master ruled (a): HUD-1's verdict is "is the before/after frame byte-identical" (a hash question), not "where did a thing render to the pixel" (geometry — WP §C's bbox core, a different question). **Refined in build:** the live frame-hash is mp4-only (`hashRender` = ffmpeg framemd5, `discoverRenderOutput` globs `*.mp4`), so "point it at stills" was a new input mode, not a wiring change. The faithful implementation is a new `hashStill(png)` **leaf** (sha256 of decoded pixels) beside the mp4 `hashRender`. Honest accounting: **one spine, grown a still-input leaf** — reused the differ/report-schema/pipeline-abstraction/content-identifier; new = `hashStill` + `*.png` discovery + the freshness guard. Not pure reuse (new code), not a parallel tool (shares the spine). Surfaced the premise-disagreement to master rather than building past it — D-G1 refined cleanly rather than discovered-wrong at RH-4.
- **D-G2 — Mator/sprite naming. ✅ RESOLVED (and confirmed by measurement).** The rendered character is Mator, original and correct (operator-confirmed: HUD rendered Mator variants from the start). **RH-4 green is the measurement that closes it** — both endpoints render identically, so whatever character is in frame, the repatriation didn't change it. Content-correctness of the `assets/rod/` naming remains a character/sticker-pipeline question (not HUD's mandate), flagged to that owner. Record-of-honesty (Rev G): the assistant initially mislabeled the character as ProfRod by inferring from directory naming, corrected against the rendered bytes. Closed.
- **D-G3 — malformed gitignore (NEW this rev). ✅ FIXED.** `.gitignore:168` `render-diagnostics/` was **unanchored** and collaterally ignored the *tracked* `packages/render-diagnostics/` package — blocking new files (it surfaced when RH-3's three new files wouldn't stage). The package is tracked (47 files); the line was meant for a root-level scratch dir. Anchored to `/render-diagnostics/` (root-only) in `17476c5e`. A pre-existing latent trap, now closed; the staging gate caught it rather than a `-f` force-add papering over it.

---

## 1. What HUD is, and the target end-state (self-contained recap)

`@sa/hud-sm-shorts` generates, *fast*, little branded social-video shorts from one markdown file + a `make` command. Six **formats** (a `format`-keyed discriminated union in `content-collections.ts` → `DailyVideoSchema`): `tool-of-the-day`, `feature-update`, `quick-tip`, `article-spotlight`, `community-digest`, `concept-of-the-day`. Each renders through a **template** that composes shared primitives in the `VideoShell` chrome. Product bar: *"a video you would share with a friend."*

**The architectural wrong Arc 1 fixes:** the generic substrate `@sa/render-remotion` carried hud's *format vocabulary* plus a reverse tsconfig mapping. **HUD-1 repatriated that into `hud/src/brand/`** and severed the reverse dep — the prerequisite for growing the format set (HUD-8) and finishing the half-built intentions. Target end-state + full Arc 1/2/3 ledger in Rev E §0–§I (unchanged); compact ledger §7.

---

## 2. HUD-1 — FULLY DONE (status of record)

HUD-1 (`phase-hud-format-repatriation`, `abf6af85`) moved `VideoShell`/`formatTokens`/`motionSignatures` into `hud/src/brand/`, repointed six templates, severed the reverse tsconfig mapping, single-sourced ConceptOfTheDay's `ACCENT` (byte-identical value). 14 logical paths.

Proven (Rev F/G): tarball sandbox-proven (`d06a53e8…`); re-grounded against live `aaffb5cd` (14 anchors count==1); installed ALL GREEN (14 checks); tsc clean both packages; committed + pushed.

**The APPLY≠COMMIT gap is now CLOSED.** Rev F/G recorded the open gap: `abf6af85`'s message asserts "(render byte-identical)" but the verdict was unrun. **RH-4 ran it — GREEN.** HUD-1 is now "landed, statically proven, **render-verified**." D-F5's leave-the-claim is vindicated: RH-4 earned it retroactively, exactly the B-path mechanism. **HUD-1 is fully done per §10 acceptance.**

---

## 3. Ground-truth divergences discovered (all benign, resolved against the live tree)

Unchanged from Rev F/G §3 (the `.bak` twins, `posts.ts` virtual-module, Node floor). **Rev H adds the RH-4 worktree-precondition set** — a fresh detached `git worktree` is *bare* and needs, before it can render: (1) `node_modules` (symlink the hud worktree's — deps identical across `aaffb5cd`/`abf6af85`, HUD-1 moved source not `package.json`); (2) the render-neutral C2PA strip (`6f7df983`) **and** videoRoot export (`9c3a7e5b`) — both postdate the endpoints, applied to BOTH so the repatriation is the sole variable; (3) `.env` + vault symlinks; (4) Node 22. Each surfaced as a *captured render error* (RH-1 discipline), not a guess. Banked: enumerate what a bare worktree lacks up front, don't discover it one render at a time.

---

## 4. RH-1 + RH-2 — the harness repair (DONE, recap from Rev G)

RH-1 captured the real error (the `@svgr` C2PA namespace-tag failure on four rod SVGs — NOT a swallowed stderr, NOT media-vault; Rev G §4-corrected). RH-2 stripped the C2PA `<metadata>` render-neutrally (`6f7df983`) + committed the held videoRoot export (`9c3a7e5b`); the first still rendered. Unchanged from Rev G; recorded here for the closed-out record.

---

## 5. RH-3 — the reusable daily-post fixture-diff (DONE, committed `17476c5e`)

D-F2's deliverable, D-G1's ruling realized. A **pipeline-C extension** of `@sa/render-diagnostics` — the daily-post analog of pipeline-a (slides) / pipeline-b (episodes).

**One spine, one new leaf (honest accounting):**
- **Reused (spine):** `differ.ts` comparison logic (`hashStill` returns the same `HashRenderResult` shape, so a still pair diffs identically to a video pair); report schema; pipeline abstraction (`Pipeline` union + `render-driver` dispatch); `resolveContentId` — **untouched** (verified: its `/^(\d{3,})-(.+)$/` stem regex falls through to stem===slug on a date stem, correct for daily-posts).
- **New (leaf):** `hashStill(png)` — sha256 of decoded pixels via `sharp`, sibling of mp4-only `hashRender`; `pipeline-c.ts` invocation (`make hud-sm-shorts-still`); `runPipelineC` + `*.png` discovery; **S12 freshness guard** (refuse the verdict if the still predates its source — the anti-fake-green for RH-4); `contentDirFor` three-way (`c → content/daily-posts`); `RenderResult.stillPath?` (added, not `mp4Path` widened — smaller blast radius); `Pipeline` union + `PIPELINES` enum `+= "c"`.

**Fails-closed proofs run in-suite** (8 test files, 84 tests, green in the operator's environment): `hashStill` reports *different* on different PNGs (proven before trusted to say identical); freshness guard *aborts* on stale/missing/no-source. The verify step was **hardened** to assert the new tests were *collected and ran* (count rose 75→84, `pipeline-c.test.ts` present by name) — not merely that `npm test` exited 0; an earlier cut greened-by-not-looking (the test sat in `src/pipelines/__tests__/`, outside the package's `["test/**/*.test.ts"]` glob — never collected). Banked: a verify step must prove the NEW tests ran.

Cites WP Rev K §C as the lineage it extends (consumer #1 of the shared render-geometry spine; WP's furniture-geometry measurement is consumer #2, the bbox comparator — one spine, two comparators, two questions). Committed `17476c5e` (explicit paths, separate from HUD-1, D-F4) along with the D-G3 gitignore anchor.

---

## 6. RH-4 — HUD-1's render verdict: **GREEN** (the hard gate, cleared)

The two-throwaway-worktree render-and-diff at the exact pair HUD-1's claim names.

**Structure (ruled, executed):** two detached throwaway worktrees — `aaffb5cd` (baseline) and `abf6af85` (checkpoint) — render the valid fixtures in each (Node 22), `hashStill`-diff per format. The hud worktree stayed untouched at `17476c5e`; both throwaways cleaned up after. Rendering the *exact* endpoints (not current HEAD `17476c5e`) means the verdict needs no "RH-3 is render-orthogonal" assumption — and RH-4 green confirms render-neutrality by measurement, not inference.

**Three fake-green vectors, closed:**
1. **Orthogonality** — exact endpoints rendered; no assumption.
2. **Collision** — `still.mjs` writes to `$SA_MEDIA_ROOT/renders/comics` (the **shared media vault**, keyed on post+ratio NOT commit), so both endpoints write the *same* path and the second would overwrite the first — diffing a still against itself, fake-greening every verdict. **The driver's v1 design rested on a false premise** (distinct worktree render roots — there are none; the vault is shared). Fixed: capture each still **out of the shared vault** into a per-endpoint dir immediately after each render, before the next overwrites. The comparator *also* asserts the two resolved paths differ (refuses, exit 3, if not). This vector was caught by a false-alarm check *before* it could fake-green — the measure-twice payoff.
3. **Staleness** — per-fixture freshness guard (still must postdate its source); refused otherwise.

All four comparator cases proven in sandbox (identical→0, differ→1, collision→3, stale→3) before trusting any green.

**Setup precondition (ruled, applied):** `aaffb5cd` is pre-repatriation AND pre-C2PA-strip AND pre-videoRoot. All three render-neutral harness fixes applied to **both** endpoints so the repatriation import surgery is the **sole** variable. Honest framing of the verdict: **"repatriation verified render-neutral in isolation; C2PA strip + videoRoot held constant on both sides."**

**THE VERDICT:**

| Fixture | Format | baseline `aaffb5cd` | checkpoint `abf6af85` | Result |
|---|---|---|---|---|
| `2026-02-28` | tool-of-the-day | `4b0bcaed734688e2…` | `4b0bcaed734688e2…` | ✅ IDENTICAL |
| `2026-05-27` | concept-of-the-day | `15c42186a299bef8…` | `15c42186a299bef8…` | ✅ IDENTICAL |

Decoded-pixel sha256, identical both sides, both fixtures. **HUD-1's repatriation changed not a single rendered pixel** — including `concept-of-the-day`, the fixture that exercises the ACCENT rewire HUD-1 changed (the most likely place a repatriation defect would surface). **HUD-1's "(render byte-identical)" claim is EARNED.**

**The RH-4 scope finding (honest, load-bearing):** the verdict covers **two fixtures, not six.** The four authored at `753be05f` postdate *both* endpoints, so they're absent from both throwaway worktrees and **cannot form before/after pairs** — they verify the post-repatriation code accepts them (content-gen confirmed) but are structurally incapable of speaking to render-*neutrality*. The two that exist at both endpoints are tool-of-the-day and concept-of-the-day; the latter is the highest-signal case, so the scope is **sufficient, not degraded.** **Banked lesson:** author verification fixtures at or before the baseline they must verify against — a planning miss to avoid in future phases.

**Record-of-honesty (RH-4 driver):** the driver took several cuts (v1→v3) and manual corrections to reach the verdict — it discovered worktree preconditions one captured-error at a time (node_modules, videoRoot, the shared-vault collision premise), and its own render phase initially *swallowed stderr* (the exact RH-1 failure, in the verdict instrument itself — corrected to capture-and-print). Every miss was caught by a captured error or a false-alarm check, never by a wrong verdict slipping through. The instrument that produced the green was first proven, the hard way, to fail loud rather than fake a green. A v4 driver (the two final fixes — `case` for bash-3.2 instead of `declare -A`; the diff invoked from a `node_modules`-bearing dir since `NODE_PATH` doesn't apply to ESM `import`) is owed so the *reusable* gate runs clean on first invocation next time — small follow-on, does not affect this verdict (which is read from already-captured stills).

---

## 7. Updated tarball ledger

**Arc 1 — Consolidate** (byte-identical; strict order)

| # | Tarball | State |
|---|---|---|
| HUD-0 | — | ✅ recon returned (Rev E §II) |
| HUD-1 | `phase-hud-format-repatriation` | ✅ **FULLY DONE** — landed `abf6af85`, statically proven, **render-verified GREEN (RH-4)** |
| **HUD-RH** | **`phase-hud-render-harness`** | ✅ **COMPLETE.** RH-1 ✅ · RH-2 ✅ (`6f7df983`+`9c3a7e5b`) · RH-3 ✅ (`17476c5e`) · RH-4 ✅ **GREEN** |
| HUD-2 | `phase-hud-shim-retire` | **▶ UNBLOCKED** (RH-4 gate cleared); pinned Rev E §IV |
| HUD-3 | `phase-hud-hygiene` | pinned (Rev E §V); after HUD-2 (re-confirm hud `.bak` four against live tree — §3) |

**Arc 2 — Finish & Elevate** (per Rev E §VI, unchanged): HUD-4 watermark, HUD-5 living-backgrounds, HUD-6 motion-signatures, HUD-7 template-primitives, HUD-8a/b/c new formats, HUD-9 audio. **Each now has a proven render gate to run through (RH-3's pipeline-C).**

**Arc 3 — Guard:** HUD-10 boundary guards (frozen last; adds the §0.c LLM-quarantine to hud's restricted imports).

Ordering: HUD-1 ✅ → **HUD-RH ✅** → **HUD-2 (next)** → HUD-3 strict; 4–7 any order after 3; 8a→8b→8c after 7; 9 after 8a; 10 last. Phase-MS coordination unchanged (zero shared files). **Phase-LS coordination:** `SuggestionProvider` exists (`da400878`); HUD-LS gated on HUD's schema freeze (HUD-1 + HUD-8). **The HUD-2→HUD-8 path that freezes `DailyVideoSchema` — the signal LS waits on — is now live, because RH-4 unblocked HUD-2.** **Phase-WP coordination:** Rev K §C extended by RH-3 (consumer #1); WP's `measure-916-terminals.mjs` is reference consumer #2.

---

## 8. Decisions

**Resolved this rev (Rev H):** D-F1 → **SATISFIED** (RH-4 green); D-F2 → **DELIVERED** (`17476c5e`); D-G1 → **frame-hash byte-identity, built as a `hashStill` leaf** (premise-disagreement surfaced + refined, not built-past); D-G2 → **resolved** (Mator original/correct, confirmed by RH-4's measurement; naming is the character-pipeline owner's); D-G3 → **fixed** (gitignore anchored, `17476c5e`).

**New — banked lessons this rev (not open questions, recorded for future phases):**
- **Author verification fixtures at/before their baseline.** The four `753be05f` fixtures postdate both endpoints → unusable as before/after pairs. RH-4's scope is two fixtures as a result (sufficient — includes the highest-signal case — but a planning miss).
- **A reusable gate must run clean on first invocation.** The RH-4 driver discovered preconditions one error at a time and briefly swallowed its own stderr. v4 owed (bash-3.2 `case`; ESM-safe diff invocation) so the gate is genuinely reusable for Arc 2. Does not affect the RH-4 verdict.
- **Unique versioned artifact names, always.** Re-earned hard this phase (RH-3 v1→v5, RH-4 v1→v3); a same-named stale file in Downloads silently shadows the new one.

**Resolved earlier (unchanged):** ~~Option A vs B~~; ~~DailyPost retire-on-replace HUD-8a~~; ~~HUD-8b `jobs` collection~~; ~~convergence C1 = HUD-9~~ (Rev D/E). **Carry-forward (Rev E §VII):** HUD-7 ambition (3), HUD-5 authoring shape (4), shell naming (5), HUD-10 sign-off (6), HUD-4 watermark default (8), ConceptOfTheDay motion (9), HUD-9 fit policy (10), apps/preview mapping (11), repo-wide `.bak` chore (12), convergence path (13), HUD-LS seam sign-off (14).

---

## 9. Risks & gotchas (binding)

- **The render gate now exists AND has produced a green verdict.** RH-3's pipeline-C is the reusable gate for HUD-2…9; RH-4 proved it produces a trustworthy verdict (it was first shown to fail loud on stale/collision/missing before any green was trusted). Every Arc-2 cut runs through it.
- **RH-4's scope is two fixtures.** Any restatement of HUD-1's render-neutrality must say "the two fixtures present at both endpoints, including concept-of-the-day" — not "all six." The other four can't be before/after-verified (they postdate the baseline).
- **Worktree-render preconditions (banked, §3).** A bare detached worktree needs node_modules (symlink), the postdating render-neutral fixes (C2PA + videoRoot, both sides), `.env` + vault symlinks, Node 22 — before it renders. Enumerate up front.
- **Shared media vault = the collision axis.** All worktrees render into the one `$SA_MEDIA_ROOT` — NOT worktree-local dirs. Any before/after render-diff MUST capture each still out of the vault before the next overwrites. (RH-4 v1 got this wrong; the false-alarm check caught it.)
- **A gate must not swallow its own errors, and must prove its tests ran.** Re-earned twice this phase (RH-3 verify greened a no-run; RH-4 driver swallowed render stderr). Both fixed; banked as recurring.
- **C2PA rot is a recurring asset hazard.** Canva re-exports inject `<c2pa:manifest>` namespace tags that break `@svgr`. `strip_c2pa.py` is the per-incident remedy; an intake-time guard is a candidate chore for the asset-pipeline owner. RH-2's fix is worktree-local, to merge to integration when the arXiv branch lands.
- **Node-22 floor; compositionId cosmetic; `.bak` divergence; render-cli shared; carry-forward Rev E §VIII** — all unchanged from Rev G §9.

---

## 10. Acceptance

**HUD-1 fully done (D-F1) — ✅ MET.** The §2 static proof **plus** RH-4's before/after still-diff green (the render verdict the commit message claims). Both satisfied. HUD-1 is render-verified.

**HUD-RH done — ✅ MET.** `make hud-sm-shorts-still` renders (RH-1/RH-2); a reusable daily-post fixture-diff exists, built as a `@sa/render-diagnostics` pipeline-C extension citing WP Rev K §C, with fails-closed proofs running in-suite (RH-3, `17476c5e`); HUD-1's render verdict is green (RH-4); all committed via explicit paths. **The daily-post render gate exists and is proven for HUD-2…9.**

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic (negatives read 0); one `VideoShell` repo-wide in hud; the unfinished intentions finished; nine formats render, each share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired. **Next concrete step: HUD-2 (`phase-hud-shim-retire`), now unblocked.**

*End — Phase HUD Rev H. HUD-RH is complete and HUD-1 is render-verified: the repatriation changed not a single rendered pixel on the fixtures that can prove it, including the one most likely to have caught a defect — measured, not assumed, by an instrument first proven to fail loud rather than fake a green. The static proof said "should be byte-identical"; the bytes said "is"; the bytes won. HUD-2 is unblocked, and the path to the DailyVideoSchema freeze LS waits on is live. Consolidate, finish, elevate; APPLY≠COMMIT — and the render was the verdict; live bytes win.*
