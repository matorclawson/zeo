Dispatch integration audit at f97e9323, 2026-09-21. Findings below are source observations, not provider execution evidence.

1. internal/lifecycle/operator_observation.go:229 IssueArchitectMessage derives a stable command ID and reads an existing exact message without ticking or reinjecting. New admission resolves the organization Architect and refuses unresolved previous commands. It does not admit or verify a ruling packet/session. Supplying a ruling ID as AuthorityRef alone cannot establish request authority.

2. internal/lifecycle/controller.go:265 issueLocked verifies endpoint, production admission, capsule, mode, command and existing evidence-delivery authorization before recording a command. internal/lifecycle/controller.go:369 tickCommand revalidates evidence authorization and binding before dispatch. A ruling-specific authority verifier must cover both boundaries and retained replay, not merely the initial source handler.

3. internal/lifecycle/evidence_delivery.go:99 QueueEvidenceDeliveries is an existing durable coordinator hook for a distinct evidence outbox. It is not a ruling inventory. New ruling work must preserve obligations independently of source-provider lifetime and avoid blocking unrelated seats.

4. internal/service/work_ledger_config.go:33 installs up to 32 private pinned organization Git stores; it does not configure historical source binding roots, lane inventory or the destination journal. internal/lifecycle/store.go:105 Endpoints loads the current endpoint inventory without a hard row limit. A bounded ruling sweep cannot claim bounded work merely by calling this method and truncating its result afterward.

5. internal/workledger/ruling_origin.go:31 plus internal/organization/ruling_request_authorization.go:70 can establish exact completed locally authorized requests when the runtime independently selects the correct configured source journal. A caller-supplied root or origin struct is not that selection. Source-session closure must not erase a previously admitted pending obligation. Clone/restore lacking private evidence must remain explicitly held until a separate recovery policy exists.

6. internal/organization/ruling_delivery.go:69 is destination admission only. It takes binding then ownership locks and calls the source guard while held. The eventual integration must preserve lock ordering and avoid invoking a provider while those locks or the checkout lock are held. Releasing them before provider invocation requires a separately retained dispatch admission and effect-boundary revalidation; a one-time callback is insufficient.

Next end-to-end acceptance remains: real managed source ask; exact retained source admission and committed origin; deterministic destination packet/session; one durable lifecycle command; independent provider readback; actual Architect rule; unchanged original request/answer linkage. Lost reply, restart, endpoint replacement, released destination ownership and unresolved prior dispatch must produce retained evidence without a second injection or silently reacquired ownership.

No source mutation or runtime activation was performed for this audit.
