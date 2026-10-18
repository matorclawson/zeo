---
sow: v013-compose-screenshot-diff
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-09-03
updated: 2026-09-03
supersedes: none
predecessor: none
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: "DuckTyper Master (seat dtm5) task dispatch 2026-09-03 — engine/v0.1.3 (tag dc94b406, trunk e69538ce) composition-verify RED after RULING-422's timeout fix cleared the raster-timeout gate"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/v013-compose-screenshot-diff
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/v013-compose-screenshot-diff
branch: sow/v013-compose-screenshot-diff
last_host: matormini-01.local
last_head_sow_repo: a9e4adf1628ed1c9115a476966c6b5e5504f701f
last_head_work_repo: e69538cea45ab58b7793f787de6ea9f527cf0c11
ledger:
  - claim: composition-verify-red-is-ci-portability-not-genuine-regression
    state: FINDING
    commit: self
    check: "gh run view 33709578711 --repo rodriveracom/ducktyper --log-failed | grep 'Compose screenshot changed' → hit at apps/studio-web/scripts/compose-fixture-smoke.mjs:1002, checkViewport:391; raw diff 2.8648% max-channel-delta 230, perceptual diff 1.4952% max-channel-delta 158 — both exceed their 0.50%/1.00% tolerances"
    gate: "none — this is a diagnostic FINDING, not a code landing; the gate itself (make verify-ci → composition-verify) is confirmed still RED and MUST NOT be touched by this SOW"
  - claim: local-macos-render-matches-committed-baseline-byte-within-tolerance
    state: FINDING
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/v013-compose-screenshot-diff && npx tsx apps/studio-web/scripts/compose-fixture-smoke.mjs → ran to completion past all three desktop screenshot assertions (desktop-schematic, desktop-still-docked, aspect-1x1/4x5) with zero files ever written to .studio/compose-screenshot-diffs/ (a diff artifact is only written on a failing assertComposeScreenshot call) — first failure was an unrelated 'Undo scene edit' timeout in checkPersistenceFlow, which runs strictly after every screenshot assertion in main()'s call order"
    gate: "none — direct script run, not the make target, but same code path and same tolerances"
  - claim: studio-web-never-self-hosts-its-named-brand-fonts
    state: FINDING
    commit: self
    check: "grep -rn '@font-face' apps/studio-web packages/assets → zero hits anywhere in studio-web's own tree; contrast grep -rln '@font-face' . (repo-wide, excluding node_modules) → hits only in packages/image/src/renderer/embeddedFonts.ts, packages/image/src/renderer/playwrightRenderer.ts, packages/office-hours-scenes, packages/comic-primitives — i.e. only the RENDER pipeline self-hosts fonts; the Compose STUDIO CHROME never does"
    gate: "none — grep-verified presence, matches CLAUDE.md §6 Level-1/2 read (existence+wiring), not a behavioral gate"
  - claim: ci-linux-environment-cannot-resolve-the-named-display-font-at-all
    state: FINDING
    commit: self
    check: "docker run --rm mcr.microsoft.com/playwright:v1.62.1-noble bash -c 'fc-list | grep -i grotesk; fc-match sans-serif; fc-match system-ui; fc-list | wc -l' → grotesk: zero hits (exit 1); both sans-serif and system-ui resolve to wqy-zenhei.ttc \"WenQuanYi Zen Hei\" (a CJK font); 50 fonts total in the image vs 2671 on the operator's own dev macOS via homebrew fontconfig, and Space Grotesk is absent from BOTH machines' installed-font sets — the descriptor names \"Space Grotesk\", system-ui, sans-serif and none of the three resolves to a Latin grotesque on this image"
    gate: "none — direct fontconfig read against the exact browser/OS layer CI provisions (playwright install --with-deps chromium, matching .github/workflows/release.yml:75)"
  - claim: linux-container-reproduces-the-same-failure-class-same-order-of-magnitude-same-max-channel-delta
    state: FINDING
    commit: self
    check: "docker run (mcr.microsoft.com/playwright:v1.62.1-noble, arm64) against a disposable clone of ducktyper@e69538ce, npm ci + rollup-linux-arm64-gnu repair (mirrors release.yml's own npm/cli#4828 workaround) + npx tsx compose-fixture-smoke.mjs → first hit desktop-schematic-1280x720 (raw 2.1056%/delta-234, perceptual 1.3994%/delta-229); with that one earlier assertion diagnostically skipped (comment-out in the disposable clone ONLY, never in the gated script, never UPDATE_COMPOSE_SCREENSHOTS) → hit desktop-still-docked-1280x720 (raw 2.9318%/delta-230, perceptual 2.1592%/delta-229) — raw max-channel-delta 230 is an EXACT match to CI's own reported 230 on the same fixture"
    gate: "none — reproduction run, not the gate; the disposable clone at /Users/rodbot/code/zeroemployeeorg/.scratch-linux-repro/repo was never pushed, never merged, and its one-line diagnostic skip never touched the real ducktyper worktree or the committed script"
  - claim: expected-and-actual-images-visually-confirm-font-substitution-not-layout-or-color-regression
    state: FINDING
    commit: self
    check: "eyes-on both PNGs at evidence/desktop-still-docked-1280x720.{EXPECTED-baseline,ACTUAL-linux-repro}.png (1108x621 both) — every structural element (panel positions, orange/blue scene markers, dark canvas, tab bar, black still-compare box) is pixel-identical in placement and color; every piece of TEXT differs in letterform, AND the right-panel body copy re-wraps at a different word (baseline breaks after \"vocabulary.\", actual breaks after \"Empty\") — a wrap-point change is a font-METRICS change, not anti-aliasing jitter, and is not producible by any layout or color regression in the product code"
    gate: "none — this is the perceptual claim §8 reserves for the Operator's own eyes; recorded here as supporting evidence for the verdict, not as a self-graded pass"
  - claim: artifact-retention-defect-confirmed-live-on-the-actual-red-run
    state: FINDING
    commit: self
    check: "gh run view 33709578711 --repo rodriveracom/ducktyper → job step list shows 'Build reproducible source receipt' and 'Retain release proof bundle' both '-' (skipped); .github/workflows/release.yml carries zero 'if:' conditionals anywhere in the file (grep -n 'if:' → no hits), so both steps run only on the prior step's success by GitHub Actions default semantics, and 'Run the complete repository gate (CI shape)' (line 86) is the step that failed"
    gate: "none — read of the live run plus the workflow source; no workflow edit made, per the brief's explicit prohibition on editing release.yml under this SOW"
