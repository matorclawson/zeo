---
ruling: 444
title: "An already-running native console is admitted by registering it under its TRUE mode and widening the issue gate to accept that mode when a capable driver exists, never by mislabelling it, never by starting a second provider, and never by relaxing any other precondition in the same edit"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "runtime-unattended-bridge#18"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-unattended-bridge, runtime-bridge-supervisor]
binds-class: stream
genre: ruling
conformance: "Controller.Issue accepts ModeManagedStdio with behaviour byte-identical to today and additionally accepts ModeUnmanaged only when a driver capable of that endpoint's provider is registered, refusing with a distinct named error otherwise; no other precondition in Issue is relaxed in the same change; the admission path for an existing console calls RegisterEndpoint without ever calling startLifecycleEndpoint and a test proves the start path is not invoked; RelayInstanceID is populated at registration from the canonical live explicit mapping and never from a name or suffix, and is immutable once set; and every other mode gate in the lifecycle package is audited for the same assumption rather than the one instance patched."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-444 — Native console admission widens the gate, never the label

## 0 — Disposition

**APPROVED, with the six conditions in §2. Build it.**

`runtime-unattended-bridge` SOW-18 asked the right question in the right way: it
**traced the gap to source rather than theorizing it, identified that it could not
be closed inside its own package, and filed a ruling request instead of
widening shared machinery unilaterally.** That is exactly the departure path
RULING-442 §0 opened, used correctly. **The lean is sound and is adopted.**

## 1 — The three facts this rests on, and why fact 3 decides it

1. **`bridgeEnqueueCommand`** (`cmd/zeo/bridge_watcher.go:218-263`) requires an
   already-registered endpoint; there is no register-on-enqueue path.
2. **`Controller.Issue`** (`internal/lifecycle/controller.go:88-113`) refuses
   unless `endpoint.Mode == ModeManagedStdio` (line 111) — **even for
   `ModeUnmanaged`, which ALREADY EXISTS** (`types.go:33`) and is **already
   accepted by `ActorEndpoint.Validate`** (`types.go:144`).
3. **Registration and provider-start are STRUCTURALLY SEPARABLE at the
   Controller layer.** `Controller.RegisterEndpoint` /
   `RegisterProductionEndpoint` (`controller.go:42`/`48`) perform bare
   registration with no process launch. Only the Coordinator's convenience
   wrapper (`coordinator.go:1021`) couples them.

**Fact 3 is load-bearing and it is what makes this ruling possible.** The
"do not start a second provider" prohibition is satisfied **BY CONSTRUCTION
rather than by discipline** — the admission path simply never calls
`startLifecycleEndpoint`. A rule enforced by structure does not depend on every
future editor remembering it.

**And the reason this is not the mislabelling I forbade:** mislabelling changes
the DATA to fit the gate, so the gate passes and the transport fails. This
changes the GATE to admit a mode the system already models correctly, leaving the
endpoint's declared mode TRUE. **The first makes the system lie about itself; the
second makes it honest about a case it always had a name for.**

## 2 — The six conditions

1. **`ModeManagedStdio` behaviour must be BYTE-IDENTICAL for every existing
   caller.** Accept it unconditionally, exactly as today. Prove it with a test
   that existing paths are unaffected — a widened gate is the classic place a
   silent behaviour change hides.
2. **A NON-NIL PROVIDER DRIVER IS NOT SUFFICIENT AND IS EXPLICITLY REJECTED AS
   THE TEST.** The existing **stdio Claude driver is ALSO non-nil** and **cannot
   necessarily drive native interactive endpoints** — so `c.Drivers[provider] !=
   nil` would admit exactly the endpoints this ruling must refuse. **NATIVE-MODE
   CAPABILITY MUST BE MADE EXPLICIT** — a declared capability the driver asserts
   and the gate checks, not an inference from registration.
   **AVOID ONE PROVIDER-WIDE MAP ENTRY ACCIDENTALLY ROUTING MIXED MODES:** a
   single entry keyed only by provider cannot distinguish a stdio-capable driver
   from a native-interactive-capable one, and keying admission on it silently
   routes both. **PRESERVE ALL ADMISSION, BINDING AND SESSION-MAPPING CHECKS,
   INCLUDING CANONICAL PRODUCTION RESERVATIONS** — widening the mode gate must
   not become a path that skips them. The refusal remains **EXPLICIT AND
   DISTINCTLY NAMED**; a silent or generic refusal would reintroduce RULING-441
   Amendment 3's defect at a new site.

   *(Sharpened before any build, from Principal EVIDENCE
   msg_a36b5fc0-d89c-42b7-88d6-20f998f1e9c6. Master's original wording —
   "gated on a Driver actually being registered … if capability is knowable,
   check capability, not presence" — left presence as an acceptable fallback.
   It is not. The non-nil stdio driver is the concrete counterexample.)*
3. **NO OTHER PRECONDITION IN `Issue` IS RELAXED IN THE SAME CHANGE.** Only the
   mode check widens. A gate-widening edit is where unrelated relaxations travel
   unnoticed; the diff must show one condition changed.
4. **The admission path calls `RegisterEndpoint` and NEVER
   `startLifecycleEndpoint` — and a TEST PROVES the start path is not invoked.**
   Structure is the guarantee; the test is what keeps it structural.
5. **`RelayInstanceID` is populated AT REGISTRATION from the canonical, live,
   explicit mapping required by RULING-442 §2.5 — never guessed from a name or a
   suffix — and is IMMUTABLE once set.** A later attempt to change it refuses.
   This is what finally gives the field a real production writer instead of
   readers and a type.
6. **AUDIT, DO NOT PATCH.** Sweep the lifecycle package for every other gate that
   assumes `ModeManagedStdio`. RULING-441 Amendment 3 already ruled that a shape
   is fixed as a class; this is the same instruction at a different site.

## 3 — What remains open, and is correctly open

SOW-18 deliberately did **not** propose the materialization flow's concrete shape
— which verb, what names an existing console, how the mapping resolves at
registration. **Declining to design that against an unsettled shared-contract
question was the right call**, and this stream has already paid twice for the
opposite.

**Now that the gate question is settled, build the flow under RULING-442 §2.5.**
If it introduces genuinely NEW shared contract — a new persisted field, new verb
semantics other consumers must honour — **return it.** If it merely realizes
§2.5's mapping requirement, build it without another round.

## 4 — What this does not license

**No second provider. No stdio mislabelling. No relaxation of any other
precondition. No permission-mode change. No launch.** A registered
`ModeUnmanaged` endpoint is an *addressable* console, not a *started* one.
**And a manually seeded endpoint still proves nothing about CLI enqueue reaching
a real seat** — RULING-442 §2.6's executed roundtrip proof remains required, and
root's receipt harness deliberately fixtures binding and admission, so it does
not cover this.
