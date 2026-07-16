## CARD

- Package: `@sa/sa-agents` · Path: `sovereignagents-platform/packages/sa-agents/`
- Kind: library
- Size: ~560 lines / 4 source files (`src/*.ts`) · Tests: declared but source NOT in provided files · Golden/snapshot fixtures: referenced (`bridge-payloads.json`) but NOT in provided files
- Maturity (one word): mixed
- Purity: mixed — `bridge-protocol.ts` is pure schemas; `escalation-handler.ts` + `ts-bridge-client.ts` do filesystem/stdin/clock/random
- Defines brand/content facts here? yes — objection/severity/status enum vocab; `bibleSection` `§N` format; example character ids in a comment
- Most load-bearing thing it provides: the Zod `bridge-protocol` schemas (declared source-of-truth for the TS↔Python message contract)
- Top risks / smells:
  - Tests + fixture named in README/`tsconfig` "include" but their source is not present in the provided files — cannot verify the "most important test" exists.
  - Stale header comments: 3 `src` files claim path `packages/narrative-engine/src/agents/…` while the package lives at `packages/sa-agents/`.
  - Python counterpart location is inconsistent (`bridge-protocol.ts`: `services/character-agents/shared/src/bridge_protocol.py`; README: `../sa-python-agents/`); the `validate-bridge-protocol` sync check is "a future addition", so contract sync is manual review only.

## 1. One line
A TypeScript library defining Zod schemas/types for an orchestrator↔character-agent JSON-RPC "bridge", plus a file-based client that exchanges those messages over a directory and a human-in-the-loop escalation handler; declared out-of-v1-scope and not imported by any other package (per its README).

## 2. What it is
This package holds the message contract and TS-side plumbing for a "bridge" between a TypeScript orchestrator and Python "character agents." A *character agent* reviews a draft and raises *objections*; the orchestrator drives rounds until *convergence* or *escalation* to a human. Communication is done by writing/reading JSON files in `inbox/`, `outbox/`, and `archive/` subdirectories keyed by a `correlationId`. The README states the package is "quarantined" / out of v1 scope and that nothing in the v1 build path imports it.

## 3. Public surface — what it exposes / what it can do
Everything is re-exported through `src/index.ts` (`export * from` each of the three modules).

Schemas & inferred types (`bridge-protocol.ts`) — declared source-of-truth for the TS↔Python contract:
- `ObjectionTypeSchema` — `z.enum(["out-of-character","voice-violation","factual","continuity","relationship"])`.
- `ObjectionSeveritySchema` — `z.enum(["minor","notable","blocker"])`.
- `ObjectionSchema` / `type Objection` — `.strict()` object: `momentId`, `lineText`, `objectionType`, `bibleSection`, `rationale`, `proposedRevision` (nullable), `severity`.
- `ReviewRequestSchema` / `type ReviewRequest` — `.strict()`: `correlationId`, `episodeId` (`/^\d{3,}$/`), `draftMoments`, `sourceArtifactPath`, `relevantMemory`, `contextNotes`, `requestedAt`.
- `ReviewResponseSchema` / `type ReviewResponse` — `.strict()`: `correlationId`, `objections`, `signOff`, `reviewDurationMs`, `notes`.
- `EpisodeRequestSchema` / `type EpisodeRequest` — `.strict()`: `correlationId`, `sourceArtifactPath`, `templateId` (nullable), `slug`, `directionNotes`, `requestedAt`.
- `EpisodeDraftStatusSchema` — `z.enum(["converged","escalated","failed"])`.
- `EpisodeDraftSchema` / `type EpisodeDraft` — `.strict()`: `correlationId`, `status`, `draftPath` (nullable), `escalationReport`, `rounds[]`, `totalDurationMs`.

Filename contract helpers (`bridge-protocol.ts`):
- `reqFilename(correlationId: string): string` — returns `` `req-${correlationId}.json` ``.
- `resFilename(correlationId: string): string` — returns `` `res-${correlationId}.json` ``.
- `REQ_FILENAME_RE` = `/^req-([a-zA-Z0-9_-]+)\.json$/`; `RES_FILENAME_RE` = `/^res-([a-zA-Z0-9_-]+)\.json$/`.

