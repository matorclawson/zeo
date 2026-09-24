Remaining ledger query/projection work, inspected2026-09-22.

Authoritative requirements retained in issue719-current.json and earlier ledger-requirements.json (comment5745116008). A8 also requires the complete runtime review/CI lifecycle projection, not merely a ledger snapshot. ledger.lane does not substitute for that state machine, blocked-work discovery, or a runtime boot consumer.

Useful existing source:
- command.go218–253: work_ledger_event_body carries PrefixBytes and SuffixDigest; commandBodyPrefix verifies a fixed suffix marker and digest. replaceCommandEvent retains original prose and replaces only the prior machine event suffix.
- StateCommand event contains verb plus strict JSON params(status,reason,evidence). Historical events remain in immutable predecessor SOW records.
- record.go validates this boundary both building and reading. Therefore a typed state-reason reader can extract the verified suffix instead of searching arbitrary prose.
- A missing marker on imported/legacy SOW is not proof of a missing reason or authority. It must remain explicitly unknown with a document locator.
- Envelope.Seat/RecordedAt names record attribution, not current permission. Continuous HELD/BLOCKED history must be traced past later claim/bind snapshots and unrelated message/learning events to avoid changing who/since incorrectly.
- QueryLane currently selects one exact admitted scope. Organization-wide blocked inventory needs its own bounded, authorized scope discovery and pagination; caller-selected names must not be mistaken for admitted scopes.
- Next actor/action requires current runtime policy/admission facts. Arbitrary SOW prose or a requested_from field cannot grant authority.
- service/ci_observation.go already projects configured, pinned retained controller observations with explicit provider_freshness=not_observed and diagnostic next actor. Keep lifecycle stage facts distinct; do not merge this with seat claims into invented approval.
- Future project/blocked tests must include same-state binds, HELD→PROGRESS→HELD reset, transition reason vs forged charter prose, foreign/unadmitted scope, stale runtime facts, history corruption outside selection, exact SHA evidence vs attributed check text, and CLI/UI sharing one response model.

No new project/blocked source changed this turn. Source9dddc208 remains under qualification. Its EARLY TestLearning|TestLaneQuery22.709s and actualsocket7.858s passed; full gate not yet terminal.
