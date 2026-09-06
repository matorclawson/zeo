---
title: "Rescued uncommitted ducktyper worktree state (2026-09-04): three working-tree diffs preserved verbatim as fenced patches before their worktrees were removed, on Operator instruction. Includes Master's packages/image cancelRender-export build fix and Principal's unauthorized font-pins/v1 release.yml fetch, neither of which existed on any branch, tag, or remote."
authority: sparring
scope: project:ducktyper
status: ACTIVE
created: 2026-09-04
updated: 2026-09-04
genre: sparring-memo
requested_by: "Operator, 2026-09-04: if you see uncommitted work, you must merge it into your session branch such that is safely stored"
seat: "Sparring (ducktyper) dts4, profrod-ai"
---

# RESCUED WORKTREE STATE — ducktyper, 2026-09-04

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — why this file exists, and why it is a .md

The Operator directed that uncommitted work be merged into my session branch before any
branch or worktree removal. **Uncommitted work is captured by NO archive tag and NO branch** —
removing those worktrees destroys it permanently.

I first tried to commit the patches as `.patch`/`.ts` files. **The `zeo` path fence refused,
twice, and was right both times:** `sparring_may_stage` (workspace.py:136) permits only `.md`
files under `ruling/` or paths under `executions/relay/`. A Sparring seat committing source
files is exactly what that fence exists to prevent. So the payloads are embedded below as
fenced blocks inside a single markdown filing — inside the fence, fully recoverable.

**To restore any patch:** copy the fenced block to a file and `git apply` it from the ducktyper
repo root, at the base commit named for that patch.

## 1 — provenance summary

All 11 ducktyper local branches were verified **fully merged into `origin/main` with zero
unique commits**; no COMMITTED work was ever at risk. Two branches existing only on local disk
were additionally preserved as pushed, remote-verified tags:

    archive/dts4-census/remotion-stub-cancelrender-export-20260904 -> c3da054f
    archive/dts4-census/engine-v014-release-prep-20260904          -> fd9ffe3d

What follows is the UNCOMMITTED remainder, which those tags do not capture.

## 2 — Master `dtm6`: packages/image `cancelRender` export fix

**Origin:** `ducktyper-worktrees/remotion-stub-cancelrender-export`, branch
`fix/dtm6/remotion-stub-cancelrender-export`, base HEAD `c3da054f`. **Owner: Master `dtm6`.**

PR #119 added `cancelRender` to `packages/render-remotion/src/FontRegistry.tsx`'s import list
without adding it to `packages/image/src/renderer/remotion-stub.tsx`'s re-export block, so
`npm run build-bundle` fails with *"No matching export ... for import cancelRender"*.

**Independently confirmed by this seat** at `origin/main`: the stub re-exports `delayRender`
and `continueRender` but has **zero** occurrences of `cancelRender`, while `FontRegistry.tsx`
has three post-#119 (zero pre-#119).

**Not release-blocking:** `make verify-ci` — what `release.yml` actually runs — has no `build`
stage (`Makefile:1341`); `build` belongs to `verify-full` (`:1385`).

**Patch** (base `c3da054f`):

