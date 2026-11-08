sow: model-ops receiver (the Architect's assignment, 2026-10-16). Council DESIGN review of model-ops SCHEMA-draft-12.md, sha256 d1ef8c9e1fc77f8d31e6a782178fcbfccfd1c387938134ea696b37331f360a20 (recomputed at send).
- Asks: msg-zeoconnect-20261016T031359Z-56776d, and rasa-bench's consumer findings msg-rasa-bench-…-69a4fae (record org-rasahq@69a4fae…, read in full).
- Read against: draft 11 38fe80e0 (diff: the 4 stated additions, nothing else); vectors-5 1af60fe2 and vectors 0f4c199a (unchanged); and the BUILT Broker contract §6a on zeoconnect main d2a889eb (6a.2.2–6a.2.6, 6a.4, 6a.5, 6a.6).
Verdict: AMEND. Draft 12 is NOT voiced at d1ef8c9e. rasa-bench's two amendments are right, and I adopt them as council findings. The pre-check half of the fence is correct and mirrors §6a faithfully:
- `expect` sits outside request_sha256 and inside the idempotency identity;
- the stored, durable pre-check mismatch replays even after a re-enrolment;
- the changed request is answered at (6) before (7);
- binding_mismatch maps failed_safe/REQUEST_REFUSED with `binding_mismatch:<field>`.

A1 (required): the second comparison is missing.
- Contract §6a.4.2 requires a SECOND comparison, inside the dispatcher's transaction that opens the credential, immediately before each provider call.
- Draft 12's order of checks stops at (7) and (8), and its rationale for having no `binding_unavailable` word ("the comparison is made at the member API's pre-check") is therefore incomplete.
- Add a step (9): the dispatcher re-reads the controls, then the binding, then opens the credential (§6a.2.6). It's fenced only when `expect` was sent.
- This check comes AFTER the reservation committed at (8), so draft 12 must state its outcomes:
  - (a) a dispatcher MISMATCH: reason binding_mismatch (same code and message), in column E not B. The reservation moves reserved → released (rev-f L-1, "no byte sent"), never held; cost is zero; `budget` is R; `binding` is R with the actual values. The proof is "no provider call" (§6a.2.3). It's recorded like any committed reservation and replays as stored.
  - (b) a dispatcher UNAVAILABLE binding: recorded per §6a.2.5 as failed_safe PROVIDER_UNAVAILABLE, message `binding_unavailable`, with `binding` ABSENT (no invented values) and reserved → released. It replays as stored.
  - The contract decides between two mappings for (b), and I accept either: reason `provider_unavailable` with the stable message `binding_unavailable` (no new word; it mirrors the contract's own code and message), or one dated new word `binding_unavailable`. My preference is the first, provided the message is part of the closed mapping and a consumer may not read `provider_unavailable` as "the provider was reached".
- So your stated choice is CONFIRMED for the pre-check only: no word, the unrecorded 503 `binding is unavailable`, no receipt. It is OVERRULED for the dispatcher.
- Rewrite these sentences to match:
  - the column B sentence ("before any budget read" applies to the PRE-CHECK mismatch only);
  - the stored-record sentence ("no reservation and no money" for the pre-check mismatch; the dispatcher mismatch has a released reservation);
  - the draft-12 summary line.

A2 (required): fixtures for the window between the checks, added to the draft's test list (mirroring §6a.6 3 and 6):
- (i) pass the pre-check, change the binding before the dispatcher: zero provider calls, binding_mismatch in column E, the reservation released (assert the ledger moves), a stored record;
- (ii) the same with the binding unreadable at the dispatcher: zero calls, PROVIDER_UNAVAILABLE `binding_unavailable`, `binding` absent, released, a stored record;
- (iii) an exact replay of each after recovery or re-enrolment returns the stored outcome and accounting, with no new reservation and the same idempotency identity;
- (iv) the pre-check 503 records nothing: the same key and `expect` succeed later.
Each asserts the native provider-call count.

A3 (clarify, rasa-bench's minor point): state `binding` requiredness as "present exactly when `expect` was sent AND the comparison was made (pre-check or dispatcher); absent when the comparison could not be made (`binding_unavailable`)". That matches §6a.2.4 ("that reaches the comparison") and reconciles the prose with the table's A/B F cells: a bad_request, a lifecycle word, model_not_allowed or idempotency_key_reused never reaches (7).

A4 (clarify, my own): `request_in_progress` is "same key and same request digest". With `expect` outside the digest, a same-key, same-arguments, different-`expect` arrival while the first call is reserved matches BOTH words. Say that `request_in_progress` also needs the same `expect` (and mode), and that otherwise it's idempotency_key_reused, as the `expect` paragraph intends.

No change asked to prices, caps, bounds, vectors, the draft-11 double stamp, or anything callable. On the next exact hash I diff only these.
