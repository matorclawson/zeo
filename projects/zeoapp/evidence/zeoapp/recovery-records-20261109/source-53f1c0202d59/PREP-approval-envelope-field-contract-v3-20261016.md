# Proposed field contract for App294 typed envelope

PREPARATION, NOT FROZEN OR ADOPTED. Council P2-1 to P2-4 remain under reconciliation. No App source implemented. Shared working-draft revision v3 is documentary revision; it is not wire protocol version3.

Sources copied verbatim into this preparation:

- D: SHARED-DRAFT-v3-original-mail.txt, msg-zeocore-20261016T191214Z-461fd5.
- C: CORE-SYNTAX-AND-VECTORS-original-mail.txt, ans_0c8b45c177e0cc3f.
- U: App's proposed shared identifier/version policy, msg-zeoapp-app294-envelope-shared-unicode-version-order-policy-20261016-v1, awaiting Core and RT agreement.
- T: exact timestamp-profile clarification, msg-zeoapp-app294-envelope-exact-timestamp-profile-clarification-20261016-v1, awaiting Core and RT agreement.

Every listed member is present exactly once, never null. There are no optional or additional fields in this typed constructor. No arbitrary JSON parser/import form exists. Swift String inputs contain valid Unicode scalars; do not add a lossy UTF8/raw-byte import or lone-surrogate replacement path. Empty evidence is exactly `[]`. Object members use the fixed ASCII order below at every level; array order is retained. Input construction order is not a meaningful test for a typed constructor.

| Field (fixed emitted order) | JSON type and exact representation | Owner quotation / proposed clarification |
| --- | --- | --- |
| action | string, exactly approve or reject | D owner vector `"action":"approve"`; independent owner v3b V1 vector `"action":"reject"`. Core agreed this enum in the scope checked by C. |
| audience | string, nonempty; not wildcard; U identifier policy | D: `The audience is exactly one named consumer, never a wildcard.` C: `An empty string is refused for each.` Actual permitted consumer set remains B3. |
| evidence | array of 0..64 entries, always present, supplied order | D: `Reviewed evidence is a list of {kind, id, revision, digest}` and `the list may be empty.` C: `evidence copied in supplied order`.64 is local policy, not authority. |
| expires_at | string, exact20-byte whole UTC timestamp T; greater than issued_at | D: `Timestamps are RFC 3339 UTC, whole seconds, no fraction, no offset`; C: `exactly YYYY-MM-DDTHH:MM:SSZ` and `real calendar dates`. T narrows year/leap-second behavior, pending agreement. Ordering is proposed structure, not TTL. |
| issued_at | string, same timestamp T | Same exact D/C quotations and pending T profile; no ambient clock, locale or lenient normalization. |
| item | object, fixed members below | D: `item = {kind:"pr_head", repo, number, head_sha (40 hex), digest}`; D forbids separate payload repo/number/head and actor. |
| key_id | string, `sha256:` then exactly64 lowercase ASCII hex | C: `key_id is "sha256:" plus 64 lowercase hex characters`. Syntax is not trust or ownership. |
| nonce | string, exactly32 lowercase ASCII hex | C: `nonce is 32 lowercase hex characters`. Caller supplies it; no generation/replay policy here. |
| schema | string, exactly `zeo.approval/v1` | D owner vector: `"schema":"zeo.approval/v1"`. Always present and hashed; explicit protocol binding. |
| item.digest | string, `sha256:` then64 lowercase hex, computed locally | C: `item.digest and evidence digests are "sha256:" plus 64 lowercase hex characters`. D: `item.digest = "sha256:" + hex(SHA-256(JCS(item without its digest field)))`. No self-reference or signature. |
| item.head_sha | string, exactly40 lowercase ASCII hex | C: `head_sha is 40 lowercase hex characters`. No repository access/current-head claim. |
| item.kind | string, exactly `pr_head` | D: `kind:"pr_head"`. No other item kind implemented. |
| item.number | integer token,1..9007199254740991, exact plain decimal | C confirms whole PR integers up to2^53-1 and `no alternate spellings`. Typed integer only; emitted7 is `7`, never7.0/07/string/exponent.0 and2^53 refuse. |
| item.repo | string, nonempty; U identifier policy | D item includes `repo`; C: `I do not pin repo ... character sets` and `An empty string is refused for each.` U is proposed shared policy, not a silent owner grammar change. |
| evidence[].digest | string, `sha256:` then64 lowercase hex | C exact digest quotation above. Syntax alone does not verify the owning evidence kind's digest rule, authenticity or independent review. |
| evidence[].id | string, nonempty; U identifier policy | D: `{kind, id, revision, digest}`; C: `I do not pin ... evidence id/kind/revision character sets`. No normalization, lookup, sorting or deduplication. |
| evidence[].kind | string, nonempty; U identifier policy | Same D/C exact quotations. No unknown evidence-kind semantics are invented. |
| evidence[].revision | string, nonempty; U identifier policy | C: `evidence id/kind/revision character sets`; owner vectors use `"revision":"r1"`/`"r2"`. It is a JSON string, never converted to a number. |

