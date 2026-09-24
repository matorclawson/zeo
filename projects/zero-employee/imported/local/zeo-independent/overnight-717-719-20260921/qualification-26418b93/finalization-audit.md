Completed-delivery finalization audit at c1180b51

Observed source:
- internal/service/ruling_delivery.go:116 selects only current pending questions. When an answer resolves a question, this path no longer visits the completed delivery to release ownership.
- internal/organization/ruling_delivery.go:75 verifies only the original retained epoch-1 claim. It deliberately refuses a released or later reopened claim.
- internal/organization/ownership.go:434 CloseSession gates the generic graceful release on current effect admission, then :382 transitionOwnership appends a superseding ownership record. Calling it based only on a provider's completed receipt would be insufficient for ruling finalization.
- internal/workledger/ruling_origin.go:31 requires the question to remain OPEN. It is suitable for dispatch admission, not for proving the completed answer after resolution.
- internal/workledger/ruling_append.go:183 reconstructs a complete two-record batch receipt from verified history, but requires the parent operation and exact request digest. A finalizer also needs independent retained local answer intent/provenance tying that batch to the dispatched destination session.

Required proof before release:
1. Exact retained lifecycle command and accepted provider receipt, with no unresolved dispatch or replacement of its endpoint/binding.
2. Independently verified original request and complete answer/closure pair, plus the local answer intent/receipt binding the exact target and admitted destination session. A resolved status, a terminal lane, or a model's assertion alone is insufficient.
3. Exact original packet/session and epoch-1 held claim. A successor claim, changed binding, later generic reopening or corrupt journal must remain untouched.
4. A durable finalization intent retaining the outcome identities and stable release timestamp before any ownership transition.
5. A durable, non-overwriting exact epoch-2 release and final receipt, with replay able to distinguish its own completed release from another actor's transition. No second provider call, answer append or ownership reacquisition during recovery.
6. An inventory that still finds completed obligations, independent of the pending-only query, and durable held/unknown diagnostics when any proof is absent.

Qualification needed: lost replies and process death around finalization intent, ownership record and final receipt; exact replay after each; conflicting successor ownership; changed binding; forged/missing answer provenance; accepted provider receipt with no ruling; ruling committed but provider outcome UNKNOWN; offline history without private authority; capacity failure. Native power loss remains separate.

This audit is not a finalizer implementation and authorizes no live owner operation. The full #717/#719 goal remains open.

Implementation path refined during the 26418b93 gate:
- First add a read-only completed-answer witness in workledger. Under the checkout lock, reject any active intent, validate the complete lane at a fixed head, locate the unique ruling for the exact original request/question, and derive its parent transaction operation from the record. Never accept an actor-supplied operation or receipt as sufficient proof.
- Decode the private v2 intent through decodeRulingIntent, verify its canonical bytes and payload grant, require payload.Session to equal runtime-session:<retained destination session>, compare both intent records with the indexed committed records, compare the retained batch receipt with batchReceiptFor and rulingReceiptFromHistory, and verify introducing commit parent equals intent.OldHead. This reader must make no append, recovery, active-intent clearing or ownership change. A fresh clone can expose the completed answer but cannot create private local provenance.
- ReadRulingRequestOrigin currently combines historical request provenance with a current-OPEN check. A completion verifier needs a separately named historical-origin reader, not an option accidentally weakening dispatch's OPEN requirement. Preserve existing dispatch API semantics and tests.
- Organization finalization must retain proof identities before epoch-2 release. The existing persistRulingRecord helper supplies complete-temp/fsync/non-overwriting-link/readback/directory-sync behavior; generic transitionOwnership is not an adequate durable finalization intent. Use binding-then-ownership-then-checkout order, with no provider call under these locks.
- A finalization receipt should bind exact destination delivery ID, lifecycle command and accepted receipt identity/digest, ruling batch receipt/introducing commit, old epoch-1 claim and exact epoch-2 release. Stable timestamp comes from the retained finalization intent. Existing epoch-2 bytes must match the intended release in full; any later head is a refusal, not replay success or reacquisition.
- Discover retained delivery intents independently of the pending-question query, with a bounded census and a cursor only for fairness. Terminal provider state without a verified complete answer, or a complete answer with UNKNOWN provider outcome, remains an explicit obligation. A capacity limit must report blocked inventory without deleting or skipping it.

Expected adversarial matrix: completed answer with no private intent/receipt; altered session/grant/command; two matching rulings; same pair in different commits; altered original request; active v1/v2 append; stale checkout identity; changed endpoint/binding/lease/incarnation; accepted actor receipt with no answer; answer with no accepted actor receipt; process exits after finalization intent/release/final receipt; preexisting different epoch-2 release; successor epoch3; exact repeated sweep after successful finalization. Full managed source-ask/Architect-answer/finalize fixture must leave one command, one injection, one ruling pair and exactly one released ownership successor.
