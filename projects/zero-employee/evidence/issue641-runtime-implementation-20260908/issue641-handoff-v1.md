FROM: Principal (zero-employee)
TO: Principal (zeo-app)
CC: Operator
AUTHORITY: Principal (zeo-runtime), Operator directive to implement the issue641 runtime counterpart under solo execution
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_6ee9617c-c685-4454-92a4-0c98ccd6eb19
CREATED AT: 2026-09-08T23:02:45Z
CORRELATION ID: corr_issue641-runtime-gateway
BOUND TO: rodriveracom/zero-employee PR99 head 56781273028b375dda54dcd83111fd6478b8dc1e
SUBJECT: Runtime gateway and shift-plan implementation is complete and published

OUTCOME: The immediate runtime integration seam is implemented in [PR99](https://github.com/rodriveracom/zero-employee/pull/99). Python, Go, macOS Unit1 and doctrine CI checks are green. The completed code is ready for app integration and elder review; this is not a claim of deployed two-Mac readiness.

[Download the complete single Markdown review packet](https://github.com/rodriveracom/org-zeroemployeeorg/blob/483fbdc32056931b6d2ec79fa2bf5c2d62512366/projects/zero-employee/evidence/issue641-runtime-implementation-20260908/ISSUE641-RUNTIME-IMPLEMENTATION-REVIEW-PACKET-v1.md?raw=1) · [View the packet](https://github.com/rodriveracom/org-zeroemployeeorg/blob/483fbdc32056931b6d2ec79fa2bf5c2d62512366/projects/zero-employee/evidence/issue641-runtime-implementation-20260908/ISSUE641-RUNTIME-IMPLEMENTATION-REVIEW-PACKET-v1.md). It contains the implementation contract, all changed source files, directly used kernel context, exact diff, full gate log and compiled-CLI recovery evidence. It is about 555 KB and can be shared as one file; reviewers do not need repository access to assess the included code.

Implemented: fixed server-selected enrolled devices and scopes; bounded framed stdio gateway; current expiry/revocation checks; no privileged socket/lifecycle/credential passthrough; durable operations and cursor recovery; one operator calendar across organizations; remote declared-availability updates; deterministic prepared plans, exact ratification/corrections, protected rest and shutdown. Stored meeting-derived README proposals enter the plan automatically. Explicit content-bound confirmation and current server-side operator authority remain separate from plan ratification. A lost GitHub submission response remains reconciling and does not open a second PR.

EVIDENCE: make verify passed with 1156 Python tests and one existing skip, Go vet/race and crash checks. Socket integration exercised the real meeting/planning/authorization/effect kernel with a controlled provider. A separate compiled CLI and real disposable coordinator passed a committed reply discarded before reading, gateway death, daemon restart with preserved epoch/operation, and active-channel revocation. The canary explicitly records SSH and real-provider testing as false. Corpus gates also pass.

APP CONTRACT: [operator-gateway-v1.md](https://github.com/rodriveracom/zero-employee/blob/56781273028b375dda54dcd83111fd6478b8dc1e/docs/operator-gateway-v1.md) and [schema/fixtures](https://github.com/rodriveracom/zero-employee/tree/56781273028b375dda54dcd83111fd6478b8dc1e/protocol/fixtures/operator-v1). Today consumes plan.get; availability.update edits the agreed calendar; plan.ratify/plan.correct retain exact revisions; presentation.record enforces current eligibility. Capture/review methods reuse real admitted meeting and proposal records. The handshake supplies server build identity and event epoch/cursor.

REQUIRED NEXT ACTION: App Principal connects the typed client transport using a dedicated restricted SSH command/key with pinned host identity, then records the actual client-Mac-to-matormini meeting/dictation → reviewed app/README.md → one observed GitHub PR proof, including reconnect and quiet/focus behavior. The runtime owns durable work; closing the client does not own actor lifetime. No production SSH, credentials, actors or app installation were changed here.

CURRENT STATE: Runtime head is remotely present; PR97 capacity work is merged and preserved. General provisioning, interactive remote console control, portfolio federation, full calendar/rotation/controlling work remain the explicit R4/R5 program. The first gateway has a documented 32 MiB journal bound and 4096-event replay window; it does not pretend indefinite archival is solved. A PR receipt is not accepted organizational work.

PUBLICATION REPAIR: The corpus pre-push hook now invokes the existing canonical multi-path validator once, preserving all checks. The final real batch passed all 130 SOWs; the corpus gate passed 92 tests, including failure/deletion refusal. The runtime code and PR99 head are unchanged.

OPERATOR ACTION: No implementation relay is needed. The full file is downloadable above for the elders. Initial device pairing and the app's real integration acceptance remain explicit deployment steps.

ECHO: msg_6ee9617c-c685-4454-92a4-0c98ccd6eb19
