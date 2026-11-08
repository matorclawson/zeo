# zeocontracts package: zeomessenger record codec and history page

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** see ../README.md, Status: proposed on a branch, published once merged into main. Package version 1.0.0 (manifest.yaml).
Drafted by the Architect, read-only, under the org's service-contracts SOW-1. Revised after the council's review of zeocontracts PR 3 at 56d9a780 (M1, M2, L1 to L5). It becomes binding only through council approval and the operator's merge.

## 1. What this is

This is the smallest package covering what zeoruntime uses from Messenger today. zeoruntime can then drop its import of `github.com/rodriveracom/zeomessenger/messagelog` and implement the same rules itself. It conforms when it gives the expected result on every fixture not named `observed-…`, run as fixtures/README.md defines.

It describes Messenger's code; it changes nothing in it. The layout is as it would land in zeocontracts:

| Path | What |
|---|---|
| `specs/zeomessenger/manifest.yaml` | Service, owner, the two capabilities provided, the known consumer, what is left out |
| `specs/zeomessenger/messagelog-record.schema.json` | The record and receipt shapes, and the post and status fields History reads (JSON Schema 2020-12) |
| `specs/zeomessenger/history-options.schema.json`, `history-page.schema.json` | The history inputs and the `zeo.operator-message-history/v1` page |
| `specs/zeomessenger/behaviour.md` | The normative rules: MLR-1 to MLR-8 (Decode), MLV-1 to MLV-6 (DecodeValue), MLH-1 to MLH-14 (History), and what is not promised |
| `specs/zeomessenger/history.md` | The paging algorithm step by step, with worked examples and the error table |
| `specs/zeomessenger/compatibility.md` | Major 1, and what is breaking |
| `specs/zeomessenger/fixtures/README.md` | The fixture format and the harness a runner must provide: every member, the source's behaviour and fixed error texts, `$repeat`, the `observed-` prefix |
| `specs/zeomessenger/fixtures/fixture.schema.json` | JSON Schema 2020-12 for one fixture file |
| `specs/zeomessenger/fixtures/` | 77 fixtures: 19 decode-record, 6 decode-value, 52 history. Each names its rules, its expected result and the code or test it comes from. 6 are `observed-` |
| provider check (not in this repository) | A proposed provider check for the zeomessenger repository: a Go test runner, a small standard-library schema validator, its `go.mod`, the fixture generators, the probes and the logs of their runs. It imports `messagelog`, so it belongs in zeomessenger's own tests, never here. It is kept in the org records, in the Architect's evidence folder `zeocontracts-zeomessenger-package-v1-20261108/provider-check/`. A consumer needs only fixtures/README.md to write its own runner |

**Both capabilities are a library today, not a network operation.** zeoruntime runs `messagelog` in its own process, over its own store (internal/relay/log_history.go:20-32). So the manifest declares no operations, and nothing here can be mocked as an HTTP service. Conformance is by fixtures.

## 2. Sources read

| Source | sha256 |
|---|---|
| pinned `zeomessenger@34d8b2a87285` `messagelog/json.go` | 1b51647b8322739b310095908d8053cb491f23cd075da75aceee2ecf429a56be |
| pinned `messagelog/history.go` | 93bc14dda5aa641b05d3ea69d62fb26f72f14806c7fccdb8fe3254714881cdcd |
| pinned `messagelog/json_test.go` | 66f198bcf9e43d12a9556ef2f96286e2d41066025a53f0a1bbd64602d1ca9f18 |
| pinned `messagelog/history_test.go` | 38ceba7c09e3bdf94b788ed4e7b940a6b52f99e5371753c0d7a765df381c67dc |
| pinned `go.mod` | 8fbae557c736906ee8c99be64d65d671e373f2bb54b4a7f8c004730aa345a443 |
| main `2d76776725d1` `messagelog/json.go` | 264dff6fa492851a7e84bbebd6e64f689f46796e669ada7656fee8c7305e42d8 |
| main `messagelog/history.go`, `json_test.go`, `history_test.go` | identical to the pinned files |
| main `messagelog/transaction.go` (not used) | 86f0dcba8476455888e5dc35c13ba4ebd9977e4528459c38a4c780144fac45c8 |
| main `messagelog/transaction_port.go` (not used) | 8aa481d59bede0a8041a1ebaf84ea6a4dd801c13bce68fb643652b6acebb9f54 |
| main `docs/runtime-boundary-v1.md` | 761eaebdc6d0d5a5eab3e6e5b657550759e2eb59efa847ba11216f73177f433f |
| zeoruntime `internal/relay/schema.go` (532d43af = R7 26a08806) | cf228593f486c64b8511d336e89887cbd46339291b7405a3b8f78edaf34258c3 |
| zeoruntime `internal/relay/messages.go` (same) | 883b78abdaeab63ec848b299dc5d55b60fe90fee4e38aeec16d365862baa4a98 |
| zeoruntime `internal/relay/log_history.go` (same) | f7cc60d6fe5281a15059967f8468aef4a477500eccf77cb830750a42626e197b |
| zeocontracts scratch `FORMAT.md` (707f0e84) | 3303461bcc7dd733420de0c70ddd65fcc861ef89fc1fba5ac96ef512c24d94e0 |
| zeocontracts scratch `services/zeomessenger.yaml` (707f0e84) | e7b9f30ac59688739b6b023a36d98848fcbff7b1844427f71cefdcc1dad6c469 |