Bridge client (`ts-bridge-client.ts`):
- `class TsBridgeClient` (config `TsBridgeClientConfig`: `bridgeRoot`, `characterId`, `defaultTimeoutMs?`).
- `generateCorrelationId(): string` — `randomUUID()`.
- `sendReviewRequest(request: ReviewRequest): Promise<string>` — validates, writes to `inbox/`.
- `waitForReviewResponse(correlationId, timeoutMs?): Promise<ReviewResponse>` — default timeout `300_000`ms.
- `sendEpisodeRequest(request: EpisodeRequest): Promise<string>`.
- `waitForEpisodeDraft(correlationId, timeoutMs?, onProgress?): Promise<EpisodeDraft>` — default timeout `900_000`ms; `onProgress` is accepted but unused (`void onProgress; // hook reserved for v3.1`).
- `archiveCompletedExchange(correlationId): Promise<void>` — moves `inbox`/`outbox` files into `archive/`.
- `pruneArchive(days: number): Promise<number>` — deletes archive entries older than `days`, returns count.

Escalation handler (`escalation-handler.ts`):
- `interface EscalationReport`, `interface PromptUserOptions`, `type EscalationDecision` = `{kind:"accept"} | {kind:"send-back"; directionNotes} | {kind:"abort"}`.
- `promptEscalationDecision(report, options?): Promise<EscalationDecision>` — prints report, reads a keystroke choice.
- `applyEscalationDecision(args): Promise<{acted: string; nextDraftPath?: string}>` — `accept` renames draft into `protocolsDir`; `abort` unlinks draft; `send-back` issues a new `EpisodeRequest` via the bridge client.

## 4. Dependencies
- Internal (workspace) packages: none imported. No `@sa/*` import appears in any source file. (README *names* `@sa/studio`, `@sa/episode-compiler`, `@sa/render-remotion`, `@sa/animated-comic`, `@sa/episode-author` in prose only — none are imported.)
- Notable external packages: `zod` (`^3.23.0`) — all schemas in `bridge-protocol.ts`; `chokidar` (`^4.0.0`) — file watching in `ts-bridge-client.ts` (`watch`, `FSWatcher`, `awaitWriteFinish`). Node built-ins used: `node:fs`, `node:path`, `node:crypto`, `node:readline`, `node:process`, `node:console`.
- Declared-but-unused: none observed — both runtime deps (`zod`, `chokidar`) are imported. (`@types/node`, `typescript`, `vitest` are devDependencies.)

## 5. Internal structure
- `src/bridge-protocol.ts` — Zod schemas + inferred TS types for all bridge messages; filename helpers and regexes. Pure.
- `src/ts-bridge-client.ts` — `TsBridgeClient`: atomic-write requests to `inbox/`, watch `outbox/` for responses (chokidar primary, 250ms polling fallback), archive/prune.
- `src/escalation-handler.ts` — interactive human-in-the-loop flow (console prompt → accept/send-back/abort) and its application logic.
- `src/index.ts` — barrel; `export *` from the three modules.
- `package.json` — name/scripts/deps; `build` is a no-op echo (`"@sa/sa-agents: no build step (source-first pattern)"`).
- `tsconfig.json` — extends `../../tsconfig.base.json`, `noEmit: true`, `types: ["node"]`, `include: ["src", "tests/**/*"]`.
- `README.md` — declares "quarantined"/out-of-v1 status and lists a `tests/` tree (see §6 — those files are not present in the provided material).

