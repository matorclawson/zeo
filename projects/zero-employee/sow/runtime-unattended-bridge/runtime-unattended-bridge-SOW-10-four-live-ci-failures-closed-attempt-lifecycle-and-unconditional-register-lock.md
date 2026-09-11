---
sow: runtime-unattended-bridge
n: 10
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 9
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master relaying isolated CI at fc289ee3 (Principal msg_dfdb361d): request fed957788958deac001449b5426877fa66234a9746cf48f45bb5e5dae510d85b, plan digest cff161b6, log SHA 37b6bcb91c91db4d037b40fb49789ae4ab26016e7cba94dccb8a183bb6af57db -- 13 cases pass, 4 real executed failures, plus one attribution correction for an unrelated v1 infrastructure failure"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: f8c15b5d418f310b51b0dc761e3b9549b0a0ee9a
last_head_work_repo: f60b7ae11a3f3dfc2997c67d0fa131420c24288f
ledger:
  - claim: sow-7-register-lock-claim-corrected-as-overbroad
    state: SHIPPED
    commit: "none — a correction to this stream's own record, not a code change on its own (the code fix is the next claim)"
    check: "SOW-7 §2's grep table and its surrounding prose (also echoed in begin_delivery_attempt's/ack_bound's own docstrings, work_repo commit fc289ee) stated unconditionally that 'register/retire/heartbeat/mark_faulted/promote_principal_authority/bootstrap_principal_authority all take the pre-existing _principal_authority_lock.' Read directly against relay.py at fc289ee, this was FALSE for register(): line 897 read `lock_cm = _principal_authority_lock(corpus) if seat_type == \"principal\" else contextlib.nullcontext()` -- Master/Sparring/stream registrations (the majority of real registrations, and the exact seat_type a rebind race would recur on) took NO lock. This stream's own claim was overbroad at the time it was written; it is corrected here rather than quietly folded into the fix, per Master's own instruction ('an overbroad safety claim is worse than the gap it describes, because it stops anyone looking'). The claim is TRUE as of this round's commit f60b7ae (see next claim), but was NOT true as of fc289ee, and this SOW says so plainly rather than leaving the record to imply otherwise."
    gate: "none — a documentation correction"
  - claim: register-lock-made-unconditional-failure-1-closed
    state: SHIPPED
    commit: f60b7ae
    check: "relay.py's register() now opens with `with _principal_authority_lock(corpus):` unconditionally, replacing the seat_type-conditional nullcontext branch. The internal decision logic gated on `seat_type == \"principal\"` (the principal-authority record load, the terminal-state/ownership-binding checks) is UNCHANGED below that line -- only the WRITE SERIALIZATION widened, not which decisions apply to which seat types. grep-verified register() is not called by, and does not call, any other function that also holds _principal_authority_lock, so this cannot self-deadlock (unlike a flock re-acquired on a second fd for the same file by the same process, which WOULD block -- confirmed absent by reading every call site of register(), none of which run inside an existing _principal_authority_lock scope)."
    gate: "none — py_compile clean on relay.py; the CI harness that found this failure will re-run it, not this stream"
  - claim: tick-now-transports-to-the-frozen-target-failure-2-closed
    state: SHIPPED
    commit: f60b7ae
    check: "runtimes/codex.py's tick() previously called begin_delivery_attempt() (correctly freezing delivery_incarnation before the effect) but then still used the EARLIER, independently-read `dest.runtime_address` as the actual argument to runtime.deliver() -- Master's live-CI harness produced a real subprocess case where a rebind between the two reads left the frozen record naming receiver-b while the transport bytes went to receiver-a. Fixed: `attempt = begin_delivery_attempt(...)`; `thread = attempt.delivery_incarnation` -- the value the freeze call itself returned is now the one, and only, value used as the transport target. The prior `dest = load_instance(...)` read is retained ONLY for the upfront null-runtime_address short-circuit before any attempt begins, never as a transport input."
    gate: "none — py_compile clean on runtimes/codex.py; not re-run by this stream"
  - claim: attempt-lifecycle-added-failures-3-and-4-closed
    state: SHIPPED
    commit: f60b7ae
    check: "New RelayMessage field delivery_attempt_status: Literal['in_flight','delivered','failed'] | None, schemas/relay.py. begin_delivery_attempt() now refuses (RelayError, no write) if delivery_attempt_status == 'in_flight' -- a second attempt can no longer silently replace an unresolved first (Failure 3's first half: '1 advances to 2 with an effect in flight'). mark_delivered()/mark_delivery_failed() now require expected_attempt (the delivery_attempts value begin_delivery_attempt returned for the specific attempt being resolved) and refuse if it no longer equals the message's current delivery_attempts -- a late completion from a superseded attempt can no longer resolve whatever attempt is current now (Failure 3's second half). ack_bound() now refuses unless delivery_attempt_status == 'delivered' -- previously a fresh begin_delivery_attempt for attempt 2 left msg.state == 'acked' untouched from attempt 1's legitimate consumption while delivery_incarnation/delivery_attempts advanced, so every other ack_bound check could pass for an attempt whose transport had not even been tried (Failure 4, 'preserves the prior acked state'); this closes it directly. mark_delivery_failed's pre-existing self-sufficient shape (no begin_delivery_attempt call, for a destination with no runtime_address at all) is preserved -- status is left None rather than set to 'failed' in that shape specifically, so repeated self-sufficient failures keep working call after call exactly as before (reasoned, not run, against tests/test_relay.py's own repeated mark_delivery_failed loop in test_dead_letter_after_retry_budget: each call sees delivery_attempt_status is None, takes the self-sufficient branch, increments delivery_attempts, and leaves status None again -- the loop still reaches dead after MAX_DELIVERY_ATTEMPTS calls, unchanged from before this round). tick() no longer converts a begin_delivery_attempt refusal into mark_delivery_failed -- a refusal can mean a DIFFERENT, legitimately in-flight attempt is still active (exactly what the new fencing protects), and mismarking it as failed would resolve someone else's attempt; the message is simply left for a later tick, unmutated."
    gate: "none — py_compile + ruff format clean on relay.py/schemas/relay.py/runtimes/codex.py; the two CI harnesses will judge this against real subprocesses, not this stream"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-10 — four live-CI failures closed: an explicit attempt lifecycle, and the register lock made unconditional

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 10`,
`supersedes: 9` · **DoD:** unchanged. Isolated CI ran the ack redesign
committed at `fc289ee3` under real subprocesses: 13 cases passed
(including the real subprocess redelivery/legacy-redelivery races and the
actual tick rebind-during-effect case), 4 real, executed failures
remained. All four closed this round, committed at `f60b7ae`.

## 1 — The one overbroad claim, corrected first

SOW-7 stated, unconditionally, that `register`/`retire`/`heartbeat`/
`mark_faulted`/`promote_principal_authority`/`bootstrap_principal_
authority` "all take the pre-existing `_principal_authority_lock`." Read
directly against `relay.py` at `fc289ee`, this was **false for
`register()`**: it took the lock only for `seat_type == "principal"`,
using `contextlib.nullcontext()` for every other seat — which is to say,
for the seats that actually recur in this chain's own courier work
(Master, Sparring, stream instances). Master's own words: "an overbroad
safety claim is worse than the gap it describes, because it stops anyone
from looking for it." Recorded here as false-at-the-time, true only as of
this round's fix — not silently absorbed into the patch.

## 2 — The four failures, each closed

**Failure 1 — the register lock was conditional.** `register()` now
takes `_principal_authority_lock` unconditionally; the `seat_type ==
"principal"`-gated decision logic inside it is unchanged. See the
ledger's second claim for the exact mechanism and the deadlock check.

**Failure 2 — `tick` freezes correctly and then ignores the freeze.**
`begin_delivery_attempt()` was already freezing `delivery_incarnation`
before the transport effect (this stream's prior round's fix), but
`tick()` still transported to the earlier, independently-read
`dest.runtime_address` rather than the frozen value the freeze call
itself returned. Master's own words: "a freeze that the caller does not
consume is decoration." Fixed: `thread = attempt.delivery_incarnation`.

**Failure 3 — a second `begin_delivery_attempt` silently replaced an
unresolved first, and a late callback could bind the wrong attempt.**
Closed by a new explicit `delivery_attempt_status` field
(`in_flight`/`delivered`/`failed`): `begin_delivery_attempt()` fences
against starting a second attempt while the first is `in_flight`;
`mark_delivered()`/`mark_delivery_failed()` now require an
`expected_attempt` and refuse a completion whose target attempt number no
longer matches the message's current one.

**Failure 4 — a new, unobserved attempt was certifiable.** Closed by
`ack_bound()` now requiring `delivery_attempt_status == "delivered"` —
an attempt cannot be acked before it has actually been observed to
complete, regardless of what an older, already-consumed attempt's receipt
fields still say.

**The common shape**, in Master's own framing: freeze-before-effect was
necessary and not sufficient; an attempt needs an explicit lifecycle with
an owner (created, in-flight, resolved) and transitions that refuse the
illegal ones. That lifecycle is `delivery_attempt_status`.

## 3 — What this round does NOT claim

The two CI harnesses (`bridge-receipt-review-v1.py`,
`bridge-receipt-race-review-v1.py`) have not been re-run by this stream
against `f60b7ae` — that is Principal's isolated CI, as before. This
round's checks are `py_compile`/`ruff format` plus reasoning traced
against the exact failing shapes Master's report described, including one
case reasoned rather than run: the self-sufficient `mark_delivery_failed`
shape's interaction with the existing `test_dead_letter_after_retry_
budget` test (no `pytest` run, per this stream's absolute constraint; the
reasoning is recorded in the ledger's fourth claim, not asserted blind).

Attribution note carried forward, unchanged in substance: the earlier
review v1 failure was infrastructure (controller workflow YAML parsing,
before any test ran), not this stream's code, and is not counted as a
candidate failure.

## 4 — Open, unchanged from SOW-7 §6 / SOW-8 §5

The Go `zeoBin()` PATH pin, the Go-side relay-instance/native-incarnation
namespace mapping, the Go bound-terminal driver's own freeze-before-effect
reconciliation against this receipt path, and full gate 18 — none run
yet, none claimed done.

## 5 — What Master should do with this

Release `f60b7ae` to the same two CI harnesses (or their successors) for
re-verification against real subprocesses. Independently, release this
stream to the items in §4.
