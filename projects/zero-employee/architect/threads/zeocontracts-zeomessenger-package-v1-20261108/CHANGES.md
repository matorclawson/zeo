# zeomessenger package v1: changes after the council's review of zeocontracts PR 3 at 56d9a780

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
By: the Architect (a worker fork), read-only for every repository. It answers zeocouncil's record `/Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-08-zeocontracts-pr3-56d9a780-READ.md` (sha256 bd8ac8e45e6cde8c8786d14d4bb799c1e149c3a37cc7fe2a20eaaec7889dec54), read in full.

## What this folder is

- **`specs/`:** exactly the repository paths to land in rodriveracom/zeocontracts, replacing PR 3's `specs/`.
  - It started from PR 3's branch content: `architect/zeomessenger-package-v0-20261108` at 56d9a780260f, via git archive.
  - Neither that branch nor the v0 draft folder was modified.
- **`provider-check/`:** evidence for the org records, not for zeocontracts. It holds:
  - the v1 runner (`messagelog_fixtures_test.go.txt`);
  - its standard-library schema validator (`schemacheck_test.go.txt`) and `go.mod.txt`;
  - the generator of the new fixtures (`genfixtures-v1.py.txt`);
  - the probes (`probe-*_test.go.txt`) and their log (`probe-time.log`);
  - the positive run (`run-v1-20261108.log`) and the negative control (`negative-control-v1-20261108.log`).
- **`SHA256SUMS`:** covers every file in this folder except itself.

## How each review item was handled

Line numbers below are in the v1 files.

| Item | Change | Where |
|---|---|---|
| **M1** created_at grammar | **MLH-9 rewritten.** It no longer says RFC 3339. It names the cursor post too, and points to a new §3.1, which states the grammar exactly as `time.Parse(time.RFC3339Nano, …)` accepts it at the pin under Go 1.27.0, the version the pin's go.mod names. §3.1 has a table of eight differences from RFC 3339: the council's four (T1 lowercase t or z refused, T2 `:60` refused, T3 comma fraction accepted, T4 offset hour 24 accepted), plus four found by probing (T5 offset minutes 60 accepted, also at `+24:60`; T6 a one-digit hour accepted; T7 fraction digits beyond nine truncated, so such times sort as equal; T8 the zero instant refused in any spelling). It also lists what both grammars refuse | specs/zeomessenger/behaviour.md:49, 56-85 |
| M1 | `created_at` no longer claims `format: date-time`. Its description states the grammar and points to §3.1. `observed_at` in the page keeps `format: date-time`, which is exact there: Go refuses to encode an offset of 24 hours or more, or a year past 9999, which was probed | messagelog-record.schema.json:26; history-page.schema.json:9-13 |
| M1 | Compatibility: a different `created_at` acceptance, including through a Go toolchain change, is breaking | compatibility.md:20 |
| M1 | **14 new history fixtures:** `invalid-time-lowercase-z`, `invalid-time-lowercase-t`, `invalid-time-leap-second`, `valid-time-comma-fraction`, `valid-time-offset-hour-24`, `valid-time-offset-minute-60`, `valid-time-one-digit-hour`, `valid-time-subnanosecond-truncated`, `valid-time-offset-24-orders-by-instant`, `invalid-time-zero-instant-by-offset`, `invalid-time-offset-minute-61`, `invalid-time-offset-hour-25`, `invalid-time-space-separator`, `invalid-time-not-string` | fixtures/history/ |
| M1 | README open question 8: the grammar depends on Go's standard library, and Messenger's owner decides how to keep it | README.md:91 |
| **M2** fixture format | **New fixtures/README.md: the harness contract.** It defines files and names; the common members; `decode-record`, and `decode-value` with `values` and `then: eof`; slash paths with the value index for decode-value; `number_text` and `string_value`; `result` and exact `error` text; the history source in full, with `participants` and the fixed error text `participant absent`, `now`, `posts` stored as `<message_id>.json`, `PostNames` sorted by byte order, `LoadPost` deep copies keeping number text and `post absent`, `LogStatus` and `status absent`, `post_names_count` as N empty names, `cancelled` with `context canceled`, `change_on_second_read` on the second `LoadPost` of that id with the cursor load counted, and read counting; strict `$repeat`; `options`; every `expect` member including `error_from` and its exact meaning of "unchanged"; the page-schema check; the `observed-` prefix; and the runner's order of checks | specs/zeomessenger/fixtures/README.md |
| M2 | **New fixtures/fixture.schema.json** (JSON Schema 2020-12): a `oneOf` over the three operations, `additionalProperties: false` at every fixture level, and exactly one of `input` or `input_base64` | specs/zeomessenger/fixtures/fixture.schema.json |
| M2 | **The standard-library validator** checks all 77 fixtures against fixture.schema.json, and every non-`observed-` page against history-page.schema.json (32 `$ref`s resolve). It asserts type, properties, required, additionalProperties, items, minItems, maxItems, enum, const, pattern, minimum, maximum, minProperties, propertyNames, oneOf and `$ref`, and fails on any keyword it does not know. It does not assert `format` or other annotations, and it is not a general engine | provider-check/schemacheck_test.go.txt |
| M2 | The layout now requires both files, and makes conformance-by-fixtures part of the package. The manifest lists them | specs/README.md:16-17, 22; manifest.yaml:23, 39 |
| **L1** escapes | MLR-2 reads `"id"` and `"id"` | behaviour.md:14 |
| L1 | The byte budget reads `<` as `<` | history.md:54 |
| **L2** sha256 | **New behaviour.md §3.2:** a table of every comparison case, probed. The panic happens only for two objects, or two arrays, whatever their contents; mixed or one-sided types give `message.history_changed`; numbers compare by literal text; absent and `null` are equal. §4's "Not covered" line, the schema's `sha256` description and README finding 1 now say the same | behaviour.md:87-103, 111; messagelog-record.schema.json:27; README.md:71-75 |
| L2 | **4 new `observed-` fixtures** for the non-panic cases (both absent, absent against null, number text differs, mixed types). No fixture expects a panic | fixtures/history/observed-sha256-* |
| **L3** error_from | The two fixtures now carry the exact source text: `invalid-unknown-participant` gives `participant absent`, `invalid-status-missing` gives `status absent`. A new fixture, `invalid-scan-load-error`, covers MLH-11 `LoadPost` with `post absent`. The runner uses three sentinel errors and checks that the returned error is the same value (`==`) and the exact text, and that `error_from` always comes with `error` | fixtures/history/; runner, the `errorFrom` map and its check |
| **L4** depth | **New fixtures:** `valid-depth-empty-128` (accept) and `invalid-depth-empty-129` (refuse). MLR-5 explains why empty containers reach one level deeper | fixtures/decode-record/; behaviour.md:17 |
| **L5** status text | **Decision:** the files carry no status that the merge must flip. specs/README.md has a Status section: a package on a branch or PR is proposed, and on main it is published at the merge commit. "DRAFT", "not merged" and `status: proposed` are gone; each file points to that section. The package version is 1.0.0 | specs/README.md:26-34; manifest.yaml:2, 13; README.md:3; behaviour.md:3; history.md:3; compatibility.md:3, 5; titles of the three schemas |
| L5 | Open question 7 no longer says the check "is kept here"; it names the evidence folder | README.md:90 |
| L5 | compatibility.md: new members of the envelope or a row moved from "Not breaking" to "Breaking", with the reason. "Not breaking" gains changes to an `observed-` behaviour, with the fixture updated | compatibility.md:21, 29 |
| L5 | Citation style: specs/README.md allows `file:line` under a header that names the repository and the full commit once. behaviour.md, history.md and compatibility.md now name the full commit 34d8b2a87285c6c36394f68baccf3582a4c5fe9f | specs/README.md:21; behaviour.md:5; history.md:5 |
| L5 | MLH-10 now cites 145-148 and 153-155; 141-144, the `LoadPost` error, stays with MLH-11. MLH-10 also names the re-read time check | behaviour.md:50 |
| Also | history.md step 3: a cursor post with a bad `created_at` refuses `message.history_time_invalid`, not `cursor_invalid` | history.md:28 |
| Also | behaviour.md §3.2 states where records come from in zeoruntime: posts through `Decode` (internal/relay/log.go:94-100, store.go:149-170), statuses built by `LogStatus` (log.go:591), at R7 26a08806 | behaviour.md §3.2 |

