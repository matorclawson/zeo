# Authenticated, audited bounded ledger reads

Prepared exact head bafe39290345c0e16d1ada94d1e30af7b589036e (not yet qualified or published at preparation). Includes storage commit e51ce301, separately qualifying in c22c9af6, and later organization admission, audit, service routes, fixture and documentation changes.

QuerySummaries preserves full-history/snapshot semantics without transmitting raw documents. QueryDocument returns at most256KiB exact bytes, verifies full lane history and ancestral snapshot, and rejects invalid digest/offset/limit. Encoded result budget512KiB leaves room in1MiB RPC frame. Storage regressions reconstruct a large Unicode document with exact digest and reject invalid/foreign locators and unreturned corrupt history. Index rebuild remains linear per page/chunk, not a growth solution.

WithBoundWorkLedgerRead derives reader session, packet, seat, exact binding/provider and original lane from retained canonical work admission while holding binding/ownership fences. Cross-lane/project reads within the admitted organization record repository are allowed; foreign organization/repository/custody refuse. No write privilege inferred from reads.

AuditRead serializes with the checkout and rechecks current authority after contention and before durable immutable audit. Retains reader+target, method, snapshot, exact request/result hashes, result byte count and runtime-generated timestamp/random ID in private Git-control reads/date files. Raw document/query bodies are not copied. Each disclosure attempt has a distinct audit ID; no exactly-once delivery claim. A persisted audit does not prove socket delivery. Audit failure refuses response; no best-effort bypass. The result hash excludes the outerRPCenvelope.

ledger.chain/since/document reuse actual kernel peer custody, provider transition and canonical endpoint/run fences, then exact bound read admission. Query work precedes durableaudit under freshguard; a final guard precedes result return. RequestID<=128, closed query DTOs, fixed refusal messages. since supports initial exact digest or resumed cursor.

Actual managed-helper socket fixture adds summaries, document bytes equal to offline clone, cross-lane allowed+logged, foreign organization refused, and unsafe audit destination refusing disclosure. Storage unit covers a document exceeding the old frame budget; the actual socket fixture still uses small documents. Existing full scope and lifecycle write tests remain.

No live installation/charter/controller/worker/owner/credentials/act9 or nativeexecution. Remaining lane/blocked/rulings/project projections, non-SOW verbs/kinds, mirrors/distillation, durable index reuse and broader717719acceptance remain. Existing explicitzeociqualification+receiptboundpublication delegation persists.

Correction dc5eda7a: bafe3929 failed compilation in the extended socket fixture (encoded redeclared). Changed to assignment of existing variable. Full fresh gate required; failed receipt/log retained separately.
