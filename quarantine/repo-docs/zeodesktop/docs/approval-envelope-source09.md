# Approval envelope source09: exact bytes, no signature or authority

sow: zeoapp#294. Base is actual PR107 merge1e54ef7545065c2f795210d7538bfb587595788c. Architect ans_566d7900a75b9637 agrees v2 SOURCE/TEST scope; Council conditional DESIGN AGREE zc-zeoapp294-envelope-2d2a-v1 C1-C6 is binding at source review. This type is uncomposed: no UI/gateway caller, key/Security API, signing/verifying, nonce generation, persistence, transport, actor mapping or token-vault change. Existing Foundation/CryptoKit only. It is a typed-schema encoder, not a general JSON canonicalizer or parser.

Before an operator key can sign the reviewed item, the App must construct its exact bytes. This source creates immutable payload/message Data and item/approval digests from explicit typed inputs. It does not prove a current item, trustworthy evidence, registered signer, actual approval or downstream consequence. The real operator-key-signed approval and earlier Broker handshake remain unfulfilled.

Sources D/C quoted in the table are full original Messenger messages msg-zeocore-20261016T191214Z-461fd5 (working draft revision3) and ans_0c8b45c177e0cc3f (Core syntax amendments). Later owner confirmations: ans_cae256e2b671a0e8 (retained identifiers/version/MESSAGE/order), ans_8940c2cdaaa19397 (exact timestamp), and ans_2898f52ea44546ac (oracle/CRLF provenance). Their bytes and fixture originals are retained in the review packet, not inferred from this document. “v3” names a document revision; the wire schema/domain remain version1.

Every listed member is present exactly once, never null. There are no optional or additional fields in this typed constructor. No arbitrary JSON parser/import form exists. Swift String inputs contain valid Unicode scalars; do not add a lossy UTF8/raw-byte import or lone-surrogate replacement path. Empty evidence is exactly `[]`. Object members use the fixed ASCII order below at every level; array order is retained. Input construction order is not a meaningful test for a typed constructor.

| Field (fixed emitted order) | JSON type and exact representation | Owner quotation / proposed clarification |
| --- | --- | --- |
| action | string, exactly approve or reject | D owner vector `"action":"approve"`; independent owner v3b V1 vector `"action":"reject"`. Core agreed this enum in the scope checked by C. |
| audience | string, nonempty; not wildcard; identifier policy below | D: `The audience is exactly one named consumer, never a wildcard.` C: `An empty string is refused for each.` Actual permitted consumer set remains B3. |
| evidence | array of 0..64 entries, always present, supplied order | D: `Reviewed evidence is a list of {kind, id, revision, digest}` and `the list may be empty.` C: `evidence copied in supplied order`.64 is local policy, not authority. |
| expires_at | string, exact20-byte whole UTC timestamp profile below; greater than issued_at | D: `Timestamps are RFC 3339 UTC, whole seconds, no fraction, no offset`; C: `exactly YYYY-MM-DDTHH:MM:SSZ` and `real calendar dates`. Core ans_8940c2cdaaa19397 and Runtime ans_47bd979320b63ec8 agree the exact profile below. Ordering is proposed structure, not TTL. |
| issued_at | string, same timestamp profile below | Same exact D/C quotations and agreed exact profile; no ambient clock, locale or lenient normalization. |
| item | object, fixed members below | D: `item = {kind:"pr_head", repo, number, head_sha (40 hex), digest}`; D forbids separate payload repo/number/head and actor. |
| key_id | string, `sha256:` then exactly64 lowercase ASCII hex | C: `key_id is "sha256:" plus 64 lowercase hex characters`. Syntax is not trust or ownership. |
| nonce | string, exactly32 lowercase ASCII hex | C: `nonce is 32 lowercase hex characters`. Caller supplies it; no generation/replay policy here. |
| schema | string, exactly `zeo.approval/v1` | D owner vector: `"schema":"zeo.approval/v1"`. Always present and hashed; explicit protocol binding. |
| item.digest | string, `sha256:` then64 lowercase hex, computed locally | C: `item.digest and evidence digests are "sha256:" plus 64 lowercase hex characters`. D: `item.digest = "sha256:" + hex(SHA-256(JCS(item without its digest field)))`. No self-reference or signature. |
| item.head_sha | string, exactly40 lowercase ASCII hex | C: `head_sha is 40 lowercase hex characters`. No repository access/current-head claim. |
| item.kind | string, exactly `pr_head` | D: `kind:"pr_head"`. No other item kind implemented. |
| item.number | integer token,1..9007199254740991, exact plain decimal | C confirms whole PR integers up to2^53-1 and `no alternate spellings`. Typed integer only; emitted7 is `7`, never7.0/07/string/exponent.0 and2^53 refuse. |
| item.repo | string, nonempty; identifier policy below | D item includes `repo`; C: `I do not pin repo ... character sets` and `An empty string is refused for each.` Core ans_cae256e2b671a0e8 confirms retained owner v2 policy. |
| evidence[].digest | string, `sha256:` then64 lowercase hex | C exact digest quotation above. Syntax alone does not verify the owning evidence kind's digest rule, authenticity or independent review. |
| evidence[].id | string, nonempty; identifier policy below | D: `{kind, id, revision, digest}`; C: `I do not pin ... evidence id/kind/revision character sets`. No normalization, lookup, sorting or deduplication. |
| evidence[].kind | string, nonempty; identifier policy below | Same D/C exact quotations. No unknown evidence-kind semantics are invented. |
| evidence[].revision | string, nonempty; identifier policy below | C: `evidence id/kind/revision character sets`; owner vectors use `"revision":"r1"`/`"r2"`. It is a JSON string, never converted to a number. |