U proposal: refuse C0 U+0000..001F, DEL U+007F and bidi U+202A..202E/U+2066..2069 in the five identifier positions only (repo, audience, evidence kind/id/revision). Preserve every other Unicode scalar exactly; no normalization and no NFC restriction. Core/RT must agree this in the shared draft. Compare encoded bytes as Data; do not rely on Swift String equality or String-keyed collections for identity. No claim that this alone makes the eventual Today UI safe.

T proposal: four ASCII year digits0000..9999, proleptic Gregorian month/day/leap validation, hour00..23, minute00..59, second00..59; capitalT/Z and exact punctuation, no fraction/offset. Explicitly refuse leap-second60 in this narrower approval profile; do not consult IERS or silently normalize. Structural expires>issued uses validated components and does not implement freshness/TTL/skew. Pending owner agreement: do not call this frozen from C's width alone. RFC3339 itself allows leap-second60 in specified circumstances; this is a deliberate proposed subset, not a claim about RFC3339's full grammar.

Message/version binding: exact UTF8 `zeo-approval/v1\n` concatenated with the canonical payload. The signature candidate covers those MESSAGE BYTES through the proposed Message API, not approval_digest supplied to that API; approval_digest is solely the stable hash/operation identity. No sign-digest alternative is requested. Actual B1 key/profile remains unadopted. Both domain and payload schema bind version1. Freeze field set/grammar/encoding consistently before implementation; later incompatible changes require new matching schema/domain versions. Do not equate documentary v3 with wire v3 or silently rewrite frozen v1 grammar.

Item.digest retains its already-agreed undomained basis; Council P3-1 is recorded as a possible future breaking version proposal, not silently applied now. Any future import/verify form must refuse duplicate keys, unknown fields, noncanonical input bytes and supplied item.digest mismatch; none is added in this slice.

Bounded writer: local maximum64 evidence entries and65536 payload bytes. Fail before appending beyond the cap and return a typed refusal with no partial result. Exact cap is accepted if all other checks pass;65537 bytes or65 entries refuse. Message adds only the fixed prefix. No key/nonce generation, persistence, network, signature, verifier, actor mapping, permission decision, UI or token-vault change.

## Oracle and control reconciliation

Owner v3b nine vectors are8076bytes, SHAa1bb9211a89b8a253ff441f63b48a342d8e04ba1758dbe0dd26b8e9b31de634d. Full immutable independent canonical_bytes implementation pin and additional CRLF oracle requested from Core. Do not label provenance closed while only short106e54fa is available.

- Valid envelope vectors compare exact Data, every object level's order and both digests; reversed arrays and NFC/NFD must differ as bytes and hashes.
- Under proposed U, V7 controls-in-id is an envelope refusal, not a valid accepted-vector case. Its independent escaping bytes and CRLF apply to the internal generic STRING primitive separately. Do not add a test-only accepted-envelope validation bypass.
- Walk unicodeScalars, not Characters. The string primitive must emit CRLF as separate backslash-r/backslash-n and the exact five control short forms; lowercase escapes for other C0; raw DEL/U+2028/U+2029/slash; raw four-byte UTF8 for a supplementary scalar. This primitive must not normalize or substitute escaped/alternate Unicode bytes.
- Required compiled controls: remove domain, self-include item.digest, reorder evidence, normalize Unicode, omit a field, escape slash, uppercase control escape and iterate Characters. Every control must compile and fail its intended assertion; compile refusal/trap/timeout is not detection.
- Invalid grammar/count/cap/date/order inputs need typed-refusal/no-partial-bytes tests, including leap days and impossible dates, equal/reversed timestamps,0/2^53 numbers and exact cap boundary. No raw7.0/07 parser is added; output controls catch alternate spelling.

Primary specifications checked read-only: [RFC8785](https://www.rfc-editor.org/rfc/rfc8785.txt), sections3.1/3.2.2.2/3.2.3, and [RFC3339](https://www.rfc-editor.org/rfc/rfc3339.html), sections1/5.6/5.7. The shared profile is narrower than either general format; these references do not adopt a key, trust anchor, consumer or TTL.