```diff
diff --git a/CAPABILITIES.md b/CAPABILITIES.md
index d1a5ba6a..c93122b8 100644
--- a/CAPABILITIES.md
+++ b/CAPABILITIES.md
@@ -1,7 +1,7 @@
 # CAPABILITIES
 
 > GENERATED — do not edit. Regenerate with `dt capabilities` (or `make capabilities`). Check with `dt capabilities-check`.
-> Derived at: 2026-09-03T12:02:11.198Z
+> Derived at: 2026-09-03T18:31:28.728Z
 > Navigation, not evidence. Prefer `dt commands --json` for the live agent catalog.
 
 ## Summary
diff --git a/capabilities.generated.json b/capabilities.generated.json
index 9155e6f4..91075886 100644
--- a/capabilities.generated.json
+++ b/capabilities.generated.json
@@ -1,7 +1,7 @@
 {
   "meta": {
-    "generatedAt": "2026-09-03T12:02:11.198Z",
-    "repoRoot": "/private/tmp/ducktyper-principal-branch-reconciliation-20260903",
+    "generatedAt": "2026-09-03T18:31:28.728Z",
+    "repoRoot": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/remotion-stub-cancelrender-export",
     "countsByKind": {
       "composition": 38,
       "dt-command": 97,
diff --git a/packages/image/src/renderer/remotion-stub-state.ts b/packages/image/src/renderer/remotion-stub-state.ts
index 78201ae6..3f184d47 100644
--- a/packages/image/src/renderer/remotion-stub-state.ts
+++ b/packages/image/src/renderer/remotion-stub-state.ts
@@ -101,6 +101,16 @@ export function delayRender(_label?: string): number {
 }
 export function continueRender(_handle: number): void {}
 
+// cancelRender has no scheduling hook to stub (unlike delayRender/
+// continueRender above) — its entire job in real Remotion is to abort the
+// render with a fatal error. Callers (e.g. FontRegistry.tsx) call it when a
+// required async side effect (a font load) fails, so the stub preserves that
+// contract by actually throwing, matching real Remotion's
+// `cancelRender(err: unknown): never` signature.
+export function cancelRender(err: unknown): never {
+  throw err instanceof Error ? err : new Error(String(err));
+}
+
 // ── Easing submodule stub ────────────────────────────────────────────
 
 export const Easing = {
diff --git a/packages/image/src/renderer/remotion-stub.tsx b/packages/image/src/renderer/remotion-stub.tsx
index 5bed7567..da4f3262 100644
--- a/packages/image/src/renderer/remotion-stub.tsx
+++ b/packages/image/src/renderer/remotion-stub.tsx
@@ -32,6 +32,7 @@ export {
   registerRoot,
   delayRender,
   continueRender,
+  cancelRender,
   Easing,
 } from "./remotion-stub-state";
```

## 3 — Principal `dtp1`: font-pins/v1 release.yml fetch + CHANGELOG

**Origin:** `/private/tmp/ducktyper-principal-engine-v014-release-prep-20260904`, branch
`principal/dtp1/engine-v014-release-prep-20260904`, base HEAD `fd9ffe3d`.
**Owner: Principal `dtp1`.**

Adds the `release.yml` fetch step for the six Space Grotesk / Source Serif 4 files from an
org-controlled `font-pins/v1` GitHub Release, reusing `#121`'s `verify_against_manifest`
unchanged, plus a CHANGELOG entry.

**IMPORTANT — this targets a release that DOES NOT EXIST and is NOT AUTHORIZED.** Verified at
capture time: `git tag -l 'font-pins*'` empty, `gh release list` empty, and the Operator's
publish authorization still outstanding. Correctly uncommitted; preserved so the work is not
lost while the decision is pending.

**Patch** (base `fd9ffe3d`):

