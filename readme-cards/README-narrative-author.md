## CARD

- Package: `@sa/narrative-author` · Path: `sovereignagents-platform/packages/narrative-author`
- Kind: library
- Size: ~3,700 lines (approx) / 25 source files · Tests: yes (23 spec files + 1 fixture) · Golden/snapshot fixtures: yes (byte-exact goldens; `test/fixtures-923-labels.ts`)
- Maturity (one word): solid
- Purity: mixed — pure cores (staging table, label validation, notation, ledger logic) vs. imperative shells (file I/O in `write-*`/`read-labels`/`ledger/write-cycle`/`generate-episode`, TTY in the review shell, the two CLIs)
- Defines brand/content facts here? yes — staging vocab (camera/scene/position/size/delivery) + LaTeX→English speech table
- Most load-bearing thing it provides: the `suggest → stage → emit → freeze` authoring pipeline that proposes intent labels + staging for a human to freeze before compile
- Top risks / smells:
  - Two coexisting schema/validator surfaces in `suggest.ts` (legacy sidecar `narrationLabelsSchema`/`validateLabels` vs. the LS-12b per-request `labelsSchema`/model validator) — easy to confuse.
  - `NotationFallback` (the LLM math-narration fallback) is an injected **stub** this cut (`notation-speech.ts`).
  - The staging vocabulary (CAMERA/SCENE/POSITION/SIZE) is **re-declared locally** as string literals here and only commented as matching the compiler's `MomentSchema` — no import/enforcement in this package keeps them in sync.

## 1. One line

`@sa/narrative-author` is the authoring-side library of "Phase LS": it turns a writer's `## Story` brief into validated intent labels (via an injected LLM), proposes deterministic camera/scene staging, emits a frozen `yaml moments` block + a label sidecar, and records each human-review cycle to an append-only ledger.

## 2. What it is

A TypeScript library that sits *above the freeze line*: an LLM **proposes** labels and the rules here **propose** staging, then a human reviews and freezes the result before anything compiles. A "beat" is one narration paragraph; a "label" tags a beat with speaker/register/beat-kind/cast/emphasis; "staging" is the camera/scene/per-character layout proposed for it; the "ledger" is a JSON-Lines record of each generate→review→freeze cycle used to decide (via a "trust query") when a field has earned automation. It depends only on the frozen `@sa/intent` vocabulary and the `@sa/llm` port; per its own doctrine nothing in the compiler/render path may import it (that boundary is enforced elsewhere, not here).

## 3. Public surface — what it exposes / what it can do

All exports come through `src/index.ts`. The two CLIs (`src/generate/cli.ts`, `src/review/cli.ts`) are runnable entry points and are **not** re-exported.

Staging proposal (LS-05, `staging-defaults.ts`):
- `stagingDefault(beat: Beat, castSize: number, speakerSlot: number, runIndex?: number): StagingPreset` — total lookup over the §5 idiom table; uncovered combos fall back; `runIndex` accepted and ignored in v0.
- `applyStagingDefaults(authored: AuthoredStaging, preset: StagingPreset): StagingPreset` — fills only unset fields (authored always wins).
- Types: `CameraDefault, SceneDefault, PositionDefault, SizeDefault, PanelSlot, DeliveryHint, CastSize, SlotStaging, StagingPreset, AuthoredStaging`.

Suggester / labeling (LS-06/LS-12b, `suggest.ts`, `suggestion-provider.ts`):
- `suggestLabels(briefMarkdown: string, llm: LlmClient, opts: SuggestOptions): Promise<LabelledBeat[]>` — the labeling entry; model selects spoken spans, package validates against the brief's cast + speaker's declared registers.
- `episodeSuggestionProvider(opts: SuggestOptions): SuggestionProvider<string, LabelledBeat[]>` — episode's request builder for the generic seam.
- `runSuggestion<TInput,TResult>(provider, input, llm): Promise<TResult>` — runs any provider's single structured model call.
- `extractStorySection(md: string): string` · `validateLabels(raw: unknown): LabelledBeat[]` (sidecar validator) · `narrationLabelsSchema(): Record<string, unknown>` (persisted-labels schema).
- Types: `LabelledBeat, RegistersOf, SuggestOptions, SuggestionProvider`.

