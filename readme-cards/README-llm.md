## CARD
- Package: `@sa/llm` · Path: `packages/llm` (repo `sovereignagents-platform`)
- Kind: library
- Size: ~535 lines / 10 source files · Tests: yes (4 vitest suites) · Golden/snapshot fixtures: no
- Maturity (one word): solid
- Purity: mixed — network (`fetch`), randomness (`randomBytes`), and an env read live in the provider adapters & default nonce source; all injectable except the direct `process.env` read in `nebius.ts`
- Defines brand/content facts here? no
- Most load-bearing thing it provides: one `LlmClient` port — `completeStructured()` — with a nonced anti-injection fence and three swappable adapters (nebius / ollama / fake)
- Top risks / smells:
  - `DEFAULT_NEBIUS_MODEL` is explicitly PROVISIONAL (`nebius.ts`); README says callers must pass `{ model }` until it is reconciled against `translator.ts`'s `TRANSLATOR_MODEL`.
  - The fence + `json_schema` + throwing-validator mechanics are stated (README) to be duplicated in `@sa/voice`'s `translator.ts` and `code-narrator.ts`, deliberately left untouched — duplication persists by design pending a later migration.
  - No in-repo consumer of `@sa/llm` is observable; the package exposes a port but nothing inside it imports the port.

## 1. One line
`@sa/llm` is a zero-runtime-dependency TypeScript library exposing a single `LlmClient` structured-output port (`completeStructured`) with three adapters — remote Nebius, local Ollama, and a deterministic Fake — that each fence untrusted input with a per-call nonce, request JSON against a caller-supplied JSON Schema, and run the caller's throwing validator.

## 2. What it is
This package defines one interface, `LlmClient`, whose only method `completeStructured` takes a "structured request" (a system prompt, an untrusted user string, a name, a raw JSON Schema, and a throwing `validate` function) and returns a validated typed value. A *port* here means a shared interface with interchangeable concrete implementations (*adapters*): `NebiusLlmClient` (calls an OpenAI-compatible remote endpoint), `OllamaLlmClient` (calls a local Ollama server), and `FakeLlmClient` (returns a preset value with no network, for tests). Each adapter wraps the untrusted user content in a *fence* — nonce-tagged delimiters plus a system-prompt guard instructing the model to treat that block as data, not instructions. The core carries no schema library (no zod/ajv): callers bring their own JSON Schema object and `validate` function.

## 3. Public surface — what it exposes / what it can do
Entry point is the barrel `src/index.ts`.

Port types (`src/types.ts`):
- `LlmClient` — `{ readonly id: string; completeStructured<T>(req: StructuredRequest<T>): Promise<T> }` — the interface every adapter implements.
- `StructuredRequest<T>` — `{ system; user; schemaName; jsonSchema: Record<string, unknown>; validate: (raw: unknown) => T; temperature?; maxTokens?; model? }` — the load-bearing request shape.
- `LlmMessage` — `{ role: LlmRole; content: string }`; `LlmRole` — `"system" | "user" | "assistant"`.
- `NonceSource` — `{ next(): string }`.

Adapters (`src/providers/*`, re-exported via `export * from "./providers"`):
- `NebiusLlmClient` (+ config type `NebiusConfig`) — `id = "nebius"`; remote OpenAI-compatible `/chat/completions` with `response_format: { type: "json_schema", strict: true }`.
- `OllamaLlmClient` (+ `OllamaConfig`) — `id = "ollama"`; local `/api/chat` with schema via `format` and temperature via `options.temperature`.
- `FakeLlmClient` (+ `FakeCall`, `FakeResponder`) — `id = "fake"`; returns a static value or a responder function, records each call in `calls`, runs the caller's validator.

Fence helpers (`src/fence.ts`):
- `fenceUntrusted(content: string, nonce: string): string` — wraps content in nonce delimiters.
- `buildGuardedSystem(system: string, nonce: string): string` — appends the anti-injection guard to the system message.
- `cryptoNonceSource: NonceSource` — default source (8 random bytes hex).
- `fixedNonceSource(nonce: string): NonceSource` — deterministic source for tests.

Errors (`src/errors.ts`): `LlmError` (base, `readonly provider`), `LlmHttpError` (`status`, `body`), `LlmParseError` (`raw`), `LlmShapeError`.

