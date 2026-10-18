# Chosen health B: consolidated collector contract and shared byte vectors

Created 2026-10-15, zeo-rt SOW-555. This replaces the operative collector profile in v1 at da56ad173294c288993fd15bb79ef4c9f2beaec2 together with the accepted owner amendments in SOW545/547. Prior records remain unchanged. Architecture B is already chosen; this revision requests no new operator architecture decision and activates nothing.

## Current owner-aligned profile

The issuer is ZEOconnect; Pomar owns its offline verifier and producer/context observations; Messenger owns the read-only route and local verifier integration; Runtime owns assignment joins, collector orchestration, coverage/freshness and alarm delivery. Council reviews and the Architect sequences release and installation. Normal HTTPS server identity and independently authenticated producer evidence remain necessary: a reader access pass proves neither producer origin nor actual model progress.

Current issuer delta v7 is d54202577ce2e30cb3b801f035929df749120320c17d7a984069e274356bce36; Messenger route v0.7 is fc338e946835b3ac0ade5f8baebcf34b2b46c83f1a2171b50ddb64da471f68ca. Exact copies are in SOW547 at4294bb9e0b093519f42a43656f8111a6a33020ab. These supersede the crossed v6 issuer proposal and old 64-byte IDs, 2/8-KiB claims and 8-KiB request line. They are specification inputs, not installed code or interoperability receipts.

| Independent bound | Selected maximum |
| --- | --- |
| Resource count | 64 explicit, registered IDs |
| One ID | 1–128 ASCII bytes, only A–Z, a–z, 0–9, dot, underscore and hyphen |
| Decoded protected JWS header | 256 bytes |
| Decoded claims | 12,288 bytes |
| GET request line | 16,384 bytes; exact framing convention still needs receiving agreement below |
| Entire Authorization value | 20,480 bytes, including the seven-byte Bearer prefix |
| Aggregate headers | 32,768-byte owner proposal; exact raw/decompressed counting and protocol enforcement still need receiving agreement |
| Issuance per instance/audience | 60 per hour; 40/hour at one poll per 90 seconds is arithmetic, not activated capacity |

Registration, mint and route all enforce the same ID grammar and byte interpretation. Percent spelling is not an alias for a registered ID: the selected grammar requires no escaping expansion. Reject duplicates, additions, omissions and malformed IDs. Request resources equal the authorized set; order alone is irrelevant. First Runtime profile uses explicit resources only, no digest fallback, split, truncation or automatic batching. An over-bound complete request refuses. Empty-assignment handling remains a named receiving question rather than becoming an implicit grant or a healthy empty fleet.

The collector obtains original post IDs from an independently authoritative heartbeat/ACTIVE assignment before minting. An issuer's registered coarse scope is not that assignment. Preserve seat/incarnation, occurrence, deadline and exact original post independently. Missing/stale/conflicting assignment or unadmitted writer/read projection yields UNKNOWN/UNSUPPORTED. A sibling's response never clears the target. The current data vectors enroll no real IDs or collector.

## Shared data packet: 29 cases, not 29 passing tests

The adjacent manifest.json and SHA256SUMS bind all fixture bytes. HTTP wire files are stored as base64 to preserve intentional CRLF without whitespace-policy exceptions. Decode storage_encoding=base64 before checking the vector's bytes/sha256 or feeding owner tests; stored_sha256 and SHA256SUMS bind the encoded file. They cover 64 distinct 128-byte IDs, count65, duplicate/empty resources, empty/129-byte IDs, slash/percent/percent-alias/tilde/non-ASCII/CRLF, reordered/missing/extra sets, claims12,288/12,289, protected header256/257, Authorization20,480/20,481, HTTP/1.1 request line16,384/16,385, composed maximum-resource request, header block32,768/32,769, duplicate Authorization and duplicate ids query keys.

The JSON objects used to isolate decoded caps intentionally are not valid closed-profile claims/headers. The wire vectors contain visibly invalid A-only token placeholders, never usable compact JWS or production credentials. Their equality cases mean only within that byte budget; signature, schema, registration, scope and time validity must still refuse. No valid-pass result, owner parser execution, network call, actual signer or replay-state test was performed to author this data. Owners must qualify the same hash-bound vectors in their tests and separately supply a valid signed positive in their own isolated test custody.

