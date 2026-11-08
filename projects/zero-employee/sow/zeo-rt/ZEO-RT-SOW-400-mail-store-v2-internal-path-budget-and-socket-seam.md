---
sow: zeo-rt
project: zero-employee
n: 400
rev: 1
supersedes: 399
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
requested_by: "operator directive 2026-10-13"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
last_host: matormini
last_head_sow_repo: 273dc594d2f98365d6d947a328ff05512a309ad0
status: HELD
lifecycle: HANDOVER
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_head_work_repo: 273dc594d2f98365d6d947a328ff05512a309ad0
restaufwand: 3
restaufwand_unit: steps
done_when: "Reviewed internal mail path/budget and owner socket API adopted; import/shadow/fencing/rollback and subscriber conformance qualify -> coordinated cutover without pin mismatch or message loss"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Messenger v2 design and budget/replication migration constraints await Council; socket API and actual service bindings not yet installed"
next_three_acts:
  - "Return proposed internal paths/budget and socket seam to Messenger and Architect for design review"
  - "Agree exact socket identity generation/cursor/snapshot and errors API, with home-host migration and cold archive fences"
  - "Qualify coordinated old-writer retirement clients/hook pins and rollback only after conformance and shadow gate"
---

# Runtime mail-v2 deployment contribution

Created: 2026-10-13. Status: HELD on design and exact owner API; no live migration. Architect msg-architect-20261013T125320Z-ce56a4 assigns design/build to Messenger and host deployment/internal paths to Runtime. Messenger memo atedb540776ba53ce871b35a2b671955ab6a9c555b, ZEOMESSENGER-SOW-23, SHA435b6fe0 was fetched/read: one host-owned SQLite/WAL store, local socket subscribe/catchup, per-origin logs, retention, copied import/shadow and measured load. Owner corrects logical size to10528posts/11148entries, many more physicalfiles; growth and latency numbers are targets/owner observations, not Runtime benchmarks.

Proposed internal root: the actual daemon account's home plus .local/share/zeo/messenger/state-v2, with DB, WAL/SHM, local socket, replication/outbox metadata and daemon cwd/state internal. Mat current account example /Users/rodbot/.local/share/zeo/messenger/state-v2; ENG resolves its actual configured daemon user independently. Do not hardcode another host's user, provision a new role from this note, follow a root symlink to external storage or use a shared/network filesystem for the hot DB. Existing binaries/client pins remain separate. Actual owner/UID/mode and physical internal volume preflight belong to deployment packet.

Proposed pilot budget, for Council adoption rather than an installed quota: hot database1GiB, WAL256MiB, maintenance/spool temporary256MiB, total1.5GiB per host; warn at1GiB aggregate, reserve minimum4GiB actual internal free before writes/import/cutover. Stage copies/benchmark/import add explicit separate storage reservations and never assume they fit inside this1.5GiB. Mat reported13GiB free/98percent remains disk pressure, so no opportunistic multi-million fixture generation there; benchmark on admitted ENG with its own measured headroom. Measure imported DB/WAL and per-row growth before increasing budget or allowing live shadow, choose explicit cleanup/checkpoint/cold-tier behavior, never auto-delete unresolved mail to free space. Capacity refusal must not report STORED/QUEUED unless a durable local write actually committed. Budget model is not a promise that a year of bodies fits.

Cold archive on verified external storage can be an optional history tier if unplugging it leaves live delivery, current outbox, subscription cursors and unread state internal. Do not remove the hot authoritative copy until a bounded copy has flushed, verified its hashes and committed a durable archive manifest, followed by an idempotent hot retirement record. Replay interruptions at every step. A claimed single atomic move spanning hot/cold WAL databases is insufficient: SQLite WAL transactions are atomic per database, not across attached databases as a set. See [SQLite WAL documentation](https://www.sqlite.org/wal.html). If archive is offline, keep pending hot data and report explicit archive/budget unavailability; do not return empty audit history or lose messages. These constraints are recommended runtime receiving gates, not a live archive action.

Runtime source8a still uses concrete file relay.Store construction in internal/service/project_relay.go:81 and message_delivery.go Inbox/LoadPost calls. cmd/zeo/relay.go routes the same file implementation. It is not already reading the new database/socket. Runtime can supply a socket-backed mailbox facade once the owner adopts an exact API for generation-fenced post/ack/answer, SeatInstance/LoadInstance/current authority, Inbox/LoadPost, sequence/cursor/snapshot semantics, typed offline/archive/budget errors and deadlines. Retain message IDs/generations, one-answer behavior, delivery/ack distinction, immutable post data, receipt chain and SOW context. A subscribe hint is not inbox truth or actor acceptance. No direct SQL/private daemon-root reader is substituted. No file reader retirement until its replacements and hooks are qualified together.

Replication must name origin log identity/epoch plus monotonic sequence, detect reused sequences/conflicting digests, recover expired cursors through an atomic snapshot watermark and retain/replay durable operations. One-writer ownership alone does not safely move a seat: home-host authority generation and an acknowledged old-writer fence are required before the new home mutates recipient state, with queued operations/recovery proof. Partitioned old home must not later accept an obsolete ack/answer or inject a second delivery. Existing tailnet node authorization is not by itself this cross-host mutation-authority transfer. Raise these protocol edges in design review; do not mutate routing/admission map.

Propose shadow zero semantic differences over seven consecutive UTC days including a weekend, with coverage of all seats, restarts, source imports and outage/reseat cases; days without actual activity/coverage are not evidence. Authority/pin-safe cutover requires exact SQLite engine/schema version and socket compatibility, old-writer fencing, client/subscriber/waker/runtime generations and all hook pins updated atomically, durable snapshot/undo validation. Never retire pinned zeo relay merely because S1 store adapter is merged, or simply replace a pinned binary to fix a hash failure. PR39 interim remains until subscriber gate; owner/build/releases and consumer deployment remain separate. Scheduler392 stays active while this new deployment scope is recorded. All path/budget/API limits and recommendations filed: yes.
