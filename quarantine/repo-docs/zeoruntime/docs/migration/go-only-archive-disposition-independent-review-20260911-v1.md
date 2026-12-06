**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent archive disposition review

**Verdict:** support the 91 proposed non-secret findings and 26 of the 27 proposed synthetic findings as bounded source-review dispositions. Hold one additional provider-shaped constant for provenance review. Preserve all 21 previously unresolved findings. The resulting recommendation is **91 non-secret, 26 synthetic, 22 unresolved**, with **12 distinct unresolved values**. This is a delegated review recommendation; Principal acceptance and the separate archive-transfer gates remain required.

This review is independent of the author of the original scanner and disposition classifier. It does not claim an independent secret-detection algorithm or prove that the complete archive contains no other secrets.

## Exact scope and inputs

The proposal reviewed is `dbf1d4a:docs/migration/go-only-ci-authority-review-20260911-v2.md`. Raw source was read directly from the original bare archive at `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-staging/python-history.git`, preserving source ref `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8`.

| Input or coverage | Verified result |
|---|---|
| Original audit report | `/tmp/runtime-go-only-history-audit-report-v1.json` |
| Report SHA-256 | `794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951` |
| Redacted proposal detail | `/tmp/archive-disposition-review-20260911-v4-enriched.json` |
| Detail SHA-256 | `6feffe327dbe3a0a43f92edbed6f76ffa91db16a98d0857c101ed33086fce8f9` |
| Complete finding index checked | 139 findings, 220 occurrences, 121 distinct raw Git objects |
| Proposed dispositions examined | 118 findings, 161 occurrences, 116 distinct raw Git objects |
| Proposed non-secret subset | 91 findings, 124 occurrences |
| Proposed synthetic subset | 27 findings, 37 occurrences |
| Existing unresolved-value equality check | 11 distinct values; the additional held constant is different from all 11 |

Every referenced raw object was read with `git cat-file`. Its Git object identity was independently recomputed from type, byte length and raw bytes and compared with its recorded OID. The scanner's published detector expressions were reapplied to those raw bytes to reproduce every occurrence count and source line. This checks report-to-object correspondence; it deliberately does not count the same detector vocabulary as independent detector coverage.

The proposal classifier was inspected to understand its rules, but its classification function and lexer were not executed for this review. Separate local checks examined assignment shape, interpolation, character structure, source construction and consumer calls. An independently implemented quote/comment scanner checked the cross-literal and standalone-marker cases. Source context was inspected with all literals and comments suppressed before output; sensitive-looking values remained only in local process memory. Output contains no candidate value, matching snippet, value digest, encoding or remote authentication result.

## Contrary finding: one synthetic proposal needs more evidence

| Reference | Current proposal | Independent recommendation |
|---|---|---|
| Blob `128498860404263c13ad4aa29c0b2172a7a57bba`, `internal/delivery/probe23_test.go`, line 59, detector `github_token_shape` | S07, proposed synthetic | Hold for provenance review |

The raw bytes contain an inline 45-byte provider-shaped constant. Its payload combines mixed-case letters and digits in a single contiguous alphanumeric run. The surrounding function is `TestProbe23_InvalidPEMErrorNeverLeaksInputBytes`. Lines 56–62 join literal strings into an invalid-PEM input, and line 64 passes that input to `MintAppJWT` using `fakeSecretSource`. The subsequent assertion checks that the resulting diagnostic does not leak credential-shaped input.

This source proves local redaction-test use. It does not show construction of the complete provider-shaped constant from independently justified neutral fragments, a fixture generator, or a documented source of the complete value. The proposed S07 rule accepts a nonproduction substring plus the enclosing test function. Those two facts are insufficient to establish the provenance of the remaining provider-shaped payload. Character ordering, low apparent entropy, or a test function name are not substitutes for that evidence.

The recommendation is a **provenance hold, not a claim that the constant is live**. No authentication was attempted. Local equality comparison confirms that this value is not one of the 11 already unresolved groups, so the proposed hold adds one distinct group and one finding. The same blob's standalone private-key marker remains separately supportable as N12; its already unresolved JWT remains unresolved. Approval of one detector occurrence must not clear the other occurrences in that blob.

## Supported non-secret dispositions

The 91 proposed non-secret findings are supported by the following source and consumer checks. The upstream redacted index, bound by the hashes above, supplies the exact per-object/per-line mapping; these rows do not extend approval to similarly named fields elsewhere.