For a synthetic fixed test envelope around 64 IDs, arithmetic gives decoded header68, decoded claims8,604, compact token11,651, Authorization value11,658, HTTP/1.1 request line8,291 and whole header block19,990 bytes. These are one deliberately non-authoritative composition, not a guarantee every possible registered fixed claim fits. The independent worst byte caps give unpadded compact length16,814 plus seven Bearer bytes =16,821, below20,480. The full issuer must still enforce all independent actual limits before mint; no arithmetic bypasses its schema or fixed-claim bounds.

## Three receiving details needing explicit answers

1. Count the HTTP/1.1 request line and aggregate block consistently. The fixture proposal includes final CRLF in the line, and includes the request line, field names, separators, every CRLF and final blank line in the32,768-byte block. This is a proposed precise convention, not a silently adopted change to either owner's parser. Owners must agree or return exact replacement vectors. Equality accepts only the size gate; cap+1 refuses before metadata read, with all other guards retained.
2. Qualify the actual parser and every enabled transport. Local installed Go1.27.0 source net/http/server.go, SHA2568a46dd48f65aba824366170f8f335417af263fc60b7b4e04ef2a4bba4a21253d, defines initialReadLimitSize as maxHeaderBytes()+4096. The retained excerpt proves that source fact only, not which Messenger binary is installed or a demonstrated over-limit request. A MaxHeaderBytes setting alone is not the requested exact-boundary receipt. Test the built server at cap/cap+1, including duplicate Authorization and query keys, and state the equivalent decompressed limit under any negotiated HTTP/2 path. These HTTP/1.1 data vectors do not qualify HTTP/2. No forced downgrade or protocol configuration change is selected by Runtime.
3. Specify empty assignments/sets explicitly. No authoritative assignment means UNKNOWN and no mint. A proved empty assignment should not become audience-wide access or make unobserved seats healthy. Owners must agree whether the read endpoint refuses an empty set or returns an explicitly empty scoped result; the collector retains the assignment and coverage distinction either way. Duplicate query and Authorization handling also needs exact owner refusal semantics rather than first-value selection.

## Replay, clocks, trust and revocation

The owner correction replaces the original start-minus-skew fence with refusal when iat is before process_start+skew; Messenger's stated skew is10 seconds. Its implementation and exact clock model remain unqualified. Preserve same-jti refusal and bounded cache refusal-on-full, without silent eviction. Shared receiving must cover start−1, start+skew−1, equality, +1, integer/sub-second rounding, future iat, restart loss and actual inter-host offset assumptions. A successful remint does not create a new heartbeat or source deadline. Do not promise one remint or a fault-detection budget from unmeasured startup/clock behavior.

Offline root-signed manifest and freshness envelope, independently pinned root and protected minimum version remain required. Floor is not durable highest-seen. Emergency key revocation stays OPEN until a registry-derived checklist confirms every verifier's raised protected floor, manifest and sync last-written version; absent verifiers cannot be dropped to declare success. Shared-UID key/status files remain diagnostic and vulnerable within their stated host trust model. Sync may replace verified key data and status, never the root pin/floor. Keep actual sync/grace exposure and collector/pass revocation separate. No key, pairing grant, root pin, floor or sync agent is created here.

## Collector acceptance and outstanding implementation

Keep passes only in memory, use the independently fixed HTTPS audience, no redirects/token-in-argv/logs or borrowed credentials. Credential issuance does not renew source age. Unknown issuer/clock/keys/registration/transport produce named coverage faults rather than green seats or an invented fifth seat alarm. Independent outbox/observer must expose collector or issuer failure. Original occurrence and UNKNOWN semantics remain; lost acknowledgment never creates a replacement successful-looking action.

Messenger's server receipt chain differs from the CLI receipt chain. The earlier RT540/541 server no-rotation/head-holder claim is retracted: server segmentation is unimplemented owner work, external holder UNKNOWN. Actual mandatory receipt growth, bounded segments/concurrency/backups and shedding health before mail storage failure remain activation gates. Runtime has neither rotated logs nor started polling.

The parent v4/N2 health contract still requires actual PID/birth/file/host/tool-context/topology/workspace observations, trusted-host threat limits, protected custody, authenticated assignment, producer identity/freshness, complete coverage and four defined seat alarms. No hostile-host or hardware origin assurance is added. Owner source and shared receiving, then Runtime's pure consumer/collector source qualification, then reviewed release/installation, then all14 acceptance criteria/24-hour fault/zero-false-alarm/iMac proof remain outstanding. State is NOT_ACTIVATED; this revision closes inconsistent collector prose and supplies common data, not those implementation obligations.