open_questions:
  - id: q1-baseline-provenance
    text: "desktop-still-docked-1280x720.png's sole commit (3096d56e, 2026-08-21, author Rod Rivera) is the only history it has — was it generated on the operator's own machine's default font set, or with Space Grotesk deliberately installed there? Answering this would confirm WHY macOS renders match but doesn't change the verdict (CI still cannot resolve the font either way)."
    status: OPEN
binds: []
---

# FINDING — `desktop-still-docked-1280x720` is CI-PORTABILITY, not a product regression

## Verdict

**CI-PORTABILITY.** The Compose Studio chrome names `"Space Grotesk", system-ui, sans-serif`
as its display/body font (`content/definitions/brand/zero-employee.brand.yaml` → `fonts.display`,
wired through `apps/studio-web/src/server/brand.ts:120-121` into the `--sa-font-body` CSS custom
property) but **never self-hosts it** — `apps/studio-web` has zero `@font-face` declarations
anywhere in its tree. Only the separate render pipeline (`packages/image/src/renderer/
embeddedFonts.ts` and friends) embeds fonts; the Studio chrome is entirely at the mercy of
whatever the OS happens to have installed. Neither the operator's own macOS dev machine nor
GitHub's `ubuntu-latest` runner has "Space Grotesk" installed as a system font — but they fall
back to *different* substitute faces (macOS/Chromium's own system-ui resolution vs. Linux's
fontconfig default, which on the exact `playwright install --with-deps chromium` image this repo
uses resolves `sans-serif` **and** `system-ui` to `WenQuanYi Zen Hei`, a CJK font). Two different
wrong fonts, both far enough from the intended face to blow the 0.50%/1.00% pixel-diff
tolerances that already exist specifically to absorb ordinary anti-aliasing/glyph-rasterization
drift (see the code comment at `compose-fixture-smoke.mjs:59-63`).