The pinned files came from the local Go module cache. The main files came from `gh api` at 2d76776725d1. Main is 642 commits ahead of the pin.

## 3. The pinned version against main

- `history.go` and both test files are byte-identical.
- `json.go` differs only in its package comment (line 1): "communication data and read-only conversation history" became "communication data, durable logical transactions and conversation history". The code is unchanged.
- Main adds `transaction.go`, `transaction_port.go` and three test files: `TransactionLog`, the Post/fan-out/Inbox/Acknowledge/Answer/Import/LogStatus algorithm (runtime-boundary-v1.md:33-75). zeoruntime does not use it at its pin, so it is out of this package.

So every rule here holds for main too. The fixtures were run against the pinned code only, because main's `history.go` and `json.go` code are the same bytes.

## 4. How it was checked

- **Against the real code:** the provider check (see §1) loads all 77 fixtures and runs each against the pinned `messagelog`, as fixtures/README.md defines them. It uses Go 1.27.0 with GOPROXY=off, the standard library and the module zeoruntime already pins; no new dependency was fetched.
  - **Result: all 77 pass** (its log, `run-v1-20261108.log`, in the same evidence folder). The council reran the earlier 56 independently against its own tarball of the pin, with the same result.
  - **Negative control:** nine corruptions in a scratch copy: an M1 refusal and an M1 acceptance flipped, an `error_from` naming the wrong method, a changed error text, the depth-128 empty case flipped, an `observed-` result flipped, an unknown member, a malformed `$repeat`, and a misnamed file. The runner reported all nine (`negative-control-v1-20261108.log`).
  - **Error identity:** for `error_from` fixtures the runner checks that History returns the very error value its source returned (`==`), and the exact text.
- **The `created_at` grammar and the `sha256` comparison** (behaviour.md §3.1, §3.2) were probed through `History` at the pin, 87 cases in all (`probe-time.log`, with the probe sources).
- **The schemas:** all four parse as JSON, each declares `$schema` 2020-12 and an `$id`, and all 32 `$ref`s resolve.
  - **Validated with a small standard-library validator** in the provider check (`schemacheck_test.go.txt`): every fixture file against fixture.schema.json, and every page History produced for a non-`observed-` fixture against history-page.schema.json (with its references into messagelog-record.schema.json). The validator asserts exactly the keywords these files use (type, properties, required, additionalProperties, items, minItems, maxItems, enum, const, pattern, minimum, maximum, minProperties, propertyNames, oneOf, `$ref`) and fails on any other keyword; `format` and the other annotations are not asserted. It is not a general JSON Schema engine, and no admitted engine was used, because none is available without a new dependency.
  - The runner also checks every page **by hand**: exactly the four members, the `schema` constant, string types, an `observed_at` that Go parses, and rows of `{post, status}` objects.
  - **Not validated:** fixture inputs for the decoders against messagelog-record.schema.json. The byte-level decoding rules cannot be written as JSON Schema at all; the fixtures cover them.

## 5. Findings while drafting (facts, for Messenger's owner)

