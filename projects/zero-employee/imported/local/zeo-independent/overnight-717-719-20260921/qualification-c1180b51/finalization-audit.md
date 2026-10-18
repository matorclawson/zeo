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