## 6. State & maturity
- Purity: mixed.
  - Pure: `bridge-protocol.ts` (schemas + string helpers, no effects).
  - Effectful: `ts-bridge-client.ts` — filesystem (`fs.writeFile/rename/readFile/readdir/stat/unlink/mkdir`, `existsSync`), file-watch (`chokidar.watch`), clock (`Date.now()`), randomness (`randomUUID()`, `randomBytes()`); effects are imported and called directly. `escalation-handler.ts` — stdin/stdout via `node:readline`/`console`, filesystem (`fs.mkdir/rename/unlink`), clock (`new Date().toISOString()`); the stdin reader is injectable via `PromptUserOptions.reader`, the rest is called directly.
  - Injected ports: `bridgeRoot`, `characterId`, `defaultTimeoutMs` (client config); `reader` (escalation, for tests). Clock/random are NOT injected.
- Determinism: nondeterministic inputs present — `randomUUID`/`randomBytes` (`ts-bridge-client.ts`), `Date.now` (`ts-bridge-client.ts` `pruneArchive`, `waitForOutbox` timeout), `new Date()` (`escalation-handler.ts` send-back). Only the escalation `reader` is overridable; clock/random are not. Whether outputs are golden/snapshot-tested is NOT verifiable here — the test files are absent (see below).
- Solid / production-looking: schemas are complete `.strict()` objects with bounds; `writeToInbox` uses atomic tmp-write+rename; `waitForOutbox` has a watcher+timeout race with a polling fallback and cleanup.
- Stubbed / placeholder / WIP: `build` script is a no-op echo (`package.json`). `onProgress` param accepted but discarded (`ts-bridge-client.ts`, "hook reserved for v3.1"). README declares the whole package "quarantined" / out-of-v1 and not wired into any consumer; version is `0.0.0`.
- Dead / suspicious / duplicated: header path comments in `bridge-protocol.ts`, `escalation-handler.ts`, `ts-bridge-client.ts` all read `packages/narrative-engine/src/agents/…`, which does not match this package's actual path `packages/sa-agents/` (only `index.ts` has the correct path). Python-counterpart location is given two different ways: `services/character-agents/shared/src/bridge_protocol.py` (`bridge-protocol.ts`) vs `../sa-python-agents/` (README).
- Notable TODO/FIXME/HACK comments: none observed (no `TODO`/`FIXME`/`HACK` tokens). Related forward-looking notes: `validate-bridge-protocol` CI is "a future addition" and "Until that ship, eyes-on review is the guarantee" (`bridge-protocol.ts`); `onProgress` "hook reserved for v3.1" (`ts-bridge-client.ts`).

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - Objection taxonomy (DEFINED HERE, `bridge-protocol.ts`): types `out-of-character`, `voice-violation`, `factual`, `continuity`, `relationship`; severities `minor`, `notable`, `blocker`.
  - Episode-draft status vocab (DEFINED HERE): `converged`, `escalated`, `failed`.
  - `bibleSection` format (DEFINED HERE, comment): `"§3"` / `"§5"`, generically `"§X"`; described as a "§X bible rule".
  - Character id example strings (DEFINED HERE, comment only): `"mator"`, `"profrod"`, `"orchestrator"` — illustrative values for `characterId`, not an enforced roster.
  - No color/hex/font/typography values present.
- User-facing copy/strings (DEFINED HERE, `escalation-handler.ts` unless noted):
  - Menu: `[a]ccept-as-is`, `[s]end-back-with-direction`, `[x]abort`; header `ESCALATION — episode ${episodeId}`; labels `rationale:`, `rounds run:`, `final unresolved objections:`, `objections:`, `recommendation:`, `draft is at:`, `forensic session dirs:`; prompts `> ` and `direction notes (one line): `.
  - Outcomes: `accepted: ${target}`, `aborted; draft removed.`, `sent back; new correlation …`.
  - Errors: `escalation requires a TTY`; bridge timeout `bridge: timeout waiting for ${filename} from "${characterId}" after …ms (limit was …ms)` (`ts-bridge-client.ts`).
  - Build echo `@sa/sa-agents: no build step (source-first pattern)` (`package.json`).
