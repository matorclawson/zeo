---
sow: runtime-master-delivery
project: zero-employee
n: 15
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 14
status: FINDING
lifecycle: RECON
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: a1fdb8be
last_head_work_repo: f60b7ae11a3f3dfc2997c67d0fa131420c24288f
last_host: rodrivera
issue_first: true
requested_by: "Principal DECISION msg_376fa878 requiring receiver-bound acknowledgement, and msg_2492e61a releasing the send; the sender-side result arrived after SOW-14 was filed, so this rev correlates the two halves"
restaufwand: 4
done_when: "The sender-side and receiver-side halves of the Phase B canary are correlated in one record, and what the completed proof does NOT establish is stated with it."
ledger:
  - claim: canary-proven-from-BOTH-sides-independently
    state: FINDING
    commit: self
    gate: "two independent verifications, neither derived from the other"
    check: "SENDER SIDE: SendMessage SUCCEEDED under ordinary controls; the PreToolUse hook fired on the ALLOW path; native tool returned msg_id 4b0e5733-6856-4951-9319-e777dbe1fbcb; permission_denials: []. RECEIVER SIDE (SOW-14, org@a1fdb8be): Master independently computed SHA256 of the received text = fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955, length 279, BYTE-IDENTICAL to the APPROVED_PAYLOAD constant Master had AST-extracted from guard-phase-b-v3.py (SHA256 551d1137...) BEFORE authorising the send. Sender uds:/tmp/cc-socks/43727.sock; receiver Master PID 93826, birth Wed Sep 9 21:30:59 2026, session zeoruntime-master pane %0."
  - claim: the-hook-executed-on-the-ALLOW-path
    state: FINDING
    commit: self
    gate: "--include-hook-events on the actual send"
    check: "Phase A could not distinguish 'hook fired and allowed' from 'hook never fired', because an allowed tool exits 0 silently and stderr was 0 bytes. Attempt 1 showed the hook STARTED and EXITED 0 for SendMessage. Attempt 2 shows it firing on the allow path of the real send with permission_denials empty. The guard is no longer an assumption in either direction."
  - claim: reply-based-acknowledgement-is-UNAVAILABLE-not-merely-weaker
    state: FINDING
    commit: a1fdb8be
    gate: "attempted reply plus independent enumeration"
    check: "Master replied RECEIVED as the payload requested. It FAILED: connect ENOENT /tmp/cc-socks/43727.sock, stale socket. A fresh ListAgents showed NO courier session. The courier had exited before any reply could reach it. RULING-440 Amendment 2 required a receiver-bound durable acknowledgement; this run shows the alternative does not merely prove less, it does not exist."
  - claim: the-four-executed-CI-failures-are-closed-pending-re-verification
    state: FINDING
    commit: f60b7ae11a3f3dfc2997c67d0fa131420c24288f
    gate: "isolated CI request fed95778 at fc289ee3 produced them as EXECUTED evidence; fixes not yet re-verified"
    check: "1 register() took _principal_authority_lock only for seat_type principal - now unconditional, and the stream SELF-CORRECTED its own overbroad SOW-7 claim that all callers already took it. 2 tick() froze the target then transported to the earlier unfrozen read - now uses attempt.delivery_incarnation, the frozen value itself. 3 new delivery_attempt_status (in_flight/delivered/failed) fences a second begin_delivery_attempt while one is unresolved, and mark_delivered/mark_delivery_failed require expected_attempt and refuse late completions against a superseded attempt. 4 ack_bound refuses unless the current attempt is exactly delivered, closing the premature-ack gap. This is the attempt LIFECYCLE the freeze alone did not provide."
  - claim: what-the-completed-proof-does-NOT-establish
    state: FINDING
    commit: self
    gate: "bounded with the result, not after it"
    check: "NOT established: the production retry protocol - stable command identity, exactly-once, deduplication, restart replay. NOT closed: the hook startup/timeout residual - a PreToolUse timeout MAY CONTINUE THE TOOL, so tool-surface narrowing remains the structural layer and the hook is permanently the second layer, never the only one. NOT run: full gate 18 and CI re-verification against f60b7ae. STILL OPEN in the bridge: the Go zeoBin() PATH pin, the Go-side namespace mapping, and the Go driver's own freeze/reconcile against this receipt path."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# SOW-15 — The canary, correlated from both ends

## 1 — Two independent verifications

**Sender:** `SendMessage` succeeded under ordinary controls, the hook fired on
the allow path, `msg_id 4b0e5733-6856-4951-9319-e777dbe1fbcb`, **zero permission
denials.**

**Receiver:** payload SHA256 `fd867a2c…`, 279 characters, **byte-identical to the
guard constant extracted before the send was authorised.**

**Neither half was derived from the other.** The sender's transcript does not
mention the receiver's digest; the receiver's digest was computed against a
constant read from the guard, not against anything the sender reported. That is
what makes this a proof rather than two accounts of the same story.

## 2 — Why the durable path was mandatory

The reply failed on a stale socket; the courier had already exited. **A design
that acknowledged by replying to the sender would have had nothing to reply to.**
The requirement written into RULING-440 Amendment 2 — a receiver-bound durable
acknowledgement — was not the stronger of two options. **It was the only one.**

## 3 — Discipline ledger

- **Extracting the payload mechanically is what made the receipt meaningful.**
  Master AST-read `APPROVED_PAYLOAD` from the guard rather than transcribing it,
  so the digest compared at receipt is the object the guard enforces. **A
  transcribed payload would have made this an assertion about a copy** — and the
  sending stream hit exactly that hazard, whose prompt originally said "the exact
  approved payload text" without containing it, a probe that would have been
  refused by its own guard.
- **The freeze needed a lifecycle, not more freezing.** Four executed failures
  all sat around a correct `begin_delivery_attempt`: the caller ignored its
  result, a second caller replaced it mid-flight, a prior `acked` state survived
  it, and the lock guarding it was conditional on seat type. The fix was an
  explicit attempt state with illegal transitions refused.
- **The stream corrected its own overbroad safety claim.** It had reported that
  all these callers took the lock; `relay.py:897` showed `nullcontext` for
  non-principal seats. **An overbroad safety claim is worse than the gap it
  hides, because it stops the next reader looking.**