## Frozen pure-byte input profile

All identifier strings are nonempty and preserved as supplied Unicode scalars. No normalization or extra character restriction is added. In particular controls, DEL, bidi and NFC/NFD-distinct strings remain accepted, as the owner v2/A2 policy requires. V7 is a valid envelope. The intervening proposed control/bidi restriction was withdrawn, not implemented. The exact audience spelling `*` refuses; no broader wildcard-language parser exists. Actual consumer allowlisting remains B3. There is no String-keyed identifier Set/Dictionary or canonical-equivalent String comparison.

C4 binds any FUTURE UI/composer that displays an identifier: render controls visibly escaped and bidi-safe before exposing it in Today/review. This byte type provides no display/UI acceptance. Ordinary Unicode confusables and safe contextual presentation still need that review.

Timestamp profile: exactly20 ASCII bytes `YYYY-MM-DDTHH:MM:SSZ`; year0000..9999, proleptic Gregorian real month/day/leap arithmetic; hours00..23, minutes00..59, seconds00..59. CapitalT/Z, no offset/fraction/leniency/locale/DateFormatter. Leap-second60 explicitly refuses in this narrower profile; that is not a claim about all RFC3339. Require expiry strictly after issue by validated components/bytewise UTC order. No ambient clock, TTL/skew/freshness, revocation or nonce-source decision. Core's canonicalizer treats timestamps as ordinary strings; App and eventual B3 verifier must independently enforce the same grammar.

Wire binding: exact UTF8 `zeo-approval/v1\n` prefix followed by the canonical payload. Item.digest hashes the canonical basis WITHOUT digest and without an extra item prefix; do not silently change that agreed definition. approval_digest hashes the MESSAGE, not a signature. Payload always includes `schema="zeo.approval/v1"`. The proposed future Message signing API covers the MESSAGE BYTES exactly; never hand approval_digest to that API. This source performs no signing and does not adopt the actual B1 key/profile. Any later incompatible field-set/grammar/encoding change requires new matching schema AND domain-prefix versions.

The writer walks unicodeScalars, not Characters (CRLF is one Character), and caps output BEFORE appending.65536 payload bytes and64 evidence entries are local amendable bounds; message adds only the16-byte prefix. Item basis is also bounded. On refusal no Prepared result or partial bytes is returned. Fixed ASCII keys are emitted in canonical order at all three object levels. Integer input is Int64 in1..2^53-1, emitted as exact decimal; no floating/07/7.0/parser path. Strings are scalar-valid Swift values; no lossy raw-byte import is supplied.

