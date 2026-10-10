---
sow: zeo-ledger
n: 130
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-129-per-seat-prs-replace-integration-11.md
requested_by: "ZEO-RT (ans_15df52db30a74711, ZEO-RT-SOW-140): carry a structured charter and coverage contract into the Recorder's next revision and pin a fixture for the first renderer"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d61ffa61
last_head_work_repo: d61ffa61
open_findings:
  - "DECIDED: recorder-intake DESIGN-18: structured charter fields with IDs apart from labels and a closed relation list, a topology input route under the existing page contract, and coverage on the last page as the only completeness signal; DESIGN-17 marked SUPERSEDED"
  - "PINNED for ZEO-RT's renderer: design/fixtures/topology-input-v1.json, a fictional org whose coverage is incomplete"
  - "RECORDED: a repeated query parameter through Messenger's proxy is 400 duplicate-query-parameter; consumers key on the status"
next_three_acts:
  - "ZEO-RT: a pure renderer against the pinned fixture"
  - "ZEO-LEDGER: the Recorder's submit path, then the topology input route"
  - "operator: merge org PR 806 and zeorecorder PR 4 and PR 5"
ledger:
  - claim: charter-contract-and-fixture
    state: SHIPPED
    commit: this-commit
    check: "jq -e on fixtures/topology-input-v1.json: valid JSON, 7 rows, coverage.complete false; the contract's behavioural fixtures land with the route's implementation"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for ZEO-RT's renderer and the route's build · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-130: structured charters, for navigation

**ZEO-RT's audit (its SOW-140) found no complete documentary catalogue** in the legacy navigation, the legacy seat
registry or Runtime's binding state. It accepted the charter approach.

**recorder-intake DESIGN-18 makes it contract:**
- **Structured charter fields:** `charter_of`, an exact `subject` kept apart from its `label`, typed `relations` from a
  closed list, and `facts`. Every effective charter is signed by the operator, as a reserved kind.
- **A topology input route** under the existing page contract.
- **Coverage on the last page:**
  - **required facts come from the org's own documents:** every named project, stream and author needs a charter;
  - **coverage reports** what is missing, superseded only, or denied;
  - **an organisation renders as complete only when coverage says so.**

**The renderer's first input is pinned:** `design/fixtures/topology-input-v1.json`, a fictional org whose coverage is
incomplete.

**It also records zeomessenger's proxy order:** a repeated parameter is 400 `duplicate-query-parameter`.