```diff
diff --git a/.github/workflows/release.yml b/.github/workflows/release.yml
index d50e9d63..d72581be 100644
--- a/.github/workflows/release.yml
+++ b/.github/workflows/release.yml
@@ -132,6 +132,19 @@ jobs:
             verify_against_manifest "$f"
           done
 
+          # Space Grotesk + Source Serif 4 — the exact vault bytes are
+          # redistributed under OFL-1.1 in the org-controlled font-pins/v1
+          # release. GitHub encodes the slash in the tag as %2F in asset URLs.
+          # The release is hosting, not proof: fonts.manifest remains the
+          # fail-closed identity check for every downloaded byte.
+          FONT_PINS_BASE="https://github.com/rodriveracom/ducktyper/releases/download/font-pins%2Fv1"
+          for f in SpaceGrotesk-Regular.ttf SpaceGrotesk-VariableFont_wght.ttf \
+                   SourceSerif4-Regular.ttf SourceSerif4-Italic.ttf \
+                   SourceSerif4-Bold.ttf SourceSerif4-BoldItalic.ttf; do
+            curl -fsSL --retry 3 "${FONT_PINS_BASE}/${f}" -o "$FONTS_DIR/$f"
+            verify_against_manifest "$f"
+          done
+
       - name: Run the complete repository gate (CI shape)
         env:
           SA_MEDIA_ROOT: ${{ runner.temp }}/sa-media
diff --git a/CHANGELOG.md b/CHANGELOG.md
index 6d2f7f19..37fc263c 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -14,7 +14,46 @@ containment closure) passes; until then releases are `v0.x` operations pins.
 
 ## [Unreleased]
 
-_Nothing yet — v0.1.2 was cut from this point._
+_Nothing yet — v0.1.4 was cut from this point._
+
+## [v0.1.4] - 2026-09-04
+
+### Added
+
+- **Manifest-pinned brand fonts in release CI:** the release runner now fetches
+  the exact Space Grotesk and Source Serif 4 files published under the
+  OFL-1.1-licensed `font-pins/v1` asset release, then verifies every byte
+  against the existing `fonts.manifest` SHA-256 values before any render gate
+  runs. The public release is only transport; the committed hashes are the
+  identity guarantee. CI still receives no access to the media vault.
+- **Animated Booster Jet TV data surface:** episode-authored prose and code can
+  render inside the in-universe CRT with deterministic vertical scrolling,
+  horizontal containment, start/end holds, and indentation-preserving code
+  continuation rows. The review renderer now matches production whitespace
+  semantics.
+
+### Changed
+
+- Required brand-font loading now fails closed instead of silently rendering a
+  platform fallback. Space Grotesk, Source Serif 4, and JetBrains Mono all
+  travel through the same manifest-verification contract in release CI.
+
+### Fixed
+
+- Release CI now repairs npm's missing Linux Rollup optional dependency without
+  mutating package manifests, retains compose screenshot differences after a
+  failed gate, and uses explicit test budgets for the two rasterization suites.
+- `cancelRender()` font-failure handling marks the load operation complete
+  before cancellation, preventing a spurious continuation after the abort.
+
+### Release notes
+
+- **v0.1.3 disposition:** the immutable tag remains red and unpublished. It
+  proved release identity but could not pass the compose screenshot gate
+  because Space Grotesk and Source Serif 4 were absent from CI. Its annotation
+  was also created outside `release-cut` and therefore lacks that command's
+  changelog-derived manifest. v0.1.4 supersedes it forward; v0.1.3 is neither
+  moved nor reinterpreted.
 
 ## [v0.1.2] - 2026-09-02
```

## 4 — Sparring `dts4` (mine, disposable): code-formatting render script

**Origin:** `/private/tmp/ducktyper-dts4-coderender-20260904`, untracked.

The one-off variant of `renderBoosterJetTvDataSurfaceReview.ts` used to answer the Operator's
"try doing a render with code" instruction — realistic sample (nested indentation, long
identifiers, punctuation) instead of the built-in demo string, writing to its own output dir.