## Checks run

- **Provider check v1** against the real pinned `messagelog`, through the Go module cache, under Go 1.27.0 with GOPROXY=off and GOTOOLCHAIN=local:
  - all **77 fixtures PASS**: 19 decode-record, 6 decode-value, 52 history;
  - the schemas: 4 files, 32 `$ref`s resolved;
  - the log is provider-check/run-v1-20261108.log.
- **Negative control** on a scratch copy, with nine corruptions, **all caught**:
  - **N1, N2:** the M1 comma-fraction and lowercase-z expectations flipped;
  - **N3:** the error_from source changed, caught by the identity check;
  - **N4:** an error text changed;
  - **N5:** depth-128-empty flipped;
  - **N6:** an `observed-` result flipped;
  - **N7:** an unknown expect member, caught by the schema;
  - **N8:** a malformed `$repeat`, which stops the run with a panic by design;
  - **N9:** a file name that does not match its fixture.

  The log, negative-control-v1-20261108.log, has run 1 with all nine and run 2 with N8 restored, showing the other eight.
- **Probes:** 87 cases through `History`, plus Go's JSON time encoding (provider-check/probe-time.log).
- **Other checks:**
  - every JSON file parses, and the manifest parses as YAML;
  - no IPv4 address, ts.net name, token or key pattern, and no /Users, /private, /Volumes or /home path inside `specs/`.

## Not changed, and why

- **The lane precheck** (body `sow:` line, a `zeo-ledger/` branch, the author session) is outside this folder's content. It belongs to whoever opens the next head: the files are ready for a zeo-ledger branch as they are.
- **`schema: zeocontracts/package-manifest/v0-draft` stays in manifest.yaml.** It names the manifest format, which is still v0 (specs/README.md), not the package's status.
- **No fixture expects a panic** (the two-objects and two-arrays `sha256` cases). A harness cannot sensibly require a crash, and the contract states `sha256` as a string. The cases are documented in behaviour.md §3.2 and README finding 1.
- **Decode inputs are not validated against messagelog-record.schema.json.** The byte-level rules cannot be expressed in JSON Schema; the fixtures cover them, as before.
- **No general JSON Schema engine was used,** because none is admitted without a new dependency. The small validator's limits are stated above and in its header.
