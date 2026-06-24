# @sa/intent — DUCKTYPER PACKAGE SUMMARY

## CARD
- Package: `@sa/intent` · Path: `sovereignagents-platform/packages/intent`
- Kind: library
- Size: ~620 lines / 9 source files · Tests: yes (6 vitest suites) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: pure — no observed effects
- Defines brand/content facts here? yes — the frozen `beat` / `register` / `emphasis` vocabulary enums
- Most load-bearing thing it provides: the frozen `BEATS` / `REGISTERS` / `EMPHASIS` enums + `parseIntent` returning neutral validation issues
- Top risks / smells:
  - `serialize.ts` `CANONICAL_KEYS = ["beat"]` omits `emphasis`, so `serializeIntent`/`canonicalizeIntent` silently drop an `emphasis` that `Intent`+`parseIntent` accept; not covered by any test.
  - `serialize.ts` comments still describe `emphasis` as a future LS-04 addition while `parse.ts`/`tags.ts` treat LS-04 as active — internal inconsistency.
  - All issue-kind → compiler-code mappings (E209, E234–E239, E238, L0NN) live only in comments; nothing here defines or enforces them.

## 1. One line
A zero-dependency TypeScript library that freezes the Phase-LS intent vocabulary (the `beat`, `register`, and `emphasis` enums plus their `TagDef` registry) and provides pure functions to parse, validate, and deterministically serialize a moment's `intent:` block, returning neutral issue objects rather than compiler diagnostics.

## 2. What it is
A shared, pure contract package holding the closed vocabulary that authored "moments" are classified into. It exposes three `as const` string-enum arrays — `BEATS` (the structural act of a moment), `REGISTERS` (the vocal delivery), and `EMPHASIS` (relative weight) — plus a registry of `TagDef`s that bind each enum to the moment field it lives on (`intent.beat`, `audio.register`, `intent.emphasis`). It also ships pure validators (`parseIntent`, `validateRegister`, `validateBeatIdAgreement`) that return neutral `IntentIssue` objects with "did you mean?" suggestions, and byte-stable serialization. Per `package.json` and the imports it has no runtime dependencies and deliberately does no YAML parsing and no Zod validation — callers bring their own. (A "moment" is the larger unit the system authors; it is referenced here only via field paths and id strings, not defined in this package.)

## 3. Public surface — what it exposes / what it can do
All of the following are re-exported from the barrel `src/index.ts`.

Vocabulary enums + types (`src/enums.ts`)
- `BEATS` — frozen 6: `aside, cta, explain, hook, intro, realise`; type `Beat`.
- `RESERVED_BEAT_CANDIDATES` — `observe, quip, teach, try` (NOT valid beats); type `ReservedBeatCandidate`.
- `REGISTERS` — frozen 13: `challenge, closing, confused, deadpan, default, excited, explainer, intro, realising, reveal, urgent, warm-cta, whisper`; type `Register`.
- `ORPHAN_REGISTERS` — `closing, intro`; `DORMANT_REGISTERS` — `challenge, excited, whisper` (annotation subsets of `REGISTERS`).
- `EMPHASIS` — `high, low, normal`; type `Emphasis`.

Registry (`src/tags.ts`)
- `BEAT_TAG`, `REGISTER_TAG`, `EMPHASIS_TAG`, `INTENT_REGISTRY` (the three tags as a tuple).
- types `Tier` (`1 | 2`), `TagDef<V extends string>` (`{ id; tier; field; values; required; whenToApply }`).

Guards (`src/guards.ts`)
- `isBeat(x: unknown): x is Beat`
- `isRegister(x: unknown): x is Register`
- `isEmphasis(x: unknown): x is Emphasis`

Conventions (`src/conventions.ts`)
- `beatSegmentOfId(id: string): string` — substring before the first hyphen.
- `isSingleSegment(name: string): boolean` — true if no hyphen.
- `isAlphabetical(values: readonly string[]): boolean` — non-descending lexicographic check.

Parse (`src/parse.ts`)
- `parseIntent(raw: unknown): IntentResult` — narrows/validates an intent block, collecting all issues.
- types `Intent` (`{ beat: Beat; emphasis?: Emphasis }`), `IntentResult` (`{ ok: true; value: Intent } | { ok: false; issues: readonly IntentIssue[] }`).

Validate (`src/validate.ts`)
- `validateRegister(raw: unknown): IntentIssue | null` — membership-checks `audio.register`.
- `validateBeatIdAgreement(id: string, beat: string): IntentIssue | null` — `intent.beat` vs id's first segment.