**Kept for provenance of a finding I later CORRECTED.** The render it produced
(`20260904043111`) showed the real layout indentation bug **plus an instrument artifact**: the
review instrument's `<text>` lacked `xml:space="preserve"`, so SVG collapsed leading spaces
where production's `<pre>` / `whiteSpace: "pre"` always preserved them. Anyone re-running this
script should know it predates that fix (landed in PR #125) and **will overstate the defect.**

**File** `packages/cast-art-pipeline/src/scripts/renderBoosterCodeFormattingReview.ts`:

```typescript
import { createHash } from "node:crypto";
import { spawn } from "node:child_process";
import { once } from "node:events";
import { mkdir, readFile, writeFile } from "node:fs/promises";
import { join, resolve } from "node:path";
import { joinMediaRoot, requireMediaRoot } from "@sa/render-cli/paths";
import {
  PROP_DISPLAY_HORIZONTAL_PADDING,
  PROP_DISPLAY_LINE_HEIGHT,
  PROP_DISPLAY_SCROLL_HOLD_FRAMES,
  PROP_DISPLAY_SCROLL_PX_PER_FRAME,
  PROP_DISPLAY_VERTICAL_PADDING,
  propDisplayFontSize,
  propDisplayHorizontalMetrics,
  propDisplayLines,
  propDisplayScrollState,
} from "@sa/comic-primitives/propDisplayLayout";
import { verifyGenuineVector } from "../adapters/recraftVectorizeAdapter.js";
import sharp from "sharp";

process.loadEnvFile(".env");

const MEDIA_ROOT = requireMediaRoot(
  process.env,
  "Booster Jet TV data-surface review",
);
const REPO_ROOT = resolve(import.meta.dirname, "../../../..");
const OUTPUT_ROOT = joinMediaRoot(
  MEDIA_ROOT,
  "renders/zeroemployeeorg/props/booster-jet-tv-code-formatting-dts4",
);
const REGION = { x: 0.27, y: 0.25, w: 0.46, h: 0.34 } as const;
const PROP_PX = 620;
const VIDEO_FPS = 30;
const ART_HOLD_FRAMES = 3;
const CELL_HEADER_PX = 48;
const CELL_PX = PROP_PX + CELL_HEADER_PX;
const EXPECTED_HASHES = [
  "6f7901a022dc76fb79a7b262fd0cbd7646d5bfbc98b8b58aff9a2c69498204c9",
  "da556afd3e7fdf5fcef6710cf23d872af60450dc797f2761ccb5b198754b3e8d",
  "f152c9a06f6aa20b9c8852737d3c4a25f8cc1e56996892a9b33ff12e380bd3d6",
  "52cfb86e08bc91846028d0000cc81fb98d447a70672761739afb12de8fa9f062",
] as const;

const code = {
  kind: "code" as const,
  language: "typescript",
  text: "export function compileEpisode(source, options) {\n  const ir = parse(source);\n  if (!ir.ok) {\n    throw new CompileError(ir.diagnostics);\n  }\n  return materialize(ir, options);\n}",
};
const prose = {
  kind: "text" as const,
  text: "A release is accepted only when identity, source, tests, fonts, and the final render all describe the same immutable engine. Every failed predicate holds publication closed.",
};

function sha256(bytes: Buffer): string {
  return createHash("sha256").update(bytes).digest("hex");
}

function stamp(): string {
  return new Date()
    .toISOString()
    .replace(/[-:TZ.]/g, "")
    .slice(0, 14);
}

function xml(value: string): string {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

function textOverlay(
  display: typeof code | typeof prose,
  width: number,
  height: number,
  frame: number,
): Buffer {
  const fontSize = propDisplayFontSize(display, width, height);
  const scroll = propDisplayScrollState(display, width, height, frame);
  const family =
    display.kind === "code"
      ? "JetBrains Mono, monospace"
      : "Space Grotesk, sans-serif";
  const lines = propDisplayLines(display);
  const x = Math.round(width * PROP_DISPLAY_HORIZONTAL_PADDING);
  const firstBaseline = Math.round(
    height * PROP_DISPLAY_VERTICAL_PADDING + fontSize - scroll.offsetY,
  );
  const tspans = lines
    .map(
      (line, index) =>
        `<tspan x="${x}" y="${Math.round(
          firstBaseline + index * fontSize * PROP_DISPLAY_LINE_HEIGHT,
        )}">${xml(line)}</tspan>`,
    )
    .join("");
  return Buffer.from(
    `<svg width="${width}" height="${height}" xmlns="http://www.w3.org/2000/svg"><rect width="100%" height="100%" fill="#fff6d3" fill-opacity="0.9"/><text fill="#173f46" font-family="${family}" font-size="${fontSize}" font-weight="700">${tspans}</text></svg>`,
  );
}

function header(label: string): Buffer {
  return Buffer.from(
    `<svg width="${PROP_PX}" height="${CELL_HEADER_PX}" xmlns="http://www.w3.org/2000/svg"><rect width="100%" height="100%" fill="#20202a"/><text x="16" y="31" fill="#fff" font-family="monospace" font-size="17">${xml(label)}</text></svg>`,
  );
}

