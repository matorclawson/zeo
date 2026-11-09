# Private v2 format proposal, version4

sow: zeoapp#294. DESIGN ONLY, NOT FROZEN, NOT A SOURCE GRANT. Additive response to Council ans_5761161cf5f27920 A1–A8 and Connect ans_4f8d429917585c3b. Real writer, Keychain, codec, production namespace/composer and live receiving remain OFF. Prior design versions remain unchanged. Local records are pending intake, NOT_ACCEPTED canonical.

## Canonical byte grammar (A1, A2)

One compact printable-ASCII JSON object in exactly the key order below; no whitespace anywhere outside string data, no trailing bytes, no extensions or additional keys. All values are strings. Strings escape only double quote and backslash, as backslash-quote and double-backslash. No unicode escapes, escaped slash, control escapes, alternate escape spelling, arrays, nested objects, numbers, booleans or null. Fixed keys cannot be escaped. Decoder accepts exactly this grammar: a bounded strict shallow parser or parse then canonical re-encode and require exact BYTE equality. Duplicate keys, escaped key aliases, reordered fields and whitespace refuse. No loosely decoded OperatorJSON dictionary is sufficient proof of canonicality.

| State | Exact canonical key order |
| --- | --- |
| ready | schema, state, revision, device_id, access_token, refresh_token, access_expiry_reference_bits, refresh_expiry_reference_bits |
| pending | schema, state, ticket, device_id |
| ambiguous | schema, state, ticket, device_id |

schema is exactly zeoapp-connect-vault/v2. state is exactly ready, pending or ambiguous. revision and ticket are canonical lowercase UUID strings of36 bytes; malformed or alternate spellings refuse. No encoding exists for absent or unrecognized. No PID, retry count, lock state, duplicated recovery reference or second credential journal is stored. Pending/ambiguous carries no reusable token; ambiguous preserves pending's ticket/device; confirmed ready gets a fresh revision and drops the ticket.

Each expiry is exactly16 lowercase hex characters containing the UInt64 IEEE-754 bit pattern of Date.timeIntervalSinceReferenceDate. Decode only hex→UInt64→Double(bitPattern:)→Date(timeIntervalSinceReferenceDate:), with the following finite/range/order checks. No JSON number parsing, timestamp formatter or epoch arithmetic participates in the roundtrip. Preserve full Double; no quantization and no equality relaxation. The existing exact readback assertion belongs to the memory model; v1's physical saver omits fractional ISO8601 seconds and is NOT claimed equivalent. Native roundtrip and boundary/refusal proof remains required even with this construction.

## Exact bound and source acceptance (A3–A5)

Device is EXACTLY ^dev_[0-9a-f-]{36}$, matching App b16ed838 OperatorConnectClient.decodeSession and Connect owner ans_4f8d429917585c3b's issuing-source report. The public contract promises only dev_...; canonical UUID is not guaranteed and is not imposed on devices. Exact issuing and public-contract pins are supplied below and independently hash-verified. This is source alignment, not a serving/immutable-contract adoption claim.

Tokens retain App's16–8192-byte ASCII33–126 opaque bounds, no trimming, coercion, normalization or inference from today's URL-safe tokens. These are App compatibility bounds, not promises that the server contract limits future opaque tokens. A maximal pair of8192 double quotes or backslashes is encodable under the following derived cap; do not tighten the source grammar to evade escaping.

Ready maximum encoded bytes = key bytes110 + value bytes32904 + JSON punctuation49 = EXACTLY33063 bytes. Value sum is schema23 + state5 + revision36 + device40 + two fully escaped token strings32768 + two expiry bit strings32. Punctuation is8×5 quotes/colons +7 commas +2 braces. Pending maximum157; ambiguous maximum159. Global cap is33063, inclusive. A33064-byte value refuses before parse. This explicitly AMENDS design-v2's proposed32KiB v2 value cap; no old v1 loader/writer is activated or silently changed. No source-accepted maximal token pair is rejected merely because canonical escaping expands it.

Expiry reference seconds must be finite, not IEEE negative zero, and in [0, 3155673600), with refresh STRICTLY later than access. This is precisely2001-01-01 inclusive to2101-01-01 UTC exclusive. The example3155760000 in Council's message is a day later; this proposal uses the exact calendar boundary3155673600. Decoder does NOT require access or refresh greater than now: expired values remain structurally decodable and the lifecycle chooses signed-out/needs-refresh without automatic deletion or POST.

The same frozen representability/range/order checks must apply at the App's source acceptance boundary in any later scoped codec contribution; otherwise it could accept a replacement that its private encoder cannot represent. Any such source helper/client validation delta must be declared in that later source scope, not silently introduced here. A response outside App compatibility limits is refused; no claim that every server-valid response is App-compatible, and no changed server wire contract. Existing pending/ambiguous handling still treats an uncertain refresh conservatively. No validity or replay assumption about a lost response is imported from Connect's limited source review.