Serialize (`src/serialize.ts`)
- `canonicalizeIntent(intent: Intent): Intent` — keeps only canonical keys, ordered.
- `serializeIntent(intent: Intent): string` — byte-stable JSON-projection string.

Issues (`src/issues.ts`)
- `editDistance(a: string, b: string): number` — iterative Levenshtein.
- `suggest(value: string, candidates: readonly string[], maxDistance = 3): string[]` — nearest valid values, ties alphabetical.
- types `IntentIssue`, `IntentIssueKind`.
- NOTE: `asText(x: unknown): string` is defined and used internally in `parse.ts`/`validate.ts` but is NOT re-exported from the barrel.

## 4. Dependencies
- Internal (workspace) packages: None imported. No `@sa/*` import appears in any `src/` or `test/` file. (The README references `@sa/episode-ir/constants`, `@sa/assets`, `@sa/episode-compiler`, and "content-collections" as related/consumers, but none are imported here.)
- Notable external packages: None at runtime. `devDependencies` only: `vitest` ^2.1.0 (test runner), `typescript` ^5.8.3, `@types/node` ^22.0.0.
- Declared-but-unused: `@types/node` — no observable Node API use (no `fs`/`path`/`process`); may be a toolchain requirement, but not observably used in code.

## 5. Internal structure
- `src/enums.ts` — the frozen `as const` vocabulary arrays + derived types + census-annotation subsets (`ORPHAN_REGISTERS`, `DORMANT_REGISTERS`).
- `src/conventions.ts` — id/ordering helpers (`beatSegmentOfId`, `isSingleSegment`, `isAlphabetical`).
- `src/guards.ts` — runtime membership type guards over the enums.
- `src/issues.ts` — neutral `IntentIssue` shape + `IntentIssueKind` + `editDistance`/`suggest`/`asText`.
- `src/parse.ts` — `parseIntent` (collect-all-issues) + `Intent`/`IntentResult` types + `ALLOWED_KEYS`.
- `src/validate.ts` — `validateRegister`, `validateBeatIdAgreement`.
- `src/serialize.ts` — `canonicalizeIntent`, `serializeIntent`, `CANONICAL_KEYS`.
- `src/tags.ts` — `TagDef` shape, the three tags, `INTENT_REGISTRY`.
- `src/index.ts` — barrel re-exporting the public surface.
- `test/*.test.ts` — six vitest suites: `enums`, `conventions` (+guards), `parse`, `validate`, `serialize`, `tags`.
- `tsconfig.json` — extends `../../tsconfig.base.json`, includes `src` + `test`.

## 6. State & maturity
- Purity: pure — no observed effects. No filesystem, network, clock, randomness, or process/child-process access in any source file; all functions are deterministic over their inputs.
- Determinism: No `Math.random`, no `Date.now`/`new Date`, no network. `suggest` breaks ties alphabetically via `localeCompare` (`src/issues.ts`); `serializeIntent` walks explicit canonical keys for byte-stability (`src/serialize.ts`). Round-trip determinism is asserted in `test/serialize.test.ts` ("round-trips every frozen beat", "byte-stable", "canonical key order"). No golden/snapshot fixture files.
- Solid / production-looking: enums, guards, conventions, parse, validate, and tags are complete, internally consistent, and covered by their suites.
- Stubbed / placeholder / WIP: none outright stubbed. The cross-package error-code mappings (issue-kind → `E209`/`E234–E239`/`L0NN`) exist only as comments here; no code assigns codes.
- Dead / suspicious / duplicated:
  - `src/serialize.ts` `CANONICAL_KEYS = ["beat"]` omits `emphasis`, yet `Intent` carries optional `emphasis` and `parseIntent` accepts/validates it; `canonicalizeIntent`/`serializeIntent` therefore silently DROP an `emphasis` value. No test exercises `emphasis` through serialize, so the gap is uncaught.
  - Relatedly, `serialize.ts` comments still frame `emphasis` as a future LS-04 addition ("When `emphasis` joins (LS-04)…"), while `parse.ts`, `tags.ts`, and the README treat LS-04/`emphasis` as already active — an internal inconsistency.
  - `asText` is exported from `src/issues.ts` but not re-exported by `src/index.ts` (internal-only).
- Notable TODO/FIXME/HACK comments: None observed (no `TODO`/`FIXME`/`HACK` markers in any file).