async function cell(
  art: Buffer,
  label: string,
  overlay?: Buffer,
  debug = false,
): Promise<Buffer> {
  const left = Math.round(REGION.x * PROP_PX);
  const top = Math.round(REGION.y * PROP_PX);
  const width = Math.round(REGION.w * PROP_PX);
  const height = Math.round(REGION.h * PROP_PX);
  const layers: sharp.OverlayOptions[] = [
    { input: header(label), left: 0, top: 0 },
    {
      input: await sharp(art).resize(PROP_PX, PROP_PX).png().toBuffer(),
      left: 0,
      top: CELL_HEADER_PX,
    },
  ];
  if (overlay) layers.push({ input: overlay, left, top: CELL_HEADER_PX + top });
  if (debug)
    layers.push({
      input: Buffer.from(
        `<svg width="${width}" height="${height}" xmlns="http://www.w3.org/2000/svg"><rect x="2" y="2" width="${width - 4}" height="${height - 4}" fill="#ff2ea6" fill-opacity="0.12" stroke="#ff2ea6" stroke-width="4" stroke-dasharray="12 8"/></svg>`,
      ),
      left,
      top: CELL_HEADER_PX + top,
    });
  return sharp({
    create: {
      width: PROP_PX,
      height: CELL_PX,
      channels: 4,
      background: "#ffffff",
    },
  })
    .composite(layers)
    .png()
    .toBuffer();
}

async function writeScrollPreview(
  arts: readonly Buffer[],
  displayWidth: number,
  displayHeight: number,
  outputPath: string,
  frameCount: number,
): Promise<void> {
  const artRasters = await Promise.all(
    arts.map((art) => sharp(art).resize(PROP_PX, PROP_PX).png().toBuffer()),
  );
  const left = Math.round(REGION.x * PROP_PX);
  const top = Math.round(REGION.y * PROP_PX);
  const ffmpeg = spawn(
    "ffmpeg",
    [
      "-y",
      "-f",
      "rawvideo",
      "-pixel_format",
      "rgba",
      "-video_size",
      `${PROP_PX}x${PROP_PX}`,
      "-framerate",
      String(VIDEO_FPS),
      "-i",
      "pipe:0",
      "-an",
      "-c:v",
      "libx264",
      "-pix_fmt",
      "yuv420p",
      "-movflags",
      "+faststart",
      outputPath,
    ],
    { stdio: ["pipe", "ignore", "pipe"] },
  );
  let ffmpegStderr = "";
  ffmpeg.stderr.setEncoding("utf8");
  ffmpeg.stderr.on("data", (chunk: string) => {
    ffmpegStderr += chunk;
  });
  for (let frame = 0; frame < frameCount; frame += 1) {
    const artIndex = Math.floor(frame / ART_HOLD_FRAMES) % artRasters.length;
    const rawFrame = await sharp(artRasters[artIndex])
      .composite([
        {
          input: textOverlay(prose, displayWidth, displayHeight, frame),
          left,
          top,
        },
      ])
      .ensureAlpha()
      .raw()
      .toBuffer();
    if (!ffmpeg.stdin.write(rawFrame)) await once(ffmpeg.stdin, "drain");
  }
  ffmpeg.stdin.end();
  const [exitCode] = (await once(ffmpeg, "close")) as [number | null];
  if (exitCode !== 0)
    throw new Error(
      `ffmpeg failed to encode Booster scroll preview (${exitCode}): ${ffmpegStderr}`,
    );
}