This is not a guess: a Linux/Playwright container built to match CI's own browser-provisioning
step reproduced the exact failing assertion (`desktop-still-docked-1280x720`) with a raw
max-channel-delta of **230 — an exact match to CI's own reported 230** on the same fixture. And
the two images side by side show a hard tell that rules out a layout/color regression: the
right-panel body copy **wraps at a different word** ("...vocabulary." vs "...vocabulary. Empty"
before the line break) — that only happens when the actual glyph *widths* changed, i.e. a
different typeface is genuinely being used, not a rendering-noise artifact.

`composition-verify` had never run in CI before this attempt (confirmed against every prior
run's log — RULING-422's timeout fix is what let the gate advance far enough to reach it for the
first time), so this baseline was never cross-platform-validated. Its sole commit (`3096d56e`,
2026-08-21) is by the operator, presumably on their own dev machine — the product code at
`e69538ce` is not visually broken; the *check's foundation* (an OS-dependent font with no
self-hosted fallback) is not portable to the CI environment it now runs in.

## Evidence, in the order investigated

### 1. The leading hypothesis (fonts) — confirmed, but not via the vault-symlink mechanism named in the brief

The brief's hypothesis was that `make link-fonts` (vault symlinks, CLAUDE.md §10) not having run
in CI starves the render of fonts. That specific mechanism does **not** apply here — I searched
and there is no `@font-face` in `apps/studio-web` pointing at the vault fonts directory at all,
so `make link-fonts` running or not running is irrelevant to this particular screenshot. The
**general** fonts hypothesis is confirmed by a different, more basic mechanism: the app names a
font family in CSS and never embeds it as a web font anywhere, so it depends entirely on
OS-installed fonts — a much less robust foundation than even a broken vault-symlink dependency
would have been, since `SpaceGrotesk-*.ttf` files DO exist in `fonts.manifest` (the vault
manifest) but are never wired into `apps/studio-web`'s CSS at all — not even behind a
`make link-fonts` gate.

Falsification attempted: if this were NOT a font issue, a font-config read of the CI-matching
Linux image would show `Space Grotesk` (or something close) resolving successfully, and a local
macOS render would NOT byte/tolerance-match the baseline (since local macOS also lacks the font).
Neither happened — Linux resolves to a CJK font, and macOS's fallback chain does match the
baseline. This is the falsification test asked for, and it came back consistent with the
hypothesis on both sides.

```
work_worktree$ grep -rn "@font-face" apps/studio-web packages/assets
(no output)

work_worktree$ grep -rln "@font-face" . --include="*.css" --include="*.ts" --include="*.tsx" --include="*.mjs" | grep -v node_modules
packages/image/src/renderer/embeddedFonts.ts
packages/image/src/renderer/playwrightRenderer.ts
packages/image/src/backgrounds/raster.ts
packages/image/src/sourceCards/renderSourceCard.ts
packages/office-hours-scenes/src/scenes/overlays/slide-templates/code-snippet.tsx
packages/comic-primitives/scripts/verify-measure-render-font-drift.mjs
```

```
$ docker run --rm mcr.microsoft.com/playwright:v1.62.1-noble bash -c \
    "fc-list | grep -i grotesk; echo exit:\$?; fc-match sans-serif; fc-match system-ui; fc-list | wc -l"
exit:1
wqy-zenhei.ttc: "WenQuanYi Zen Hei" "Regular"
wqy-zenhei.ttc: "WenQuanYi Zen Hei" "Regular"
50
```

(the operator's own macOS dev machine, for contrast: `fc-list | wc -l` → 2671, and `grotesk` also
returns zero real hits there — a false-positive match came only from Helvetica's long
metadata *description* text mentioning "Neue Haas **Grotesk**" as Helvetica's design lineage, not
an actual Grotesk-named font file.)

### 2. Reproduction, local and containerized

