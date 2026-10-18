# Issues 717 and 719 — overnight preparation checkpoint 12

PREPARED / UNQUALIFIED. No completion, activation or SHIPPED claim.
Repository: rodriveracom/zero-employee
Local branch: codex/ci-review-reliability-20260921 (not pushed)
Source head: a5d36b9ea21f98e39e03f842dcc0cb0ba3e6efdd
Exact patch baseline: fd81191ba7f92fd7e84e8aba94e95457f4cffcd7 (checkpoint 11)

717 C1 preparation now retains the host reservation through hold/drain operations.
New claims retain their creating process's kernel identity before owner publication.
Read-only inventory exposes creating_process_state, explicitly not current transport
ownership: a standalone profile transition can own later registration transport.

OpenTransport now retains a bounded session intent before SSH startup. Each SSH
child gets a launch intent before Start and a kernel identity record afterward.
Unresolved sessions and missing bindings cannot authorize startup replay. Normal
closure follows stopped guest/provider quiescence and owned-child Wait completion;
its terminal record binds the exact retained session and child evidence.

Explicit reconciliation can close a fully identified crashed tail only after
kernel absence of parent and all requested/bound children, fresh provider pause,
stopped guest/container/provider quiescence, repeated custody/evidence/absence
checks, and immutable terminal readback. Missing child binding remains UNKNOWN.
No owner adoption, launch retry or scheduling enable is conferred by this evidence.

Material remaining gaps: no independent supervisor/control channel; transport still
inherits Serve context and ordinary cleanup still stops guest service. Child
Start-to-binding crash remains unknown; gated startup is not implemented. Legacy
v1 custody cannot use the new transport startup path; reviewed legacy transition
migration is still required before activation. Owner removal before terminal
reconciliation record retains its existing crash gap. Real SSH/process-crash,
provider/workflow survival and full recovery success qualification are outstanding.

ALL added behavioral fixtures remain UNRUN. They include retained-intent refusal,
reservation concurrency, read-only inventory, ledger boundaries and owned process
witnesses; these are preparation, not passing-test or real-workflow evidence.
Current edits received gofmt/whitespace/static commit checks. Qualified installed
checker SHA256 54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1
ran release-fragment/no-python/test-host-safety at fc2e739 successfully, with 68
unchanged host-safety advisories. That predates later session/recovery changes and
does not qualify this packet's exact head. Candidate code was not compiled/run.

No new binary/profile/venue installed, source push, activation, deployment or live
worker/controller/provider mutation. Named qualification venue delegation remains
outstanding under ruling5754861521. Old ed1e4b96 request and ae10befc draft are stale.
Full717/719 scope remains active, including C1, operational acts, act9, PR132 App
attestation, GitHub review-publication bridge, orchestration/accounting and accepted
work-ledger program. This checkpoint does not narrow completion to prepared work.

## Current scope record

