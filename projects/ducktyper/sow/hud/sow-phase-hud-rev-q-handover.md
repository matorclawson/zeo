# SOW — Phase HUD · hud-sm-shorts — Rev Q (HANDOVER: fresh Claude, new worktree, post-merge)

**Status:** 🟢 ACTIVE. **HUD-8a COMPLETE** (8a-format `a9825cfc`, 8a-retire `46c7a3a3`). This rev hands off to a **fresh Claude in a NEW worktree, after the multi-stream merge into `feat/54-arxiv` lands.** All prior-session context lives only in this doc + Rev 22 §I–II + Revs N/O/P (read N and P at minimum). The SHAs below are **pre-merge anchors** — your FIRST job is to re-establish ground truth by recon, because the new worktree forks off the post-merge tip and every divergence number here is stale on arrival. **Remaining cuts (strict order): 8b (job-spotlight) → 8c (shoutout) → 9 (audio) → 10 (guards).**

---

# PART 1 — HOW WE WORK (read this first; it is the operating manual)

## Roles — the hard boundary
- **You (Claude)** work ONLY in a Linux sandbox at `/home/claude/`. You CANNOT touch the live Mac repo. Any command you "run" against a Mac path fails in-sandbox — those commands are **FOR THE OPERATOR**, delivered as paste-ready text.
- **The operator (riverar)** runs everything on the live Mac repo. Environment: **macOS, interactive shell is zsh, scripts run bash 3.2** (no bash-4 features; no `${PIPESTATUS[@]}`, no associative arrays, no `**` globstar), Node ≥ 22, python3 available, `tsx` available. Render output goes to `$SA_MEDIA_ROOT` (outside the repo).
- **Master Claude** sequences multi-stream merges and rules merge order. **Phase LS** is a downstream stream that forks `feat/hud-ls` when HUD freezes the format schema.
- **APPLY ≠ COMMIT.** You deliver; the operator applies, gates, and commits. The render/gate is the verdict, not your sandbox proof.

## The loop, end to end
**RECON → DELIVER → OPERATOR APPLIES → GATE → COMMIT.** Every cut is one idempotent, reproducible, sandbox-proven artifact.

### (1) How you ASK for information — read-only recon
- **Grep-first, always.** Never edit on memory or on a prior rev's premise. **Live bytes win** over recon text, SOW prior text, inferences, comments, a prior rev's pin, and even a ruling's premise.
- Deliver recon as ONE paste-ready bash block, each question labeled: `echo "=== Qn: <what + why> ==="`. Keep it self-contained (`cd` to the worktree at the top so it's correct regardless of where the operator's shell sits).
- **zsh glob trap:** unquoted `--include=*.ts` makes zsh try to glob it and abort the whole command (`zsh: no matches found`). ALWAYS quote: `--include="*.ts"`. Same for any `*` argument meant for the tool, not the shell.
- **Check every block ends cleanly.** A stray quote/heredoc-delimiter/tag leak has broken the operator's zsh ~6× across sessions. Re-read the final line before sending.

### (2) How the operator GIVES it back
- The operator pastes the **entire terminal output verbatim** in the next message (sometimes as an uploaded `.txt` when long). Treat it as live bytes. If a paste looks truncated or polluted (e.g. a prior heredoc bled into the next command — see zsh hazards), say so and re-run rather than trust it.

### (3) How you MODIFY anything — the artifact
You never edit the live repo. You build a sandbox-proven artifact and hand it over:

- **Multi-file edits → an atomic installer.** Structure: `install.sh` (pre-flight + drives the engine) + `edits.py` (the atomic engine) + `payload/` (new files, shipped as real files — never embedded in heredocs, which is where escaping bugs live). Package as a reproducible tarball.
- **Atomicity is mandatory.** The engine validates EVERY anchor in-memory first (each must appear **exactly once** — count ≠ 1 → `exit 3`, tree UNTOUCHED). It writes only if all anchors match. A python pass that throws mid-way leaves a partial tree (this happened in HUD-6 v1; caught in mock). Validate-all-then-write.
- **Anchors must be unique to the TARGET CONTEXT, not just unique-in-file.** Avoid long box-drawing-char runs in anchors (transcription risk); anchor on plain unique lines. The live-tree pre-flight is the real guarantee — if your anchor mis-transcribed, count=0 → fail-loud, nothing touched.
- **`.bak`-once** beside each edited file (idempotent: skip if `.bak` exists). **POST-sentinel:** after writing, grep each change landed.
- **Idempotent:** a sentinel (e.g. `grep -q 'z.literal("announcement")'`) makes a re-run a clean no-op.
- **New-file payloads are NOT `.bak`-covered**, and the installer's new-file copy is **skip-if-exists**. So fixing an already-delivered new file is a **FILE SWAP** (deliver the corrected file + a `cp` over the target), NOT a re-run of the installer (the idempotency sentinel makes a re-run a no-op that would skip the new file). The operator keeps a `.cc.bak` of the swapped file.
- **Reproducible tarball:** `tar --sort=name --owner=0 --group=0 --numeric-owner --mtime='UTC 2020-01-01' -czf <name>.tar.gz <dir>`. Rebuild → identical sha256.
- **Deletion cuts:** read-only ORPHAN pre-flight (grep the tree for external importers of the specific identifiers being removed — written to NOT false-positive on legitimately-surviving substring-sharers), then `git rm -- <explicit paths>` (stages the removal). Fail-loud if any external importer found.
- **Sandbox-proven before delivery:** reconstruct the target files from recon bytes into a mock, run the installer, prove exit-0 + sentinels + idempotency + atomic fail-loud (corrupt one anchor → exit 3, nothing written). For lint-shaped fixes, run the actual rule in-sandbox (we installed `eslint-plugin-sonarjs` to reproduce `cognitive-complexity` and `no-duplicate-string` at the repo's thresholds rather than guess).
- **UNIQUE VERSIONED NAME per artifact** (`-v1`, `-v2`…). This session went v1→v4 as anchor/lint fixes landed; never reuse a name.

### (4) How you DELIVER
- Put the artifact in `/mnt/user-data/outputs/`, call `present_files`, give a short summary.
- Provide a **sha-verify-and-run** heredoc the operator pastes:
  ```bash
  WANT=<sha256>
  GOT=$(shasum -a 256 ~/Downloads/<file> | awk '{print $1}')
  if [ "$GOT" = "$WANT" ]; then
    # tarball: D=$(mktemp -d) && tar -xzf ~/Downloads/<file>.tar.gz -C "$D" && bash "$D/<dir>/install.sh" <REPO>
    # single file swap: cp ~/Downloads/<file> <target-path>
    :
  else
    echo "sha mismatch — got $GOT want $WANT (do not run)"
  fi
  ```
- Show new-file payload contents in the message for review.

### (5) The GATE (the operator runs; it is the verdict)
- `npm run content:gen` first (extract-post reads `.content-collections/generated/`; new schema + sample post must be compiled).
- **Full gate, fresh cache:** `npm -w @sa/hud-sm-shorts run lint:ci` + `npm -w @sa/hud-sm-shorts run typecheck` + `npm -w @sa/episode-visuals run typecheck` ("both packages"). lint:ci is `--max-warnings=0` — sonarjs warnings are fatal.
- **Render acceptance:** stills prove wiring fast (`make hud-sm-shorts-still post=<date> format=9x16 frame=N`), but **a full render is the real bar** (`make hud-sm-shorts-render post=<date> format=9x16 quality=social`) — it exercises every frame (catches per-frame NaN, delayRender timeouts, mid-stagger compose bugs). Render **by DATE not slug**. Output: `$SA_MEDIA_ROOT/renders/comics/<post>/<post>_<ratio>_poster.png` (stills) / `renders/videos/` (mp4).

### (6) The COMMIT (explicit-path, operator runs)
- **Stage explicit paths only — NEVER `git add -A`.** Show `git diff --cached --stat` for review before committing; confirm the stat is exactly the intended files and `git status --short` shows only expected scratch.
- **zsh commit:** `git commit -F - <<'MSG'` … `MSG` (quoted delimiter so backticks/`#`/`—` stay literal). **Avoid `!`** in messages. **No backticks in the body** even inside a quoted heredoc — they've caused command-substitution surprises; write identifiers bare.
- **Sweep `.bak`s immediately after that cut's commit is green** (post-commit step, not phase-end — they accumulate across cuts otherwise; eyeball the list first with `find … -name '*.bak'`, then delete).

### (7) SOW filing
- SOW repo: `sovereignagents-sows/`, on `main`. Hud SOWs: `sow/hud/sow-phase-hud-rev-<letter>.md` (lowercase; add `-handover` suffix only when the rev hands off a mid-state). Stage **only** the one SOW file (the SOW repo `main` carries unrelated work). Commit with the `git commit -F -` heredoc.

## zsh hazards (banked — these have bitten repeatedly)
- **Heredoc bleed / paste boundaries:** a prior `git commit -F - <<'MSG'` body can bleed into the next command's stdin if pasted together, polluting a following variable (this session it corrupted an `INTEGRATION=` value and ran a status block in the wrong repo). **Paste one block at a time; let the prompt return before the next.** Blocks should `cd` to the right place at the top so they self-correct.
- **Pager left open:** a `git log`/`--stat` pager showing `(END)` means the next block's output may print under a stale pager. Quit the pager (`q`) before the next paste.
- `${PIPESTATUS[@]}` is a bashism; under the operator's `/bin/sh` it errors. Use `$?` directly or restructure.

---

# PART 2 — WHERE WE STAND

## Shipped this arc (committed, gate-verified) — pre-merge SHAs
- HUD-5 mechanism `75b1852f` · HUD-5.1a floor scrim `191879e4` · HUD-6 motion `987f0455` · **HUD-8a-format `a9825cfc`** · **HUD-8a-retire `46c7a3a3`** (= pre-merge HEAD of `feat/hud-format-repatriation`).
- HUD-8a delivered the `announcement` format end to end (8 files edited + `templates/Announcement.tsx` + `content/daily-posts/2026-06-22-announcement-sample.md`) and retired the dead DailyPost triangle (`templates/DailyPost.tsx`, `schemas/DailyPost.schema.ts`, `data/posts.ts`, 194 deletions). Both gate-green; full 9x16 render composes Hook/Main/CTA.

## Merge status (IN FLIGHT at handover time)
- Master is sequencing a multi-stream merge into **`feat/54-arxiv`** (pre-merge tip `1c4c37fc`). HUD reported **READY** at `46c7a3a3`: ahead 5 / behind 1 of integ, merge-base `e2388da0`, leaf-dominant authorship (only shared-package touch is `episode-visuals/src/kinetics/{index,motionHooks}.ts` from HUD-6, additive).
- **THE ONE LIVE HAZARD →** integ `feat/54-arxiv` **still carries the three files 8a-retire deleted.** Our merge brings a deletion of files that are live in integ. Clean if no other stream modified them since `e2388da0`; **delete/modify conflict** if a stream edited them. Verify with `git log e2388da0..feat/54-arxiv -- <the 3 paths>`.

## FIRST ACTIONS for the new Claude (post-merge, before any cut)
1. **Re-establish ground truth by recon:** new worktree path, branch name, HEAD sha, the integration/give-back ref, divergence. Do not trust this doc's SHAs.
2. **Verify the merge resolved the DailyPost deletion correctly.** The 3 files MUST be absent in the post-merge tip, the `announcement` format present, tsc green on both packages. **A merge that "resolved" the delete/modify conflict by KEEPING the files silently resurrects the dead chain — if they're back, re-retire them (the orphan-checked deletion cut still applies).**
3. **Confirm HUD-6's kinetics edit survived the merge intact** (the only shared-package surface; a stream that also touched the kinetics barrel could have clobbered `useMotionSignature`).

## Loose ends to close (small, non-blocking)
- **` M .gitignore`** — three scratch-ignore lines from Rev O's action item, still uncommitted. Its own tiny commit (`git add -- .gitignore`).
- **LS-fork** — the trigger fired at the 8a commit; **confirm Phase LS forked `feat/hud-ls`** and which base (`46c7a3a3`, both halves, is the clean point). If not yet done, this is overdue — HUD-8 froze the format schema, which is LS's trigger.
- **Untracked `.applied` sentinels** (`.hud2…`, `.hud3…`, `.hud4…`, `.hud5…`, `.hud51…`, `.hud6…`, `.rh3-pipeline-c.applied`) — phase markers, none staged, none ours to merge. Sweep or ignore.
- **Push** — branch was ~6 ahead of origin, unpushed at handover. Push decision is a phase-boundary call.

---

# PART 3 — DEFERRED / TRACKED FOLLOW-UPS (own cuts, NOT 8b)
- **HUD-5.1b** — secondary-text contrast over the floor scrim. Grey tokens (chrome series label, ArticleSpotlight dim/mid, tagline 0.86 opacity, CategoryLabel) + the announcement gold eyebrow/chip read soft on the pale upper gradient. Fix = darker secondary text when living-bg active, via a context provider threaded to shared primitives. **STILL OPEN, STILL RELEVANT.**
- **HUD-positioning-engine** (raised this session on the 8a render) — spatial-distribution / measure-and-fit for variable text volume. Templates pin content top with fixed `marginTop`/`padTop`; little text → dead lower frame, lots → overflow risk. Want: measure the content block, compute leftover vertical space, center/justify/scale within the safe area. **A candidate SHARED primitive — but its OWN thing, NOT bolted onto the comic scene engine** (that solves moment-to-moment beat timing + grid-collision across a narrative; HUD posters need single-frame spatial distribution — surface-similar, varies in every dimension → weak-abstraction trap). Honest shared kernel: a small "fit a content block into a safe area" measurer both consume. **STILL OPEN; affects every format incl. the ones 8b/8c add — worth doing before authoring more top-pinned templates, but operator deprioritized vs shipping formats.**
- **extract-post zod-validation gate** (split out of 8a-retire) — add `VideoPropsSchema.safeParse(props)` to `extract-post.mjs` before the `props.json` write, fail-loud. **BLOCKED:** `npm run still` runs under plain `node` (not tsx), so the `.ts` schema isn't importable on that path — adding the import breaks stills. A hand-rolled `.mjs` subset validator was REJECTED (second drifting source of truth — HUD-7 lying-abstraction in different clothes). **Gate: unify `still→tsx` first (its own scoped cut with its own render-verify), THEN add the real gate.** `render` already runs under tsx. **STILL OPEN, STILL RELEVANT.**

---

# PART 4 — PERMANENT FINDINGS carried forward (apply directly to 8b/8c)

These are live bytes-truths a new format cut needs. **Re-verify against post-merge bytes before building** (live bytes win — the merge may have shifted these files), but expect them to hold:

- **The `VideoFormat` union has TWO sources of truth.** `formatTokens.ts` (`type VideoFormat = keyof typeof formatAccents`) and `registry.ts` (`type VideoFormat = (typeof FORMATS)[number]`). A new format must be added to BOTH (`formatAccents` keys + the `FORMATS` array). tsc catches omissions in two waves.
- **7 `Record<VideoFormat>` tables to extend**, not 4: `formatLabels` + `formatAccents` (formatTokens), `FORMAT_MOTION` + `FORMAT_STATUS` (motionSignatures), `FORMAT_RADAR_RPS` + `FORMAT_GRID_OPACITY` (VideoShell), `FORMAT_LIVING_BG` (livingBackgrounds). Plus `DEFAULTS` row + duration `case` (registry), the `discriminatedUnion` arm + export type (schemas), the cc `VideoBase.extend()` mirror + cc union arm (content-collections.ts), and the `TemplateRouter` import + arm.
- **Accents are raw 6-digit hex** (consumers append alpha `${accent}1a` — hsl/4-digit breaks it). `colors.accentLight` is FICTIONAL (dead path only). announcement = `#E4C567`; pick 8b/8c hexes distinct from the claimed set.
- **`pickVideoDesign` needs no change** for a new format (override→aspect→first-design fallback, never throws). The `@sa/image` cover schema is a 4th, closed `VideoFormat` union that sits OUTSIDE the render gate — a new format inherits concept-of-the-day's known cover-tool limitation; not in format-cut scope, no crash in the acceptance path.
- **Author new templates against EXISTING shared scenes; do NOT extract new primitives** (HUD-7: the serif-text idiom varies in every dimension → an `EditorialLine` would be an ~11-prop weak abstraction). Real primitives emerge from genuine 3+-format repetition discovered later, not a retrofit. Announcement composed `SectionHeading` + hand-rolled rise headline + `BulletList` + optional `PullQuote` + `CtaScene` — model 8b/8c the same way (QuickTip is the simplest template skeleton).
- **MatorWatermark is LIVE and load-bearing** (mounted in VideoShell L10.5; HUD-4 relocated it to `brand/MatorWatermark.tsx`). It is NOT the dead wrapper old SOW text described — do not delete it.
- **`MotionSignature` = `"impact" | "wipe" | "drift" | "rise" | "blur"`** (in `@sa/episode-visuals/kinetics`). Pick one per new format.

---

# PART 5 — STALE-CLAIM AUDIT (what in N/O/P is now historical)

- **Rev O's entire "HUD-8a — THE ACTIVE CUT" section** (row-set spec, the two operator decisions): **HISTORICAL — shipped.** Its row-set was the map; the SHIPPED reality + the 5 bytes-corrections in Rev P supersede it. In particular Rev O's accent decision (`colors.accentLight`, `hsl(45,70%,65%)`) is **WRONG/SUPERSEDED** → `#E4C567`. Rev O's `pickVideoDesign` row (8) is a **no-op**. Rev O's 4-table row-set is **incomplete** (7 tables).
- **Rev O's "two-tarball packaging" decision:** SATISFIED (8a-format then 8a-retire shipped). Note 8a-retire became **deletion-only** — the zod gate it was meant to carry was split out (see follow-ups).
- **Rev P's REPO STATE / divergence numbers (HEAD `46c7a3a3`, ahead ~6 unpushed):** **STALE on arrival** — pre-merge. Re-establish by recon.
- **Rev N's HUD-7 no-build finding + the weak-abstraction/lying-abstraction doctrine + MatorWatermark correction:** **PERMANENT, STILL RELEVANT** — carry forward (condensed in Part 4). HUD-7 will not be revisited.
- **Rev N/O "signal LS to fork at HUD-8":** **STILL OPEN** until confirmed (Part 2 loose ends).
- **Per-cut specs in "Rev E §VI" and "HUD-8 shared-mechanics in Rev E §HUD-8":** still the originating spec for 8b/8c shape, but **subordinate to live bytes** — treat Rev E as intent, re-recon for truth.

---

# PART 6 — NEXT CUT: HUD-8b (`job-spotlight`)

Same shape as 8a-format (the consolidation paying rent: ~the surfaces in Part 4 — table rows + one schema + one template + one sample post, composed from existing scenes). **Process:** re-recon live post-merge bytes for the dual-union + 7 Records + cc mirror + the template skeleton → design the schema (model fields on the job-spotlight beats) + pick a distinct accent hex + a motion signature → build the atomic versioned installer → sandbox-prove (incl. the real lint rules) → deliver sha-verified → operator gates (content:gen + full gate + a FULL render, not just a still) → commit explicit-path → sweep `.bak`s → file the next Rev. Then 8c (shoutout) → 9 (audio, after 8a/8b) → 10 (guards, last). Each its own independently-gated artifact.

**Banked doctrine that earns its keep here:** the most valuable recon can talk you OUT of a cut or NARROW it (HUD-7 no-build; the 8a-retire gate split). When recon surfaces a constraint, let it narrow the cut to the clean thing — don't expand the cut to work around it.
