# zeocontracts package draft: zeomessenger record codec and history page

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** DRAFT. Interface state: proposed (not mocked).
By the Architect, read-only. Promised in RESPONSE-to-external-council-zeoruntime-r7-2026-11-08.md §5 step 1, under service-contracts SOW-1. Not yet reviewed by the zeomessenger seat or the council, and not merged. The operator merges it in zeocontracts after council approval.

## 1. What this is

This is the smallest package covering what zeoruntime uses from Messenger today. zeoruntime can then drop its import of `github.com/rodriveracom/zeomessenger/messagelog` and implement the same rules itself. It conforms when it passes the fixtures.

It describes Messenger's code; it changes nothing in it. The layout is as it would land in zeocontracts:

| Path | What |
|---|---|
| `specs/zeomessenger/manifest.yaml` | Service, owner, the two capabilities provided, the known consumer, what is left out |
| `specs/zeomessenger/messagelog-record.schema.json` | The record and receipt shapes, and the post and status fields History reads (JSON Schema 2020-12) |
| `specs/zeomessenger/history-options.schema.json`, `history-page.schema.json` | The history inputs and the `zeo.operator-message-history/v1` page |
| `specs/zeomessenger/behaviour.md` | The normative rules: MLR-1 to MLR-8 (Decode), MLV-1 to MLV-6 (DecodeValue), MLH-1 to MLH-14 (History), and what is not promised |
| `specs/zeomessenger/history.md` | The paging algorithm step by step, with worked examples and the error table |
| `specs/zeomessenger/compatibility.md` | Major 1, and what is breaking |
| `specs/zeomessenger/fixtures/` | 56 fixtures: 17 decode-record, 6 decode-value, 33 history. Each names its rules, its expected result and the code or test it comes from |
| `provider-check/` | A proposed provider check for the zeomessenger repository: the Go runner (`messagelog_fixtures_test.go.txt`), its `go.mod`, the fixture generator, and the log of its run |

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

- **Against the real code:** the runner in `provider-check/` loads all 56 fixtures and runs each against the pinned `messagelog`. It uses Go 1.27.0 with GOPROXY=off, the standard library and the module zeoruntime already pins; no new dependency was fetched.
  - **Result: all 56 pass** (`provider-check/run-20261108.log`).
  - **Negative control:** four expectations were corrupted in a scratch copy (a cursor, a refusal, a number's text, a row list). The runner reported all four.
- **The schemas:** all three parse as JSON. Each declares `$schema` 2020-12 and an `$id`, and all 4 `$ref`s resolve, including the two from one file into another.
  - The runner also checks every page History produced against history-page.schema.json **by hand**: exactly the four members, the `schema` constant, string types, RFC 3339 `observed_at`, and rows of `{post, status}` objects.
  - **Not validated:** no JSON Schema engine is available here without a new dependency, so no instance was validated against the schemas by an engine, and no fixture input was validated against messagelog-record.schema.json. The byte-level decoding rules cannot be written as JSON Schema at all. They are covered by the fixtures, not by the schemas.

## 5. Findings while drafting (facts, for Messenger's owner)

1. **History crashes on a non-string `sha256`.**
   - Cause: `status["sha256"] != post["sha256"]` compares two `any` values (history.go:153). If both hold a JSON object, Go panics: `runtime error: comparing uncomparable type messagelog.Record`. Reproduced against the pinned code.
   - A store that writes only string digests never reaches it. The contract says `sha256` is a string and leaves the crash outside the promise.
2. **The digest check passes when both digests are missing.** `nil != nil` is false, so the consistency check is vacuous for records without `sha256`. Reproduced. Not covered by the promise.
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
7. **Where the provider check lives.** It imports `messagelog`, so it belongs in the zeomessenger repository's tests, not in zeocontracts. zeocontracts would hold only the data: fixtures and schemas. It is kept here as `.txt` so nothing compiles by accident.

## 7. Not determined

- **Whether any consumer other than zeoruntime imports `messagelog`.** Only zeoruntime was read.
- **Whether real stored posts all carry string `sha256` values and parseable `created_at`.** No live store was read, by design.
- **The behaviour of main's `messagelog` under its own module.** It was not built. Its code for these two capabilities is byte-identical to the pin, apart from the comment.