Staging wire + freeze-emit (LS-07, `stage.ts`, `emit.ts`):
- `stageBeat(label, runIndex?): StagedBeat` · `stageBeats(labels): StagedBeat[]` — derive castSize/speakerSlot then ask `stagingDefault`.
- `emitMoments(staged: readonly StagedBeat[]): string` — serialize to the fenced ```` ```yaml moments ```` block; **suppresses** `emphasis`.

Product loop (LS-08, `brief-to-episode.ts`, `write-episode.ts`):
- `briefToEpisode(input: BriefToEpisodeInput): string` — deterministic brief + labels → episode `.md` (provenance carried as a YAML comment block); never mutates the brief.
- `SUGGESTER_VERSION` · `writeEpisodeFile(input: WriteEpisodeInput)` — safe write, refuses clobber without `force`.

Authoring ledger (LS-10a/b, `ledger/*`):
- `buildCycleRecord(input): CycleRecord` (outcome derived from corrections) · `checkReviewedSubset(record): string[]`.
- `appendCycleRecord(input, opts): CycleRecord` — validate-then-append; fails loud on schema, reviewed-subset, or a `content/`-segment path.
- `validateAgainstSchema(value, schema): string[]` — dependency-free JSON-Schema (draft-2020-12 subset) validator.
- `trustQuery(cycles, threshold, currentSuggesterVersion, charactersOf): TrustResult` — pure "has field F earned automation?" read.

Label sidecar (LS-10c/e, `emit-labels.ts`, `write-labels.ts`, `read-labels.ts`):
- `emitLabels(labels, meta: LabelsSidecarMeta): string` — serialize `.labels.json`; **preserves** `emphasis` (the contrast with `emitMoments`).
- `LABELS_SIDECAR_SCHEMA_VERSION` · `labelsSidecarPath(episodeOutPath): string` · `writeLabelsFile(input)` · `parseLabelsSidecar(json, source?)` · `readLabelsSidecar(path)`.

Orchestration (LS-10g/LS-11, `generate-episode.ts`, `generate-from-brief.ts`):
- `generateEpisode(input: GenerateEpisodeInput): GenerateEpisodeResult` — deterministic lowering of (brief, labels) → episode + sidecar with freeze-consistency (skip-if-identical, fail-on-drift, backfill).
- `generateFromBrief(input, llm, registersOf, gen?): Promise<GenerateEpisodeResult>` — real-model label source over the unchanged `generateEpisode`.

Emphasis review (LS-10d/i, `ledger/emphasis-review.ts`, `review/emphasis-review-shell.ts`):
- `reviewEmphasis(labels, verdicts): EmphasisReviewResult` · `appendEmphasisReviewCycle(...)`.
- `runEmphasisReview(args): Promise<ReviewResult>` · `reviewEmphasisInteractive(...)` · `driveReview(...)` · `parseEmphasisAnswer(raw): ParsedAnswer`.

Notation + re-derive (LS-12a, `notation.ts`, `notation-speech.ts`, `segment.ts`, `rederive.ts`):
- `segmentStory(storyBody): string[]` — blank-line paragraph segmentation.
- `extractNotation(text): ExtractedNotation` · `restoreNotation(masked, spans): string` — lossless math/code masking.
- `speakMath(latex): MathSpeech` · `narrateNotation(latex, fallback): Promise<NarratedNotation>` — deterministic LaTeX→English.
- `deriveMoments(labels): string` (= `emitMoments ∘ stageBeats`) · `extractMomentsBlock(episodeMarkdown): string`.

## 4. Dependencies

Internal (workspace):
- `@sa/intent` — frozen vocabulary: `BEATS`, `EMPHASIS`, `REGISTERS`, `DORMANT_REGISTERS` (test only), guards `isBeat`/`isEmphasis`/`isRegister`, types `Beat`/`Emphasis`/`Register`. Keys the staging table and gates label validation.
- `@sa/llm` — the LLM port: types `LlmClient`/`StructuredRequest`, helpers `asArray`/`isRecord`; `FakeLlmClient` in tests; `NebiusLlmClient` in `generate/cli.ts` (comment notes `OllamaLlmClient` as a local alternative).

Notable external:
- `yaml` — `parse` (brief/voice frontmatter) and `stringify` (moments block).
- Node built-ins: `node:fs`, `node:path`, `node:crypto` (sha256 brief hash), `node:readline/promises` + `process.stdin.isTTY` (review shell), `node:url`, `node:os` (tests).

Declared-but-unused: none observed — all three runtime deps (`@sa/intent`, `@sa/llm`, `yaml`) are imported.

## 5. Internal structure

- `src/index.ts` — barrel; groups exports by LS cut (LS-05 … LS-12a). Does not export the CLIs.
- `src/staging-defaults.ts` — cinematographer-v0 idiom `TABLE` + neutral `FALLBACK`; slot strategies (`solo`, `speakerOther`, `leadRecede`).
- `src/suggest.ts` — story extraction, the LS-12b select-and-label contract, the sidecar validator, two schema builders.
- `src/suggestion-provider.ts` — the generic `SuggestionProvider` seam + `runSuggestion`.
- `src/segment.ts` — paragraph→beat segmentation.
- `src/notation.ts` — `$…$`/`` `…` `` masking to `⟦kind:ordinal⟧` placeholders.
- `src/notation-speech.ts` — recursive-descent LaTeX→speech table (`speakMath`) + injected fallback.
- `src/stage.ts` — labelled beat → staged beat.
- `src/emit.ts` — staged beats → fenced moments block (suppresses emphasis; first-moment `inherit`→`auto`).
- `src/emit-labels.ts` / `write-labels.ts` / `read-labels.ts` — sidecar emit / safe-write+path / read+validate.
- `src/rederive.ts` — `deriveMoments` and `extractMomentsBlock`.
- `src/brief-to-episode.ts` / `write-episode.ts` — episode assembly / safe-write.
- `src/generate-episode.ts` / `generate-from-brief.ts` — deterministic orchestration / real-model source.
- `src/generate/cli.ts` / `src/review/cli.ts` — runnable entries (effectful).
- `src/review/emphasis-review-shell.ts` — interactive freeze-review (functional driver + TTY shell).
- `src/ledger/cycle-record.ts` / `write-cycle.ts` / `schema-validate.ts` / `trust-query.ts` / `emphasis-review.ts` — ledger types/build, append shell, validator, trust read, emphasis reducer.

## 6. State & maturity

- Purity: **mixed.**
  - Filesystem: `write-episode.ts`, `write-labels.ts`, `read-labels.ts`, `generate-episode.ts`, `ledger/write-cycle.ts` (`readFileSync`/`writeFileSync`/`appendFileSync`/`existsSync`/`mkdirSync`), `review/cli.ts` + `generate/cli.ts` (`readFileSync`). Effects enter by direct import of `node:fs`, called inside these shells; the pure cores (`emit*`, `stage*`, `suggest` validators, `ledger` logic, `notation*`, `segment`, `rederive`, `staging-defaults`) take/return values.
  - Network: only via the injected `LlmClient` port; the real `NebiusLlmClient` is constructed in `generate/cli.ts`. The library core never calls the network directly.
  - Clock: `now` is an **injected string parameter** in `briefToEpisode`/`generateEpisode`/`generateFromBrief` (deterministic). `new Date().toISOString()` appears only in the two CLI `main` functions (`generate/cli.ts`, `review/cli.ts`). `node:crypto` `createHash` is deterministic given input.
  - Process/env: CLIs use `process.stdout`/`stderr`/`exit`/`argv`; `generate/cli.ts` calls `process.loadEnvFile` to read repo-root `.env` (`NEBIUS_API_KEY`).
  - TTY: `review/emphasis-review-shell.ts` uses `node:readline/promises` and gates on `process.stdin.isTTY`.
- Determinism: no `Math.random` observed. Nondeterminism (`new Date()`, model calls, real `fs`) is confined to CLIs/shells and the injected port; cores are golden/round-trip tested (`emit-labels` byte golden, `brief-to-episode` determinism + freeze round-trip, `rederive` round-trip against the committed episode/sidecar, `notation-speech` table goldens, `staging-defaults` goldens, ledger validator pinned to the canonical schema).
- Solid / production-looking: the staging table, suggester validation, notation extraction/speech, ledger validator + trust query, and the generate/review orchestration are fully implemented with extensive tests and fail-loud guards.
- Stubbed / placeholder / WIP:
  - `NotationFallback` is the injected LLM fallback, "stubbed this cut" (`notation-speech.ts`); the real model + freeze-review surface is described as a separate cross-lane piece.
  - `runIndex` is "accepted and IGNORED in v0" in `staging-defaults.ts` and `stage.ts` (empty `if (runIndex !== undefined) {}` block) — deferred `explain/2` sweep.
  - `emphasis` is deliberately suppressed in `emit.ts`; the re-emit "flip" is gated on a post-LS-10 eval and not done here.
  - `visualIntent` is produced on `LabelledBeat` but **not persisted/typed/staged** — `emitMoments`/`emitLabels` project only spoken fields; persistence + typed vocabulary + scene-engine staging are called out as follow-on cuts (`suggest.ts`, `rederive.ts`).
- Dead / suspicious / duplicated:
  - `suggest.ts` carries **two** label schemas (`narrationLabelsSchema` for the persisted sidecar shape; internal `labelsSchema(cast, registers)` for the LS-12b per-request shape) and **two** validators (`validateLabels` for sidecar bytes; `validateModelLabel`/`makeModelValidator` for model output). Both are live (e.g. `read-labels.ts` reuses `validateLabels`), but the dual surface is a confusion risk.
  - Staging vocabulary constants are re-declared locally and only *commented* as matching the compiler's `MomentSchema` (`POSITIONS/SIZES/CAMERA_MOVES/SCENE_FIELD_VALUES`) — no import or test enforces the match from this package.
- Notable TODO/FIXME/HACK comments: none observed as literal `TODO`/`FIXME`/`HACK` markers. Many explicit "v0/v1/later cut/follow-on" deferral notes exist instead (e.g. `staging-defaults.ts`, `emit.ts`, `suggest.ts`).

## 7. Hardcoded facts, versions & contracts

Brand/content facts (all DEFINED HERE in `staging-defaults.ts` unless noted):
- `CAMERA`: `push-in`, `pull-back`, `hold`, `pan-left`, `pan-right`.
- `SCENE`: `inherit`, `void`, `office`, `lab` (plus `auto` used by `emit.ts` for first-moment `inherit`).
- `POSITION`: `center`, `bottom-center`, `left`, `right`, `mid-center`, `top-center`.
- `SIZE`: `sm`, `md`, `lg`. `PANEL`: `left`, `right`.
- `DELIVERY`: `frameCaption`, `shout`, `locationCaption`, `overlayText`, `whisper`.
- §5 idiom table keys: `hook-1`, `hook-2`, `intro-2`, `explain-1`, `explain-2`, `aside-1`, `aside-3`, `realise-2`, `cta-1` (9 idioms).
- LaTeX→English speech mappings (DEFINED HERE, `notation-speech.ts`): large `NAMED`/`OP_WORDS`/`BOUNDED`/`ACCENTS`/`LITERAL_WRAPPERS` tables (e.g. `\cdot`→"times", `\sum`→"the sum over", `\in`→"in", Greek letters, trig/log functions). Notation placeholder format `⟦kind:ordinal⟧` (U+27E6/U+27E7), e.g. `⟦math:1⟧`, `⟦code:1⟧`.
- Beat/Register/Emphasis values are IMPORTED FROM `@sa/intent` (`BEATS`/`REGISTERS`/`EMPHASIS`); character names (`profrod`, `quackster`, `mator`, `rod`) and episode numbers (`920`, `921`, `923`, `924`) appear only in tests/fixtures, not in `src`.

User-facing copy/strings:
- Review prompt: `"  keep=⏎  low=l  normal=n  high=h  clear=c  quit=q > "` (`emphasis-review-shell.ts`).
- CLI usage: `"usage: generate <episode-slug> [suggesterVersion]"`, `"usage: cli <episode-slug>  (e.g. 923-fixture-brief-to-episode)"`.
- Episode frontmatter template literals (`brief-to-episode.ts`): `series: "Sovereign Agents"`, `pillar: architecture`, `format: moments`, cta text `"This is a fixture episode, not for publication."`, plus a `>>> phase-ls provenance` comment block.
- Many fail-loud error strings throughout (e.g. `"freeze drift …"`, `"… requires an interactive terminal …"`).

Versions / schema identifiers (DEFINED HERE):
- `SUGGESTER_VERSION = "ls-08-v0"` (`brief-to-episode.ts`).
- `LABELS_SIDECAR_SCHEMA_VERSION = 1` (`emit-labels.ts`); sidecar `schemaVersion` checked `=== 1` in `read-labels.ts`.
- `CycleRecord.schemaVersion: 1` (`cycle-record.ts`).
- `DEFAULT_SUGGESTER = "ls-11-nebius"` (`generate/cli.ts`).
- Package version `0.1.0` (`package.json`).
- `schema-validate.ts` interprets a JSON-Schema **draft 2020-12 subset** (keywords: `$ref`, `type`, `const`, `enum`, `pattern`, `format`(date-time), `minLength`, `minItems`, `maxItems`, `minProperties`, `uniqueItems`, `required`, `properties`, `additionalProperties`, `items`, `allOf`/`if`/`then`; local refs only `#/$defs/Name`).

Path/filename contracts (cross-package; many point OUTSIDE this package):
- Sidecar co-location: episode `…/<slug>.md` → `…/<slug>.labels.json` (`write-labels.ts`: `EPISODE_SUFFIX=".md"`, `SIDECAR_SUFFIX=".labels.json"`).
- `content/episodes/<slug>.md`, `content/briefs/<slug>.md` (`generate/cli.ts`, `review/cli.ts`).
- `content/definitions/characters/<speaker>/voice.yaml` — read for declared `registers:` (`generate/cli.ts`).
- `authoring-ledger/cycles.jsonl` + `authoring-ledger/cycle.schema.json` (`review/cli.ts`); the ledger path is **forbidden** under any `content/` segment (`write-cycle.ts`, `CONTENT_SEGMENT="content"`).
- Repo-root sentinel for `findRepoRoot`: `content-collections.ts` (`review/cli.ts`).
- Moments fence: `FENCE_OPEN = "```yaml moments"`, `FENCE_CLOSE = "```"` (`emit.ts`), parsed back by `extractMomentsBlock`.
- Frontmatter regex contract: `/^---\n([\s\S]*?)\n---\n?([\s\S]*)$/` (briefs).
- Env: `NEBIUS_API_KEY` read by `@sa/llm` from `process.env`; `.env` loaded from repo root by the CLI.

## 8. Local glossary

- Beat: one narration paragraph; the unit a label and a moment correspond to.
- Label (`LabelledBeat`): a beat tagged with `speaker`, `text`, `register`, `beat`, `cast`, optional `emphasis`, optional `visualIntent`.
- Register: a speaker's delivery style (from `@sa/intent`'s frozen set); validated against the speaker's declared `voice.yaml` registers.
- Cast vs. staging: `cast` is extraction (who is present); `castSize`/`speakerSlot`/positions are rules-derived staging.
- Cinematographer (v0): the deterministic `stagingDefault` table that proposes camera/scene/per-slot layout.
- Moments block: the fenced ```` ```yaml moments ```` the compiler reads; the frozen output of `emitMoments`.
- Sidecar: the `<slug>.labels.json` shadow that persists the pre-suppression labels (incl. `emphasis`) for review.
- Freeze line / freeze doctrine: model proposes above it, humans freeze (by commit), everything below is deterministic; `applyStagingDefaults` honoring authored fields is its contract.
- Ledger / cycle: append-only `cycles.jsonl`; one `CycleRecord` per generate→review→freeze, outcome `accepted`/`corrected` derived from corrections.
- Reviewed-subset (R2): every corrected field must appear in `reviewed[]`; enforced in `checkReviewedSubset`/`write-cycle`.
- Presented (evidence of presentation): a verdict's `presented:true` asserting the shell actually surfaced a beat; `reviewed:["emphasis"]` earned only when all beats presented.
- Trust query: pure read deciding if a field has had N consecutive uncorrected, M-character-spanning, same-suggester-version cycles (so it may "move below the freeze line").
- Notation extraction: masking `$…$`/`` `…` `` to placeholders before the model sees them; restored verbatim afterward.
- `visualIntent`: the unselected remainder of a paragraph (stage directions) — produced but not yet persisted/staged.
- Re-derive: `deriveMoments` = `emitMoments ∘ stageBeats`, the single owner of labels→moments lowering.
- Backfill: writing a sidecar for an already-frozen, byte-identical episode without touching it.
- Phase LS / LS-NN: this package's authoring phase and its numbered implementation cuts (LS-05 … LS-12).

## 9. Unknowns / not visible from here

- The shapes/contents of `@sa/intent` (exact `BEATS`/`REGISTERS`/`EMPHASIS`/`DORMANT_REGISTERS` members, the guards' behavior) and `@sa/llm` (`LlmClient`/`completeStructured`, `FakeLlmClient`, `NebiusLlmClient`/`OllamaLlmClient`, `asArray`/`isRecord`) — only their imported names are visible.
- Which packages **consume** `@sa/narrative-author` — not visible (its own docs say nothing in compiler/`@sa/episode-ir`/render may import it, but the consuming side and the eslint purity boundary live in the compiler's config, outside this package).
- The canonical `authoring-ledger/cycle.schema.json` is referenced and tested against but lives **outside** this package (repo-root `authoring-ledger/`); its full contents are not in-package.
- The real `content/` tree (`episodes`, `briefs`, `definitions/characters/*/voice.yaml`) and the `923`/`924` brief/episode fixtures are read by tests but are not part of this package; tests self-skip when off-tree.
- Whether the locally re-declared staging vocabulary actually matches the compiler's `MomentSchema` (`POSITIONS/SIZES/CAMERA_MOVES/SCENE_FIELD_VALUES`) — asserted only by comment, unverifiable from here.
- The `MomentSchema`/compiler diagnostic codes referenced in comments (e.g. `E233`, `E209`, `E105`, `L015`) are defined elsewhere; their definitions are not visible.
- The real `NotationFallback` implementation, and any real-model run behavior of the CLIs (network/`NEBIUS_API_KEY`), cannot be exercised or confirmed from inside this package.
