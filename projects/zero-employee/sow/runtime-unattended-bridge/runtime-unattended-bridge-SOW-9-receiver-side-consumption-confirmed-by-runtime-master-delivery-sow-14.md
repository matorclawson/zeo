---
sow: runtime-unattended-bridge
n: 9
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 8
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "Cross-stream finding: runtime-master-delivery SOW-14 (Master's own receipt-side stream), read directly off the shared sow_repo worktree, not authored by or committed by this stream"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: cbdcc6064b51a2e28831cc96b5a49bd9d72ba618
last_head_work_repo: fc289ee3a54ec5175f6e7354459b6317b4b682b2
ledger:
  - claim: receiver-side-consumption-confirmed-by-an-independent-stream
    state: FINDING
    commit: "none — a cross-reference to another stream's own artifact, not a change this stream made"
    check: "runtime-master-delivery-SOW-14-canary-received-digest-bound-receipt.md (project zero-employee, that stream's own chain, read directly off the shared sow_repo worktree at path projects/zero-employee/sow/runtime-master-delivery/, uncommitted by its own author at the time this stream read it, never staged or touched by this stream -- circle of control) records: Master computed the received text's SHA256 as fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955, length 279 -- BYTE-IDENTICAL to this stream's own APPROVED_PAYLOAD (mechanically AST-extracted, SOW-8's first ledger claim), verified by Master AGAINST A CONSTANT MASTER HAD ITSELF EXTRACTED BEFORE AUTHORIZING THE SEND. This closes the one thing SOW-8 explicitly declined to claim: 'this stream has no visibility into [receiver-side consumption] and does not assert it.' SOW-14 supplies exactly that visibility, from the correct side (the receiver's own session, not a courier's self-report)."
    gate: "none — recon citing a sibling stream's own committed record"
  - claim: reply-channel-failure-independently-validates-the-durable-ack-design
    state: FINDING
    commit: "none — a design-rationale observation, not a code change this round"
    check: "SOW-14 also records that Master's own reply of the literal word RECEIVED, sent back through the courier's own socket, FAILED: connect ENOENT, a stale socket -- the courier process had already exited before the reply could be attempted. This is an INDEPENDENT, EMPIRICAL demonstration of exactly the failure mode this stream's own ack_bound()/mark_delivered()/begin_delivery_attempt() design (SOW-7, work_repo commit fc289ee3a54ec5175f6e7354459b6317b4b682b2) was built to survive: a live, ephemeral reply-back-through-the-sender's-own-channel acknowledgement is structurally unavailable once the sender process has exited, which a short-lived, one-shot courier session (exactly what every Phase A/B attempt in this chain has been) will typically have done well before any human or receiver gets around to replying. A DURABLE, receiver-bound record written to relay.py's own corpus -- addressable by any later reader, not dependent on any particular process still being alive -- is not merely an abstract improvement on a reply-based scheme; SOW-14 shows the reply-based scheme concretely failing in exactly the way this stream's design assumed it would."
    gate: "none"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** CLOSEOUT

# runtime-unattended-bridge SOW-9 — receiver-side consumption confirmed by runtime-master-delivery SOW-14; the reply-channel failure independently validates this stream's durable-ack design

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 9`,
`supersedes: 8` · **DoD:** unchanged. This rev closes SOW-8's one open
question (receiver-side consumption of the Phase B attempt-2 canary) by
citing a sibling stream's own artifact, and records why that artifact's
second finding (the reply channel failing because the courier had already
exited) is directly relevant evidence for this stream's own ack design —
not a coincidence to note in passing, but the exact failure mode the
durable, receiver-bound receipt was built against.

## 1 — What SOW-14 shows, read directly off the shared worktree

`runtime-master-delivery-SOW-14-canary-received-digest-bound-receipt.md`
appeared in the shared `sow_repo` worktree during this round, authored and
(at time of reading) not yet committed by the `runtime-master-delivery`
stream. Read, never touched, never staged, per circle-of-control — this
stream has no authority over another stream's artifact.

Its claims, summarized:

- Master received the canary and independently computed its SHA256 as
  `fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955`,
  length 279 — matching `APPROVED_PAYLOAD` exactly, against a constant
  Master itself had extracted from the guard *before* releasing the send
  (SOW-8 §1). This is receiver-side, digest-bound proof, the strongest
  form available short of a durable relay.py receipt.
- Master's reply of `RECEIVED`, sent back through the courier's own
  socket, failed: `connect ENOENT`, stale socket — the courier session
  had already exited. A fresh `ListAgents` enumeration confirmed no
  courier session remained.

## 2 — Why the second finding matters to this stream specifically

This stream's entire receiver-bound acknowledgement design (`ack_bound`,
`begin_delivery_attempt`, the four `consumption_receipt_*` fields, the
`_message_lock`/`_principal_authority_lock` composition) exists because a
courier session is expected to be short-lived and a reply routed back
through *that specific session's own channel* cannot be relied on to find
anyone still listening. SOW-14 does not merely illustrate this risk — it
is a live occurrence of it, this round, in this exact probe. A production
design that acknowledged messages by having the receiver reply into the
sender's transient channel would have nothing to reply *to* by the time a
human or an automated receiver got around to it. The durable, corpus-
written receipt this stream built sidesteps that entirely: consumption is
recorded as a fact in `relay.py`'s own store, addressable by any later
reader, independent of whether the courier process that delivered it is
still alive.

## 3 — Status

Both open items this stream owned going into this round — the ack race/
provenance fixes (SOW-7) and the Phase B ref-qualified send (SOW-8) — are
now closed with both sender-side and receiver-side evidence in hand. This
SOW is filed `CLOSEOUT` for the courier-probe line of work specifically;
the four items named open in SOW-7 §6 / SOW-8 §5 (Go `zeoBin()` pin, the
Go-side namespace mapping, the Go driver's own freeze/reconcile, and the
two pending CI harnesses against work_repo commit `fc289ee`) remain this
stream's next work, unchanged and still named rather than folded quietly
into this closeout.
