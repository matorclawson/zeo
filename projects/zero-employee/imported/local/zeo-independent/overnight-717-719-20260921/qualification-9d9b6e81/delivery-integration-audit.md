Automatic ruling delivery: source audit and required next implementation

Current production ledger.ask ends after the admitted append and returns its
receipt (internal/service/work_ledger.go). It does not queue provider work.
The request itself is durable committed data and can serve as the recovery source;
adding a transient notification after append would leave a crash gap.

IssueArchitectMessage (internal/lifecycle/operator_observation.go:229) already
binds a stable message ID to one coordination command and reads the retained
status on exact retry. It resolves the canonical organization Architect and
refuses unresolved prior commands. However, it does not admit a work packet or
open a DeliverySession. Calling it alone cannot make ledger.rule usable: the
answer handler requires a canonical session with the exact ruling grant.

organization.Store.AdmitPacket/OpenSession (internal/organization/work.go:156,
166) validate canonical binding and retained packet identity; OpenSession claims
ownership. WithBoundWorkLedgerRulingSession requires the v2 @organization
Architect plus an exact record/question grant. Automatic request delivery must
preserve these admission/ownership checks, not turn a caller locator or an
operator coordination message into authority.

Required implementation path:
1. Bounded, complete-history-validated pending-request projection at a fixed Git
   snapshot. Identify the original request that introduced each unchanged OPEN
   question; unrelated later requests carrying the row must not reissue it.
   Corrupt/missing references, changed questions and terminal SOWs refuse or are
   explicitly ineligible. A question/citation is data, not answer authority.
2. Runtime-owned exact request/question dispatch identity and immutable intent.
   Bind organization record repository, canonical Architect binding/session,
   admission policy, packet, ownership and rendered bounded source references.
   Keep credentials and operator commands out of provider payloads.
3. Idempotent packet/session admission with crash recovery across each retained
   step. Rebind/recovery must be explicit and must not silently abandon held or
   UNKNOWN ownership. Current cross-binding administrative recovery is unfinished.
4. Dispatch through retained lifecycle command semantics. Exact retries observe
   the original result; UNKNOWN never repeats provider injection. Restart sweeps
   discover committed requests without requiring the initiating socket to live.
5. Actual project-helper ask -> runtime dispatch -> managed Architect answer
   integration fixture, including dropped reply/restart, duplicate scan, changed
   binding, resolved target, occupied Architect and foreign organization. Prove
   one answer transaction and one provider submission where acknowledgment is
   lost; retain unknown outcomes. The current socket fixture seeds its request
   directly and therefore does not prove this path.

No activation or live provider work was performed for this audit. Full #717/#719
scope and the existing operational authority boundaries remain unchanged.
