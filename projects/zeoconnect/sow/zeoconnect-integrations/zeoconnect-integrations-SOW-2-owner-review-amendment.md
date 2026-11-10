---
sow: zeoconnect-integrations
project: zeoconnect
rev: b
n: 2
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: a
requested_by: zeoconnect-integrations#1
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/inventory-20261017
last_host: Mac-mini.local
last_head_sow_repo: 313930d3b1f5beb92d7e516a5bd6e3d80a3cd44c
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
issue_first: true
restaufwand: 8
next_three_acts:
  - Read zmsg inbox for D2, council design verdict and Architect signature.
  - Refresh upstream and verify merged invocation-record behavior before connector work.
  - Coordinate the owner PR slot and implement only the approved Gmail slice.
ledger:
  - claim: owner-review-amendment-to-newsletter-first-design
    state: HELD
    commit: null
    check: Owner acceptance recorded; council design verdict and Architect signature remain required.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: owner review amendment

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for council design review; parent SOW remains ACTIVE.

Execution: AGENT. This adds the maintainer's latest dependency to the design in
`zeoconnect-integrations-SOW-1-newsletter-first-design.md`; all other scope,
acceptance criteria, connector order, ownership and policy holds remain as proposed
there. The prior record is preserved verbatim. This amendment is the chain tail.

Maintainer response `ans_3d5097b483c4de1c`, received after initial council routing,
accepts the boundaries and reports:

- #150 is ready, council-approved and awaiting signature. The subsequent order
  remains subject guard, create-organization, members, invocation-record. No new
  connector work is reserved. This is a mail status, not independently verified
  merged source or current GitHub state.
- Invocation recording exists on a maintainer branch: device-authenticated API
  calls are recorded before and after execution, and refresh is recorded in the
  token-rotation transaction. Connector operations should inherit the API layer's
  record. **This seat must not add a duplicate per-connector audit trail.**
- The HubSpot `scopes_unknown` documentation and sanitized real-response
  prerequisite comes through the Architect and ops. This seat does not collect
  real account evidence.

Design consequence: when the invocation-record branch merges, verify its exact
bytes and tests before the first connector PR. Use the existing API record and
Broker execution/observation journals for operation results and replay; do not
introduce another audit store, schema, event sink or per-connector logger.
If a connector exposes a genuine missing API recording case, report a focused
reproduction to the maintainer. This is an architectural dependency, not proof
that invocation recording is already available on the inventoried main.

The initial records push was
`matorclawson/org-zeroemployeeorg@313930d3b1f5beb92d7e516a5bd6e3d80a3cd44c`
on `records/zeoconnect-integrations`. Ledger submission
`msg-zeoconnect-integrations-integrations-sow1-council-design-v1-313930d`
contains the full initial design. Send the new head for D2 and ask that council
reads this amendment with the original; records eligibility, council design
approval and Architect signature are separate gates.

No source code, production configuration, provider account or database was
changed. No new tests were needed for this mail/design amendment. The surviving
371-pass fixture baseline remains evidence from step (1), not a fresh test run.
Both SOWs must pass self-lint and their adjacent SHA256SUMS before records push.

All decisions/ruling requests this session are filed in this SOW chain: yes.
