# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev F

**Status:** 🟢 ACTIVE. **HUD-1 is mechanically landed** (re-grounded against live `aaffb5cd`, content-gen green, tsc clean both packages, committed `abf6af85`, pushed). **Blocked at the render verdict** by a *pre-existing* daily-post render-harness break (not HUD-1's code). This rev reports the landing, the discoveries, and proposes a new **HUD-RH** (render-harness repair) phase — and asks the planning authority for direction (§0.F) before HUD-1 is declared done and HUD-2/HUD-8 proceed.

**Rev E delta (recap):** §0.c added — hud mapped onto Phase LS's vocabulary; the plug-in seam pinned (**LLM → frozen frontmatter, never LLM → IR**); HUD-LS sketched/deferred; `content-collections.ts` logged as the one LS-shared file.

**Rev F delta:**
1. Records the **post-Rev-E program migration** the planning authority should know: dedicated **git worktrees** per track (hud now lives in `sovereignagents-hud/` on `feat/hud-format-repatriation`, cut from `feat/54-arxiv@aaffb5cd`); **SOWs moved to `sovereignagents-sows`** (this file's home); **Phase LS shipped its `SuggestionProvider` engine** (`da400878`) and merged its notation engine onto integration (`aaffb5cd`) — the HUD-LS dependency named in §0.c.4 now *exists*.
2. Reports **HUD-1 landed** with the full ledger of what was proven, and the one honest gap (the commit message asserts "render byte-identical" but the render verdict has not run — APPLY≠COMMIT).
3. Reports the **render-harness discovery**: the daily-post still/render path has *multiple independent pre-existing breaks* and has evidently not run end-to-end in a long time; episodes have a `fixture-capture/probe/diff` visual-regression workflow, **daily-posts have no analog**.
4. Authors the **six-format fixture set** (the unit of render-verification) — validated against the live cc schema and accepted by `content-gen`.
5. Proposes **HUD-RH** as its own phase and puts the sequencing decision (A vs B) and three harness decisions to the planning authority.

**Scope (this rev's active surface):** `@sa/hud-sm-shorts/src/render/**` (harness repair — `extract-post.mjs`, `paths.mjs`, `still.mjs`), `packages/render-cli/src/render-loop.mjs` (swallowed-stderr), `content/daily-posts/**` (fixtures), `@sa/render-diagnostics` (read — candidate diff engine). **Unchanged scope (Arc 1/2/3 per Rev E):** `@sa/render-remotion`, `@sa/episode-visuals`, `@sa/atmospherics`, `content-collections.ts`, Makefile/verify glue. **Out of scope:** comic-episodes/comic-slides source, the episode IR/compiler/materializer internals.

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, cut from `feat/54-arxiv@aaffb5cd6b8ec5dc33f431e102082832740964d2` (post-LS-merge). HUD-1 committed at `abf6af85`. zod 4.x, Node ≥22, npm workspaces. Operator = riverar.

**Doctrine:** Rev 22 §I–II verbatim — grep first, live bytes win, one idempotent `.tar.gz` at a time (`install.sh`/`verify.sh` + stdlib `apply_*.py`, count==1 anchors, POST-sentinel idempotency, exit-3 fail-loud, sandbox-proven before packaging), APPLY≠COMMIT (the render is the only verdict on render-neutrality), explicit-path commits (never `git add -A`). **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0.F Direction requested (the reason this rev exists)

HUD-1 is the byte-identical repatriation Arc 1 is built on. It is *landed and statically proven*, but its **render byte-identity verdict has not been measured**, because the harness that would measure it is broken in ways that predate HUD-1. The planning authority's direction is requested on five points; recommendations given, but these are the authority's to set.

- **D-F1 — sequencing (A vs B). The load-bearing decision.**
  - **A:** Keep HUD-1 *open* until a real before/after six-format still-diff is green. Drive the harness repair under HUD-1's banner; HUD-2/8 wait.
  - **B (recommended):** **Accept HUD-1's render-neutrality on the static proof now** (byte-identical relocated source + content-gen green + tsc clean both packages; HUD-1 is a *pure import-repatriation* with byte-identical token values), commit the fixture set, **book HUD-RH as its own phase** whose first act is the six-format before/after still-diff — *retroactively confirming HUD-1* and standing up the render gate every later HUD cut needs. Rationale: the harness needs a dedicated repair pass that benefits all of Arc 1/2; finishing it as a footnote under a clean repatriation muddies a clean commit, and three independent pre-existing breaks (§4) are clearly their own body of work.
- **D-F2 — HUD-RH scope.** Minimal (get one still rendering; diff the six by hand once) **vs** build a **daily-post analog of the episode `fixture-capture/probe/diff` workflow** (reusable for every Arc-2 visual gate). *Recommended: build the analog* — it pays for HUD-4…9 and matches the episode discipline; the `@sa/render-diagnostics` engine may already provide the diff half (§6).
- **D-F3 — swallowed stderr.** `packages/render-cli/src/render-loop.mjs:76` runs `execSync` with no piped stderr, so the real Remotion error is invisible (`stderr: null`). *Recommended: fix regardless* — it's the gate the whole program leans on for render verdicts; debugging blind is the tax we're paying right now.
- **D-F4 — commit hygiene.** The `videoRoot` harness fix and the four authored fixtures commit as **their own explicit-path commits, separate from HUD-1's `abf6af85`** (repatriation stays a clean, single-purpose commit). *Recommended: confirm* — it's standard separate-concern discipline.
- **D-F5 — the already-pushed claim.** `abf6af85`'s message says "(render byte-identical)" but the verdict is unrun. History is pushed; doctrine forbids rewrite. *Recommended:* leave it; HUD-RH's first green diff confirms it; this SOW records the APPLY≠COMMIT gap openly. (Alternative: a follow-up `docs:` commit annotating the gap.)

Carry-forward Arc-2 decisions (Rev E §VII 3,4,5,6,8,9,10,11,12,13,14) are unchanged and not re-litigated here; this rev's ask is scoped to getting HUD render-verifiable.

---

## 1. What HUD is, and the target end-state (self-contained recap)

`@sa/hud-sm-shorts` generates, *fast*, little branded social-video shorts from one markdown file + a `make` command. Six **formats** (a `format`-keyed discriminated union in `content-collections.ts` → `DailyVideoSchema`): `tool-of-the-day`, `feature-update`, `quick-tip`, `article-spotlight`, `community-digest`, `concept-of-the-day`. Each renders through a **template** (`packages/hud-sm-shorts/src/templates/*.tsx`) that composes shared primitives and wraps them in the `VideoShell` chrome ("Sovereign Agents command center"). The product bar: *"a video you would share with a friend."*

**The architectural wrong Arc 1 fixes:** the generic substrate `@sa/render-remotion` carried hud's *format vocabulary* (`formatAccents`/`formatLabels`/`VideoFormat` in `tokens.ts`, `FORMAT_MOTION`/`FORMAT_STATUS`, `VideoShell.tsx`) plus a reverse `@sa/hud-sm-shorts/schemas` tsconfig mapping. **HUD-1 repatriates that vocabulary into `hud/src/brand/`** and severs the reverse dep — the prerequisite for growing the format set (HUD-8) and finishing the half-built intentions (watermark, motion table, audio) without editing the substrate. Target end-state, render-delta contract, and the full Arc 1/2/3 ledger are in Rev E §0–§I (unchanged); the compact ledger is carried in §7 below.

---

## 2. HUD-1 — landed (status of record)

HUD-1 (`phase-hud-format-repatriation`) moves `VideoShell`, `formatTokens` (`formatAccents`/`VideoFormat`/`formatLabels`), and `motionSignatures` (`FORMAT_MOTION`/`FORMAT_STATUS`) into `hud/src/brand/`; repoints the six templates' imports; severs the reverse tsconfig mapping; and single-sources ConceptOfTheDay's `ACCENT` (was hardcoded `"#1E5A6F"`, now `formatAccents["concept-of-the-day"]`, value byte-identical).

**What was proven, in order:**
1. **Tarball cut and sandbox-proven** — idempotent installer (read-only pre-flight that validates every count==1 anchor before any write → exit-3 fail-loud leaving the tree byte-untouched; `.bak`-once out-of-tree backups; POST-sentinel idempotent re-run = no-op), deterministic + reproducible (`tar --sort=name --owner=0 --group=0 --numeric-owner --mtime=...`, byte-identical across rebuilds), final artifact `sha256 d06a53e8…`. Ships `reground.sh` (read-only anchor re-validation), `install.sh`, `verify.sh`.
2. **Re-grounded against the live post-LS-merge tree** — `reground.sh` ran in the worktree at `aaffb5cd`: **all anchors match live bytes (count==1)**. The LS notation-engine merge touched only `packages/narrative-author/**`, disjoint from HUD's render-remotion/template surface; the §0.c `content-collections.ts` coordination point did *not* arise. The cut1 recon was a pre-merge snapshot; this re-ground is the live confirmation the doctrine requires.
3. **Installed + verified ALL GREEN** in the worktree (14 checks: sentinel present, `formatAccents`/`VideoShell` count in `render-remotion/src` == 0, exactly one `export const VideoShell` repo-wide, reverse mapping gone, motionSignatures export gone, templates repointed, ConceptOfTheDay ACCENT single-sourced).
4. **Typecheck clean both packages** — `tsc -p packages/render-remotion --noEmit` clean; `tsc -p packages/hud-sm-shorts --noEmit` clean after `make content-gen` regenerated the virtual `content-collections` module.
5. **Committed `abf6af85`, pushed** to `feat/hud-format-repatriation`; remote corrected from a stale redirect to `sovereignagents/sovereignagents-platform`. The diff is 14 logical paths (3 brand adds, 3 substrate mods, 6 template mods, 2 substrate deletions), surfaced by git as 2 renames + 1 create + 9 mods (rename detection paired the moved files — same tree, correct).

**The one honest gap (APPLY≠COMMIT):** `abf6af85`'s message asserts "(render byte-identical)" but **the render verdict has not been run** — the static gates above prove the *code* is correct; only a render proves it *renders* the same. This was flagged at commit time and is the subject of §0.F D-F1/D-F5. HUD-1 is "landed and statically proven," **not** "render-verified."

---

## 3. Ground-truth divergences discovered (all benign, resolved against the live tree)

The doctrine's "live bytes win" earned its keep — three places where the live tree differed from the cut1 recon snapshot, each resolved without incident:

- **The three render-remotion `.bak` twins were already absent.** cut1 captured `VideoShell.tsx.bak`/`motionSignatures.ts.bak`/`tokens.ts.bak` as committed residue (pre-merge); on the live branch they're gone (a hygiene pass or the squash removed them). `remove_old.py`'s idempotent branch absorbed it ("already removed; no-op"). **Consequence:** HUD-1's commit is **14 tracked paths, not 17** — the `.bak` twins aren't tracked here. (HUD-3's §V.3 `.bak` sweep should re-confirm the *hud* four against the live tree before anchoring.)
- **`posts.ts` tsc error is pre-existing.** `packages/hud-sm-shorts/src/data/posts.ts:2 Cannot find module 'content-collections'` is the standard "virtual module not built in a fresh checkout" condition; not in HUD-1's commit; cleared by `make content-gen`. Independent of the repatriation.
- **Node floor.** The worktree's first `npm install` ran on Node 18 (engines require ≥22); renders/tsc need 22+. Switched to 22 and reinstalled clean before any render attempt — the runtime must not be a variable in a byte-identity diff.

---

## 4. The render-harness discovery (the blocker, and it isn't HUD-1)

Attempting the render verdict surfaced that **the daily-post still/render path has not run end-to-end in a long time** — three *independent, pre-existing* breaks, none in HUD-1's 14 paths, none introduced by the repatriation:

1. **`videoRoot` never exported.** `packages/hud-sm-shorts/src/render/extract-post.mjs:12` imports `{ repoRoot, videoRoot, generatedCollectionsPath }` from `./paths.mjs`, but `paths.mjs` exports only `comicRoot`/`repoRoot`/`generatedCollectionsPath()`/`outDir()` — **at `aaffb5cd` as well as now** (confirmed via `git show aaffb5cd:…`). So the still harness was broken before HUD-1's branch existed. `videoRoot` is used only to anchor `.render-cache` at the package root, which is exactly `comicRoot` (a stale name from when this code lived in the comic package). *Fix staged (uncommitted):* one line in `paths.mjs` — `export const videoRoot = comicRoot;`. (A transient duplicate-export regression from a re-run perl edit was de-duped; `node --check` passes.)
2. **Composition id `…-916` is cosmetic, not a bug.** `registry.ts:369 const ratio = ar.replace("x","")` turns `9x16`→`916`, `1x1`→`11`, `16x9`→`169`. **Both** registration (`root.tsx` → `getCompositions()` → `compositionId()`) and lookup (`still.mjs:39` → `compositionId()`) call the same helper, so the ids *match each other*. Ugly, internally consistent — **do not touch `registry.ts`** (it would churn 36 ids for cosmetics).
3. **The real render error is swallowed.** With (1) fixed, `make hud-sm-shorts-still post=2026-02-28` reaches `npx remotion still ToolOfTheDay-916 …` and fails `status: 1` with **`stderr: null`** — `packages/render-cli/src/render-loop.mjs:76` runs `execSync` without piping the child's stderr, so the actual Remotion failure is invisible. **We do not yet know the real error** (candidates: a missing media-vault link — `make link-fonts`/`link-compiled`, `SA_MEDIA_ROOT` unset, a font/KaTeX asset — but **unconfirmed; we will not guess**). Surfacing it is D-F3 and HUD-RH's first step.

**The structural finding:** the **episode** pipeline has a committed visual-regression workflow — `make fixture-capture` (baseline) / `fixture-probe` (determinism) / `fixture-diff baseline=… checkpoint=…` (zero-delta gate), powered by `@sa/render-diagnostics`, plus `episode-midpoints` (one still per moment). The **daily-post** pipeline has **no analog** — only raw `hud-sm-shorts-still` / `-render`. So there is no turnkey "is this hud cut render-neutral?" gate today. That gap is *why* HUD-1's render verdict has no clean runway, and it will gate every Arc-2 eyeball/diff cut too.

---

## 5. The six-format fixture set (the unit of render-verification)

Render-neutrality is proven by rendering the **same committed fixture before and after** the change and showing the frames identical — the pre-repatriation render *is* the baseline (not a separately-stashed reference). That requires one committed fixture per format. Ground truth: only `tool-of-the-day` (`2026-02-28.md`) and `concept-of-the-day` (`2026-05-27-attention-equation.md`) existed. **Four authored** to fill the gaps, in house voice, each conforming to its `DailyVideoSchema` branch:

| Format | Fixture | Notes |
|---|---|---|
| feature-update | `2026-03-12-openclaw-parallel-agents.md` | product/title/changes/impact/version |
| quick-tip | `2026-04-03-pin-your-context-window.md` | title/category/explanation/example |
| article-spotlight | `2026-04-21-quantization-survey.md` | title/author/publication/takeaways/teaser |
| community-digest | `2026-05-09-week-in-local-ai.md` | period/items[] |

**Validated twice:** (a) against a faithful port of the live cc daily-post schema (the validator first *proved itself* by passing the two real fixtures and rejecting a bad enum), then (b) by the authoritative gate — `make content-gen` accepted all four (**124 → 128 documents**, no Zod error), and per-format coverage now shows a committed file on all six format lines. **Uncommitted pending §0.F** (they commit with HUD-RH, or now under D-F4). `concept-of-the-day` is the **highest-signal** fixture for HUD-1: it exercises the ACCENT rewire (`"#1E5A6F"` → `formatAccents["concept-of-the-day"]`) — if any format's frames diverge, it is the most likely and most diagnostic.

---

## 6. Proposed phase — HUD-RH (`phase-hud-render-harness`)

A repair-and-instrument phase that makes the daily-post path render-verifiable. **Not a source refactor of hud's templates/substrate** — it touches `src/render/**` harness `.mjs` + `render-cli` + adds a fixture-diff path. Diagnosis precedes code (grep-first); each code fix is its own small explicit-path commit, separate from HUD-1; the daily-post diff harness follows the idempotent-tarball doctrine.

**RH-1 — surface the error.** Pipe stderr in `render-loop.mjs:76` (`execSync(..., { stdio: 'inherit' })` or capture+rethrow) so the real Remotion failure prints. Commit as a harness-quality fix (D-F3).

**RH-2 — fix the real break.** Whatever RH-1 reveals — most likely a media-vault link (`make link-fonts`/`link-compiled`) or `SA_MEDIA_ROOT`/asset issue — fixed against the live code, grep-first, no guessing. `videoRoot` (§4.1) commits here too. Gate: `make hud-sm-shorts-still post=2026-02-28 format=9x16 frame=30` renders a PNG.

**RH-3 — the daily-post fixture-diff harness (D-F2).** A thin analog of the episode `fixture-capture/diff` for daily-posts: render each format's fixture to **stills** (byte-identity unit — video muxing is nondeterministic; stills are the correct gate) at fixed frame(s) × the three ratios, sha/pixel-compare two trees. **Investigate reusing `@sa/render-diagnostics`** (its `diff` is directory-based and may already accept hud stills) before writing a new comparator. Wire a `make hud-sm-shorts-fixture-diff` (or extend `fixture-capture`) so the gate is one command for every future HUD cut.

**RH-4 — run HUD-1's render verdict.** Through RH-3: render the six fixtures at `aaffb5cd` (pre-repatriation code; drop the same fixture bytes on disk — content constant, import paths the only variable) and at `abf6af85`; per-format still-diff, Node 22 both times. **All identical → HUD-1's "(render byte-identical)" claim is earned, retroactively (B path).** Any differ → real defect in HUD-1's import surgery → forward-fix commit, pin the delta.

**Acceptance (HUD-RH done):** `make hud-sm-shorts-still` renders for all six formats × three ratios; a one-command daily-post fixture-diff exists and is documented; HUD-1's six-format before/after diff is green (or its delta pinned and fixed). Fixtures + harness fixes committed (explicit paths). The render gate now exists for HUD-2…9.

---

## 7. Updated tarball ledger

**Arc 1 — Consolidate** (byte-identical; strict order)

| # | Tarball | State |
|---|---|---|
| HUD-0 | — | ✅ recon returned (Rev E §II) |
| HUD-1 | `phase-hud-format-repatriation` | ✅ **landed `abf6af85`**, statically proven; ⏳ render verdict pending HUD-RH |
| **HUD-RH** | **`phase-hud-render-harness`** | **NEW — proposed §6.** Repair the daily-post render path + build the fixture-diff gate + run HUD-1's render verdict. Gates HUD-2 and all Arc-2 visual cuts. |
| HUD-2 | `phase-hud-shim-retire` | pinned (Rev E §IV); after HUD-RH |
| HUD-3 | `phase-hud-hygiene` | pinned (Rev E §V); after HUD-2 (re-confirm hud `.bak` four against live tree — §3) |

**Arc 2 — Finish & Elevate** (per Rev E §VI, unchanged): HUD-4 watermark, HUD-5 living-backgrounds, HUD-6 motion-signatures, HUD-7 template-primitives, HUD-8a/b/c new formats (announcement / job-spotlight / shoutout), HUD-9 audio (materializer adoption). **Each now has a render gate to run through (HUD-RH's deliverable).**

**Arc 3 — Guard:** HUD-10 boundary guards (frozen last; adds the §0.c LLM-quarantine to hud's restricted imports).

Ordering: HUD-1 → **HUD-RH** → HUD-2 → HUD-3 strict; 4–7 any order after 3; 8a→8b→8c after 7; 9 after 8a; 10 last. Phase-MS coordination unchanged (zero shared files). **Phase-LS coordination now live:** the `SuggestionProvider` engine exists (`da400878`) — HUD-LS (Rev E, deferred) is unblocked *as a future*, gated on HUD's own schema freeze (HUD-1 + HUD-8); nothing in this rev builds it.

---

## 8. Decisions

**New (Rev F) — direction requested, see §0.F:** D-F1 sequencing (A vs B; **rec B**), D-F2 HUD-RH scope (**rec: build the reusable daily-post fixture-diff**), D-F3 swallowed stderr (**rec: fix**), D-F4 commit hygiene (**rec: confirm separate commits**), D-F5 the pushed claim (**rec: leave; HUD-RH confirms**).

**Resolved earlier:** ~~Option A vs B (recon 1)~~; ~~DailyPost retire-on-replace HUD-8a~~; ~~HUD-8b reference the `jobs` collection~~; ~~convergence C1 = HUD-9~~ — all per Rev D/E.

**Carry-forward (unchanged from Rev E §VII):** HUD-7 ambition (3), HUD-5 authoring shape (4), shell naming (5), HUD-10 sign-off (6), HUD-4 watermark default (8), ConceptOfTheDay motion blur-vs-impact (9), HUD-9 fit policy (10), apps/preview mapping confirm (11), repo-wide `.bak` chore (12), convergence path (13), HUD-LS seam sign-off (14).

---

## 9. Risks & gotchas (binding)

- **The render gate itself was unexercised.** Three independent pre-existing breaks in the daily-post still path (§4) mean "render byte-identical" had no runway until HUD-RH. Until HUD-RH lands, *no* hud cut (Arc 1 byte-identity or Arc 2 eyeball) can be render-verified — HUD-RH is a hard prerequisite for the whole program's render discipline on the hud side, not just HUD-1.
- **Stills, not video, for byte-identity.** Video muxing introduces encoder/timestamp nondeterminism → false diffs on identical input. The before/after gate compares **stills** at fixed frame/ratio (`hud-sm-shorts-still`), with `@sa/render-diagnostics` as the candidate comparator.
- **Worktree commit discipline (operational, learned this session):** explicit paths only, never `git add -A`. Deletions don't stage via `git add <path>` on this git version — use `git rm` or `git add -u <paths>`. Rename detection collapses moved files in `--name-only` counts; gate staged-set counts with `--no-renames`. The per-worktree `.sa-applied-tarballs.log` and the out-of-tree `.phase-hud-1-backups/` never enter a commit.
- **Node-22 floor.** Render/tsc both times on Node 22 so the runtime is not a variable; a worktree's fresh `npm install` may default to an older Node — check `node -v` before any render.
- **compositionId is cosmetic — do not "fix" it.** `…-916/-11/-169` are internally consistent (same helper both sides); changing `ar.replace("x","")` churns 36 ids for nothing.
- **`.bak` divergence (§3).** The render-remotion three were already absent; HUD-3's hud-four sweep must re-confirm against the live tree before anchoring (don't anchor on cut1's snapshot).
- **Carry-forward (Rev E §VIII):** substring traps (`VideoFormat` twin, `VideoShell` in tokens.ts comment — HUD-1 reworded it), per-file multi-line anchors captured live at cut, rules-of-hooks (HUD-6), schema-growth compile-by-construction (HUD-8), the LLM-quarantine (`hud-sm-shorts/src/**` must never import `@sa/narrative-author` or a model SDK — HUD-10 enforces structurally before HUD-LS).

---

## 10. Acceptance

**HUD-1 fully done means:** the §2 static proof (✅) **plus** HUD-RH's six-format before/after still-diff green (the render verdict the commit message claims). Until the latter, HUD-1 is "landed, statically proven, render-pending."

**HUD-RH done means:** `make hud-sm-shorts-still` renders for all six formats × three ratios from a clean worktree; the real render error is never again swallowed; a one-command daily-post fixture-diff exists and is documented (reusing `@sa/render-diagnostics` if it fits); HUD-1's render verdict is green (or its delta pinned/fixed); fixtures + harness fixes committed via explicit paths. **The daily-post render gate now exists for HUD-2…9.**

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic (negatives read 0); one `VideoShell` repo-wide in hud; the unfinished intentions finished; nine formats render, each share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired.

*End — Phase HUD Rev F. HUD-1 is landed and statically proven; the render verdict waits on a harness that was already broken — repair it as its own phase, then the diff confirms what the static proof already strongly implies. Consolidate, finish, elevate; APPLY≠COMMIT; live bytes win.*
