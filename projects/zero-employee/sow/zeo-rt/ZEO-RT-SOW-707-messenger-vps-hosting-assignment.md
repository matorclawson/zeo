---
sow: zeo-rt
project: zero-employee
n: 707
rev: 1
supersedes: 706
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive via Architect msg-architect-20261017T020132Z-439795"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 59a4c26f040c20ca5d9687c20ba555f38b558d02
last_head_work_repo: 59a4c26f040c20ca5d9687c20ba555f38b558d02
status: HELD
lifecycle: DECISION-RECORD
done_when: "Messenger owner supplies its source SOW and reviewed hosting design, then reports authorized deployment and lossless mail cutover"
restaufwand: 5
restaufwand_unit: owner_design_council_order_deploy_and_cutover_stages
next_three_acts:
  - "Receive zeomessenger owner SOW path and VPS hosting design"
  - "After P0 692, schedule Runtime review and require Council design review before an operator order"
  - "Track authorized owner deployment and verified lossless mail cutover before Runtime deployment"
---

# Queued Messenger hosting assignment

Created: 2026-10-17. QUEUED coordination assignment ZEO-RT-SOW-707.
Owner: zeomessenger. Runtime coordinator: zeo-rt. Sole ACTIVE assignment of
zeo-rt remains P0 ZEO-RT-SOW-692; no deployment or new ACTIVE work starts here.
This record assigns and tracks the cross-seat delivery. The owner supplies its
own source SOW path and actual worktree before implementation; this coordination
record changes only the records repository.

Authority: Architect msg-architect-20261017T020132Z-439795 and exact
DECISION-vps-messenger-runtime-v1-2026-10-17.md,
sha256 dea0f944d1b2b5bba32865bbbf5909125475a2db81fe3693dde4ce268ecea218.
The decision is retained with checkpoint706 evidence. It supersedes earlier
informal messages, including a possible SSH-only store interface: the future
Runtime API is required. This Messenger delivery happens first.

Messenger names the new small Hetzner VPS plan, EU location, image and bootstrap
SSH key in its design. It is separate from the public token-holding Zeoconnect
server. Two isolated services have distinct Unix users, homes, stores, ports,
backups, release directories and deployment schedules. Messenger owns its
deployment verbs, release/readback and no-lost-mail migration/cutover/rollback.
All clients use messenger.zeo.ac; Runtime later uses runtime.zeo.ac. DNS is
Cloudflare DNS-only to the tailnet address. Service listeners and host firewall
are tailnet-only, exact device/tag/port ACLs, public inbound denied except any
explicitly reviewed UDP41641 choice. Bootstrap via console or temporary rule
with removal/readback; no enduring public SSH. Design names DNS credential
custody or the operator creating both records once. Each host has an independent
operator alert route when this VPS is unreachable. No operations seat now.

Capacity schedule: owner design preparation can proceed under its own SOW;
Runtime development, review and act capacity follows692. Council reviews design
before any act. VPS order goes to the operator only after Council approval.
Messenger deployment/cutover precedes708 Runtime deployment. Hardware capacity,
implementation effort and an execution date remain unknown until the owner
design and P0 completion; no host quota or new build slot is reserved here.

DELIVERY of this record is the assignment and ordering decision bound to its
filing commit. Actual VPS purchase, DNS/token/key/firewall/service/store change,
mail migration and cutover are NOT_RUN. No actual deployment acceptance.
