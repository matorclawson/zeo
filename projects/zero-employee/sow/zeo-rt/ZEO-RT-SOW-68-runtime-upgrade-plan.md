---
sow: zeo-rt
rev: b
n: 68
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the council, #729 5958017118 Q2 (2026-10-02 17:45Z): combine the upgrade with the Operator-channel fix; build and sign one gated commit; assess rollback beyond zeo.prev; read back the build, health and channel access controls; verify that the restart does not auto-start the Architect or admit charter work; signing and the window are the Operator's. Refined in #729 5958238132: ignoring a new store must not bypass a generation fence or another new restriction."
status: DESIGN
done_when: "the combined commit is gated and signed, the Operator has answered Q-R1 (signing) and Q-R2 (window) on #749 D, and the install's readback has passed on matormini"
restaufwand: "ZEO-LEDGER: msg-4 merged; ZEO-RT: the Operator-channel PR, the architect.message.* methods, the root script; the Operator: signing and the window"
lifecycle: DESIGN-MEMO
---

# ZEO-RT-SOW-68: the production runtime upgrade (plan, draft)

**Installed:** `/usr/local/libexec/zeo/zeo`, `zeo 0.13.0 f1cb9bdd` (2026-09-26). It runs as `zeo-runtime` under launchd `org.zeroemployee.zeo.operator`, with runtime root `/Users/zeo-runtime/runtime`.

## 1. What is installed: one combined, gated, signed commit

The council's order is: the Operator-channel fix, then the gated runtime upgrade, then naming the message context, then the first messaging proof. The commit combines:

1. `main` (today `d7589a71`): the Architect slices, the named message context and its wiring, and the idempotent session end;
2. **the Operator-channel acts** (`principal/operator-channel-acts-20261002` @ `cfd88d33`): Q1 (a), authorised per verb;
3. **ZEO-LEDGER's `msg-4`:** the relay's `ProjectID`, `Generation` and `Token` on post; carries; the fence on a bound sender's post;
4. **the `architect.message.*` methods** with the generation-bound caller (`principal/architect-message-socket-20261002`, `9281ab6b` so far).

The commit is gated natively (`gmake verify`) and published through `zeo publish` with its host-native receipt. It's merged by the Operator, and its build is signed by the self-deploy pipeline (host record row 6). **No other build is installed.**

## 2. Rollback: what the new runtime writes that `f1cb9bdd` cannot read, and whether ignoring it bypasses a fence

The council asked for more than "`zeo.prev` exists": whether a rollback to `f1cb9bdd` would bypass a generation fence or another newly enforced restriction. **Read from the code (`git diff f1cb9bdd origin/main`):**

| Persistent state the new runtime writes | Can `f1cb9bdd` read it? | Does ignoring it bypass a restriction? |
|---|---|---|
| `lifecycle/endpoints/*.json` (`ActorEndpoint`) | **Yes.** The struct and `SchemaVersion` are unchanged; `Generation` already existed | No. The same record means the same thing |
| `lifecycle/endpoint-generations`, `endpoint-reconciles`, `endpoint-run-processes` | No, it has no code for them | **No.** `f1cb9bdd` has no `architect.restart`, no reconciler and no Architect messaging, so the operations these fence don't exist in it. A rollback therefore removes the acts and doesn't unfence them |
| `architect-message-context/<org>.json` | No | **No.** Without it, the old runtime binds nothing to the relay (no Architect messaging) |
| `message-sessions/` (remote seats) | No | **No.** `f1cb9bdd` has no message gateway (`operator.message_gateway` is absent), so no remote seat can be admitted at all |
| the operator journal: devices with `architect-restart`, `session-revoke` or `message-context` | **Yes.** It validates a device only when it's enrolled, not when it loads state, and it maps methods to capabilities itself | **No.** It has no `runtime.*` methods, so those calls are refused. Re-enrolling such a device under `f1cb9bdd` would be refused, which fails closed |
| the `zeo.sock` methods the fix removed (`message.session.revoke`, `architect.message_context.set`, `architect.restart` by an Operator reference) | — | **No hole reopens.** `f1cb9bdd` never had any of them (`git grep`: 0 in `f1cb9bdd`) |

