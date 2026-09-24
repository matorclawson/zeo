Next independent source slice: ledger lane/current-state projection.

Authoritative requirement: org issue719 comment5745116008, reread2026-09-22. Scope remains source preparation before SOW01 SHIPPED/SOW02 under way; no live charter/cutover.

Observed implementation gap:
- service/work_ledger_read.go only accepts chain, since, document, rulings.
- workledger/read_audit.go same four-method allowlist.
- QuerySummaries paginates all raw records; no lane/blocked/project selector exists.
- QueryPendingRulings verifies whole history, returns <=128 exact oldest-first Architect request locators at one immutable Git head.
- Review execution diagnostics are a different projection; do not claim they implement the work-ledger lane query.

Proposed bounded first slice:
- At one locked immutable Git head, retain original charter summary, current SOW summary/status, latest global record cursor, bounded learning summaries and exact open-ruling locators for the explicitly selected Scope.
- Full lane/reference-closure validation before returning any data, including corruption outside returned selection.
- Refactor existing pending-ruling snapshot helper to share the same head and disposable DB rather than two separately acquired query snapshots.
- Service lane selection must derive from admitted reader.Lane; caller cannot call another lane 'mine'. Explicit project/document reads may retain existing separately audited cross-lane behavior.
- Record claims/evidence remain attributed data. Never synthesize gate PASS, execution completion, current authority or next actor from arbitrary body text. Unknown next permitted actor must be explicit until runtime admission supplies proof.
- Responses bounded within MaxWireBytes and record count limits; stable resume cursor names exact last global record at returned snapshot.
- New queries require actual managed-peer socket tests (forgery/cross-organization/audit refusal/cancellation), offline clone, concurrent append snapshot coherence, history-corruption-outside-selection and raw-growth response-size tests.
- Boot-read completion additionally requires actual runtime boot consumer + scheduled distillation packages + source-following and measured bounds. Query alone is not cadence/doctrine completion.
- Do not mix this slice into the currently running dd56c28e gate. Keep qualified head immutable; new source on SECOND requires its own full receipt before publication.
