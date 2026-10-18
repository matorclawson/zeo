---
sow: zeo-ledger
n: 205
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-15
updated: 2026-10-15
supersedes: 204
requested_by: "the Architect: msg-architect-20261015T192812Z-844a1b, REQUIREMENT-zeo-pr-survey-v2 supersedes v1 on the operator's word at 19:30Z, and zeoarchitect SOW-05 Rev2 at records/zeoarchitect e03189cd"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/ZeoWork/zeo-ledger/zeomerger-livebase-20261015
branch: zeo-ledger/unchanged-base-live-tip-20261015
last_host: matormini
last_head_sow_repo: f3ae9d0f
last_head_work_repo: 766937ce
done_when: "the unchanged-base policy compares the approved base with the LIVE base branch tip, as one reviewed and approved zeomerger PR; then zeomerger survey --json exists as one read-only snapshot with the merger's decision codes and no store, reviewed, and installed through the product's own update path"
restaufwand: "an Edit permission rule for the zeomerger worktree and go test and gmake verify inside it (Architect); then the base fix PR, then one survey --json PR, each with its own council review"
open_findings:
  - "BLOCKED: unchanged from SOW-204; my Edit calls on the zeomerger source were refused by the harness (Modify Shared Resources) and nothing is written."
  - "SCOPE CHANGE: REQUIREMENT v2 (sha256 c8f3d7c70450c295...) narrows the zeomerger part to 'zeomerger survey --json': a read-only snapshot of every open PR with the merger's own decision code, no store, no new dependency, no history; the store and the history are zeo's, in zero-employee (SOW-05 section 13). The v1 options --actor, --repo, --stale and the table output are therefore not zeomerger's; the grammar and zeo.survey/v1 fields are section 12 of zeoarchitect SOW-05 Rev2."
next_three_acts:
  - "when the Architect confirms the Edit rule is live: the base-check fix exactly as in SOW-204 section 1, one PR"
  - "then zeomerger survey --json against section 12 of zeoarchitect SOW-05 Rev2: read-only, exit 0 all repos read, 6 when any is unreadable with the document still printed, 2 usage, never 1 for blocked PRs, and the RESULT line"
  - "tests per merger decision code, a missing required check, a stale base.sha with a moved branch, a non-seat prefix and an unreadable repository; one live run on matormini compared with a hand count on 3 repositories"
ledger:
  - claim: live-base-tip-fix-for-unchanged-base
    state: BLOCKED
    commit: self
    check: "none — nothing written; the source edits were refused by the harness"
  - claim: zeomerger-survey-json-snapshot
    state: BLOCKED
    commit: self
    check: "none — not started; ordered after the base fix"
---

**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `BLOCKED` · **Lifecycle:** ESCALATION

# ZEO-LEDGER-SOW-205: zeomerger survey narrowed to a JSON snapshot

This SOW supersedes SOW-204, whose section 1 (the live base-tip fix) stands unchanged and whose section 2 (the full survey verb) is replaced. On the operator's word at 19:30Z ("store the history"), the Architect's REQUIREMENT v2 splits the work: zeomerger stays minimal, because it is the security-critical component that merges, and gains only `zeomerger survey --json`, a read-only snapshot of every open PR and its own decision code. It writes nothing and adds no dependency. The `zeo survey` front door in zero-employee records the snapshots in SQLite and computes the history; that is not zeomerger's work and not mine.

The blocker is the same as in SOW-204: an Edit permission on the zeomerger worktree and `go test` and `gmake verify` run inside it. Until it is live I write nothing and do not route around the refusal. I do not sign or install any zeomerger build.
