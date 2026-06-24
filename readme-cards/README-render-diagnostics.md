# DUCKTYPER-PACKAGE-SUMMARY — @sa/render-diagnostics

## CARD
- Package: `@sa/render-diagnostics` · Path: `sovereignagents-platform/packages/render-diagnostics`
- Kind: cli + library (private workspace; `bin` entry plus importable pure modules)
- Size: ~3,000 lines / 31 TypeScript source files + 1 JSON schema · Tests: yes (8 `*.test.ts`) · Golden/snapshot fixtures: no golden output snapshots; hand-authored **input** fixtures yes (`test/fixtures/`)
- Maturity (one word): solid
- Purity: mixed — `checks/`, `pipelines/`, and the arithmetic in `core/differ.ts`/`core/sampler.ts`/`core/pixel-diff.ts` are pure; `commands/`, `core/render-driver.ts`, `core/frame-hash.ts`, `core/provenance.ts` carry the filesystem/child-process/clock effects.
- Defines brand/content facts here? no — only a default content stem `001-memory-architecture` (`src/cli.ts`) and test-fixture voice-over text.
- Most load-bearing thing it provides: drives existing render/compile pipelines via `make`, hashes decoded frames, and produces/diffs a `REPORT.json` baseline.
- Top risks / smells:
  - `sharp` is imported **statically** in `core/frame-hash.ts` (for `hashStill`), contradicting the README claim that `sharp` is only dynamically imported and a failed install "leaves the rest of the package fully working."
  - Pipeline C (`src/pipelines/pipeline-c.ts`) is built and tested but **not wired**: no `runPipelineC` exists in `core/render-driver.ts` (its own comment references one) and the CLI `--pipeline` only accepts `a|b|both`.
  - `capture` chain omits `probe`, but `baseline` refuses to write without a probe result — a clean `capture` cannot complete without a separately-run `probe`.

## 1. One line
A private CLI-plus-library tool that drives the monorepo's existing `make`-based render/compile pipelines, hashes decoded frames, and records a versioned `REPORT.json` that a later run can regression-diff for byte-identity.

## 2. What it is
`@sa/render-diagnostics` is a verification harness: it contains no rendering logic of its own. It invokes the monorepo's `make` targets to render content, hashes the *decoded* video frames (or a still PNG) with deterministic methods, samples those hashes, and writes a `REPORT.json` "baseline". A later checkpoint run can be `diff`'d against that baseline to detect whether a render changed. It also runs a registry of seven named "checks" (environment, content identifiers, content-collections shape, frame-count integrity, render-artifact existence, build provenance, materialized-IR alignment) at different stages. "Pipeline A" = slides (`make animated-comic-render`); "Pipeline B" = episodes (`make episode-materialize` + `render.mjs`); "Pipeline C" = daily-post stills (`make hud-sm-shorts-still`).

## 3. Public surface — what it exposes / what it can do

### Entry points
- `bin/render-diagnostics.mjs` — plain-ESM dispatcher; spawns `node --import tsx src/cli.ts` and forwards argv/exit code. Mapped in `package.json` `bin` as `render-diagnostics`.
- `src/cli.ts` — argument parsing (`node:util parseArgs`) and subcommand dispatch.

### CLI subcommands (`src/cli.ts` → `src/commands/*`)
- `preflight` — runs checks 1, 2, 3, 6 (cold-checkout safe).
- `render` — drives each pipeline×ratio target via `make`; for Pipeline B runs check 7 on the freshly compiled IR.
- `hash` — runs check 5 (artifact exists), then frame-hashes (`ffmpeg framemd5`), then check 4 (frame-count integrity).
- `sample` — applies per-pipeline sampling (content-aware for A, fixed-stride for B).
- `probe` — determinism probe (renders twice, compares); selects diff comparison mode; mandatory input to `baseline`.
- `baseline` — assembles `REPORT.json`; refuses without a probe result.
- `diff` — provenance gate + sampled-hash comparison + best-effort pixel enrichment.
- `capture` — convenience chain `preflight → render → hash → sample → baseline`, stop at first non-zero exit.