## 7. Hardcoded facts, versions & contracts
Brand/content facts — all DEFINED HERE in `src/enums.ts`:
- `BEATS`: `aside, cta, explain, hook, intro, realise`.
- `RESERVED_BEAT_CANDIDATES`: `observe, quip, teach, try`.
- `REGISTERS` (13): `challenge, closing, confused, deadpan, default, excited, explainer, intro, realising, reveal, urgent, warm-cta, whisper`.
- `ORPHAN_REGISTERS`: `closing, intro`. `DORMANT_REGISTERS`: `challenge, excited, whisper`.
- `EMPHASIS`: `high, low, normal`.
- Emphasis→size lowering `high→lg`, `low→sm` is DOCUMENTED HERE (comments in `enums.ts`/`tags.ts`) but the lowering itself is stated to run in the compiler's 04.5 proof-of-seam, not in this package.
- No color/hex, font, or numeric visual magic numbers present.

User-facing copy/strings (developer/author-facing diagnostics, not end-user UI):
- Validator messages in `parse.ts`/`validate.ts`/`issues.ts`, e.g. `Unknown beat "..."`, `Unknown register "..."`, ``Intent block is missing the required `beat`.``, ``intent.beat "..." does not match the id's beat segment "..."``.
- Rubric strings in `tags.ts` `whenToApply` (e.g. the `HOMONYM WARNING` / `video-human` advisory text).

Versions:
- Package version `0.1.0` (DEFINED HERE, `package.json`).
- Tooling: `typescript` ^5.8.3, `vitest` ^2.1.0, `@types/node` ^22.0.0 (DEFINED HERE).
- No `SCHEMA_VERSION` or spec identifier defined here. Labels referenced in comments only: "Phase LS", "LS-01"…"LS-04", "Decision H1", "Option-A+".
- Compiler error codes are IMPORTED-context (owned elsewhere, referenced only): `E209` (existing), the open `E234–E239` slot, `E238` (unknown-emphasis), candidate lint `L0NN`.

Path/filename contracts:
- Moment-field path strings DEFINED HERE: `intent.beat`, `intent.emphasis` (`tags.ts`, `parse.ts` `FIELD_BEAT`), `audio.register` (`tags.ts`, `validate.ts`).
- Id convention DEFINED HERE (`conventions.ts`): `beat[-speaker]-NN`; the beat is the first hyphen segment, extracted by `beatSegmentOfId`.
- No file paths, URL templates, or emitted/read filename patterns.

## 8. Local glossary
- beat — the structural act / narrative position of a moment; frozen single-segment enum; must equal the id's first hyphen segment.
- register — the vocal affect / delivery of a spoken line; frozen 13-member enum on `audio.register`; may be hyphenated (e.g. `warm-cta`).
- emphasis — Tier-2 relative-weight axis (`high`/`low`/`normal`); documented as lowering to character size in the compiler.
- variant — character pose; deliberately EXCLUDED here (per-speaker, asset-registry-driven); named but not defined in this package.
- Tier-1 / Tier-2 — semantic tags (`beat`, `register`) vs presentation tag (`emphasis`).
- TagDef — record binding an enum to its field, tier, `required` flag, and `whenToApply` rubric.
- IntentIssue — neutral validation result (`kind/field/value/validValues/suggestions/message`); mapped to compiler codes elsewhere.
- orphan register — used in content but defined in no `voice.yaml`/palette (`closing`, `intro`).
- dormant register — defined in a `voice.yaml`/palette but unused in any body yet (`challenge`, `excited`, `whisper`).
- reserved beat candidate / "902-four" — narration-shaped ids seen only in "fixture 902"; listed but not frozen (`observe`, `quip`, `teach`, `try`).
- homonym — `intro` (and `closing`) exist as both a beat and a register on different axes.
- Phase LS / LS-01…LS-04 — labelled work phases in comments: LS-01 vocabulary freeze, LS-02 parse/validate/serialize, LS-03 compiler wiring, LS-04 emphasis activation.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/intent` — the README names "content-collections" and the compiler's "02-validate", but no consumer is observable from inside this package.
- The shapes of `@sa/episode-ir`/`@sa/episode-ir/constants`, `@sa/assets`, `@sa/episode-compiler`, and content-collections — none are imported here.
- The compiler's real error-code assignments (`E209`, `E234–E239`, `E238`, `L0NN`) — referenced in comments only; the actual mapping lives in the compiler.
- The `moment` schema, the `audio` block, `voice.yaml`, the narrator palette, and "fixture 902" — referenced but absent here.
- Whether the `emphasis`-dropped-by-serialize behavior is intentional or a bug — not determinable from this package; no test covers it.
- `tsconfig.base.json` (the extended base config) — not present in this package.
- Whether `@types/node` is required by the toolchain — declared but with no observable Node API use.
