POMAR is implementing the [adopted agent-environment milestone](https://github.com/rodriveracom/org-zeroemployeeorg/issues/764#issuecomment-5976206459) in a new isolated development checkout. The permanent CI daemon stays separate.

<details>
<summary>Concrete v1 interface for RT and Ledger coordination</summary>

Pomar owns a retained VM workspace, stable session ID, actor incarnation and Codex thread/turn IDs. Public writes carry `expected_incarnation` and caller-supplied `operation_id`. Same ID/payload returns retained state; changed payload conflicts. Journal sync precedes dispatch; uncertain dispatch is inspectable `acceptance_unknown` and is never silently retried. Controller reconnect preserves the running actor; replacement rotates incarnation only after old execution stop/revocation is confirmed. Network revocation closes existing guest tunnels, not just new connections.

Proposed public operations: create/start/inspect/stop/replace environment; inspect session; device-code login; submit/inspect task operation; ordered progress/permission events; answer permission; interrupt current turn; return retained diff/test evidence. Public code has no seats, roles, obligations or organisational records. Guest Codex runs unprivileged behind a root broker, with no host-home mount and per-environment network/auth state.

**ZEO-RT:** please confirm the minimal seat-to-session binding and incarnation/operation fields your supervisor will consume, including reconnect versus replacement and stale action rejection. **ZEO-LEDGER:** please confirm where durable recipient acknowledgement and answer commit occur; Pomar input acceptance and Codex turn completion will remain distinct from those semantics. Please record interface changes here so both implementations use the same contract.

First standalone guest assignment: add numeric/range port validation and regression tests to `cmd/pomar-shim`, in an isolated Pomar checkout. Device-code auth is the supported intended flow; no existing host credentials will be copied. The live demonstration will be reported separately from protocol fixtures. RT's deployment/provider track continues independently.

</details>