| Rule | Independent grounding and limit |
|---|---|
| N01 | All seven occurrences independently exhibit the same lexical defect: the purported opening RHS quote closes the preceding Go string, while the purported closing quote opens the next string. The matched interval is intervening Go code, not a credential literal. |
| N02 | The actual assignments contain environment-variable identifiers passed as `api_key_env`. At frozen source `src/zero_employee/cost.py:233`, the consumer uses `os.environ.get(api_key_env)`. The optional direct `api_key` parameter remains a distinct input. Names were not mistaken for expanded credential bytes. |
| N03 | Historical console implementations assign symbolic status labels to `status.Credential` from activation/verification state. Frozen `internal/service/terminal.go:370–387` demonstrates the state transitions. Swift fixture labels were compared with that implementation vocabulary locally. This concerns display states, not authentication material. |
| N04 | Each occurrence is the `.noSpeechTokens` switch case returning a user-facing speech error description. It is not an authentication-token assignment. |
| N05 | The static text appears under `credential_scan_bound` inside `survey_secrets_presence`, describing survey scope. The matched value is short prose metadata, with no opaque token segment. Its source role supplies the non-secret evidence. |
| N06 | Dotted diagnostic constants are consumed through `errDiag`, including app-identity, secret-source, private-key parsing and installation-token failure paths. Frozen `internal/delivery/app_auth.go` shows the consumers; the constants do not supply keys to those operations. |
| N07 | Each `tokenize` occurrence belongs to a `CREATE VIRTUAL TABLE` / FTS5 statement. It selects the text tokenizer and is not an authorization token. |
| N08 | The values are executor capability metadata under `credential_mode`; the frozen schema declares `credential_mode: str`. This review supports the particular mode labels and capability-fixture usage, not an invented constrained enum or a blanket exemption for all string fields. |
| N09 | Blob `709572f7ad374238e3c26349ebd1200650377b06` line 10 contains nested environment expansions; independently stripping the variable references and shell expansion syntax leaves no literal default credential. Line 12 uses a `security` lookup expression. The expression is committed; its expanded credential is not. |
| N10 | The generator occurrence is a variable interpolation site. Expanded fixture values were compared separately with the committed generator constant, as described below. |
| N11 | Commit object `86c0438becbaf5b0c935977cddcd328031e92594` has a marker in explanatory commit text. Beyond checking the absent closing marker, this review checked the remaining 463 bytes and found no long standalone base64 body line. This supports this occurrence; absence of a closing marker alone is not a general rule for clearing possible partial keys. |
| N12 | The two opening-marker literals independently contain only the marker itself. One is an invalid-input string element; the other is a prefix assertion. Their enclosing literal boundaries exclude key-body data. Other findings in the same blobs retain their own dispositions. |
| N13 | The five matched URI occurrences have a complete interpolation slot in the password position and zero password bytes outside that slot. The username is a fixed ordinary database-user label. The separately assigned password variables remain under their existing unresolved dispositions. |

**N13 wording correction:** the proposal says that “userinfo bytes are not embedded.” That is broader than the raw bytes establish: the username is embedded, while the password is entirely interpolated. The corrected rationale above preserves the five non-secret dispositions without incorrectly claiming that both userinfo components are variable slots.

## Supported synthetic dispositions

The remaining 26 synthetic findings contain complete local fixture/rejection constructions consistent with their proposed roles; this review found no comparable unexplained opaque segment in those matched values. This conclusion combines source use with the entire literal's structure, rather than relying on a path or a single nonproduction substring.

* **Admission and allocation rejection cases:** the source appends a complete short word-label field to locally marshaled request/capsule/intent bytes, writes it into a temporary fixture, and calls the strict decoder expecting rejection. Relevant consumers include `LoadProductionAdmissionPlan`, `DecodeCodexAllocationIntent` and the reservation contract-refusal harness. The synthetic value is not loaded from a real provider or credential store.
* **Capacity and survey sentinels:** capacity tests construct local JSON inputs to `NormalizeCapacity` or marshal fixture payloads. Survey tests assign a complete word-label sentinel and inject it using `monkeypatch.setenv`, then exercise local containment/redaction checks. The checked literals do not contain additional mixed opaque payloads.
* **Mock installation tokens:** the reviewed values are complete short hyphenated word labels in explicit fake exchangers, local `httptest` response bodies, or clients whose `BaseURL` is `server.URL`. Source inspection verified the fake return path/local consumer, including the exact JSON response-to-`Exchange` connection. Merely finding `httptest` elsewhere in a file was not treated as sufficient.
* **Neutral provisioning fixtures:** the matched values in blobs `80c0b834b27fbd1be8b2d08bc2cf629ef1fa3369` and `e177abf00df88388891fba12ecbef4ca45b7bb85` independently equal the committed `PROVISIONING_CANARY` constant in frozen `scripts/generate_unit2a_golden.py:35`. The same generator writes that constant into the receipt field at line 109 and interpolates it into the bundle at lines 115–117. This supplies stronger construction evidence than a fixture filename or canary-looking value alone.
* **Short private-key placeholder:** blob `b024eac07e927a45c4a85e839e84adda83205795` line 20 defines `samplePEM` for a hex-encoding round trip. The paired markers enclose only 15 normalized body bytes, and independent strict base64 decoding rejects that body. This is not an opaque complete private-key container. Its separate prefix assertion remains N12.
* **Refused URI input:** `internal/seatprofile/profile_test.go` constructs the generic-password URI directly in a local list and requires `allowedRemote` to reject it; the complete ordinary word-label input is accounted for.
* **Cold-start provider-shaped sentinel:** the historical `test_item_10_secrets_presence_only_never_reads_env_contents` cases write a complete short hyphenated sentinel with a small numeric suffix to a fixture file, then assert the same value is absent from the local survey result. Unlike the held contiguous mixed-case provider payload, no unexplained opaque substring remains in these complete local inputs. Their history occurrences were checked against raw bytes, not accepted by filename.

These dispositions do not establish that a provider would accept or reject a value. Such network probing would not establish safe provenance and was outside this review.

## Remaining holds and limits

All 21 original unresolved findings, across their 11 equality groups, remain unapproved. Their test uses, readable substrings, JWT decoding, and low entropy do not by themselves establish a non-sensitive origin. This review does not broaden a synthetic disposition from one literal to another merely because they share a function, file, detector, or prefix.

Coverage is the complete 139-finding index and a detailed disposition audit of its 118 proposed clears. It is not a new exhaustive archive scan, a proof about ignored/untracked host state, external LFS payloads, submodules, or binary encodings outside the scanner's vocabulary. Historical variants were checked at each referenced raw object; consumer descents were grouped where the field and use were shared. No active code or tests were executed to authenticate any value.

The original report, history, refs and source bundle were not modified. No credential was printed, hashed into a published value identifier, sent over a network, tested against a provider, or transferred to an archive destination. Only this uniquely named review document was added. Root should preserve the original report's `needs_review` records and apply any accepted dispositions through a separate explicit review record.