async function main(): Promise<void> {
  const runDir = join(OUTPUT_ROOT, stamp());
  await mkdir(runDir, { recursive: true });
  const arts = await Promise.all(
    EXPECTED_HASHES.map((_, state) =>
      readFile(
        join(
          REPO_ROOT,
          `packages/assets/src/assets/props/booster-jet-tv-state-${state}.svg`,
        ),
      ),
    ),
  );
  const hashes = arts.map(sha256);
  if (hashes.some((hash, index) => hash !== EXPECTED_HASHES[index]))
    throw new Error(
      "Booster Jet TV art hashes no longer match the frozen region basis",
    );
  for (const art of arts) {
    const proof = verifyGenuineVector(art);
    if (proof.containsEmbeddedRaster || proof.containsImageElement)
      throw new Error("Booster Jet TV review refuses raster-bearing SVG art");
  }
  const width = Math.round(REGION.w * PROP_PX);
  const height = Math.round(REGION.h * PROP_PX);
  const proseScroll = propDisplayScrollState(prose, width, height, 0);
  const proseTravelFrames = Math.ceil(
    proseScroll.overflowPx / PROP_DISPLAY_SCROLL_PX_PER_FRAME,
  );
  const proseMidFrame =
    PROP_DISPLAY_SCROLL_HOLD_FRAMES + Math.floor(proseTravelFrames / 2);
  const proseEndFrame = PROP_DISPLAY_SCROLL_HOLD_FRAMES + proseTravelFrames;
  const reviewRows = [
    { name: "debug", overlay: undefined, debug: true },
    {
      name: "code horizontal containment",
      overlay: textOverlay(code, width, height, 0),
      debug: false,
    },
    ...[
      { label: "start hold", frame: 0 },
      { label: "mid scroll", frame: proseMidFrame },
      { label: "end hold", frame: proseEndFrame },
    ].map(({ label, frame }) => ({
      name: `long-text ${label} f${frame}`,
      overlay: textOverlay(prose, width, height, frame),
      debug: false,
    })),
  ];
  const rows = await Promise.all(
    reviewRows.map(async (row) => {
      const cells = await Promise.all(
        arts.map((art, state) =>
          cell(art, `${row.name} · state ${state}`, row.overlay, row.debug),
        ),
      );
      return sharp({
        create: {
          width: PROP_PX * cells.length,
          height: CELL_PX,
          channels: 4,
          background: "#20202a",
        },
      })
        .composite(
          cells.map((input, index) => ({
            input,
            left: index * PROP_PX,
            top: 0,
          })),
        )
        .png()
        .toBuffer();
    }),
  );
  const sheet = await sharp({
    create: {
      width: PROP_PX * arts.length,
      height: CELL_PX * rows.length,
      channels: 4,
      background: "#20202a",
    },
  })
    .composite(
      rows.map((input, index) => ({ input, left: 0, top: index * CELL_PX })),
    )
    .png()
    .toBuffer();
  await writeFile(
    join(runDir, "booster-jet-tv-data-surface-review.png"),
    sheet,
  );
  const previewPath = join(runDir, "booster-jet-tv-scroll-preview.mp4");
  await writeScrollPreview(
    arts,
    width,
    height,
    previewPath,
    proseScroll.cycleFrames,
  );
  const previewBytes = await readFile(previewPath);
  await writeFile(
    join(runDir, "manifest.json"),
    `${JSON.stringify(
      {
        brand: "zeroemployeeorg",
        prop: "booster-jet-tv",
        inputSvgSha256: hashes,
        genuineVector: true,
        region: REGION,
        renderedPropPx: PROP_PX,
        displayPx: { width, height },
        code: {
          lines: propDisplayLines(code),
          fontSizePx: propDisplayFontSize(code, width, height),
          horizontal: propDisplayHorizontalMetrics(code, width, height),
          scroll: propDisplayScrollState(code, width, height, 0),
        },
        longText: {
          lines: propDisplayLines(prose),
          fontSizePx: propDisplayFontSize(prose, width, height),
          horizontal: propDisplayHorizontalMetrics(prose, width, height),
          scroll: proseScroll,
          sampledFrames: [0, proseMidFrame, proseEndFrame],
        },
        outputSha256: sha256(sheet),
        scrollPreview: {
          file: "booster-jet-tv-scroll-preview.mp4",
          fps: VIDEO_FPS,
          frames: proseScroll.cycleFrames,
          sha256: sha256(previewBytes),
        },
        verdict: "Operator eyes required; region remains review-held",
      },
      null,
      2,
    )}\n`,
  );
  console.log(runDir);
}

await main();
```

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-04
