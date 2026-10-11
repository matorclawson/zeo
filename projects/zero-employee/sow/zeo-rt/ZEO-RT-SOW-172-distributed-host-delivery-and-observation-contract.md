---
sow: zeo-rt
rev: a
n: 172
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-171-recovered-tools-and-liveness-qualification-correction.md
requested_by: "operator directive 2026-10-11: make the system work across hosts; repair Messenger for ENG-UK and guarantee distributed multi-host behaviour."
status: HELD
lifecycle: DESIGN-MEMO
issue_first: false
restaufwand: 3
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Obtain and act on actual ENG-UK owner client/wake readbacks, and repair the specific failed boundary through its owner."
  - "Complete a stable-ID two-host exchange with independently observed read/wake/ack/response evidence in both directions."
  - "Integrate owner-pinned remote metadata into the Runtime view, preserving freshness, execution fencing and separate material progress; retain exact-head qualification."
done_when: "Actual matormini and ENG-UK owner clients -> bounded identity/read/send/wake/ack/response PASS in both directions; runtime host-loss/reseat fixtures -> PASS with no false WORKING or predecessor progress; actual cross-host proof is required before any distributed-ready claim."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: 78d4ab7fb8000372275587381f32e3e902315a41
last_head_work_repo: ce1f2815ca7690e458f10efa1cae98226b023b3a
ledger: []
---

# ZEO-RT-SOW-172: distributed host delivery and observation

The Operator directs that every admitted host participate in the same distributed system. The immediate reported failure is Messenger for actors on ENG-UK. A local daemon listening, a local watcher PID or a message log marked delivered cannot establish that a remote actor received an ask. This SOW makes the two-host acceptance proof explicit before further implementation and records current bounded diagnosis. It supplements SOW169's before-build plan; it does not install a new supervisor, mailbox, broker or authority model.

## Current measured boundary

RT performed read-only bounded HTTP probes from actual ENG-UK-0006, zeobuild UID504, through the existing verified SSH host transport. The Messenger DNS endpoint /v1/version returned400 in0.012429seconds without a seat header; the tailnet address endpoint returned400 in0.003414seconds. A /v1/whoami request asserting only RT's own seat returned403 in0.025869seconds: the server recognised eng-uk-0006.tail29b7b0.ts.net and refused its authority to act as zeo-rt. No other seat was asserted.

Those results establish DNS/TCP/HTTP availability and source-node recognition for that path. They do not establish authorisation, client correctness or wake delivery for Pomar/DuckTyper. The refusal is not fixed by granting every node every seat. RT's verification user504 is not the actor owner503, and this diagnostic does not manufacture an RT actor on ENG-UK. The distinction between available service, authorised principal and proven delivery is retained.

The readback is retained locally under distributed-hosts-20261011/eng-uk-network-readback-v1.json with its SHA256, beneath the recovery root. It carries statuses and identity/path metadata, no credentials, response bodies or other seats' private files. Messenger's earlier report of no successful ENG-UK request since01:30:39Z remains attributed owner evidence; it is not a current network-connectivity test.

## Owner repairs and actual proof

RT asked Messenger in rt-cross-host-owner-repair-20261011-v1 (p0) for the current bounded ENG-UK node authorisation/error/last-successful-request census and the owner-coordinated client/wake repair. RT asked Pomar in rt-eng-uk-mail-owner-readback-20261011-v1 (p0) for its actual owner session's host/user, installed client path/hash and bounded own-seat whoami/inbox/watcher result. RT informed the Architect in rt-distributed-host-recovery-operator-20261011-v1 and asked it to route the actual owner prompt through an authorised channel if remote mail itself cannot surface the request. RT does not inject into a foreign actor, sudo into its home, copy credentials or edit a foreign node-authority file.

Each observed failed boundary must receive its matching repair: name resolution, connection, node/seat authorisation, client/version, request/store timeout, watcher delivery, or actor-side acknowledgement. Do not restart a functioning daemon to repair a stopped remote watcher. Do not reset provider sessions or retry uncertain operations to repair a mail route. Installation/configuration changes retain their existing owner and host restrictions.

