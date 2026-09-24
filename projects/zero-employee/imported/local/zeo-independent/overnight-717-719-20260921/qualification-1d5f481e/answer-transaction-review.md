Answer transaction review — design notes, not implemented or qualified

Observed current constraints:
- appendIntent v1 retains one Record, one immutable operation intent and active slot.
- commitRecord creates one deterministic tree/commit, CASes once, materializes one
  file and reconciles the exact old/current index before completing its receipt.
- lane index UNIQUE(operation), scanLane(operation) returns one record, and
  VerifyRecordLink forbids adjacent identical operation IDs.
- corpus rulingFileRE accepts RULING-<three digits>-. Existing relation validation
  requires requested_by stream#n, resolves stream#n#question, and a latest SOW
  resolved_by citation. A ruling plus request closure therefore spans two records.
- existing authoring nextRuling scans working trees and fetches remote refs; it must
  not be called inside the isolated no-network Git writer. Runtime allocation must
  use committed configured-ref evidence under its checkout lock, with collision
  refusal and an explicit namespace bound (no accidental four-digit schema change).

Required implementation direction:
1. Preserve v1 serialized intents, envelopes, receipts and replay. Add a closed
   batch-intent/receipt version for the coupled answer and SOW closure, sharing the
   same active slot and lock. Unknown or mixed intents refuse; no implicit rewrite.
2. Give both records explicit operation-part identity (or an equally unambiguous
   modeled operation linkage). Do not simply remove UNIQUE(operation) or duplicate
   the same ID without validating exact part count, ordering, request hash and
   attribution. Existing single-record replay must not mistake a batch part for
   completion. Validate complete batch membership before any page is returned.
3. One private Git index, one deterministic commit, one compare-and-swap for both
   immutable blobs. Retained intent fixes allocation, timestamps, bodies and hashes.
   No re-running ruling selection after interrupted effects. Materialization may
   be partial; exact recovery completes only matching bytes and preserves unrelated
   index/ref changes. Final receipt/active-slot clearing follow both records.
4. Ruling uses existing frontmatter/relationship shape and a recognizable RULING
   filename, while retaining content-addressed identity and target request pointer.
   Its location must be included in lane indexing explicitly; current index scans
   only the target stream's SOW/EVENT directory. Imported legacy files must not be
   silently reclassified as runtime-authorized records.
5. Exact Architect grant supplies target lane/request digest/question. Writer
   resolves actual request kind and OPEN question, verifies current question remains
   unresolved and unchanged, and closes only that obligation. Existing request and
   evidence stay immutable. Preserve other questions, claims and charter prose.
6. Service ledger.rule must use the separate organization-scoped grant callback;
   normal project grants containing the verb rule must not authorize answers. The
   canonical managed-peer/provider/endpoint guards remain held and rechecked.
7. Test actual process exits before/after the single Git CAS and between individual
   file materializations, after receipt and before active clearing; exact replay,
   conflicting second answers, concurrent requests/answers, stale target and grant,
   foreign index/ref preservation, fresh clone reconstruction and real managed
   Architect socket admission. No claim of native execution or power-loss proof.

Do this after current integrated e5f75e4f qualification/publication checkpoint.