1. **History crashes when both `sha256` values are objects, or both are arrays.**
   - Cause: `status["sha256"] != post["sha256"]` compares two `any` values (history.go:153). Two objects panic with `runtime error: comparing uncomparable type messagelog.Record`, and two arrays with `… []interface {}`, whatever their contents. Mixed or one-sided types compare unequal and refuse `message.history_changed`; equal numbers pass. behaviour.md §3.2 tabulates every case. Reproduced against the pinned code.
   - A store that writes only string digests never reaches it. The contract says `sha256` is a string and leaves these cases outside the promise; `observed-sha256-*` fixtures record the non-panic ones.
2. **The digest check passes when both digests are missing, or one is missing and the other is JSON `null`.** Both are nil in Go, and `nil != nil` is false, so the consistency check is vacuous. Reproduced. Not covered by the promise.
3. **The decoders differ on UTF-8.**
   - `Decode` refuses invalid UTF-8 bytes (json.go:19). `DecodeValue`, used for receipts, does not; Go silently replaces them with U+FFFD (reproduced).
   - Both accept an escaped lone surrogate such as `"\ud800"`, replaced with U+FFFD. Fixtures `observed-*` record this as behaviour that is observed, not promised.

## 6. Open questions

1. **The 8 Nov ruling reverses Messenger's own boundary.** runtime-boundary-v1.md:17 (operator direction, 9 Oct 2026) says "Runtime may import Messenger's communication-only packages at an exact reviewed version". It also plans to move more into that library (TransactionLog). The operator's 8 Nov ruling says no service needs another's implementation. That makes the 9 Oct dependency direction, and the plan to have Runtime adopt `TransactionLog`, superseded. **This should be recorded in zeomessenger's boundary doc and told to the zeomessenger seat** before it builds further on that plan.
2. **Who owns the message store.**
   - The same document gives Messenger ownership of posts, inbox, acknowledgements and history (runtime-boundary-v1.md:10).
   - Yet the store lives in zeoruntime's relay, and Messenger reaches it through the `zeo relay` binary (services/zeomessenger.yaml, `consumes` zero-employee, and `data`: "format is zero-employee's relay").
   - So the coupling runs both ways today: Runtime imports Messenger's codec, and Messenger depends on Runtime's store and binary. This is the service-contracts SOW-1 Q1. This package does not settle it; it only makes the codec and the paging rules independent of either side's code.
3. **The `sha256` cases** (findings 1 and 2). Should Messenger refuse a missing or non-string digest, as a minor change with a fixture, or should the contract say "string, required"? Either way, Messenger's owner decides.
4. **How options travel.** `HistoryOptions` has no JSON tags (history.go:32-35), so this package defines logical names only (`project`, `participant`, `after`, `limit`). Runtime's gateway serves the page and decides the encoding of the request. That encoding is a zeoruntime contract, not Messenger's.
5. **Byte counting.** The budget counts Go's encoding, which escapes `<`, `>` and `&` as six bytes. A non-Go consumer must count the same way, or its pages will split at different rows. A fixture covers this (`invalid-row-too-large`). Should the contract instead fix the budget in terms of the transmitted bytes?
6. **No package format exists yet in zeocontracts.** FORMAT.md v1 is one YAML per service, with no field that points at a package. manifest.yaml here uses the council's illustrative shape and calls itself `zeocontracts/package-manifest/v0-draft`. zeocontracts needs a FORMAT v2 that defines the manifest. Until then, `services/zeomessenger.yaml` is left unchanged, and its `go-packages` library entry stays the record of what is exposed.
7. **Where the provider check lives.** It imports `messagelog`, so it belongs in the zeomessenger repository's tests, not in zeocontracts, which holds only the data: fixtures, their format and the schemas. Until zeomessenger adopts it, it is kept in the Architect's evidence folder named in §1, as `.txt` files so nothing compiles by accident.
8. **The time grammar depends on Go's standard library.** behaviour.md §3.1 is what `time.Parse(time.RFC3339Nano, …)` accepts under Go 1.27.0. Messenger's owner decides whether to keep it, which a toolchain upgrade could change (that would break major 1), or to state a stricter grammar as a later major.

## 7. Not determined

- **Whether any consumer other than zeoruntime imports `messagelog`.** Only zeoruntime was read.
- **Whether real stored posts all carry string `sha256` values and parseable `created_at`.** No live store was read, by design.
- **The behaviour of main's `messagelog` under its own module.** It was not built. Its code for these two capabilities is byte-identical to the pin, apart from the comment.
