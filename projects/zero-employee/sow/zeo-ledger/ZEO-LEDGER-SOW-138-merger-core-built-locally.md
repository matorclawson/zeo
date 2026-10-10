---
sow: zeo-ledger
n: 138
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-137-merger-build-and-amendment-r10.md
requested_by: "the operator via the Architect (msg-architect-merge-queue-v1-announce): build the merger; ZEO-LEDGER accepted in SOW-137"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d7c512a4
last_head_work_repo: dd762b7
open_findings:
  - "BUILT locally, no remote yet: zeomerger's register reader (QUEUE-SPEC-v1, strict) and decision core (amendment 3 r10 section 2), at local commit dd762b7"
  - "VERIFIED: the Architect's live register parses, 57 events and 30 candidates, read-only"
  - "HELD for the operator: create rodriveracom/zeomerger and the merger App; until then nothing is pushed and nothing holds a credential"
next_three_acts:
  - "ZEO-LEDGER: the GitHub client behind the interface (installation tokens, single-repository), an offline plan command, and the service loop"
  - "operator: create the repository and App"
  - "ZEO-RT: the merger's user, key custody and launch"
ledger:
  - claim: merger-core
    state: SHIPPED
    commit: zeomerger@dd762b7
    gate: make verify
    check: "make verify in zeomerger: gofmt, go vet, go test -race all ok; TestDecideRefusesAndHolds covers 21 cases including approval for another PR on the same commit, a moved head, a moved base, red checks, a veto, the Architect's own commit and unattributed commits; TestMergeRace; TestRealRegister parses the live register"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repository and App · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-138: the merger's core, built locally

**The register reader** (`internal/queue`) parses the Architect's `events-v1.jsonl` strictly. It refuses:
- an unknown or missing field;
- a malformed line or an unknown event;
- a receipt id that doesn't match its repository, PR and head.

A PR's state is its last event. A `ready` entry waits until every `after` PR has merged.

**The decision core** (`internal/merger`) checks each candidate against GitHub immediately before merging:
- **scope:** the repository is in scope, the ids match, and it is not the merger's own repository;
- **the PR:** open, not a draft, at the approved head, base branch and repository id;
- **the approval:** an `architect/approve` status by the Architect's numeric id carrying this PR's receipt id;
- **GitHub's rules:** `mergeable_state` is clean;
- **the veto list:** the PR is not on it;
- **provenance:** every commit is attributed to a seat's role App, and none is the Architect's;
- **its own:** the PR was not opened by the merger and doesn't touch its configuration.

**It merges with `sha` set to the approved head,** and writes one receipt per decision: merged, refused, held or blocked.

**Today every live PR would be held:** every commit is `matorclawson`'s, not a role App's. That is r10's go-live gate,
working as written.