**Local macOS, normal environment, no manual font install:**
```
work_worktree$ npx tsx apps/studio-web/scripts/compose-fixture-smoke.mjs
... (runs through both viewports, narrow, canonical matrix, source-backed, persistence) ...
locator.click: Timeout 60000ms exceeded.
  - waiting for getByRole('button', { name: 'Undo scene edit' })
    at checkPersistenceFlow (...:657:65)
```
This failure is unrelated (an "Undo scene edit" button never enables) and — critically — occurs
**after** every screenshot assertion in `main()`'s call order (`checkViewport` runs before
`checkPersistenceFlow`, see `compose-fixture-smoke.mjs:120-173`). No file was ever written to
`.studio/compose-screenshot-diffs/` (that directory only gets created on a failing
`assertComposeScreenshot`), which means **all three desktop screenshot assertions
(`desktop-schematic-1280x720`, `desktop-still-docked-1280x720`, both `aspect-*-schematic`) passed
locally**, byte-identical-or-within-tolerance, against the exact same committed baselines CI
failed against, at the exact same commit `e69538ce`.

**Linux, Playwright's own official CI-matching image, disposable clone:**

Set up a throwaway clone of `ducktyper@e69538ce` at
`/Users/rodbot/code/zeroemployeeorg/.scratch-linux-repro/repo` (kept OUTSIDE both the real
`ducktyper` bare repo and this SOW's `work_worktree` — never pushed, never touched the real
tree). Ran `mcr.microsoft.com/playwright:v1.62.1-noble` (matches the installed Playwright version
1.62.1), `npm ci` (with `build-essential`/`python3` added for `better-sqlite3`'s native build,
and the same `@rollup/rollup-linux-{arch}-gnu` npm/cli#4828 repair `release.yml:64-73` already
performs — arm64 variant, since this Docker host is Apple Silicon under colima, vs CI's x64), then
ran the smoke script directly:

```
Error: Compose screenshot changed: desktop-schematic-1280x720
  raw diff: 14488/688068 pixels (2.1056%) ... max channel delta observed: 234
  perceptual diff: 9629/688068 pixels (1.3994%) ... max channel delta observed: 229
```

This is an **earlier** screenshot assertion than the one CI hit (`desktop-schematic-1280x720` at
`compose-fixture-smoke.mjs:302`, vs `desktop-still-docked-1280x720` at line `391` — same
`[data-compose-layout="desktop"]` element, same viewport, a few DOM interactions apart in the
same `checkViewport` call). That my arm64 container tripped one assertion earlier than CI's x64
runner did is itself informative: different Linux/font-package combinations produce different
*exact* substitute glyphs, so which specific screenshot crosses the tolerance line first varies
— but the underlying phenomenon (a large, structural, text-driven diff on the same UI region) is
the same class of failure on both.

To reach the *specific* assertion CI actually failed on, I diagnostically skipped the earlier
`desktop-schematic-1280x720` check — **in the disposable clone only**, by commenting out that one
`assertComposeScreenshot` call (never `UPDATE_COMPOSE_SCREENSHOTS=1`, never touching the real
`work_worktree`, never touching a baseline file). Re-ran:

```
Error: Compose screenshot changed: desktop-still-docked-1280x720
  raw diff: 20173/688068 pixels (2.9318%) exceeded a channel delta of 8 (limit 0.50%); max channel delta observed: 230
  perceptual diff: 14857/688068 pixels (2.1592%) after sigma 1.5 blur exceeded a channel delta of 16 (limit 1.00%); max channel delta observed: 229
```

Raw max-channel-delta **230** — an exact match to the live CI run's own reported 230 on this
exact fixture (see §5 below). That is a strong, specific correlation, not a coincidental
ballpark match.

### 3. Baseline provenance

```
work_worktree$ git log --follow --format="%h %ad %an %s" --date=iso \
    -- apps/studio-web/tests/fixtures/compose-screenshots/desktop-still-docked-1280x720.png
3096d56e 2026-08-21 17:30:46 +0100 Rod Rivera feat(compose): add Phase 9 hardening gates and screenshot matrix
```

One commit, one author, no history of regeneration or cross-platform reconciliation.
`composition-verify` (Makefile:279-280, wired at `verify-ci`'s step `[4b/6]`, Makefile:1358)
never ran to completion in CI before this v0.1.3 attestation attempt — every earlier attempt died
at the vitest raster timeout RULING-422 fixed, before ever reaching the Compose gate. So this
baseline has never been checked against the environment now gating it.

### 4. `assertComposeScreenshot`, read in full

`apps/studio-web/scripts/compose-fixture-smoke.mjs:961-1022`. Confirmed: two-pass comparison —
raw pixel-delta (channel delta ≥ 8 on more than 0.50% of pixels fails) and a sigma-1.5-blurred
"perceptual" pass (channel delta ≥ 16 on more than 1.00% of pixels fails), the latter's own
comment (`:59-63`) stating it exists specifically to "absorb browser-revision glyph
rasterization" — i.e. the check's author already anticipated ordinary font-rendering jitter and
built a tolerance for it. This failure clears BOTH tolerances by a wide margin (raw 2.86% vs
0.50% limit; perceptual 1.50% vs 1.00% limit on the live CI run), which is consistent with a
categorically different signal (a substituted typeface) rather than the jitter the tolerance was
sized for.

### 5. The images

Both on disk, 1108×621, at:
- **Expected (committed baseline):**
  `projects/ducktyper/sow/v013-compose-screenshot-diff/evidence/desktop-still-docked-1280x720.EXPECTED-baseline.png`
  (byte-identical copy of `apps/studio-web/tests/fixtures/compose-screenshots/desktop-still-docked-1280x720.png`
  at `e69538ce`)
- **Actual (Linux/Playwright-container reproduction, NOT CI's own — CI's own actual was never
  retained, see §6):**
  `projects/ducktyper/sow/v013-compose-screenshot-diff/evidence/desktop-still-docked-1280x720.ACTUAL-linux-repro.png`

Eyes-on comparison (mine, offered as investigative support — the Operator's eyes are the actual
verdict per §8, not mine): every structural element (panel layout, the orange scene-object
square, the blue circle markers, dark canvas background, tab bar, the black still-compare
placeholder box) is pixel-identical in position and color between the two. Every piece of runtime
text differs in letterform. Decisively: the right-panel body copy "Author only canonical scene
vocabulary. Empty choices restore inheritance." wraps after **"vocabulary."** in the baseline and
after **"Empty"** in the actual — a line-break position is a function of glyph *advance widths*,
which only changes when the browser is actually rendering with a different font file, not from
anti-aliasing or sub-pixel rasterization differences. This is the single most conclusive piece of
evidence in this SOW: a wrap-point shift cannot happen without a genuine font substitution.

### 6. Artifact-retention defect — confirmed live, not just by reading the YAML

```
$ gh run view 33709578711 --repo rodriveracom/ducktyper
X verify-publish in 15m8s (ID 100506003469)
  ✓ Set up job
  ✓ Check out the exact release tag
  ✓ Restore real annotated tags and detach at the release tag
  ✓ Use supported Node
  ✓ Install locked dependencies
  ✓ Repair npm optional-deps omission (npm/cli 4828, lock-derived)
  ✓ Install Playwright browser for composition screenshots
  ✓ Prove immutable release identity
  X Run the complete repository gate (CI shape)
  - Build reproducible source receipt
  - Retain release proof bundle
  ...
```

`Build reproducible source receipt` and `Retain release proof bundle` both show `-` (skipped).
`.github/workflows/release.yml` carries **zero** `if:` conditionals anywhere in the file (checked
by exhaustive grep, not sampling) — every step after `Run the complete repository gate (CI
shape)` (the job's step 9, `release.yml:86-97`) runs only if that step (and everything before it)
succeeded, which is GitHub Actions' unconditional default. Confirmed reading: **correct**, the
red gate did destroy the very evidence its own error message told a human to review, and this is
not hypothetical — it is what happened on run `33709578711` itself.

A minimal, non-invasive fix (**not implemented — this SOW does not touch `release.yml`**, per the
brief's explicit prohibition) would be one new step immediately after "Run the complete
repository gate (CI shape)", gated `if: always()` (or `if: failure()`), uploading
`.studio/compose-screenshot-diffs/**` (and any Playwright trace/video output the smoke script
produces) via `actions/upload-artifact@v4` with `if-no-files-found: ignore` so a green run costs
nothing extra and a red one preserves exactly the images its own error message points at. This
would be additive — it changes no existing step's condition or meaning, and it does not touch the
`composition-verify` check itself.

## What I did NOT do

- Did not run `UPDATE_COMPOSE_SCREENSHOTS=1` against the real `work_worktree` or any committed
  baseline, at any point.
- Did not widen the 0.50%/1.00% tolerances or the channel-delta limits.
- Did not skip, disable, or bypass `composition-verify` in the real gate.
- Did not edit `.github/workflows/release.yml`.
- Did not push, merge, or tag anything in `ducktyper`. `work_worktree`'s branch
  `recon/v013-compose-screenshot-diff` exists locally only, tracking `origin/main`, zero commits
  ahead.
- The one code edit made (commenting out a single earlier `assertComposeScreenshot` call so the
  reproduction run could reach the specific fixture CI failed on) was made **only** in a
  disposable, unpushed clone at `/Users/rodbot/code/zeroemployeeorg/.scratch-linux-repro/repo`,
  never in `work_worktree`, and is not part of any deliverable — it exists solely so the
  diagnostic screenshot pair in §5 could be captured.

## Recommended remedy (recommendation only — Master rules)

1. **Root fix, product side:** self-host the brand display/body font in `apps/studio-web` via a
   real `@font-face` (the `SpaceGrotesk-*.ttf` files already exist in `fonts.manifest`/the vault —
   they are simply never wired to the Studio chrome's CSS today). This makes the Compose chrome's
   typography deterministic across machines the same way `packages/image`'s render pipeline
   already is, and is the fix that makes the CHECK trustworthy again — not a check change.
2. **Only after (1) lands and is itself rendered on both a local machine and CI at least once:**
   regenerate this one baseline (and audit the other two Compose screenshot baselines —
   `desktop-schematic-1280x720`, `aspect-1x1/4x5-schematic-1280x720` — since all three share the
   same font-dependency root cause and the Linux reproduction tripped the schematic one first).
   Regenerating BEFORE the self-hosting fix would only bake in "whatever CI's incidental font
   fallback happens to be today" — a different, equally circular failure to the one this SOW was
   chartered to avoid.
3. **Separately, low-risk, independent of (1)/(2):** add the `if: always()` artifact-retention
   step named in §6 to `release.yml`, so a future red composition-verify (or any future red step)
   doesn't destroy its own evidence again. This is a pure availability improvement to the CI
   workflow, not a change to any check's pass/fail logic.
4. Do **not** widen tolerances, skip the check, or regenerate the baseline against CI's current
   (Chinese-font-fallback) rendering as a shortcut — any of those would bless CI's accidental
   rendering as ground truth, which is the exact circular-test failure this SOW was chartered to
   avoid landing.

## restaufwand (what is LEFT)

- Font self-hosting implementation in `apps/studio-web` (the actual `@font-face` wiring) —
  unstarted, not scoped by this SOW.
- Re-verification of the other two Compose screenshot baselines under the same root cause once
  (1) lands.
- The `release.yml` retention-step addition named in §6 — a one-step, low-risk patch, not yet
  written.
- `q1-baseline-provenance` (see `open_questions`) — does not block the verdict, but would close
  the last open loop on how the original baseline came to match macOS specifically.

## done_when

`composition-verify` passes in a real `engine-release` CI run against a baseline generated from a
render where every text glyph is traced back to a self-hosted `@font-face` (not an OS fallback),
verified identically on at least one macOS machine and one Linux CI run before being committed as
the new baseline — and the artifact-retention gap is closed so any future regression in this area
leaves its own evidence behind.

## Evidence manifest (R-30e, appended 2026-09-28)

Under RULING-461 R-30e, binary evidence lives outside the repo, in the RodNAS-backed evidence store. The two screenshots this SOW cites were moved out of `projects/ducktyper/sow/v013-compose-screenshot-diff/evidence/` when this stream's branch was landed (org#753):

| File | Path | Bytes | sha256 |
|---|---|---|---|
| ACTUAL (Linux repro) | `/Volumes/ZeoWork/zeo-evidence/ducktyper/v013-compose-screenshot-diff/V013-SOW-01/desktop-still-docked-1280x720.ACTUAL-linux-repro.png` | 48275 | `32d1c70ca0647b9a67908261045be33f48b3aeac0b672792df1e75d1e0d2d713` |
| EXPECTED (baseline) | `/Volumes/ZeoWork/zeo-evidence/ducktyper/v013-compose-screenshot-diff/V013-SOW-01/desktop-still-docked-1280x720.EXPECTED-baseline.png` | 51399 | `8fc245e9b8ea67434fe412e90ffc81f5b6f60e0a2401d68ef148f40f77b2fcbc` |

A `SHA256SUMS` file sits beside them.
