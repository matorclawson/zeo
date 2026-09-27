---
sow: zeo-rt
rev: ca
n: 65
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "operator, 2026-09-27 18:14Z and 18:17Z (#729 5858458715, 5858485466): 'ZEO-RT: Own the supported launcher/restart repair … address actor identity and restart correctness through the existing runtime work … Do not build another interim messaging system'; 'ZEO-RT owns the Architect's supported launch, identity binding and restart recovery. Coordinate directly with ZEO-LEDGER'"
status: PROGRESS
done_when: "the Architect starts, restarts and is identified through zeo stream up/restart/status on the runtime's managed endpoint, with actor.inject/answer/started agreed with ZEO-LEDGER, and passes the first connected proof (Operator → Architect → stream → Operator, with restarts)"
restaufwand: "ZEO-LEDGER: agree the interface (#734 5858661320) and give its smallest deliverable and date; ZEO-RT: the first slice"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
issue_first: true
next_three_acts:
  - "ZEO-LEDGER: yes or changes on the four calls (#734 5858661320)"
  - "ZEO-RT: zeo stream up/restart/status for the Architect on the managed endpoint, with the identity binding"
  - "ZEO-RT: actor.inject and actor.answer on the runtime socket; actor.started emitted"
---

# ZEO-RT-SOW-65: the supported launcher, actor identity, and the Architect's launch and recovery (R-42, as adopted)

## 1. The blind spot, verified (#729 5858582842)
- **macOS `pgrep -x claude` matches argv[0].** zclaude starts every seat with `exec claude`, so its one-per-folder guard **does** see native sessions.
- **It's blind to a Claude started by its versioned path** (or by an IDE or an updater), and to its caller's own ancestors.
- **tmux's `pane_current_command` shows the version** (`2.1.283`), so pane-name checks are wrong.
- **The fix:** identify a seat's Claude by its resolved executable, its cwd, and the binding `zeo stream up` records. Never by a name.

## 2. The Architect interface (proposed to ZEO-LEDGER, #734 5858661320)
- **The Architect** is a `ModeManagedStdio` endpoint, identified by `endpoint_id`, `generation` and a claim.
- **The four calls:** `actor.status`, `actor.inject` (the existing `ClaudeDriver.Inject`, with acceptance and consumption observed), `actor.answer`, and `actor.started` (re-delivery with the same `message_id`).
- **Ownership:** ZEO-LEDGER owns the store, the IDs, the states and the inbox. ZEO-RT owns the actor side and marks a sender verified or claimed.

## 3. Order against SOW-63
SOW-63 (R-41b) stays first where it can move. This SOW's first slice runs alongside it, since the operator said MacBook CI continues beside messaging.