## Identity, metadata and atomic refusal (A6–A8)

Payload only goes to future exact-item kSecValueData. NO token, device, ticket, revision, expiry or state goes into Keychain label, comment, account, service or other metadata attributes. Exact fixed namespace/signing/group checks remain the separate custody gate. No file/env/CLI credential import/export, debug dump, reading cache or real credential fixture. Descriptions/mirrors/errors must reveal neither payload bytes nor decoded identifiers; errors carry a bounded reason category only. Swift plaintext-memory/zeroization limitations remain explicit.

Codec has no storage mutation API. Build/validate the complete new in-memory value before the separate gated update; any parse/encode refusal leaves prior exact item bytes untouched. Pending/ambiguous values never retain old tokens or auto-repair v1. Failed/locked/unverified Keychain reads are errors, not absence or unrecognized. Unknown version/corruption yields an unrecognized owned value only AFTER item identity and namespace are verified, without constructing any reusable session from it. This is not automatic clear or server revocation.

## Required next proof, only after freeze and Architect scope

Separate uncomposed pure codec/source-validation tests in owned synthetic ENG-UK fixtures. Verify exact Date equality/bit roundtrip, every accepted state and frozen source bound, maximal all-quote and all-backslash pairs encode within33063,33064 refusal, and pending/ambiguous absence of token fields. Refuse whitespace, reordered/duplicate/escaped-duplicate keys, unicode/escaped-slash/control escapes, alternate key/type/state/version, number in place of hex, malformed UUID/device, invalid UTF-8/trailing bytes, nonfinite/negative-zero/out-of-range expiry and bad order. Expired values decode. Encode failure preserves an immutable prior-item sentinel and sends no update/POST. Reflection/error diagnostics stay redacted.

Negative controls must detect missing canonical/state/key/bound checks, unsupported-v1 acceptance, token leakage into uncertain states and lossy expiry conversion. Then full gate at exact source; source preparation proves none of those runtime behaviors. No actual Keychain API, signing identity, Add/update/delete, production composer/namespace, every-v1-writer exclusion activation, GUI, live request, account/service/install or studio action is included in this proposal. Physical signed-Mac durability, per-cause UI recovery/restart, confirmation sheet and authenticated receiving remain separate.

Version1:5514bytes/SHA7269d268efbeda1599f0e1e265983b0fd3eab55ec69fc538953d433b3a7b798f; version2:7120bytes/SHAf9002082e5f6eaaaceb226659d1084d77f923fc4c47b97e4d2250c7dc4f79fce. Neither version is overwritten or called frozen. Version3 incorporated the amendments; this additive version4 supplies the owner citation and still awaits Council freeze and separate Architect source sequencing.

## Immutable owner citations for A4 (version4)

Connect ans_0c1686e4103d5cc8 reports rodriveracom/zeoconnect@d328a6086a120a31f71dad11bbcd459c9bef2e4b. Independently fetched and hashed published source at that exact commit; no candidate execution or live service query.

- Issuer app/identity/devices.py:73 matches ^dev_[0-9a-f-]{36}$; line337 mints dev_ plus uuid_factory result, whose default is uuid.uuid4 at222. SHA256987555b2d283bcff72e9c197171370e5b9b461f91b4cceb82226842a28fb124d.
- Same accepted pattern app/identity/web_devices.py:24 SHA256364b7a05f2033136dd4f5f44c0aa9e4721c61010f020a50b33a5642d758d6af3; app/identity/web_applications.py:32 SHA256a0e01984caa4f0fa1228b26648b7198191a2305ed6e6180cfc1a34fbf9f16c40; app/config.py:18 SHA25628bcf6838cb026db1b11309dcb8c029229eb74f17722f46ed599c8e30c61452e.
- Broker contract1.4.1 pin:1b2f7fb2afe84aa235b68e154131bc9ed94709f0, contract/broker-contract-v1.md, SHA25611cdb1672be717cfa31048f19b0877d62f947c9e329b1c0fb955c5671c1cd58d. File atd328a608 has the identical hash. Its example at659 is dev_...; no UUID or length promise. The owner notes a separate canonical UUID pattern in names/registry.py is for name binding, NOT the device contract.

Therefore the App/storage pattern remains source-aligned ^dev_[0-9a-f-]{36}$, with no canonical-device tightening, source-to-contract equivalence, serving receipt or App application grant inferred. Connect explicitly did not review this private cap/range/codec acceptance; that stays App/Council responsibility. Version3 bytes8220/SHA5e137d0a8d01a098b974acbd4b504d3f58a691c8487c8b9483736d0cfc1cd724 remain unchanged.
