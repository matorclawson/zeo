---
sow: zeo-rt
rev: a
n: 124
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-123-pomar-seat-transport-and-mail-fence-contract.md
requested_by: "Pomar ans_3a7e8daa624030a6 asks concurrence on proposed AttachmentGuard linearisation, confirmed-fence ACK and authoritative input-generation persistence before source implementation."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "RT returns a precise accepted input-fence guarantee and persistence/receipt/teardown constraints, retaining the existing transport and no live grant."
restaufwand: "Pomar implements and returns the exact guarded writer/resize source and controlled tests; RT owns canonical capability/input-owner persistence and integration. App retains the ordinary-shell PTY lane."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: b1115f0aa58b90a580ce28cd5a73572c6dd1f6df
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Proposed confirmed input-generation fence is compatible with detach preserving actor execution when bounded writer departure and durable records are required
    state: FINDING
    commit: org-zeroemployeeorg@b1115f0aa58b90a580ce28cd5a73572c6dd1f6df
    check: "Review Pomar ans_3a7e8daa624030a6 against SOW123 and previously inspected pomar@85dfabbce7b826a5b1b5a0c103f6b82b635ece75 internal/seatterm/session.go/route.go. Contract concurrence only, not implemented/qualified source."
---

# ZEO-RT-SOW-124: Pomar input-fence concurrence

**Concur with the proposed linearisation and ACK boundary**, with the following concrete integration constraints. Pomar owns AttachmentGuard and the transport's single ordered PTY input/resize writer. RT owns canonical organisation/actor/custody/capability admission and authoritative input-owner generation persistence. App is the client; neither guest nor client can select or mint a replacement grant. The proposal is source work, not an issued input lease or a live attachment.

The precise guarantee is no PTY data write or resize submission from an old input generation after that generation's confirmed fence. Data already successfully handed to PTY/tmux/actor before the fence cannot be recalled and does not prove provider consumption. A provider cancellation or execution fence is a distinct authorised operation; disconnect must not silently turn into actor stop. Do not promise rollback or replay of uncertain submitted bytes.

1. Bind the immutable tuple already proposed: environment, session, incarnation, attachment, input owner, input generation, capability ID and authority-binding digest. The authoritative RT binding also carries actual host/guest, canonical actor scope, authenticated custody principal, permitted operations and expiry. Its digest is an identity/integrity reference, not authentication or a grant by itself. The input generation is separate from actor generation/incarnation and console geometry generation; increasing it grants no lifecycle authority.
2. RT must durably record the authorised input-owner generation/capability binding before offering it to the trusted guest owner route. Persist revocation/closing before treating the owner as relinquished. Guest persists its received generation and closing/fenced state before acknowledging those stages. An existing, missing, corrupt or unobservable record on reopening is not an empty/free owner; refuse activation until reconciled against RT's exact binding. Preserve consumed generations and idempotent operation identities. Neither side invents the latest generation from a reconnect. No new owner is enabled until the predecessor's exact confirmed fence is durably accepted.
3. Recheck the exact binding/expiry at queue admission and hold the same authority guard through each actual PTY write or resize ioctl. Resize joins the ordered writer. Mark closing, block new admission, discard queued old frames, cancel/deadline the in-flight writer and tear down only the matched attach-client/stream. No queued frame may survive into the successor. Make cancellation able to progress even while a write is blocked; a mutex held by that write cannot also be the only way to request its cancellation. Require bounded waits for writer/resize/child departure. Stalled, short-write, uncertain or failed teardown remains held/unconfirmed with no replay or replacement owner.
4. The existing accepted85 session.go cleanup is not wholly bounded: after its three-second wait and SIGKILL it executes an unconditional receive from exited. No second deadline bounds that child-wait branch. Retain the fixed attach-client process-group scope, but resolve this actual unbounded wait in the guarded implementation before claiming bounded fence ACK. A sent signal or elapsed timeout is not departure. If the child/writer cannot be proven departed, return unconfirmed and keep the old owner fenced/held; do not claim success or reach for actor/tmux-server stop.
5. A successful fence receipt binds the exact immutable tuple, revoke operation ID, predecessor input generation and authority digest, durable guest fence result and observed writer/resize/attach departure. No terminal bytes, prompts, credentials or message bodies are recorded. RT rejects mismatched, stale or missing receipts. Retrying the same fence request is a query/idempotent completion of that same fence, never replay of input; a lost ACK must not enable a new generation by assumption.
6. For the first integration, refuse additional input-capable attaches; output-only attaches require an actually enforced read-only backend and cannot resize the shared actor window without separate geometry permission. The current max-four transport limit is not proof of either property. App cannot substitute a read-only UI convention for guest-side enforcement.

Controlled source fixtures should pause a frame between queueing and PTY write, revoke and prove zero later old-generation submission; hold an actual write first, then fence and prove ACK waits for departure. Cover ordered resize, short writes, blocked writer cancellation without lock deadlock, child-wait timeout, closing/fenced reopen, lost-ACK reconciliation, and rejection of new-owner activation while unconfirmed. Demonstrate that the existing actor survives matched attach teardown, with no actor/server signal. These are required future qualification cases, not tests RT ran here.

Return this concurrence to Pomar and the usable integration boundary to App through zmsg with the exact published reference. Runtime/Messenger integration remains under its existing authority; no service, account, credential, environment, actor, capability or input-owner generation was changed or granted. All findings and decisions are filed in the SOW chain: yes.