- Versions:
  - `pkg version 0.0.0` (DEFINED HERE, `package.json`); `private: true`, `type: "module"`.
  - Dep ranges (DEFINED HERE, `package.json`): `zod ^3.23.0`, `chokidar ^4.0.0`, `typescript ^5.5.0`, `vitest ^2.0.0`, `@types/node ^20.0.0`.
  - No formal `SCHEMA_VERSION`/spec-id constant. Informal phase labels appear in comments/README only: "v1"/"v2"/"v3", "v3 suite", "v3.1", "Phase 1", "§1".
  - `requestedAt` fields validated as `z.string().datetime()` (ISO 8601 per comment).
- Path/filename contracts (cross-package — IMPORTED expectations / DEFINED HERE emitters):
  - `inbox/req-${correlationId}.json` (TS→Python request), `outbox/res-${correlationId}.json` (Python→TS response); plus `archive/` (DEFINED HERE, `bridge-protocol.ts` + `ts-bridge-client.ts`).
  - Regexes `REQ_FILENAME_RE` / `RES_FILENAME_RE` (DEFINED HERE).
  - Escalation accept moves `<draft>.md` into a caller-supplied `protocolsDir` (README phrases it as `draft/<slug>.md` → `protocols/<slug>.md`); drafts are `.md`.
  - `sourceArtifactPath`, `draftPath` are repo-relative paths (per comments).
  - Python counterpart file (IMPORTED expectation, must match this contract): `services/character-agents/shared/src/bridge_protocol.py` (`bridge-protocol.ts`); README also cites Python repo `../sa-python-agents/`.

## 8. Local glossary
- bridge — file-based request/response channel between the TS orchestrator and Python character agents (`inbox/`/`outbox/`/`archive/`).
- bridge-protocol — the Zod schemas/types in `bridge-protocol.ts`; declared "SOURCE OF TRUTH" the Python side must mirror.
- correlationId — id (a UUID, per code) tying one request file to its response file.
- character agent — Python-side reviewer of a draft; identified by `characterId`.
- orchestrator — TS-side coordinator that drives review rounds and produces an `EpisodeDraft`.
- objection — a character agent's complaint about a draft line (`Objection` schema).
- signOff — boolean on a review response, true when there are no objections.
- moment / momentId / draftMoments — units of a draft; `draftMoments` is an opaque `z.array(z.unknown())` here.
- bible / bibleSection — the character-canon rules; an objection cites a section like `§3`.
- convergence — multi-agent agreement state (`status: "converged"`); the named (absent) `convergence.test.ts` targets it.
- escalation — human-in-the-loop branch when the orchestrator returns `status: "escalated"`.
- ReviewRequest/ReviewResponse — the character-agent review round-trip.
- EpisodeRequest/EpisodeDraft — the orchestrator's own request/result round-trip.
- protocols / draft — `.md` outputs; accepted drafts are renamed from a draft location into `protocolsDir`.

## 9. Unknowns / not visible from here
- The test files `tests/unit/bridge-protocol.test.ts` and `tests/unit/convergence.test.ts` and the fixture `tests/fixtures/bridge-payloads.json` are referenced in the README and the `tsconfig.json` "include" glob, but their contents are NOT present in the provided files — their actual assertions, fixture shapes, and whether they pass are unknown.
- Which packages consume `@sa/sa-agents`: README asserts none in v1; not otherwise verifiable from inside this package.
- The Python side (`bridge_protocol.py` / `sa-python-agents`): its actual shapes, and whether they currently match these schemas, are not visible. The two cited Python locations are not reconciled here.
- `TsBridgeChannelAdapter`, the "preview server's MomentWatcher", `curateMemoryForEpisode`, the orchestrator implementation, and the "spec"/"project plan §1" referenced in comments are external and not present here.
- Concrete shapes behind `z.unknown()` fields (`draftMoments`, `relevantMemory`, `escalationReport`) are intentionally opaque in this package.
- The `validate-bridge-protocol` CI step is described as future and is not present.
- Whether the stale `packages/narrative-engine/…` header comments indicate a prior package this code was moved from is not determinable from inside this package.
- Exact line counts are estimates (files were read inline, not measured on disk).
