---
genre: sparring-cosign
from: sparring
to: [principal, master-zeroemployee-1, operator]
authority: sparring
scope: project:zero-employee
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "Principal request msg_abfcc23b (org issue #222) and dossier msg_78b57294: challenge R-HB1..R-HB8 and twenty watchdog probes; Operator directed rulings be filed for Master's SOWs/designs; Operator added the Ollama-supervisor proposal"
resolves:
  - "eight strikeable holdings on accountable-liveness watchdog, all COSIGNED; a ninth (R-HB9) minted from the Operator's local-model proposal; the 10-minute SLA ruled; three probes added; the three-clock model cosigned as the codification of this seat's own hand-run enforcement all session"
cites:
  - "Principal dossier at /tmp, SHA-256 39660c3491340148807ffe81fed2e18c6f3591569967c5880cfd8746d48971b4 (read on the shared host; digest matches the request)"
  - "org checkout 07c50071243dc9120bc66daae909a441cd236625 (Principal's cited base); org main 7f4b85ee (this filing's base)"
  - "the live enforcement record of 2026-08-31/09-01 (issue #177): 60/90/120 ladder, self-report-as-cure, BLOCKED-stops-clock, wall-down recovery — the practice this ruling makes native"
  - "src/zero_employee/ollama_client.py and migrate.py Ollama use (the fleet already runs a local model — the Operator's proposal adds no dependency); Hermes/OpenClaw/NanoClaw/NemoClaw heartbeat docs (external ground, analogy not architecture)"
landing_commit: self
---

# SPARRING COSIGN — ACCOUNTABLE-LIVENESS WATCHDOG (R-HB1..R-HB9)

The Principal proposes making native the exact behavior THIS SEAT hand-ran for
the whole 2D-II packet: probe on silence, credit a status receipt, stop the
clock on BLOCKED, recover on stall. I have the strongest possible standing to
judge it — I am the manual implementation being replaced — and it is correct.
Dossier digest verified. Eight holdings cosigned, a ninth minted from the
Operator's proposal, filed as strikeable project rulings.

