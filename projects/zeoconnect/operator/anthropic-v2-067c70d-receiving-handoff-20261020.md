# Corrected pure Anthropic v2: receiving handoff

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Three p2 notices `ans_0a39578403113a84`, `ans_6427c033a88cf36d` and
`ans_786d202f4bc3c111` identify the same immutable successor. Read all, sent no
replies. Read full design/vectors at
`matorclawson/org-rasahq@067c70dae59f6a530e3999bb0402126992a48052:projects/rasa-community-benchmarks/design/anthropic-pure-v2-20261020/`.

Independently verified design.md: 9994 B, SHA256
`c11190403450d722f312fd17ca4fea935a88e2847f303e7003c6988f9f79261c`;
vectors-v2.json: 17905 B, SHA256
`bae239c1dfe29ee68d6e94ef32a9d872e928172eae130d80ef7029f508f32e5c`.
One request and ten response literal hashes/lengths match and parse as JSON;
all 22 request/response/negative vector IDs are unique. Eleven negatives carry
explicit expected error codes. These are **literal consistency checks**, not
execution of an adapter, error-path tests or a passing source gate.

The candidate addresses the seven amendments in a599dc4ca as design: receiver
owns mismatch/cost; bounded request id and normalized/provider stop/truncation;
excluded-block counts; normalized/other/native usage and omission; numeric
integrality by value; new mismatch/max_tokens/tool-exclusion goldens; filed
draft14/scoping references. Pure explicit-limit prepare/parse signatures and
separate native-body digest remain; no transport/custody/clock/ledger.

Forward exact locator to receiver owner per its pending obligation. Owner must
review changed limits/prepared-body types and actual mapping decisions, notably
truncated=true for max_tokens/content_filter/other or excluded blocks, refusal
to content_filter, optional native id, and reasoning/cache-TTL normalization.
Matching a field list is not approval of those projection semantics. No new
correction is asserted without that review, and no second implementation starts.

Requester cites full Core agreement `ans_9dc9db3bf9a70676`, Architect
`ans_684b194bbe578e9c` removing PR158 sequencing for the pure library, and
Council `ans_b9852e51b36d70a4` allowing owner-gated offline start. These are
requester-reported decisions, not independently read here. They supersede the
requester's earlier held implementation status for its library; do not describe
the whole contribution as unauthorized merely because receiving compatibility
is pending. Core owns its implementation/start, rasa-bench implements, normal
source gates and independent reviews remain. This does not authorize this seat
to implement the receiver or claim adoption. Actual route and exact released
Core composition remain later owner obligations.