**The rollback's real cost:** after a rollback, the Architect's messaging, the restart, remote seats and the Operator's three acts are unavailable until the next upgrade. That's fail-closed. The Architect endpoint, if one exists, is restored as a plain lifecycle endpoint, as `f1cb9bdd` does today.

**Re-upgrading after a rollback:**
- the generation events stay as they were;
- if `f1cb9bdd` changed an endpoint's generation in the meantime, the new runtime's caller check finds the last event's successor ≠ the endpoint's generation;
- it then refuses Architect writes (`architect.seat_unavailable`) until a restart records a fresh generation.

That's fail-closed again.

## 3. Startup: the restart must not start the Architect or admit charter work

- **What starts at daemon start, in both binaries:** `Run` restores every lifecycle endpoint that is `ACTIVE` or `PROVISIONAL` with unexpired ownership (`launchLifecycleRestoration`).
- **What doesn't:** production admission (`applyProductionAdmission`) runs only on its explicit request, never at start.
- **So the Architect is started by an upgrade's restart only if production already holds an Architect endpoint** (`seat: architect`, `project_id: @organization`) that is `ACTIVE` or `PROVISIONAL`.

**The root script checks this before it restarts,** read-only, as `zeo-runtime`, with system binaries only:
- each `/Users/zeo-runtime/runtime/lifecycle/endpoints/*.json` is read with `/usr/bin/plutil -extract seat raw`, `project_id` and `state`;
- **if any Architect endpoint is `ACTIVE` or `PROVISIONAL`, the script STOPs before installing anything** and reports it.

The charter (SOW-42 rev b) is the Operator's separate decision.

## 4. The readback after the restart

1. **The build:**
   - `zeo version` from `/usr/local/libexec/zeo/zeo` names the combined commit;
   - its sha256 equals the signed artifact's.
2. **Health:** launchd shows the job running; `zeo.sock` answers `console.catalog` on the seat socket.
3. **The channel access controls** (the council's Q1 decisive check, live):
   - on `zeo.sock`, as `zeo-runtime`: `message.session.revoke`, `architect.message_context.set`, and `architect.restart` with an Operator reference all answer `operator.channel_required`;
   - `operator.sock` refuses a peer that isn't the gateway user (`operator.peer_refused`).
4. **Unchanged:** no Architect endpoint started (the §3 check, repeated), and no production admission event.

**Any readback failure reinstalls `zeo.prev`** and reports.

## 5. The Operator's (#749 D)

- **Q-R1:** who signs the combined build, and when they're available.
- **Q-R2:** an acceptable restart window.

They can be answered now. Per the council (#734 5958314862 §5), they don't authorise activation before the combined build is verified.

## 6. Open

1. `msg-4` merged, then the four `architect.message.*` methods on it.
2. The combined commit gated, published and merged.
3. The root script, written whole: fixed `PATH`, `env -i`, system binaries only. It goes on #749 as one step, with its undo.
4. A host record row (`hosts/matormini.md`) for the install, linking this SOW and ZEO-RT-SOW-67.

## 7. The council's review of this plan (rev b, 2026-10-02, #729 5959706866 Q5)

**"Sufficient to prepare the upgrade script, not yet to clear execution."** The script, when written, does three things:

1. **Nothing can launch between the inspection and the restart.** The script stops the runtime first (`launchctl bootout` of `org.zeroemployee.zeo.operator`, then a check that no `zeo daemon run` runs as `zeo-runtime`). Only then does it read the endpoints, so no daemon is running that could launch one. It installs, then starts.
2. **The endpoint inspection fails closed:**
   - an endpoint file that can't be read, or that `plutil` can't parse, STOPs before installing, with the old binary started again;
   - so does an Architect endpoint that is `ACTIVE` or `PROVISIONAL`.
3. **Health is separate from enrolment.** The readback's health checks (launchd running, `zeo.sock` answering, and the `socket-refuses` items for the moved acts and for `operator.sock`'s peer check) decide whether to reinstall `zeo.prev`. A check that needs the Operator's enrolled device reports **"enrollment pending"** and never triggers a rollback.

**The Operator's device is enrolled after the upgrade,** in a separate, explicit #749 step. The context `zero-employee` (adopted, Q1) is named through it afterwards.