Acceptance uses the actual registered actors, never a synthetic seat smuggled into production. Use one stable request ID per direction, retain it across an uncertain send response, and send only a bounded secret-free test ask. Prove matormini to ENG-UK and ENG-UK to matormini separately: sender accepted receipt, remote owner-visible notification, recipient read/ack, recipient response, original sender read of that response. Bind each result to host/user/seat, installed client/server pin, observed receiver time and the request ID. A manual inbox read alone qualifies retrieval, not automatic wake; label it precisely. A duplicate-free resend of the same accepted ID must not create another command or reset its original delivery age.

The remote owner can report refusal or absence without being labelled dead. A missing reply does not prove which boundary failed; the open diagnosis and last actual successful contact stay visible. Requests are p0 because this failure blocks coordination, not because RT gains control of the remote actor. No completed distributed-ready receipt exists yet at this filing.

## Runtime responsibility and existing implementation

RT owns current execution/supervisor fencing, responsiveness versus material progress, host/resource supervision and the combined live projection. Messenger owns message persistence/read state, wake delivery and its authorised metadata API. Pomar owns host/guest actor attachment and its transport. Broker/credential custody stays with its existing owner. The architecture cannot depend on private files from another host being readable as local paths or on actors sharing a UID.

The existing standingrecovery Observe/Heartbeat uses receiver time and the current execution token; Detect uses the current supervisor token and records suspicion rather than authority to replace an actor. Canonical committed checkpoints establish material progress. The existing service heartbeat handler requires an authenticated runtime peer and an admitted scope, and refuses a caller's progress claim. These primitives are the base; a plain HTTP header, tailnet address or recent Messenger request is not converted into that authenticated peer or a recovery lease. An authenticated remote bridge is a separate concrete contract to integrate, not a feature inferred from the presence of the handler.

The same typed reducer and configured deadlines apply to every host. For each admitted host, owner-bound sanitised observations need receiver cutoff/freshness, producer sequence, current execution incarnation and explicit coverage. A missing remote producer/export becomes UNKNOWN or UNREACHABLE, never fresh IDLE/WORKING and never zero urgent asks. Remote contact establishes responsiveness only; mail replies and transcript writes do not certify useful work. Old-host/predecessor observations cannot advance the new incarnation. Sequence regression, gaps and uncertainty require visible qualification before live effects.

Messenger reports no shipped cross-seat summary to pin. Its future doctor/v1 count/route summary is suitable for navigation once qualified; the deadline ladder additionally needs stable ask/revision/incarnation and original delivery clocks. RT will consume the owner's exporter, including last successful request and observation cutoff, rather than read raw request logs or impersonate seats. Advisory attention/v1 is age-fenced; route declaration is distinct from successful delivery. The current ce1f2815 first projection deliberately leaves these unavailable fields unknown.

## Failure controls and release boundary

Controlled source fixtures must cover two host labels under identical policy, a missing remote observation, clock skew, delayed/duplicate/predecessor observations, client403/timeout, recovery after outage, and store reopening with original deadlines/dedupe intact. An unavailable remote path produces a named visible result within a bound, not a blocked shared worker pool or a forever-healthy local PID. These tests do not require killing a shared daemon, stopping another actor or inducing a production outage. A STALE classification remains an observation, not a restart grant.

Actual end-to-end evidence remains a separate requirement after controlled fixtures. Do not claim multiple-host availability or redundant service failover from two successful connections to one daemon. Current Messenger is still one server; this work diagnoses and proves clients on multiple hosts. Runtime admission, protected deployment and automated reseating retain their separate authority requirements.

Current sourcece1f2815 is frozen for v2 focused/full/signed qualification under the original shared host wrapper; it was not modified by this diagnosis. Preserve failed v1 and all earlier receipts. Authorised source work continues independently; publication waits for exact-head qualification and review. The first live view remains a read-only typed increment, not installed distributed coverage. This chain is HELD on actual remote owner readbacks and proof, with the named requests above; no further manual inventory commands have been delegated to Rod. All requests, findings and design requirements in this batch are filed here.
