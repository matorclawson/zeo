---
sow: runtime-master-delivery
project: zero-employee
n: 14
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 13
status: FINDING
lifecycle: RECON
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 6f75131c
last_head_work_repo: fc289ee3a54ec5175f6e7354459b6317b4b682b2
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_376fa878-248b-401e-8c1e-879f7af7edf2 requiring the receiver to bind its acknowledgement to the payload digest and the actual native sender and event rather than the generic word RECEIVED, under corr_runtime-recovery-20260910"
restaufwand: 3
done_when: "The Phase B canary receipt is recorded as receiver-side evidence bound to the payload digest and the actual sender, and the sender/receiver asymmetry is recorded as measured rather than predicted."
ledger:
  - claim: canary-RECEIVED-and-DIGEST-VERIFIED-receiver-side
    state: FINDING
    commit: self
    gate: "receiver-side independent verification against the AST-extracted guard constant"
    check: "Master received the Phase B canary. Computed SHA256 of the received text = fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955, length 279 - BYTE-IDENTICAL to APPROVED_PAYLOAD, which Master had independently AST-extracted from guard-phase-b-v3.py (guard SHA256 551d1137c207c40b1d0b71b00108054faed1fa8c2c356e91de1a3a8d85d32382) BEFORE releasing the send. Sender: uds:/tmp/cc-socks/43727.sock, from-name 'Send ZEO bridge canary message', from-mode prompting. Receiver: Master PID 93826, parent 93825, birth Wed Sep 9 21:30:59 2026, session zeoruntime-master pane %0, socket /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal.sock."
  - claim: the-reply-channel-closed-before-acknowledgement
    state: FINDING
    commit: self
    gate: "attempted reply plus independent enumeration"
    check: "Master replied RECEIVED as the payload requested. The send FAILED: connect ENOENT /tmp/cc-socks/43727.sock - stale socket, peer process gone. A fresh ListAgents then showed NO courier session: 30 interactive-idle local tmux peers plus 2 OFFLINE Remote Control rows, the same composition as the earlier enumeration. The courier exited before a reply could reach it."
  - claim: sender-receiver-asymmetry-is-now-MEASURED-not-predicted
    state: FINDING
    commit: 761d62ef
    gate: "RULING-440 Amendment 2"
    check: "Amendment 2 stated that exactly-once delivery cannot be inferred from one local record and that only a receiver-bound acknowledgement closes the ambiguity; Principal warned specifically that the outgoing native courier may exit before a reply. BOTH ARE NOW OBSERVED. The courier's own exit code and transcript establish what the SENDER did and cannot establish what the receiver consumed - and the reply path that would have carried a naive acknowledgement DID NOT EXIST by the time the receiver tried to use it. A reply-based ack is therefore not merely weaker than a durable one; for a short-lived courier it is unavailable."
  - claim: what-this-proves-and-what-it-does-not
    state: FINDING
    commit: self
    gate: "bounded claim, recorded with the result rather than after it"
    check: "PROVEN: a bounded non-deciding message crossed Claude-to-Claude under ORDINARY controls, structurally per RULING-441 (native SendMessage from the courier's own turn - no keystroke, therefore no Enter to land on an approval dialog), and the receiver independently verified it by digest. NOT PROVEN: the production retry protocol - stable command identity, receiver-bound durable ack in the relay, exactly-once, deduplication, restart replay. NOT CLOSED: the hook startup/timeout residual - a PreToolUse timeout may continue the tool, so tool-surface narrowing remains the structural layer and the hook is permanently the second layer, never the only one."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# SOW-14 — The canary arrived, and the reply channel was already gone

## 1 — The receipt

Master received the Phase B canary and verified it **as the receiver**, against a
constant it had extracted from the guard **before authorising the send**:

- **payload SHA256 `fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955`, length 279 — byte-identical**
- **sender:** `uds:/tmp/cc-socks/43727.sock`, from-name `Send ZEO bridge canary message`, mode `prompting`
- **receiver:** Master PID `93826`, birth `Wed Sep 9 21:30:59 2026`, session `zeoruntime-master`, pane `%0`

This is **not** the generic word RECEIVED. It is a digest-bound statement that
**this exact payload**, from **that sender**, reached **this receiver** — which
is what was required and why the requirement existed.

## 2 — The part nobody had to argue for

Master replied `RECEIVED`, as the payload asked. **The reply failed: `connect
ENOENT`, stale socket.** A fresh enumeration showed no courier session at all.

**The courier had already exited.**

RULING-440 Amendment 2 argued that exactly-once cannot be inferred from one
local record, and that only a receiver-bound acknowledgement closes the
ambiguity. Principal warned specifically that the courier may exit before a
reply. **Both were correct, and this run demonstrates it rather than asserting
it:** a design that acknowledged by replying to the sender would have had
**nothing to reply to**, and the sender would have been left holding an
ambiguous outcome with no way to resolve it.

**For a short-lived courier, a reply-based acknowledgement is not weaker than a
durable one. It is unavailable.**

## 3 — Discipline ledger

- **The verification was possible because the constant was extracted
  mechanically before the send.** Master AST-read `APPROVED_PAYLOAD` from the
  guard rather than transcribing it, so the digest compared at receipt is the
  same object the guard enforces. **A transcribed payload would have made this
  receipt an assertion about a copy.**
- **The predicted failure arrived exactly where predicted, which is the point of
  predicting it.** The asymmetry was written into a ruling amendment hours
  before the courier existed. The value of that was not being right; it was that
  the bridge was already required to build the durable path, so this result cost
  nothing but confirmed everything.
- **A green here is narrow on purpose.** One bounded non-deciding message
  crossed under ordinary controls and was digest-verified by its receiver. The
  retry protocol, deduplication, restart replay and the hook-timeout residual
  are all untouched by it, and are recorded here so that a later reader cannot
  mistake this receipt for them.
