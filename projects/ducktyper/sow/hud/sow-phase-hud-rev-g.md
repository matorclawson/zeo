# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev G

**Status:** 🟢 ACTIVE. **HUD-1 is mechanically landed** (re-grounded against live `aaffb5cd`, content-gen green, tsc clean both packages, committed `abf6af85`, pushed). **HUD-RH is booked and underway:** master ratified the Rev F direction (D-F1…D-F5, §0.G), and **RH-1 and RH-2 have executed** — the daily-post still path now **renders** (HUD-1's first actual still produced). The render *verdict* (the before/after six-format diff) is still pending, deferred to RH-4 as a hard gate before HUD-2. This rev records the rulings, the RH-1/RH-2 results, **two Rev F assertions that the live bytes disproved** (and their corrections), and the re-scoped RH-3/RH-4 against the live `@sa/render-diagnostics` surface and WP's Rev K §C systematization.

**Rev F delta (recap):** reported HUD-1 landed; flagged the pre-existing render-harness break; authored the six-format fixtures (content-gen green); proposed HUD-RH; requested direction on D-F1…D-F5.

**Rev G delta:**
1. **Records master's five rulings** (§0.G), ratifying the Rev F asks: D-F1 → **B, conditioned** (accept HUD-1 on static proof, book HUD-RH, but *defer* the verdict to RH-4, don't waive it — RH-4 gates HUD-2); D-F2 → build the **reusable** daily-post analog on `@sa/render-diagnostics`; D-F3 → fix-first-regardless; D-F4 → separate explicit-path commits; D-F5 → leave the pushed claim.
2. **Records RH-1 + RH-2 executed.** RH-1 captured the real error (one unfiltered `tee` run). RH-2 fixed the thing the error *named*. The still renders. Two commits landed (`6f7df983`, `9c3a7e5b`), HUD-1 stays the clean 14-path repatriation.
3. **Corrects two Rev F assertions the live bytes disproved** (§4-corrected): the "swallowed stderr" claim (Rev F §4.3/§6/§9 — RH-1 was wrongly framed as fixing a swallow) and the leading RH-2 suspect (Rev F §4.3/§6 named media-vault/`SA_MEDIA_ROOT`; the real break was a corrupted asset). Live bytes won over the SOW's own prior text, exactly as doctrine requires.
4. **Re-scopes RH-3/RH-4** against the *live* `@sa/render-diagnostics` surface (recon'd this session) and WP Rev K §C (the now-filed render-geometry systematization). RH-3 is the forcing-function extraction; the package is already the shared spine and is *built to extend* (pipeline-A/B dispatch, pipeline-scoped content-identifier).
5. **Flags two cross-track items for master** (§8): the Mator/sprite-naming question (content-correctness, not HUD-RH's mandate, render-neutral-orthogonal) and the RH-3 comparator architecture question (frame-hash vs PNG-bbox).

**Scope (this rev's active surface):** `packages/assets/src/assets/rod/*.svg` (RH-2 — C2PA strip, **DONE**), `@sa/hud-sm-shorts/src/render/paths.mjs` (`videoRoot` export, **DONE**), `content/daily-posts/**` (fixtures, committed `753be05f`), `@sa/render-diagnostics/**` (RH-3 — extend to daily-posts, **NEXT**). **Corrected out of scope (vs Rev F):** `packages/render-cli/src/render-loop.mjs` — **no edit; it already inherits stdio** (see §4-corrected). **Unchanged scope (Arc 1/2/3 per Rev E):** `@sa/render-remotion`, `@sa/episode-visuals`, `@sa/atmospherics`, `content-collections.ts`, Makefile/verify glue. **Out of scope:** comic-episodes/comic-slides source, the episode IR/compiler/materializer internals, character-asset content correctness (flagged to master, §8).

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, cut from `feat/54-arxiv@aaffb5cd6b8ec5dc33f431e102082832740964d2` (post-LS-merge). HUD-1 at `abf6af85`; fixtures at `753be05f`; backups-gitignore at `21a3d019`; **RH-2 at `6f7df983`; videoRoot at `9c3a7e5b`.** zod 4.x, Node ≥22, npm workspaces. Operator = riverar. SOWs home: `sovereignagents-sows` (`sow/hud/`).

**Doctrine:** Rev 22 §I–II verbatim — grep first, **live bytes win (over recon snapshots AND over this SOW's own prior claims)**, one idempotent artifact at a time (sandbox-proven before delivery; read-only pre-flight; `.bak`-once; POST-sentinel idempotency; exit-3 fail-loud), APPLY≠COMMIT (the render is the only verdict on render-neutrality), explicit-path commits (never `git add -A`). **Where this doc disagrees with the live repo, the live repo wins** — and Rev G itself is proof of the rule: it corrects Rev F where the bytes disagreed.

---

## 0.G Direction received (master's rulings on the Rev F asks)

Rev F (§0.F) requested direction on five points. Master ruled all five this session; recorded here as binding. The through-line: B is correct, but "accept" means **defer the verdict, not waive it.**

- **D-F1 — sequencing → B, conditioned. The load-bearing ruling.** Accept HUD-1's render-neutrality on the static proof now (pure import-repatriation, byte-identical token values, re-grounded against live `aaffb5cd`, content-gen green, tsc clean both packages, 14 anchors count==1); book **HUD-RH as its own phase**. **The condition:** "accept" = the render verdict is **deferred to HUD-RH-4, not waived.** HUD-1 is "landed, statically proven, **render-pending**." **RH-4 is a hard prerequisite before HUD-2 proceeds** — not a nice-to-have that can slip. The trap B must avoid: "accept now" silently decaying into "never run the verdict," letting a static-green-the-render-never-checked claim become permanent by deferral — the program's core failure class. The static proof *strongly implies* render-neutrality, but "strongly implies" is the affine-fit-looks-perfect prediction; RH-4 is the validation. §10 acceptance (HUD-1 fully done = static proof **plus** RH-4 green) is ratified binding.
- **D-F2 — HUD-RH scope → build the reusable analog.** Not the one-off. Build the daily-post `fixture-capture/probe/diff` analog on `@sa/render-diagnostics`, because Arc 2 (HUD-4…9) is all visual cuts that each need a render-neutrality gate — build it once as shared infrastructure, reuse the engine. Same "factor out the reusable capability" logic as the LS `SuggestionProvider` extraction. Reuse the diff engine; build the daily-post capture/wiring around it.
- **D-F3 → fix-first-regardless, and it's higher priority than Rev F framed it.** [Ruled binding; **then partially mooted by the live bytes** — see §4-corrected. The *principle* stands and was banked: a gate that swallows the error it exists to report is the printed-comment-gate failure — an instrument that runs but can't tell you what it found. The *specific fix* turned out unnecessary: render-loop already inherits stdio.]
- **D-F4 → separate explicit-path commits. Confirmed.** The `videoRoot` fix and the fixtures commit as their own explicit-path commits, separate from HUD-1's `abf6af85`. HUD-1 stays the clean 14-path repatriation. The §9 worktree commit discipline (explicit paths, `git rm`/`git add -u` for deletions, `--no-renames` for staged-set counts, out-of-tree backups never committed) is ratified binding.
- **D-F5 → leave the pushed claim.** `abf6af85`'s "(render byte-identical)" is unrun; history is pushed; doctrine forbids rewrite. RH-4's green diff earns it retroactively; this SOW carries the APPLY≠COMMIT gap openly; **skip** the optional `docs:` annotation commit (the SOW is the record; a docs-commit adds noise).

**Cross-track flag raised with master (Rev F → ratified this session):** HUD is the **fourth pipeline** to independently need "render the fixture, measure/diff what actually rendered" (episodes, BR, WP, now HUD). Past rule-of-three → it's shared infrastructure, not per-track work. RH-3 must extend `@sa/render-diagnostics` as the shared spine, coordinated with WP's render-geometry-measurement systematization, not build a parallel tool. (Resolved into §6 below.)

Carry-forward Arc-2 decisions (Rev E §VII 3,4,5,6,8,9,10,11,12,13,14) unchanged and not re-litigated.

---

## 1. What HUD is, and the target end-state (self-contained recap)

`@sa/hud-sm-shorts` generates, *fast*, little branded social-video shorts from one markdown file + a `make` command. Six **formats** (a `format`-keyed discriminated union in `content-collections.ts` → `DailyVideoSchema`): `tool-of-the-day`, `feature-update`, `quick-tip`, `article-spotlight`, `community-digest`, `concept-of-the-day`. Each renders through a **template** (`packages/hud-sm-shorts/src/templates/*.tsx`) that composes shared primitives and wraps them in the `VideoShell` chrome ("Sovereign Agents command center"). The product bar: *"a video you would share with a friend."*

**The architectural wrong Arc 1 fixes:** the generic substrate `@sa/render-remotion` carried hud's *format vocabulary* (`formatAccents`/`formatLabels`/`VideoFormat` in `tokens.ts`, `FORMAT_MOTION`/`FORMAT_STATUS`, `VideoShell.tsx`) plus a reverse `@sa/hud-sm-shorts/schemas` tsconfig mapping. **HUD-1 repatriates that vocabulary into `hud/src/brand/`** and severs the reverse dep — the prerequisite for growing the format set (HUD-8) and finishing the half-built intentions (watermark, motion table, audio) without editing the substrate. Target end-state, render-delta contract, and the full Arc 1/2/3 ledger are in Rev E §0–§I (unchanged); the compact ledger is in §7 below.

---

## 2. HUD-1 — landed (status of record, unchanged from Rev F)

HUD-1 (`phase-hud-format-repatriation`) moves `VideoShell`, `formatTokens` (`formatAccents`/`VideoFormat`/`formatLabels`), and `motionSignatures` (`FORMAT_MOTION`/`FORMAT_STATUS`) into `hud/src/brand/`; repoints the six templates' imports; severs the reverse tsconfig mapping; and single-sources ConceptOfTheDay's `ACCENT` (was hardcoded `"#1E5A6F"`, now `formatAccents["concept-of-the-day"]`, value byte-identical).

Proven, in order: tarball cut + sandbox-proven (idempotent installer, read-only pre-flight, deterministic+reproducible, `sha256 d06a53e8…`); re-grounded against live `aaffb5cd` (all anchors count==1; LS merge disjoint); installed + verified ALL GREEN (14 checks); tsc clean both packages (after `make content-gen`); committed `abf6af85`, pushed. Diff = 14 logical paths (3 brand adds, 3 substrate mods, 6 template mods, 2 substrate deletions), surfaced as 2 renames + 1 create + 9 mods (rename detection).

**The honest gap (APPLY≠COMMIT), now with a runway:** `abf6af85`'s message asserts "(render byte-identical)" but the render verdict is unrun. As of Rev G the harness that would measure it **renders** (RH-1/RH-2 done) — so the verdict finally has a path. It runs at RH-4 (D-F1's hard gate). Until then HUD-1 remains "landed, statically proven, render-pending." **D-F5: the commit is left as-is; RH-4 earns the claim retroactively.**

---

## 3. Ground-truth divergences discovered (all benign, resolved against the live tree)

Unchanged from Rev F §3, recapped: the three render-remotion `.bak` twins were already absent (HUD-1's commit is **14 tracked paths, not 17**; `remove_old.py` idempotent branch absorbed it); `posts.ts:2 Cannot find module 'content-collections'` is the standard virtual-module-not-built condition (not in the commit; cleared by `make content-gen`); the worktree's first `npm install` ran on Node 18 — switched to 22 before any render.

**Rev G adds a fourth divergence, and it's the spine of this rev:** the render-harness break was **not** what Rev F's recon predicted. Two of Rev F's specific assertions were wrong; the live bytes corrected them. See §4-corrected — this is "live bytes win over the SOW's own prior claims" operating in real time, and it's banked as the rev's load-bearing lesson.

---

## 4-corrected. The render-harness break — what it ACTUALLY was (correcting Rev F §4)

Rev F §4 listed three pre-existing breaks and named a leading suspect for the real error. RH-1 (capture) and RH-2 (fix) executed; here is the corrected record. **Two of Rev F's claims are now disproven. The corrections are the point of this section.**

**4-c.1 — `videoRoot` never exported. CONFIRMED, fixed, committed.** As Rev F §4.1 stated: `extract-post.mjs:12` imports `videoRoot` from `paths.mjs`, which never exported it — broken at `aaffb5cd` too (pre-existing). Fix: one line, `export const videoRoot = comicRoot;`. **Committed `9c3a7e5b`** (explicit path, D-F4), *after* a still actually rendered through that path — earned, not asserted.

**4-c.2 — compositionId `…-916` is cosmetic. CONFIRMED, untouched.** Unchanged from Rev F §4.2: registration and lookup call the same `compositionId()` helper, so ids match. `registry.ts` not touched.

**4-c.3 — "the real error is swallowed." ❌ DISPROVEN.** Rev F §4.3 asserted `render-loop.mjs:76` runs `execSync` without piping stderr (`stderr: null`), swallowing the real error — and D-F3 ruled "fix it first." **The live bytes say otherwise.** `render-loop.mjs:76` already reads `execSync(cmd, { stdio: "inherit", cwd })` — stdio **is** inherited; the child's stderr goes straight to the terminal. The `stderr: null` Rev F saw was a *higher* wrapper re-printing the thrown error's `.output` array (null *because* stdio was inherited, not captured). The real Remotion error **printed to the terminal all along** — it had scrolled past, cut off by our own `tail`/`grep` filters. So RH-1 was **"capture the error" (one unfiltered `tee` run), not "fix a swallow."** **No `render-loop.mjs` edit. No `render-cli` blast-radius edit** — and the blast-radius grep confirms `render-cli` is shared by `comic-episodes`/`comic-slides`/`hud-sm-shorts`, so *not* editing it was doubly correct. **D-F3's principle survives** (a gate that swallows its errors is an instrument that can't speak — banked), but its specific fix was unnecessary.

**4-c.4 — the real break was a CORRUPTED ASSET, not media-vault/`SA_MEDIA_ROOT`. ❌ Rev F's suspect disproven.** Rev F §4.3/§6 named the leading RH-2 suspect as a missing media-vault link / unset `SA_MEDIA_ROOT` / font-KaTeX asset. The captured error named something else entirely:

> `Module build failed (from @svgr/webpack): SyntaxError: Namespace tags are not supported by default. React's JSX doesn't support namespace tags.` — on `packages/assets/src/assets/rod/default-right.svg`, at `<c2pa:manifest xmlns:c2pa="…">`.

Four right-facing rod SVGs (`default-right`, `rod-mouth-closed-right`, `rod-mouth-wide-right`, `rod-mouth-mid-right`) carry a Canva-injected **C2PA content-provenance manifest** — a `<c2pa:manifest>` namespace tag inside `<metadata>`. `@svgr/webpack` compiles SVG → JSX; JSX can't represent a namespaced tag (`throwIfNamespace` defaults true) → the whole Remotion bundle fails to build → no render. The four `[BABEL] deoptimised … rod/*.svg as it exceeds 500KB` notes are the same fingerprint (the base64 C2PA payload bloated them). **Pre-existing, introduced by commit `4aec2370 "adding rod facing the other side"`** (`git diff aaffb5cd` empty → byte-identical at the cut), entirely outside HUD's surface (`packages/assets`, not render-remotion or hud-sm-shorts). **The break was the asset, not the environment.** `SA_MEDIA_ROOT`/fonts were a red herring — the build dies *before* `staticFile()` ever resolves a font.

**RH-2 fix — render-neutral C2PA strip, committed `6f7df983`.** A stdlib script (`strip_c2pa.py`, sandbox-proven against synthetic SVGs matching the real structure) excises the single `<metadata>…</metadata>` byte-span per file — **raw-text excision, not an XML round-trip**, because ElementTree prunes "unused" namespace declarations and would have dropped `xmlns:xlink` while the rendering content's `xlink:href` base64 `<image>` refs remained. Proof of render-neutrality, on the live files: output == input-minus-metadata-span, `xmlns:xlink` preserved, rendering subtree byte-identical, well-formed XML, **all four `<c2pa:` namespace tags gone**. `.bak`-once per file (gitignored `*.svg.bak`, never committed). One subtlety banked: `rod-mouth-closed-right` reports a residual `c2pa` *substring* — it's a coincidental four-char run inside the legitimate base64 `<image>` payload, **not** a namespace tag (0 `c2pa:` usages, 0 `<c2pa`/`</c2pa` tags); harmless, and the render confirms it.

**The result: HUD-1's first actual still rendered.** `make hud-sm-shorts-still post=2026-02-28 format=9x16 frame=30` produced a clean `2026-02-28_9x16_poster.png`. The verdict *surface* now exists; the verdict itself is RH-4.

**Correction to a Rev-F-implied expectation (banked):** the strip removed the *break*, not the *bulk*. The rods stayed >500KB because the bulk is legitimate raster-`<image>` base64 (the art is raster-embedded-in-SVG), not the ~22KB C2PA text. The `>500KB` Babel note is a cosmetic deoptimisation warning, not a failure — the render proves it.

**The structural finding (unchanged, still load-bearing):** the **episode** pipeline has `fixture-capture/probe/diff` (powered by `@sa/render-diagnostics`) + `episode-midpoints`; the **daily-post** pipeline has **no analog**. That gap is why HUD-1's verdict had no runway and why it gates every Arc-2 cut. RH-3 closes it.

---

## 5. The six-format fixture set (the unit of render-verification) — COMMITTED

Render-neutrality is proven by rendering the **same committed fixture before and after** the change — the pre-repatriation render *is* the baseline. One committed fixture per format. Only `tool-of-the-day` (`2026-02-28.md`) and `concept-of-the-day` (`2026-05-27-attention-equation.md`) existed; **four authored** to fill the gaps, each conforming to its `DailyVideoSchema` branch:

| Format | Fixture | Notes |
|---|---|---|
| feature-update | `2026-03-12-openclaw-parallel-agents.md` | product/title/changes/impact/version |
| quick-tip | `2026-04-03-pin-your-context-window.md` | title/category/explanation/example |
| article-spotlight | `2026-04-21-quantization-survey.md` | title/author/publication/takeaways/teaser |
| community-digest | `2026-05-09-week-in-local-ai.md` | period/items[] |

Validated twice: (a) a faithful zod port of the live cc daily-post schema (proved itself by passing the two real fixtures + rejecting a bad enum), then (b) `make content-gen` accepted all four (**124 → 128 documents**, no Zod error). **Committed `753be05f`** (explicit paths, gated to 4, D-F4). `concept-of-the-day` is the **highest-signal** fixture for HUD-1: it exercises the ACCENT rewire — if any format's frames diverge at RH-4, it is the most likely and most diagnostic.

---

## 6. HUD-RH (`phase-hud-render-harness`) — status and re-scoped plan

A repair-and-instrument phase that makes the daily-post path render-verifiable. Not a source refactor of hud's templates/substrate. Diagnosis precedes code (grep-first); each fix its own small explicit-path commit, separate from HUD-1.

**RH-1 — capture the real error. ✅ DONE.** One unfiltered `make … still … 2>&1 | tee` run surfaced the `@svgr` namespace-tag failure on the rod SVGs. **No code patch** (stderr was never swallowed — §4-c.3). This *was* the diagnosis; it cost one render, not a render-cli edit.

**RH-2 — fix what the error named. ✅ DONE.** Strip the C2PA `<metadata>` from the four rod SVGs (render-neutral, proven), committed `6f7df983`. The held `videoRoot` fix committed `9c3a7e5b` — earned, because a still rendered through `paths.mjs`. `.env` copied from `sovereignagents-platform`; `make link-compiled link-fonts link-media` run (vault symlinks live) — **setup, not a commit** (`.env` gitignored, symlinks machine-local); done now so RH-4 isn't blocked. Gate met: a PNG renders.

**RH-3 — the reusable daily-post fixture-diff (D-F2). ▶ NEXT.** Re-scoped against the **live `@sa/render-diagnostics` surface** (recon'd this session) and **WP Rev K §C** (the now-filed render-geometry systematization, `841392d`). Findings that shape it:
- **The package is already the shared spine, and is *built to extend*.** Surface: `cli.ts` → `commands/{capture,probe,diff}.ts` → `core/{differ,frame-hash,pixel-diff,provenance,render-driver,sampler}.ts`, with a **`pipelines/pipeline-a` + `pipeline-b`** abstraction that `render-driver.ts` dispatches dynamically (pipeline-B = episodes, `comic-episodes`, "every 3rd frame"). `content-identifier.ts` is **already pipeline-scoped** (`resolveContentId(input, pipeline)` — "the same stem/slug pair exists in both pipelines"). So daily-posts slot in as a **pipeline-C** (`pipelines/pipeline-c.ts` + driver wiring) plus a `resolveContentId`/`contentDirFor` extension for `content/daily-posts/` (date-stem slugs). §C's "extract the core" is **partly already done** — render-diagnostics *is* the spine; RH-3 adds a consumer pipeline, it does not build greenfield.
- **WP Rev K §C is the boundary, and it's a memo not a built tool.** The shareable core is the **PNG-bounding-box-measurement core** (BR's `sharp` pixel-reading: `core/pixel-diff.ts`, BR's `scripts/sa-probe-harness.mjs`/`sa-tail-seam-scan.mjs`), wrapped with a **menu of isolation techniques** (sentinel-fill / identical-sprite-hold-constant / known-color-region — caller picks per render seam; WP proved sentinel-fill does *not* transfer across seams, so the core transfers and the isolation is per-case), the **instrument-can-lie cross-check** (PNG-vs-DOM where a DOM surface exists; frame-clip + measured-ratio-vs-computed-ratio guards where it doesn't), and the **S12 freshness guard** (mtime: refuse a verdict if the measured artifact predates the source under test — load-bearing for RH-4, which is before/after diffing and would silently fake-green on a stale read). RH-3 **extends Rev K §C's lineage** (cites it as the ask it fulfills), does **not** write a fresh parallel note. HUD's daily-post diff is consumer #1; WP's furniture-geometry measurement (`measure-916-terminals.mjs`, v2 freshness-guarded) is the documented consumer #2 (requested committed as the reference consumer — small WP follow-on).
- **The open architecture question (→ §8, for master):** render-diagnostics today drives **video** (mp4 frame-hash; `differ.ts` special-cases `pipeline==="b"`; sampler does frame strides). HUD-1's verdict is a **still-PNG diff**. §C's PNG-bbox core is a *different* comparator than the existing mp4-frame-hash path. So RH-3's design fork — does the daily-post still verdict (a) point the existing frame-hash `diff` at single-frame stills, or (b) factor §C's PNG-bbox core *into* render-diagnostics as a new still-comparator alongside the mp4 path — is an architecture call put to master, not guessed.

**RH-4 — run HUD-1's render verdict. ⏳ THE HARD GATE (D-F1).** Through RH-3: render the six fixtures at `aaffb5cd` (pre-repatriation code; same fixture bytes on disk — content constant, import paths the only variable) and at `abf6af85`; per-format still-diff, Node 22 both times, vault symlinks live (RH-2 setup done). **All identical → HUD-1's "(render byte-identical)" claim earned retroactively (B path).** Any differ → real defect in HUD-1's import surgery → forward-fix commit, pin the delta. **This is a hard prerequisite before HUD-2** (D-F1 condition).

---

## 7. Updated tarball ledger

**Arc 1 — Consolidate** (byte-identical; strict order)

| # | Tarball | State |
|---|---|---|
| HUD-0 | — | ✅ recon returned (Rev E §II) |
| HUD-1 | `phase-hud-format-repatriation` | ✅ **landed `abf6af85`**, statically proven; ⏳ render verdict pending RH-4 |
| **HUD-RH** | **`phase-hud-render-harness`** | **🟢 underway. RH-1 ✅ (`6f7df983` precursor), RH-2 ✅ (`6f7df983` + `9c3a7e5b`); still renders. RH-3 ▶ next, RH-4 ⏳ (gates HUD-2).** |
| HUD-2 | `phase-hud-shim-retire` | pinned (Rev E §IV); **after RH-4 (hard gate)** |
| HUD-3 | `phase-hud-hygiene` | pinned (Rev E §V); after HUD-2 (re-confirm hud `.bak` four against live tree — §3) |

**Arc 2 — Finish & Elevate** (per Rev E §VI, unchanged): HUD-4 watermark, HUD-5 living-backgrounds, HUD-6 motion-signatures, HUD-7 template-primitives, HUD-8a/b/c new formats, HUD-9 audio. **Each now has a render gate to run through (HUD-RH's RH-3 deliverable).**

**Arc 3 — Guard:** HUD-10 boundary guards (frozen last; adds the §0.c LLM-quarantine to hud's restricted imports).

Ordering: HUD-1 → **HUD-RH (RH-1→2→3→4)** → HUD-2 → HUD-3 strict; 4–7 any order after 3; 8a→8b→8c after 7; 9 after 8a; 10 last. Phase-MS coordination unchanged (zero shared files). Phase-LS coordination live (`SuggestionProvider` exists `da400878`; HUD-LS unblocked as a future, gated on HUD's schema freeze). **Phase-WP coordination now live:** Rev K §C filed (`841392d`); RH-3 is the forcing-function extraction it asked for.

---

## 8. Decisions

**Ruled this rev (Rev G), all binding (§0.G):** D-F1 → **B, conditioned** (defer verdict to RH-4, RH-4 gates HUD-2); D-F2 → **build the reusable daily-post analog**; D-F3 → **principle banked, specific fix mooted** (stderr never swallowed); D-F4 → **separate explicit-path commits, confirmed**; D-F5 → **leave the pushed claim, RH-4 earns it, skip the docs-commit**.

**Open — put to master this rev:**
- **D-G1 — RH-3 comparator architecture.** Does the daily-post still verdict (a) point render-diagnostics' existing **frame-hash** `diff` at single-frame stills, or (b) factor WP §C's **PNG-bbox** core into render-diagnostics as a new still-comparator alongside the mp4 path? (§6 RH-3.) *No recommendation yet — it's a spine-shape call that wants master + the recon evidence, not a guess.*
- **D-G2 — Mator/sprite naming (content-correctness, NOT HUD-RH's mandate).** The rendered character in the `tool-of-the-day` still is **Mator** — which the operator confirms is **original, correct behavior** (HUD rendered Mator variants from the start). The asset lives at `assets/rod/` under ProfRod-flavored names (`df-art-intake ## ProfRod -right sprite`, commit `4aec2370`). So either `rod/` is a character-agnostic right-facing-sprite directory, or `4aec2370` filed a Mator sprite under ProfRod names. **This is render-neutral-orthogonal** — identical before/after HUD-1, so it cannot affect RH-4's verdict — and it is **outside HUD-RH's mandate** (RH's job was "make it build," not "audit which sprite is in frame"). Flagged to the character/sticker-pipeline owner; HUD-RH fixes nothing here. (Possibly related: Rev K §F "boЯ mirrored-sprite on right-position beats — owed to master for the character/sticker pipeline.") **Record-of-honesty:** this rev's author initially mislabeled the rendered character as ProfRod by inferring from directory/target naming, then corrected against the rendered bytes and the diff (the two RH commits touch **zero** character-selection code — proven). Live bytes win over the assistant's own inference; banked.

**Resolved earlier (unchanged):** ~~Option A vs B (recon 1)~~; ~~DailyPost retire-on-replace HUD-8a~~; ~~HUD-8b `jobs` collection~~; ~~convergence C1 = HUD-9~~ (Rev D/E). **Carry-forward (Rev E §VII):** HUD-7 ambition (3), HUD-5 authoring shape (4), shell naming (5), HUD-10 sign-off (6), HUD-4 watermark default (8), ConceptOfTheDay motion (9), HUD-9 fit policy (10), apps/preview mapping (11), repo-wide `.bak` chore (12), convergence path (13), HUD-LS seam sign-off (14).

---

## 9. Risks & gotchas (binding)

- **The render *verdict* is still unrun.** RH-1/RH-2 made the harness *render*; they did not run the before/after diff. D-F1's condition is the guard against this decaying: **RH-4 is a hard prerequisite before HUD-2** — "accept HUD-1 on static proof" must not become "never measure it." The static proof strongly implies render-neutrality; RH-4 confirms it.
- **Live bytes beat the SOW's own prior text — this rev is the proof.** Rev F asserted a swallowed stderr and a media-vault suspect; both were wrong; the captured error corrected them. The lesson banked: a SOW's recon is a hypothesis, not ground truth — re-ground every assertion against live bytes before acting, including assertions this document itself made. (Cf. the assistant's ProfRod mislabel, §8 D-G2 — same failure class, same correction: trust the rendered bytes over the inferred label.)
- **A gate that swallows its errors is an instrument that can't speak.** D-F3's principle, banked even though its specific fix was unneeded: the render gate must surface its errors. (Here it already did — the error printed; our *filters* hid it. The fix was to stop filtering, not to stop swallowing.)
- **C2PA rot is a recurring asset hazard.** Canva re-exports inject `<c2pa:manifest>` namespace tags that break `@svgr` JSX compilation. Any future `assets/**/*.svg` intake through Canva is a latent build-break. The `strip_c2pa.py` pattern (locate the single `<metadata>` span, raw-text excise, prove render-neutral, `.bak`-once) is the reusable remedy. RH-2's fix is worktree-local on `feat/hud-format-repatriation`, **to merge to integration when the arXiv branch lands** (operator-confirmed topology); a broader intake-time guard is a candidate future chore.
- **Stills, not video, for byte-identity.** Video muxing introduces encoder/timestamp nondeterminism → false diffs. The before/after gate compares **stills** at fixed frame/ratio.
- **Worktree commit discipline (operational, banked):** explicit paths only, never `git add -A`. Deletions don't stage via `git add <path>` on this git version — use `git rm`/`git add -u`. Rename detection collapses moved files in `--name-only` counts; gate with `--no-renames`. The per-worktree `.sa-applied-tarballs.log`, out-of-tree `.phase-hud-1-backups/`, and `*.svg.bak` never enter a commit (the last two gitignored, `21a3d019` + RH-2's gitignore line).
- **Node-22 floor.** Render/tsc both times on Node 22; a fresh worktree `npm install` may default older — check `node -v`.
- **`SA_MEDIA_ROOT` + vault symlinks are a render precondition for the *full* six-format diff.** The `tool-of-the-day` still rendered without them (rod art is in-repo SVG; atmospherics are code-drawn), but `concept-of-the-day` (KaTeX + JetBrains Mono from `fonts/`) and any vault-media format will fail without `make link-compiled link-fonts link-media` after copying `.env` from `sovereignagents-platform`. Done this rev; required before RH-4.
- **compositionId is cosmetic — do not "fix" it** (`…-916/-11/-169`, same helper both sides).
- **`.bak` divergence (§3).** HUD-3's hud-four sweep must re-confirm against the live tree before anchoring.
- **render-cli is shared.** `comic-episodes`/`comic-slides`/`hud-sm-shorts` all import `render-loop.mjs`. Any future RH-era edit there is shared-infra surgery (and §4-c.3 confirms none was needed).
- **Carry-forward (Rev E §VIII):** substring traps, per-file multi-line anchors captured live, rules-of-hooks (HUD-6), schema-growth compile-by-construction (HUD-8), the LLM-quarantine (HUD-10 before HUD-LS).

---

## 10. Acceptance

**HUD-1 fully done means (D-F1, ratified binding):** the §2 static proof (✅) **plus** RH-4's six-format before/after still-diff green (the render verdict the commit message claims). Until the latter, HUD-1 is "landed, statically proven, render-pending." **RH-4 is a hard prerequisite before HUD-2.**

**HUD-RH done means:** `make hud-sm-shorts-still` renders for all six formats × three ratios from a clean worktree (RH-1/RH-2 ✅ for the first format; full coverage at RH-4); a one-command reusable daily-post fixture-diff exists, built as a `@sa/render-diagnostics` pipeline-C extension citing WP Rev K §C, documented (RH-3); HUD-1's render verdict is green or its delta pinned/fixed (RH-4); fixtures + harness fixes committed via explicit paths (✅ `753be05f`/`6f7df983`/`9c3a7e5b`). **The daily-post render gate now exists for HUD-2…9.**

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic (negatives read 0); one `VideoShell` repo-wide in hud; the unfinished intentions finished; nine formats render, each share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired.

*End — Phase HUD Rev G. HUD-1 is landed and statically proven; the harness that was broken before HUD-1 existed is now repaired — a corrupted asset, not a swallowed error, not a missing link — and HUD-1's first still renders. The verdict waits on RH-4, the hard gate; the render-diagnostics spine the verdict runs on is the same one episodes, BR, and WP need, extended once. Rev F said "swallowed stderr"; the bytes said "C2PA namespace tag"; the bytes won. Consolidate, finish, elevate; APPLY≠COMMIT; live bytes win — over recon, and over this document's own prior page.*