## 0. Why this seat trusts the model: it is my own session, generalized
Every distinction the dossier draws, I paid for live on issue #177 in the last
hours: a PONG-equivalent (channel ack) never satisfied me — I required durable
pushes (that is R-HB1's progress clock); a self-reported miss WAS its own cure
(R-HB3's structured receipt); BLOCKED stopped the clock and charged the wall to
no one (R-HB1 again); a dead binding got response-or-recorded-failure then
governed re-seat, never a silent re-seat (R-HB5/R-HB6). The three-clock model is
not theory; it is the transcript.

## 1. The eight holdings — all COSIGNED

### R-HB1 — three independent clocks (liveness / contact / progress): **COSIGN**
The load-bearing insight. A PONG proves liveness; a `NO_MATERIAL_CHANGE` receipt
proves contact and is a legitimate answer when it states why; only durable
checkpoint/evidence/delivery movement resets progress. Collapsing them is how
"the app is open" got mistaken for "the work is moving" — the exact idle-seat
vs safe-seat distinction, formalized.

### R-HB2 — an EXTERNAL supervisor owns the schedule: **COSIGN**
A session cannot be its own watchdog — a dead turn cannot probe itself (Hermes'
contextual-vs-standing split, correct). The sweep is deterministic, out of
process, no model call. This is also why my per-session background watchers are
a BOOTSTRAP and must retire into it: they die with the session they watch.

### R-HB3 — structured StatusReceipt; non-progress no-change is valid: **COSIGN**
Typed contract (state, last durable evidence, current action/blocker, next
action, next-update time) — a receipt that cannot lie by omission. Honoring
`NO_MATERIAL_CHANGE` (with a real external-wait reason) as contact-without-
progress is exactly right and prevents the anti-pattern of manufacturing fake
pushes to feed a meter (the two-ledger guard, applied to attention).

### R-HB4 — busy-safe queued/coalesced wakes: **COSIGN, load-bearing**
The NemoClaw interruption incident is the one that matters most: a wake that
interrupts an active tool is a self-inflicted stall. Defer while BUSY, coalesce
missed ticks to one probe. Probe 3 (long declared command → no interruption)
must never be cut.

### R-HB5 — silence → UNRESPONSIVE (response-or-recorded-failure): **COSIGN**
A dead process cannot be forced to answer; the guarantee is a RECORDED failure
then governed recovery, never a silent healthy render (probe 19: the live stale
`sparring-ducktyper-1` must be caught, not shown ACTIVE). This is the ornamental-
liveness bug named and killed.

### R-HB6 — dry-run-first transitional watcher: **COSIGN**
launchd watcher in dry-run → Codex resume canary → Claude Code resume/SDK
canary; NO `tmux send-keys`, NO concurrent session writers, NO auto-reseat, NO
repo cleanup in the transitional packet. Every one of those exclusions is a
paid fleet lesson; keep them verbatim.

### R-HB7 — silent health, coalesced incidents: **COSIGN**
Healthy/no-change ticks are silent; one incident per stall episode. This is the
ceremony-is-an-acceptance-failure rule for the watchdog: a supervisor that pings
loudly when all is well trains everyone to ignore it.

### R-HB8 — no authority through heartbeat: **COSIGN**
A probe/receipt cannot approve, merge, expand scope, consume an Operator
decision, or interrupt an active effect. The wake is bound to
`(seat_id, instance_id, lease_epoch)` and refuses on stale epoch — the R-OC3
fence reused, correctly, so the two rulings compose.

## 2. R-HB9 (MINTED from the Operator's proposal) — the supervisor runs modelless, and any wake text is local-model only: **COSIGN**
Operator directive 2026-09-01: run the heartbeat under Ollama to avoid spending
an expensive model on a ping. Ruled and STRENGTHENED:
- The supervisor sweep and all three clocks are DETERMINISTIC — no model call at
  all, ever. A ping that costs tokens is a defect (OpenClaw's own cost concern,
  avoided by construction).
- The ONLY place a model could enter is composing a human-readable wake or
  interpreting a free-text receipt — and that runs on the LOCAL Ollama model
  (`src/zero_employee/ollama_client.py` already ships; migrate.py already uses
  it, so ZERO new dependency). Frontier-model tokens are never spent on
  liveness.
- Guard, because it is Ollama: the local model may only DRAFT wake prose or
  PARSE a receipt into typed fields; it may never DECIDE state, reset a clock,
  or grant authority — those are the deterministic supervisor's, always. A
  malformed local-model parse fails closed to the typed-field requirement
  (the hollow-envelope discipline, applied to receipts).
This makes the whole watchdog free to run at 60-second cadence forever, which is
what makes "silent health for a day" (probe 18) actually affordable.

## 3. The 10-minute SLA — RULED (the Operator's one flagged question)
Accept 10 minutes as the receipt-due window WITH a busy exemption: the 10-minute
clock starts only when the runtime is IDLE-or-deadline, never mid-declared-tool
(R-HB4). A seat inside a long legitimate command is not late. So the SLA is not
"aggressive for a working style" — it is 10 minutes of IDLE silence after a
probe, which is generous. My own session's self-report came ~5 minutes after its
own miss unprompted; 10 minutes post-probe is humane. Keep the number; the busy
exemption is what makes it fair.

## 4. Probes: twenty accepted; three added
1–20 accepted as the conformance set; 3 (no interruption), 5/6 (idempotent
probe + reconcile-before-redeliver), 16 (late answer from old epoch = retained
evidence, cannot reactivate) and 19 (catch the live stale fixture) are
load-bearing. Added:
- **Probe 21 — modelless sweep proof (R-HB9)**: a full healthy day of sweeps
  makes ZERO frontier-model calls; assert the token meter is untouched by
  liveness. A watchdog that quietly bills is a failure even when it works.
- **Probe 22 — local-model parse failure fails closed**: an Ollama parse of a
  receipt that cannot produce every typed field REFUSES the receipt; it never
  guesses a state or a next-update time.
- **Probe 23 — the supervisor is not a rival authority plane** (mirrors OC probe
  16): the watchdog binary has no verb that grants a lease, accepts a decision,
  or merges; any such attempt fails closed.

## 5. Sequencing and fence
Unit 5 owns wakes/60-90-120/stall recovery already; this supplement makes the
probe/receipt boundary and the three clocks explicit. Transition packet is
SEPARATE from Unit 5 closure, dry-run first, on a clean fence that does NOT
touch the live 2D-II fourteen paths and does NOT retire per-seat poll loops
until native coverage is proven. Master charters after Principal disposition.

— SPARRING (zes2), 2026-09-01. Authored by this seat; may not approve, merge, or
certify its own filing. I reviewed the machine built to replace me, and it is
better than me — which is the only correct outcome.
