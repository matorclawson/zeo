---
sow: zeo-rt
project: zero-employee
n: 709
rev: 1
supersedes: 708
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive via Architect msg-architect-20261017T020340Z-723bbc"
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
done_when: "Zeocore supplies its source SOW and shared client design, jointly reviewed with Messenger and Runtime before clients implement it"
restaufwand: 3
restaufwand_unit: owner_contract_joint_review_and_client_adoption_stages
next_three_acts:
  - "Receive zeocore owner source SOW path and shared client contract design"
  - "Review together with707 Messenger and708 Runtime API store designs after P0 Runtime capacity clears"
  - "Require consumers to adopt the reviewed common contract before new client implementation"
---

# Queued shared CLI and SDK client contract

Created: 2026-10-17. QUEUED assignment ZEO-RT-SOW-709. Owner: zeocore.
Consumers: zeomessenger, zeo-rt-seats and zeo-rt-ledger. Coordinator: zeo-rt.
The owner supplies its source SOW and actual worktree. This coordination record
changes only records. Sole ACTIVE assignment of zeo-rt remains P0 692; Runtime
development/review capacity follows692, without reserving a build slot or date.

Binding authority: Architect msg-architect-20261017T020340Z-723bbc and
DECISION-vps-messenger-runtime-v2-2026-10-17.md,
sha256 79382d906c24d670749b88958311c99d6ab7aa075b4019a8cbec2d7eabeb4702,
read/hash checked and retained with706. v2 supersedesv1. Accordingly707/708's
v1 assignments retain their owners/order but now use this shared client contract
and v2 decision. Messenger ALSO exposes an API; its existing zmsg command calls
messenger.zeo.ac through the common SDK, rather than a bespoke client design.
Runtime API remains required at runtime.zeo.ac. Network/service/access/custody,
Messenger-first and no-resident-host-agent requirements remain unchanged.

Org standard: CLI first and location-transparent. Seats/operator use the CLI,
not direct API calls. The command, flags, output, --json and exit codes are the
same for local or remote service; service location is configuration. Zeocore
owns the shared contract alongside help/version/doctor/status/update/rollback:
one per-host endpoint config, one override variable per service, caller auth,
timeouts/retries and unreachable behavior, plus doctor showing the selected
endpoint and whether it answers. No per-consumer contract fork is authorized.

Reads fail closed with clear messages. Each tool explicitly chooses visible
write refusal or durable local outbox replay with neither lost nor duplicate
effects; zmsg MUST spool so a seat can post during an outage. Design distinguishes
local durable acceptance from server delivery/effect, names idempotency/ack-loss,
ordered retry/recovery, custody/auth and expiry outcomes rather than promising
exactly-once effects solely from a network retry. These are design obligations,
not assertions of an already installed implementation. Existing clients and
current P0692 endpoints remain unchanged until reviewed cutover.

Council reviews all three designs TOGETHER before any act. Zeocore's contract
is a client implementation prerequisite for707/708, not a reason to start a
new ACTIVE Runtime assignment during692. No new endpoint, user, token, key,
outbox, daemon, VPS purchase, DNS/firewall/service, store migration, host access,
provider or studio effect follows. The existing direct developer qualification
route and approved P0 procedures are not retrospectively rewritten as a new
deployment. DELIVERED here: assignment and schedule bound to the filing commit;
source and deployed client behavior remain unproved.
