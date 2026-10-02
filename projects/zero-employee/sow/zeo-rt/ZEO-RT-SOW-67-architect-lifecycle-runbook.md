---
sow: zeo-rt
rev: a
n: 67
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the council, #734 5958314862 §3 (2026-10-02 18:03Z): ZEO-RT owns the Architect's lifecycle procedure (resume versus replacement, retirement, registration); ZEO-LEDGER supplies the reconciliation steps (#734 5958579720 §3, built in d612fba)"
status: DESIGN
done_when: "ZEO-LEDGER and the council have read this draft; the relay command names are filled from d612fba; it is linked from the runtime upgrade's host record"
restaufwand: "ZEO-LEDGER: the relay commands for retirement and registration, as d612fba names them; ZEO-RT: the Operator-channel release this procedure's restart step uses"
lifecycle: DESIGN-MEMO
---

# ZEO-RT-SOW-67: the Architect's lifecycle procedure (draft)

**Scope:** the organisation's one Architect: its lifecycle endpoint (project `@organization`), and its relay instance in the named message context. **Status: draft, rev a.** Commands marked *(pending)* exist on an unmerged branch named beside them.

## 1. The words

| Word | What it is | Who records it |
|---|---|---|
| **instance** | the Architect's registration in the context project's relay (for example `architect-1`) | the relay (ZEO-LEDGER) |
| **endpoint** | the runtime's lifecycle record of the Architect seat (`endpoint_architect`) | the runtime (ZEO-RT) |
| **generation** | one live session of the endpoint; a restart ends N and starts N+1 on the same endpoint and conversation | the runtime |
| **incarnation** | one launched process tree under a generation's run claim | the runtime |

Only a process in the **current generation's** tree acts as the Architect (`architectCaller`, branch `principal/architect-message-socket-20261002` @ `9281ab6b`, *(pending)*). A process left over from an ended generation is refused, even if it survived the restart.

## 2. First decide: resume, or replace

- **Resume** is the default. The instance keeps its identity and its work. It is for:
  - a faulted process;
  - a runtime restart;
  - a lost daemon;
  - `endpoint_taken`.
- **Replace** is a decision, not a recovery step. The Operator decides that this instance should not continue, and records why. Examples:
  - its conversation is unusable;
  - its provider changes;
  - the instance is retired for good.
- **Never retire an instance just to clear `endpoint_taken`.** A faulted holder is resumed (`TestAFaultedHolderKeepsItsWork`). Retiring it is the decision to replace it.
- **Neither path waits for a dead instance to finish answering** (the council, 5958314862 §3). Pending work is identified and kept, and the successor resolves it through reconciliation.

## 3. Resume

1. **Read the seat:** `zeo stream status architect`. Note the generation N, the process state, and `process_gone`.
2. **Restart it:**
   - **If the process is present,** restart it through the Operator channel *(pending: `principal/operator-channel-acts-20261002`)*:

     `zeo stream restart architect --via GATEWAY_USER@HOST --request-id ID --expected-generation N --reason REF`

     The Operator's enrolled device must hold `architect-restart`.
   - **If the process is gone** (`process_gone` is set), use the proof-gated recovery on the runtime socket:

     `zeo stream restart architect --recovery --request-id ID --expected-generation N`
3. **What the runtime does:**
   1. it ends generation N for the named reason;
   2. it starts N+1 on the same endpoint and conversation;
   3. it records reconcile `PENDING`;
   4. the in-process reconciler restores acknowledged work to N+1.

   Nothing moves between instances. New sends stay blocked until reconcile is `DONE`; acks and answers work throughout.
4. **Check:** `zeo stream status architect` shows generation N+1, `PRESENT`, and reconcile `DONE`.
5. **If the answer is lost,** repeat with the same `--request-id`. It starts nothing twice.

## 4. Replacement (ZEO-LEDGER's steps, `d612fba`, as written in #734 5958579720 §3)

1. **The Operator's decision,** with its reason, on the stream's ticket.
2. **Retire the old holder** in the relay. It needn't finish anything. *(The command is ZEO-LEDGER's, named in `d612fba`; to be filled in.)*
3. **Register the new instance and bind it to the endpoint.** *(The relay command is ZEO-LEDGER's, as above.)* The runtime binds the endpoint to its relay instance at start, once the context is named (§6).
4. **Restart** as in §3, step 2. The restart records `PENDING`.
5. **Reconcile:**
   - it finishes the old holder's stored sends and half-written answers;
   - it **carries each still-open entry to the replacement.** The new entry arrives delivered, with `log_carried_from`; the old entry keeps its state and gains `log_carried_to`;
   - new sends stay blocked until `DONE`, while acks and answers work throughout.
6. **The replacement acknowledges and answers the carried work itself.** `message.status` follows each carry, so the sender sees the old holder's state and who holds the work now.

## 5. Retirement of the endpoint

The runtime retires an Architect endpoint only after a successor's binding has superseded it (`lifecycle.RetireSupersededEndpoint`: "supported retirement after binding *successor* under *authority*"). It never accepts a missing or invalid binding as proof of supersession. **Retirement is therefore always the last step of a replacement,** never a standalone act on the Architect.

## 6. Registration and the message context

- **The context is named once:**

  `zeo architect message-context set --via GATEWAY_USER@HOST --project zero-employee --reason REF`

  This is *(pending: `principal/operator-channel-acts-20261002`)*. The device must hold `message-context`. Naming a different project later is refused; a move must carry its pending messages.
- **At each start** the runtime binds the Architect's endpoint to its relay instance in that project. This is best effort, so a failure is logged and retried at the next start. Without a named context nothing is bound, and a reconcile is refused.

## 7. Remote seats (POMAR)

A remote seat's session is not the Architect's lifecycle, but the Operator's act on it is like a restart:
- `zeo stream status pomar` shows `LIVE`, `ENDED` or `HELD`.
- **Revoke or release:**

  `zeo message session revoke --via GATEWAY_USER@HOST --seat pomar --generation N --reason REF`

  This is *(pending: as above)*, with capability `session-revoke`. It prints a one-time admission code. The Operator types the code into the session being started, and nowhere else (condition E).
- **A repeat** before the next start issues a fresh code, and the earlier one stops working.

## 8. Open items

1. The relay command names for §4 steps 2 and 3, from `d612fba` (ZEO-LEDGER).
2. **The Operator's device:** enrolling a device with `architect-restart`, `session-revoke` and `message-context`, plus its key at the gateway account. That's a host step, and it goes with the runtime upgrade (#749 D).
3. Link this SOW from the upgrade's host record when it is written.
