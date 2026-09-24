#717/#719 checkpoint: durable source request authorization and prepared Architect admission.

PR https://github.com/rodriveracom/zero-employee/pull/138 is the implementation checkpoint. This packet covers exact head f97e9323a68579c8c4ede58669d82591f48aeeea, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

The managed ask route now retains its exact canonical source packet, session and command identity before appending the request. Completed local provenance verifies the original record against its private intent, receipt and introducing commit. Historical source authorization remains readable after its source session closes; an incomplete append or a fresh clone lacking private evidence cannot supply dispatch authority.

A separate trusted Architect admission primitive durably retains intent, exact packet, epoch-1 claim and session. Exact replay preserves identity and timestamps. Released or handed-over ownership is never silently reacquired; changed binding, source guard or unsafe record refuses. This is admission preparation, not automatic provider delivery.

New tests exercise admission interruption at stable boundaries, concurrent retry/release, source authorization before append, lost-reply replay and authority/storage refusals. The actual managed ask socket fixture reads its completed origin and canonical source authorization, closes source ownership, then verifies unchanged historical admission. Admission interruption fixtures use panics/goroutines; they do not establish power-loss recovery.

The first admission gate failed on the new fixture's private/canonical temporary-root requirements. Only the fixture was corrected; production checks were retained. The corrected f9dac155 gate passed, and its separate receipt is retained as historical evidence. Only the fresh f97e9323 receipt qualifies the additional source-authorization integration.

The packet includes a line-cited dispatch audit: IssueArchitectMessage's deduplication alone does not validate ruling authority at dispatch. Automatic delivery still needs bounded admitted source inventory, dispatch-time authorization, retained UNKNOWN outcomes, restart sweep and one-injection end-to-end evidence.
