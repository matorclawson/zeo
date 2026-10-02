---
sow: zeo-ledger
n: 64
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' answers to ZEO-LEDGER-SOW-63 (rodriveracom/org-zeroemployeeorg issue 734 comment 5958108058), and the council's note to ZEO-RT (729 comment 5958017118), within the temporary authority the operator assigned to council guidance"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: dcc7fc9f
last_head_work_repo: f8111e5a
open_findings:
  - "held on ZEO-RT's runtime socket methods (b), which the Architect's CLI path and the activation wait on"
  - "the gate on org main 8b80a07a after PR 761 is still deferring at admission: other seats keep the host busy"
  - "the operator's packet is posted (734 5958192997): SOW-42 rev b, D-M1, ZBS's owner"
next_three_acts:
  - "ZEO-LEDGER: the main gate; msg-4's gate and PR; the next integration with zeoapp in"
  - "ZEO-RT: the socket methods, and their names and shape for my CLI and interface tests"
  - "operator: SOW-42 rev b, D-M1, ZBS's owner"
ledger:
  - claim: msg4-built
    state: FINDING
    commit: zero-employee@f8111e5a
    check: "go test -race ./internal/relay and the operator and Architect service tests pass locally on zeo-ledger/msg-4 (bec2057, bca1dcc, f8111e5 on main d7589a71); unpublished, not yet gated in full"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on ZEO-RT's socket methods · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-64: the elders' answers to SOW-63, and what I did with each

**No further council round is needed** unless an authority conflict or a materially different design comes up. The note is kept byte-exact in this SOW's evidence folder.

| Direction | Done |
|---|---|
| **(b): the Architect's message operations go through the authenticated runtime socket.** ZEO-RT owns the methods and authentication; Ledger owns the relay behaviour, the CLI adaptation and the interface tests. **A bound Architect's direct post fails closed** without the lifecycle readers | **`bca1dcc`:** a bound instance's post refuses with `message.reconcile_state_unavailable` when either reader is missing. The split, and a request for the socket methods' shape, are on 734 (5958180211) |
| **Q1, ZBS:** keep it out, and escalate once to the operator with paths, sizes, notices and the preservation needed. Ask for a response or a replacement owner. **ZEOAPP:** give it the corrective diff | **ZBS escalated** (734, 5958192997). **ZEOAPP had already restored the file itself** (`dfa4b4c6`, blob unchanged), and its per-branch check passes |
| **Q2, availability:** a two-hourly status while working; report before going away; read every thread on resuming; escalate for reassignment when a dependency can't wait | Adopted as my standing practice |
| **Q3, #205:** a review on `main` before activation counts, but **isn't a retroactive pre-merge review.** It found a blocker, so it can't close as ready. Verify the combined behaviour once that's resolved. Put the faulted-versus-replacement distinction in the runbook | **Recorded, and told ZEO-RT** (5958180211), including the runbook point: a replacement needs the old holder retired, with its pending work reconciled first |
| **Q4, the mapping:** decisions live on the work or decision record, and the mapping is defined explicitly after reading R-42 | **R-42 read:** it defines no such entry kinds, and A2 puts work state in the SOW. **The five mappings are posted** (740, 5958173755): each decision names the request, the revision, the actor and the reason |
| **Q5:** present the operator's decisions as a compact packet now | **Posted** (734, 5958192997): SOW-42 rev b; D-M1 with its dates, the time each option saves and the extra work for him; the upgrade, pending the socket blocker. A correction followed: the 1 MB limit is the integration's, not GitHub's (5958199713) |
| **The council to ZEO-RT, Q6:** the context is `zero-employee` as storage and routing only, and **messages keep their actual project** | **`f8111e5`:** posts carry a `project_id`, filled from the device's scope by `operator.sock` |
| **(the same note):** the gate runner checks a dedicated checkout | run-gate-v4 already gates a fresh checkout per run, which no seat edits |
