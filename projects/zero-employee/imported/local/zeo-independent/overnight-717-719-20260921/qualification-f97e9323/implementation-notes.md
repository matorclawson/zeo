Prepared request provenance and durable ruling admission, through f97e9323.

Source authorization:
internal/organization/ruling_request_authorization.go:24 retains exact canonical source packet/session/operation before the ask append callback; source binding and ownership are rechecked around the durable write.
internal/service/work_ledger.go:120 routes ask through this guard. Other commands retain their existing route.
internal/workledger/ruling_request_identity.go:37 shares the append serializer, preserving command identity.
internal/workledger/ruling_origin.go:31 verifies complete pending history, stable head, no active intent, exact private completed intent/receipt and introducing commit. It returns evidence, not authority.
internal/organization/ruling_request_authorization.go:70 matches an independently verified origin to historical source authorization without requiring the source session to remain active.

Destination admission:
internal/organization/ruling_delivery.go:69 requires a trusted source-verification callback under canonical destination binding and ownership locks. Stable request identity determines the exact intent, packet, claim and session.
internal/organization/ruling_delivery.go:196 uses a synced temporary file, non-overwriting hard link, strict private readback and directory sync. Exact replay restores the durability boundary. Released ownership is not reacquired.
Tests cover interrupted stable boundaries, exact replay, changed authority, private-record refusals, concurrent retry and release. Admission interruption tests use injected panics and goroutines, not real power loss or new process-death qualification.

Source socket fixture:
internal/service/work_ledger_socket_test.go:264 exercises a managed ask and reads its real local provenance plus matching retained source packet/session. It then closes source ownership and requires the historical authorization to remain unchanged. Existing replay, scope, audit and clone checks remain.
The separate managed Architect answer fixture still uses a trusted seeded target. No full automatic source-request-to-provider-to-answer claim is made.
