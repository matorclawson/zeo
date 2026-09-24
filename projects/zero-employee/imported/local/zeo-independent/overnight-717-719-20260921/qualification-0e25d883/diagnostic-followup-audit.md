Completion diagnostics follow-up, source1ab41468

Current evidence:
- internal/service/ruling_completion.go returns stage errors but retains no per-obligation diagnostic. supervisor_isolation.go logs an unresolved task only; a log line is not a durable lifecycle projection.
- organization.RulingDeliveryIDs preserves discoverability after question resolution, and finalization retains exact proof/receipt. Neither records why a particular source, endpoint, provider receipt or answer proof is held.
- internal/service/operator_runtime_observation.go exposes scoped OperatorFact values through the enrolled runtime.observe gateway and rejects more than512 facts or oversized text/JSON. It filters by exact project, so a project request's diagnostic must retain its original source project even though destination is @organization.
- internal/service/architect_visibility.go assembles shared facts; ci_observation.go demonstrates diagnostic safe action/next actor, retained timestamp/freshness and explicit evidence gaps. Ruling diagnostics should feed that same projection rather than introduce another authority or duplicate UI state.

Required diagnostic shape and discipline:
Persist an immutable observation binding the retained delivery ID, original request digest/question/scope, deterministic command ID when present, stage, fixed refusal code, observed controller generation and relevant receipt/proof digests. No raw provider body, prompt, credential, host path or arbitrary error string. Stage values should distinguish source provenance, destination admission, command/injection outcome, accepted receipt, answer provenance and finalization. State must distinguish pending observation, UNKNOWN dispatch outcome, HELD for contradictory evidence and completed finalization. A diagnostic is data, never execution or retry authority.

Serialization must preserve concurrent observations and exact replay without overwriting obligation evidence. Consecutive unchanged observations can deduplicate; recurrence after a different state must remain identifiable. A retained timestamp is not proof of current provider freshness. Capacity refusal must remain explicit and preserve records; truncating before a census or silently dropping failures is not acceptable. Obligation-aware archival remains necessary before claiming decades-scale retention.

Capture failures after the selected intent is independently identified, using its trusted original scope. Failures before a safe selector or during whole-inventory validation need an organization/source-level evidence gap instead of inventing a per-request attribution. On diagnostic-write failure, preserve the original error and surface the recording failure; do not proceed as if the observation persisted. A corrupted diagnostic must not grant permission or block independent immutable completion proof by being treated as authority.

Qualification:
- Identical observation retry, changed-stage transition, recurrence, concurrent writers, process death before/after durable intent/publication, private-directory/file aliases, malformed history and explicit capacity refusal.
- Restart/read-only projection with exact request/command/evidence/freshness/next actor; foreign enrolled project cannot see another project's data.
- Provider accepted COMMAND_COMPLETED but never called ledger.rule: retain original held ownership and diagnose missing answer provenance.
- ledger.rule committed but provider reply lost/UNKNOWN: retain ownership and diagnose provider reconciliation; never answer or inject again.
- Finalization interruption records a retained incomplete stage; exact recovery produces final evidence without a second answer or an extra ownership epoch.
- Per-obligation facts remain within existing runtime.observe response bounds; exhaustion is an evidence gap/refusal, not a partial success claim.

Controlled child fixture extension location:
internal/service/work_ledger_socket_test.go TestLedgerSocketProviderHelper sets automaticReceipt from actual dispatched prompt/turn, performs audited reads, then enters fixture.Rule loop and finish emits protocol receipt. Separate fixture modes can stop before ledger.rule while emitting the actual receipt, or complete the rule then withhold the protocol receipt. Do not seed synthetic accepted state for these integrated negative cases. Parent exerciseAutomaticRulingAnswer should assert pending/committed history, unchanged epoch1 ownership, one injection and persisted diagnostic after reopen. Existing positive tests only prove successful completion and pending/lost-injection refusal.