### Load-bearing library exports
- `run(argv: string[]): Promise<CliOutcome>` — parse + dispatch; never throws (`src/cli.ts`). Also `parseCliArgs`, `exitCodeFor(outcome): 0|1|2|3`, `mapError(error): 2|3`.
- `diff(baseline: ReportV1, checkpoint: ReportV1): DiffOutcome` — pure diff core (`src/core/differ.ts`).
- `hashRender(mp4Path: string): Promise<HashRenderResult>` and `hashStill(pngPath: string): Promise<HashRenderResult>` (`src/core/frame-hash.ts`); plus `ffprobeVideoFrameCount`, `parseFramemd5Output`, `parseFfprobeCount`, `buildFramemd5Args`, `buildFfprobeFrameCountArgs`, `framemd5InvocationString`, `stillHashInvocationString`.
- `writeReport(report, filePath)` / `readReport(filePath)` / `validateReportV1(input): ReportV1` / `toSnake` / `toCamel` (`src/core/report.ts`).
- `sampleContentAware(hashes, {coarseStride})` / `sampleFixedStride(hashes, {stride})` (`src/core/sampler.ts`).
- `describeFrameDiff(a, b)` / `diffRawBuffers(...)` (`src/core/pixel-diff.ts`).
- `evaluateProbeArm`, `combinePipelineBResult`, `overallProbeResult` (`src/commands/probe.ts`).
- Seven checks barrel (`src/checks/index.ts`): `checkEnvResolution`, `checkContentIdentifier`, `resolveContentId`, `checkCollectionValidity`, `checkFrameCount`, `checkRenderArtifactExistence`, `checkBuildProvenance`, `checkMaterializedIrAlignment`, plus `preflightChecks`, `runPreflightChecks`, `PreflightContext`, `RegisteredCheck`.
- `assertArtifactFresh(input: FreshnessInput): Promise<FreshnessResult>` (`src/checks/freshness-guard.ts`) — S12 staleness guard. **Not invoked by any command in this package.**
- Pipeline invocation builders: `buildPipelineAInvocation`, `buildPipelineBInvocations`, `materializedIrPath`, `buildPipelineCInvocation`, `DEFAULT_STILL_FRAME`.
- `getPackageProvenance(): PackageProvenance` (`src/core/provenance.ts`).
- Types: `ReportV1`, `RenderRecord`, `DeterminismProbe`, `RenderIdenticalEntry`, `ProvenanceMismatch`, `CheckResult`, `Pipeline`, `Ratio`, `ContentId`, `RenderTarget`, `HashMethod`, `Sample`, `UsageError`, `EnvironmentError`.

