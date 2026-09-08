---
sow: tmux-seat-identity-runtime
n: 34
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete all restoration implementation before elders review
---

# Restoration implementation completed and verified

Implementation is complete at runtime 9d1dd18427f5150d215e549008076657fca7c1b0,
following lifecycle commit 3a9ab1e and pane-target correction 0e6c0f6. Source is pushed.
PR95: https://github.com/rodriveracom/zero-employee/pull/95
Base remains accepted PR93 main 185e37fdc4c1b74bd9e8d889497fe791470d42c1.
All four required remote checks are SUCCESS at the exact head; independent review is
required. No elders review was requested before implementation and its tests finished.

Delivered: native process-incarnation absence, STOP_REQUESTED and RETIRED journaling,
explicit authenticated stop/recover, verified pane-only cleanup, permanent old nonce/ID
fencing and workspace reservation release; immutable two-seat restoration plans with
source/daemon checks; explicit additional workspaces and guarded tool selection;
deterministic worktree allocation with intent/receipt replay; proposal/review/integrate
grants; raw committed-blob body equality; REST commit-pinned review; merge-head match;
real rebase conflict continue/abort; provider/agent-context checks; read-only journal
compatibility; and the pinned zeo entry point alongside Git/gh. Existing admission and
organization cutover contracts remain the authority-bearing implementation.

Validation: recovery/20260907-runtime-outage/restoration-complete-verify-v2.log is full
green, Python 1156 passed and one existing skip, Go vet/race including four allocation
and eight retirement SIGKILL boundaries. restoration-complete-live-v1.log passes both
Master and Sparring real profile canaries at the exact source: additional-worktree
commit, pinned runtime entry, live input/reconnect, coordinator SIGKILL, server-loss
recovery, repeated stop and fresh reservation reuse. Both preserve Principal unchanged.
restoration-complete-launchd-v1.log passes actual macOS service install, owner fencing,
restart and idempotent stop. Logs and binary/source receipt are copied into the packet.

The live provider is a compiled deterministic probe, not an actual Claude model turn.
Claude login remains unconfirmed after the earlier failure; no blind retry occurred.
An explicitly authorized remote canary repository was not supplied. Therefore real
model execution, SSH/HTTPS push-fetch and review attribution/permissions, credential
access in the final desktop/launchd context, and accepted production cutover remain
external execution evidence. They are not mislabeled as green implementation tests.
The current Principal, unknown processes/worktrees and production bridge are preserved.

The full code/contract/testdata trees, changed baseline sources, diff, raw evidence,
requirements and decisions are packaged in projects/zero-employee/review-packets/
issue-602-restoration-complete-v1. New private instruments bind packet bytes to Git
commit/tree objects and prove source coverage offline. The final issue publication
will point to one flat downloadable Markdown file and its hash. Next actor reads this
SOW and the packet, handles elder defects if any, and performs credential/canary/cutover
checks at the approved checkpoint; do not repeat the accepted PR93 work or bootstrap
new Principal authority from console labels.