Any future import/verify form must refuse duplicate keys, unknown fields, noncanonical bytes and supplied item.digest mismatch. There is no such form now. Evidence digest syntax does not establish the evidence kind's owner-specific digest rule or independent review.

## Independent byte oracles and required controls

Native tests construct real typed inputs and compare the resulting payload and message as Data to11 independently generated literal payloads (original draft approve + v3b nine + v3c CRLF). They also compare both digests to owner constants. Base64 in the Swift test retains literal UTF8, including raw U+2028/U+2029 and NFC/NFD bytes. This is not a second App serializer oracle.

- v3b original8076bytes SHA256a1bb9211a89b8a253ff441f63b48a342d8e04ba1758dbe0dd26b8e9b31de634d. Its original header “main106e54fa” remains unchanged.
- Additive v3c provenance/CRLF supplement2455bytes SHA256d286c31c114e1ba91e9a7fb1500e87172ee3be1dbbfa9af6df71f30a9f7808e0 corrects generation venue to zeocore7f55b2f7a0819e4f755a3e54e250c3ae4c4c1bb8.
- Oracle `zeo_core.adapters.runtime_host.canonical.canonical_bytes`, path `src/zeo_core/adapters/runtime_host/canonical.py`, blobb3f839ab614e848701c9caaffb33a684df9f6d77; identical at generation commit and main106e54fac77aeabb3c5979a5cad862efcad35ae5; last changed e41e38579a80176698fadf0629bdf9eefae36611.
- Oracle wraps rfc8785 0.1.4 under CPython3.14, wheel SHA256520d690b448ecf0703691c76e1a34a24ddcd4fc5bc41d589cb7c58ec651bcd48, sdist e545841329fe0eee4f6a3b44e7034343100c12b4ec566dc06ca9735681deb4da. These are oracle provenance, NOT new App dependencies. Owner did not cross-check a second implementation. Literal hashing/manifest checks alone are not App/native proof.

Coverage includes exact order at every object level, reject/empty evidence, reversed arrays, NFC/NFD distinct bytes/digests, non-ASCII id, all C0 escape spellings, raw DEL/U+2028/U+2029/slash, quote/backslash/supplementary scalar, safe integer endpoints, and adjacent CRLF. V10 id `a`+CR+LF+`b` emits the8 ASCII bytes `22 61 5c 72 5c 6e 62 22`; domain-message digest2d15d04c0b8ab312d1c87c9ec6bb1deaa8befb71a3dacb6971ca21b237dbb71d. Calendar/typed grammar/order/count/cap refusals are contract refusal tests rather than canonical-output oracles. Exact cap/over-cap tests require typed failure/no partial result and preserve earlier output.

External compiled controls must detect omitted domain; item digest placeholder included in its own basis (not a fixed-point/self-reference claim); reversed evidence; Unicode normalization; omitted field; escaped slash; uppercase control hex; and Character iteration specifically on CRLF. Each must compile and terminate normally exit1 with the intended assertion; compiler error/trap/timeout is not detection. `--vector Vn` selects only the corresponding synthetic test case for that evidence.

Validation at source preparation: local ci-static and native results are recorded per exact commit in the PR/evidence. No old107 receipt transfers. Candidate compilation/tests only on ENG-UK-0006/zeobuild under ordinary existing admission,2workers. Focused+controls then full make verify, Screens compilation, exact source/artifact comparison and actual original normal release precede Ready/final claims. GUI, actual signing key/Keychain, trust/consumer integration, production signing/install/release remain separate.

[Primary JCS specification](https://www.rfc-editor.org/rfc/rfc8785.txt) and [timestamp specification](https://www.rfc-editor.org/rfc/rfc3339.html) informed this narrowed shared profile; neither by itself adopts B1 key custody, B2 independent trust/bootstrap or B3 live consumer/transport.