## 4. Dependencies
- Internal (workspace) packages: **None imported.** It declares itself a workspace of `sovereignagents-monorepo` and walks up to the repo root at runtime (`findRepoRoot` in `src/cli.ts`), but imports no `@sa/*` package by code. It drives sibling packages only through `make`/`node` subprocesses (e.g. `packages/comic-episodes`, `COMIC_PACKAGE_REL` in `core/render-driver.ts`).
- Notable external packages: `sharp` `^0.33.0` (only runtime dep — pixel decode in `core/pixel-diff.ts` dynamically, and `core/frame-hash.ts`/`test/pipeline-c.test.ts` statically). Dev: `tsx`, `vitest`, `@vitest/coverage-v8`, `typescript`, `@types/node`. External tools required on `PATH` at runtime (not npm deps): `ffmpeg`, `ffprobe`, `make`, `node`, `git`.
- Declared-but-unused: none observed — `sharp` is the sole declared dependency and is imported.
- Deliberately absent: `zod` (README + `core/report.ts` comment explain the validator is hand-written to avoid contributing a constraint to the monorepo's dependency resolution).

## 5. Internal structure
- `src/cli.ts` — argv parsing, repo-root discovery, dispatch, exit-code mapping, `capture` orchestration.
- `src/types.ts` — shared camelCase types + `UsageError`/`EnvironmentError`.
- `src/checks/` — the seven checks (pure, dependency-injected) + `index.ts` registry; plus `freshness-guard.ts` (S12, separate from the seven).
- `src/core/` — `render-driver.ts` (subprocess orchestration, output discovery), `frame-hash.ts` (framemd5 + still hashing), `sampler.ts`, `differ.ts`, `pixel-diff.ts`, `report.ts` (serialization + hand-written validator), `provenance.ts`.
- `src/commands/` — one module per subcommand + `diag-state.ts` (intermediate `_diag-state.json`/`_probe.json`) and `shared.ts` (`.env` parse, fs helpers, content-collections loader, progress).
- `src/pipelines/` — `pipeline-a.ts`, `pipeline-b.ts`, `pipeline-c.ts` (pure invocation construction).
- `src/schema/report.schema.json` — on-disk snake_case `REPORT.json` contract (JSON Schema draft-07).
- `test/` — vitest unit tests + `fixtures/` (`helpers.ts`, `ir-aligned.json`, `ir-misaligned.json`; tests also read `framemd5-video-only.txt` and `ffprobe-count.txt`, which are referenced but not present in the supplied dump).
- `bin/render-diagnostics.mjs` — the dispatcher.

## 6. State & maturity
- Purity: **mixed.**
  - Filesystem: `readFile`/`writeFile`/`mkdir`/`stat`/`readdir`/`mkdtemp`/`rm` in `core/frame-hash.ts`, `core/render-driver.ts`, `core/report.ts`, `core/pixel-diff.ts` (via diff command), `commands/diag-state.ts`, `commands/diff.ts`, `checks/freshness-guard.ts`; synchronous `statSync`/`readFileSync` in `commands/shared.ts`, `cli.ts`, `core/provenance.ts`. Effects enter directly via imported `node:fs` APIs, **except** the seven checks, which receive `fileExists`/`dirExists`/`env` as injected ports (`PreflightContext` in `checks/index.ts`).
  - Child process: `spawn` in `core/render-driver.ts` (`runProcess`); `spawnSync("git", …)` in `core/provenance.ts`. Called directly.
  - Clock: `Date.now()` / `new Date()` throughout for timing and report timestamps (`commands/*`, `cli.ts`, `core/render-driver.ts`).
  - Network: none observed.
  - Randomness: no `Math.random`; `mkdtemp` produces OS-random temp dirs only.
- Determinism: report `generatedAt`/probe `ranAt` come from `new Date()` and are **not injectable**, so `REPORT.json` is not byte-reproducible across runs. Frame hashing itself is deterministic by design (`ffmpeg framemd5`, fixed `rgb24`, `-map 0:v:0`; `sha256` of decoded RGBA for stills). Tests pin time via `FIXED_RAN_AT` in `test/fixtures/helpers.ts` and use hand-authored input fixtures; no golden-output/snapshot tests observed.
- Solid / production-looking: the A/B baseline→diff path — checks registry, `differ.ts` provenance gate + comparison-mode selection, `report.ts` round-trip (snake/camel) and validator, sampler, probe arm logic — all unit-tested.
- Stubbed / placeholder / WIP: Pipeline C and its supporting leaves (`pipeline-c.ts`, `hashStill`, `freshness-guard.ts`) are implemented and tested but not reachable through any command — appear to be RH-3/RH-4 groundwork ("Phase HUD-RH" comments).
- Dead / suspicious / duplicated:
  - `runPipelineC` is referenced in `pipeline-c.ts`'s header comment but **does not exist** in `core/render-driver.ts`.
  - `assertArtifactFresh` and `hashStill` have no in-package caller (only tests).
  - `buildDriverContext` is duplicated near-verbatim in `commands/render.ts` and `commands/probe.ts`.
  - `core/report.ts` `PIPELINES = ["a","b","c"]` and `types.ts` `Pipeline` allow `"c"`, but `schema/report.schema.json` restricts `pipeline` enums to `["a","b"]` — schema and code diverge.
  - README states `sharp` is loaded only by dynamic import in `pixel-diff.ts`; `core/frame-hash.ts` imports it statically.
  - `capture` (stages in `cli.ts`) excludes `probe`, yet `commands/baseline.ts` throws `UsageError` without a probe result.
- Notable TODO/FIXME/HACK comments: None observed (no literal `TODO`/`FIXME`/`HACK` markers; the code carries extensive `C1`–`C9`/`S12`/`RH-*` design-reference comments instead).

## 7. Hardcoded facts, versions & contracts

### Brand/content facts
- Default content stem `"001-memory-architecture"` (DEFINED HERE — `src/cli.ts`, used as `--content` default and in fixtures/tests); its derived slug `"memory-architecture"`.
- Test-fixture voice-over text (DEFINED HERE — `test/fixtures/ir-aligned.json` / `ir-misaligned.json`): "Memory is not a warehouse.", "It is a process.", "And it forgets on purpose." (input fixtures only, not product brand facts).
- No colors/hex, palette names, fonts, or typography values defined here.

### User-facing copy/strings
- CLI/console messages only (DEFINED HERE), e.g. `capture plan: preflight → render → hash → sample → baseline …`, progress lines, and check pass/fail messages. No end-user product copy.

### Versions / schema identifiers (all DEFINED HERE)
- `pkg version "0.1.0"` (`package.json`).
- `schemaVersion: "1"` / schema const `"schema_version": "1"` — the `REPORT.json` schema version.
- `SOW_REVISION = "8"` (`commands/baseline.ts`).
- `AMENDMENT_REVISION = "Phase 0a"` (`commands/baseline.ts`).
- `engines`: node `">=22"`, npm `">=10.9"`.
- Schema `$id`: `https://sovereignagents.dev/schemas/render-diagnostics/report.schema.json` (draft-07).
- Magic numbers: `STRIDE_DRIFT_THRESHOLD_PCT = 0.01` (`baseline.ts`); `DEFAULT_TOLERANCE_THRESHOLD = 0.5` (`probe.ts`); `DEFAULT_COARSE_STRIDE = 15`, `DEFAULT_PIPELINE_B_STRIDE = 3` (`sampler.ts`); `DEFAULT_STILL_FRAME = 30` (`pipeline-c.ts`); `MAX_ENRICHED_FRAMES = 20` (`diff.ts`); `HEARTBEAT_MS = 30_000`, `TAIL_LIMIT = 16*1024`, default subprocess timeout 45 min (`render-driver.ts`).
- Fixed vocabularies: `ALL_RATIOS = ["1x1","9x16","4x5"]` (`shared.ts`); `Pipeline = "a"|"b"|"c"`, `Ratio = "1x1"|"9x16"|"4x5"` (`types.ts`).

### Path / filename contracts
- Render output discovered under `$SA_MEDIA_ROOT/renders/**.mp4` (newest after render start) — `core/render-driver.ts`.
- Tool artifacts default to `$SA_MEDIA_ROOT/render-diagnostics/`, falling back to `<repo>/.render-diagnostics` (`src/cli.ts`); filenames `_diag-state.json`, `_probe.json` (`commands/diag-state.ts`), `REPORT.json` (`baseline.ts`), `REPORT.diff.json` (`diff.ts`).
- Materialized IR read from `<repo>/.episode-cache/<file-stem>.ir.json` (`pipelines/pipeline-b.ts` `materializedIrPath`).
- Content-collections index loaded from `<repo>/.content-collections/generated/index.js`, expecting export `allProtocols` or `protocols` (`commands/shared.ts`).
- Content dirs by pipeline: `content/protocols` (a), `content/episodes` (b), `content/daily-posts` (c); content file pattern `<dir>/<file-stem>.md` (`checks/content-identifier.ts`).
- `make` targets driven (cross-package contracts honored, not defined): `make animated-comic-render protocol=<slug> ratio=<ratio> quality=social`; `make episode-materialize episode=<stem>`; `node src/render/render.mjs --episode=<stem> --ratio=<ratio> --quality=social --skip-compile` (run from `packages/comic-episodes`); `make hud-sm-shorts-still post=<date> format=<ratio> frame=<n>`.
- Hash method recorded in reports: `ffmpeg -hide_banner -loglevel error -i <VIDEO> -map 0:v:0 -pix_fmt rgb24 -f framemd5 <OUT>`.

## 8. Local glossary
- **Pipeline A / B / C** — slides (`animated-comic`), episodes (`comic-episodes`), and daily-post stills (`hud-sm-shorts`) render paths.
- **file stem vs slug** — a content file's on-disk stem (`001-memory-architecture`) vs its content-collections slug (`memory-architecture`); resolver is pipeline-scoped (`resolveContentId`).
- **preflight checks** — the four genuine pre-render checks (1 env, 2 content-id, 3 collection, 6 provenance); 4/5 are render-dependent (run in `hash`), 7 runs in `render`.
- **determinism probe** — render-twice-and-compare; result `pass`→`exact` diff mode, `fail`→`tolerance` mode. Pipeline B has two never-collapsed arms (render-determinism, compile+render-determinism).
- **REPORT.json / baseline / checkpoint / diff** — the recorded artifact; a baseline is the reference, a checkpoint is a later run, `diff` compares them.
- **content-aware / fixed-stride sampling** — keep changed frames + coarse-stride witnesses (A) vs every Nth frame (B).
- **materialized IR / alignment / duration_source** — Pipeline B's compiled intermediate; "aligned" = every voice event has a non-empty `debug.align.wordTimings`; `duration_source` derived as `measured` vs `estimate-contaminated`.
- **provenance gate / provenance-mismatch** — pre-comparison check that baseline and checkpoint were produced the same way; a mismatch is a distinct error class, not a render-identical failure.
- **freshness guard (S12) / fake-green** — `assertArtifactFresh` aborts a verdict when the artifact predates its source; "fake-green" = a passing verdict measured against a stale/unrefreshed artifact.
- **hashStill / still-input leaf** — sibling of `hashRender` that `sha256`-hashes decoded RGBA pixels of a single PNG.

## 9. Unknowns / not visible from here
- Which packages or CI consume `@sa/render-diagnostics` — not visible (it imports no workspace package and is `"private": true`).
- The shapes/behaviour of the `make` targets and sibling render scripts (`render.mjs`, `still.mjs`, `comic-episodes`) — driven as subprocesses; their internals are external.
- The content-collections `index.js` runtime shape beyond the `allProtocols`/`protocols`/`slug`/`format`/`slides` fields the loader/check touch.
- The referenced SOW/amendment documents ("SOW Rev 8", "Phase 0a", "Phase WP Rev K §C", "design §3–§8", `C1`–`C9`, `D-F1`, `D-G1`) — cited throughout but not included here.
- Test fixtures `framemd5-video-only.txt` and `ffprobe-count.txt` are referenced by `test/frame-hash.test.ts` but their contents are not present in the supplied files.
- `INSTALL.sh` (mentioned in README as "one directory up from `payload/`") and the `payload/` layout are not present in this package directory.
- Whether Pipeline C is intended to be CLI-reachable in a later revision, or remains internal groundwork — not determinable from the code as given.
- Exact total line count is an estimate (files not measured line-by-line on disk; supplied as a text dump).