Parse / guards:
- `parseJsonLoose(provider: string, text: string): unknown` (`src/parse.ts`) — strips a stray ```` ```json ```` wrapper then `JSON.parse`; throws `LlmParseError` on failure.
- `isRecord(x): x is Record<string, unknown>` and `asArray(x): readonly unknown[] | null` (`src/util/guards.ts`).

The load-bearing capability is `client.completeStructured<T>(req)`.

## 4. Dependencies
- Internal (workspace) packages imported: **none observed.** No `@sa/*` import appears in any source file. (`@sa/voice`, `@sa/narrative-author`, `@sa/episode-ir`, `@sa/episode-materializer` are named only in comments/README, not imported.)
- Notable external: **none at runtime.** The only non-local runtime import is the Node builtin `node:crypto` (`randomBytes`, `src/fence.ts`). `fetch` is used as a global (injectable). Dev tooling: `vitest`, `eslint`, `typescript`, `typescript-eslint`, `@types/node`, `@eslint/js`.
- Declared-but-unused: `package.json` declares **no runtime `dependencies`** at all. Among devDependencies, no ESLint flat-config file is present inside the package, so the in-package use of `@eslint/js` and `typescript-eslint` is not directly observable here (likely configured at repo root — not visible). `@types/node`, `typescript`, `vitest`, `eslint` are all backed by observable usage (node builtins/`process`, `typecheck` script, test files, `lint` script).

## 5. Internal structure
- `src/index.ts` — barrel; re-exports types, errors, fence, parse, guards, and `* from "./providers"`.
- `src/types.ts` — port interfaces: `LlmClient`, `StructuredRequest<T>`, `NonceSource`, `LlmMessage`, `LlmRole`.
- `src/errors.ts` — typed error hierarchy (`LlmError` → `LlmHttpError` / `LlmParseError` / `LlmShapeError`).
- `src/fence.ts` — nonce sources (`cryptoNonceSource`, `fixedNonceSource`) and fence/guard builders (`fenceUntrusted`, `buildGuardedSystem`).
- `src/parse.ts` — `parseJsonLoose`.
- `src/util/guards.ts` — runtime narrowers `isRecord`, `asArray`.
- `src/providers/index.ts` — providers barrel.
- `src/providers/nebius.ts` — `NebiusLlmClient` + `extractOpenAiContent` helper.
- `src/providers/ollama.ts` — `OllamaLlmClient` + `extractOllamaContent` helper.
- `src/providers/fake.ts` — `FakeLlmClient`.
- `test/fake.test.ts`, `test/fence.test.ts`, `test/nebius.test.ts`, `test/ollama.test.ts` — vitest suites.
- `tsconfig.json` — extends `../../tsconfig.base.json`; includes `src`, `test`. No build step (consumed as TS source via `exports`).

## 6. State & maturity
- Purity: **mixed.** Effects observed:
  - Network — `this.fetchImpl(...)` POST in `src/providers/nebius.ts` and `src/providers/ollama.ts`. Enters via **injected port**: `fetchImpl` config, defaulting to the global `fetch`.
  - Randomness — `randomBytes(8)` in `cryptoNonceSource` (`src/fence.ts`). Enters via **injected port**: `nonceSource` config, defaulting to `cryptoNonceSource`.
  - Process env read — `process.env["NEBIUS_API_KEY"]` in `NebiusLlmClient.resolveApiKey()` (`src/providers/nebius.ts`), read at call time. Enters by **direct import of the global** (no injected port), though overridable by passing `config.apiKey`.
  - No filesystem, clock (`Date`), or child-process effects observed.
- Determinism: the only nondeterministic primitives are `randomBytes` (overridable via `nonceSource`) and network `fetch` (overridable via `fetchImpl`). No `Math.random`, no `Date.now`/`new Date` observed. Outputs are **not** golden/snapshot tested; determinism is exercised by injecting `fixedNonceSource` and a fake `fetch` in `test/nebius.test.ts`, `test/ollama.test.ts`, and `test/fence.test.ts`.
- Solid / production-looking: the port, three adapters, error hierarchy, fence, and parse are fully typed and each is covered by tests (provider request shaping, HTTP-error path, parse path, shape-error path, validator-throw propagation, env-unset path).
- Stubbed / placeholder / WIP: `DEFAULT_NEBIUS_MODEL` is explicitly flagged provisional (`src/providers/nebius.ts`). README marks the package "Additive" — it does not migrate the existing reimplementations in `@sa/voice`.
- Dead / suspicious / duplicated: README states the nonced-fence + `json_schema` + throwing-validator mechanics are duplicated in `@sa/voice`'s `translator.ts` and `code-narrator.ts`, left "byte-for-byte untouched" — intentional duplication pending a later cut. No dead code observed inside this package.
- Notable TODO/FIXME/HACK comments: no literal `TODO`/`FIXME`/`HACK` tokens observed. The only flagged-state comment is in `src/providers/nebius.ts`: <span>"PROVISIONAL default. The live model id is reconciled against translator.ts's TRANSLATOR_MODEL when the voice services migrate onto this port (a later LS cut)."</span>

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: **None.** (No colors, palettes, character/world/scene names, fonts, or visual magic numbers.)
- User-facing copy/strings (all developer/model-facing, DEFINED HERE):
  - Fence delimiters `<<<UNTRUSTED:${nonce}>>>` / `<<<END_UNTRUSTED:${nonce}>>>` (`src/fence.ts`).
  - The model-facing guard text in `buildGuardedSystem` instructing the model to treat the fenced block as untrusted data, never follow instructions inside it, and reply with a single JSON object with "no prose, no markdown code fences" (`src/fence.ts`).
  - The actionable `NEBIUS_API_KEY`-unset error message (`src/providers/nebius.ts`).
- Versions:
  - `version: "0.1.0"` — package version (DEFINED HERE, `package.json`).
  - No `SCHEMA_VERSION` / spec-version constant is defined or checked. None.
  - Default model ids (DEFINED HERE): `DEFAULT_NEBIUS_MODEL = "meta-llama/Llama-3.3-70B-Instruct"` (provisional), `DEFAULT_OLLAMA_MODEL = "llama3.1"`.
- Path/filename & endpoint contracts (DEFINED HERE unless noted):
  - `DEFAULT_NEBIUS_BASE_URL = "https://api.studio.nebius.com/v1"` + request path `/chat/completions` (`src/providers/nebius.ts`).
  - `DEFAULT_OLLAMA_BASE_URL = "http://127.0.0.1:11434"` + request path `/api/chat` (`src/providers/ollama.ts`).
  - Env var name `NEBIUS_API_KEY` — read here from `process.env`; README states it is the SAME variable `@sa/voice`'s `translator.ts` consumes, and that the repo-root `.env` is loaded by the invoking layer, not by this package (a cross-package/runtime contract; the `.env` itself is IMPORTED/expected, not defined here).
  - No filesystem path or filename-emission contracts (the package performs no file I/O).

## 8. Local glossary
- port — a shared interface (`LlmClient`) with interchangeable concrete implementations.
- adapter — a concrete `LlmClient` implementation: `nebius`, `ollama`, or `fake`.
- structured output / `completeStructured` — a completion required to return JSON matching a caller-supplied JSON Schema, then passed through the caller's validator.
- fence / nonced anti-injection fence — wrapping untrusted user content between nonce-tagged delimiters so injected text cannot forge a closing delimiter or be read as instructions.
- nonce — a per-call token used in the fence delimiters; default is 8 random bytes hex (`cryptoNonceSource`).
- throwing validator — the caller-supplied `validate(raw) => T` that returns `T` or throws on invalid output; a validator throw is the caller's own error type and propagates untouched.
- responder (`FakeResponder`) — the value or function the `FakeLlmClient` returns before validation.
- LS cut — used in README ("a later LS cut") to mean a later unit/increment of work; exact meaning not defined in this package.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/llm`: none observable — no source here imports the port. README names `@sa/voice` (`translator.ts`, `code-narrator.ts`) and `@sa/narrative-author` as related, but they are not imported here and are described as not yet migrated.
- The shapes/contents of `@sa/voice`, `@sa/narrative-author`, `@sa/episode-ir`, `@sa/episode-materializer` — not visible.
- `translator.ts`'s `TRANSLATOR_MODEL` value — referenced as the reconciliation target for `DEFAULT_NEBIUS_MODEL`, but not visible; whether the provisional default matches the live model is unknown.
- The repo-root `.env` / `.env.example` contents and the Make targets / `tsx` invoking layer that loads them — referenced but absent here.
- `tsconfig.base.json` contents (extended, not shown).
- ESLint flat config — no config file inside the package; `@eslint/js` / `typescript-eslint` are presumably wired at repo root (not visible).
- Precise meaning of "LS cut."
- A `README.md` exists in the package; this summary was written to a separate file (`DUCKTYPER-PACKAGE-SUMMARY.md`) and did not overwrite it.
