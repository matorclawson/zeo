---
ruling: 441
title: "Verified identity establishes WHO is at a pane, never WHAT a keystroke will do there - an unattended sender that can submit into an approval dialog can manufacture the operator's consent"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: "Principal REQUEST msg_64daa790-3dd2-474d-8402-b11a79a4c587 under corr_runtime-recovery-20260910, which read BoundTerminalTransport.Deliver and RealSendKeys in full and found that a correctly fenced target is submitted into unconditionally, whatever input state that provider process is actually in"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-unattended-bridge, operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No unattended sender submits into a target without a POSITIVE provider-supported ready-for-message indication bound to the exact session and incarnation, or an input channel that structurally cannot activate approval or authentication controls; busy, approval and UNKNOWN input states leave the message queued or held with no submission; readiness is never inferred from a live PID or from a substring scan; and an isolated receiver-mode test proves ZERO submission in approval and unknown states while ordinary queued message behaviour is preserved."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-441 — Delivery must prove input STATE, not merely identity

## 0 — The defect

`BoundTerminalTransport.Deliver` (lines 327–342) confirms process and pane
identity — correctly, and after considerable work to make that fencing sound.
`RealSendKeys` (lines 404–443) then pastes text and **unconditionally sends
Enter**.

**The same, correct, fully verified provider process can be sitting in an
approval dialog, in an authentication UI, or at ordinary message input.**
Identity establishes **who is there**. It says nothing about **what Enter means
there**.

## 1 — Why this is a safety boundary and not a polish item

This org's entire escalation model rests on three operator checkpoints: eyes on
a perceptual verdict, **credentials and approvals**, and a ruling. Those are
inviolable because a human decides them.

**An unattended process that can press Enter on an approval prompt can answer
that prompt.** Not by intending to — as a *side effect of delivering an ordinary
message*. That is the checkpoint doctrine defeated by automation, and it is the
most complete form of the shape this program keeps paying for: **an attestation
manufactured by the party that benefits from it.** Here the manufactured
artifact is the Operator's own consent.

The chain is short and entirely plausible: a queued routine message, a target
whose identity verifies exactly as designed, a provider that happens to be
prompting, and an unconditional Enter. Every component is working correctly.

## 2 — The ruling

**No unattended sender may submit into a target without one of:**

- a **POSITIVE, provider-supported ready-for-message indication**, bound to the
  **exact session and incarnation**; or
- an **input delivery mechanism whose message channel cannot activate approval or
  authentication controls** — a channel that structurally cannot answer a prompt
  is better than a check that must be right every time.

**Busy, approval and UNKNOWN input states leave the message QUEUED or HELD, with
no Enter.** Unknown is not a permissive default here; it is the common case and
it fails closed.

**Readiness is NEVER inferred from:**
- **a live PID** — liveness is not readiness, as authority is not liveness;
- **a substring scan treated as complete proof** — a heuristic read of a screen
  is an instrument, and this program has already measured how little a pane's
  visible state discriminates (31 panes, every one reporting
  `pane_current_command=claude`).

**Required proof: an isolated receiver-mode test showing ZERO SUBMISSION in
approval and unknown states, with ordinary queued message behaviour preserved.**
Both halves — a sender that never submits is not a fix.

## 3 — What this explicitly does not license

It is **not** permission to **turn off dialogs**, **change permission modes**,
**forge provider events**, or **type approvals**. Any of those would satisfy the
letter of this ruling by destroying the boundary it protects.

And: **root's presently supervised relay is MANUALLY STATE-OBSERVED. That
observation must not be promoted to unattended correctness.** A human watching
the pane is the reason today's sends are safe; the human is the mechanism, and
removing them removes it.

## 4 — Discipline ledger

- **Every component was correct and the composition was unsafe.** The fencing
  work was real and remains right. The defect is not in identity verification —
  it is in believing identity verification answered a question it was never
  asked.
- **This is the fifth distinct "X does not imply Y" in one program:** presence
  does not imply behaviour; enumeration does not imply reachability; authority
  does not imply liveness; a tool available in one context is not available in
  another; **and identity does not imply input state.** The recurring cure is
  the same: name the property you actually need, then observe *that*.
- **The dangerous version of this defect is the one that works.** A delivery
  that fails is noticed immediately. A delivery that succeeds by answering a
  prompt looks exactly like a delivery that succeeded.

## Amendment 1 — 2026-09-10 — correcting a fabricated human, and two supported channels to assess

**Raised by Principal REQUEST msg_d25155bb-4e7b-4246-8632-93c93fdc6ac5.**

**WITHDRAWN from §3:** "root's presently supervised relay is MANUALLY
STATE-OBSERVED ... A human watching the pane is the reason today's sends are
safe." **No operator watches each send.** Root performs them **in an active tool
turn with explicit UI-state inspection.** Principal's phrase
"supervised/manual observation" was ambiguous and Master resolved the ambiguity
by inventing a person. The original text stands above per append-don't-revert.

**THE RULING IS UNCHANGED, and the corrected fact does not soften it:** neither
**agent-observed normal input** nor **process liveness** is a general unattended
guarantee. What made those sends safe was an agent inspecting state inside its
own turn — which is exactly the thing an unattended watcher does not have.

**The discipline point, third instance for this seat:** an ambiguous report was
resolved toward the more reassuring reading, and the reassuring reading named a
human. **When a summary is ambiguous, the correct move is to ask what was
actually done, not to pick the interpretation that makes the current state look
better governed.**

### Two SUPPORTED channels to assess — not readiness tokens to invent

**A — Claude, via a bounded non-deciding COURIER.** `claude -p` with `--tools`,
`--max-turns` and structured output is documented at
`https://code.claude.com/docs/en/cli-reference`; non-bare `-p` sessions have
native messaging per `https://code.claude.com/docs/en/cross-session-messaging`.
A courier can invoke the **native `SendMessage` tool from its own actual provider
turn**, with a provider **`PreToolUse` guard restricting exact recipient and
payload**, retaining normal approval policy and native identity.

**This satisfies §2's PREFERRED form structurally:** a message channel that
**cannot type into receiver controls at all**, rather than a check that must
correctly detect an approval dialog every time. It costs a small provider turn
per dispatch. It does **not** acquire another session token, forge events, or
presume an external `SendMessage` HTTP API. **Avoid `--bare` — the docs say it
disables messaging.** **Verify installed 2.1.231 capability before selecting it.**

**B — Codex, via the existing lifecycle managed app-server driver**, which
already has a **structurally separate message channel**. It is usable **only for
the actual endpoint/controller that owns the thread**. **Do not resume the live
root from a new server.**

**If no supported ready indication exists for the present Codex TUI, DISPOSITION
A REVIEWED NATIVE-CHANNEL ENDPOINT OR HANDOVER PATH EXPLICITLY** — do not ship an
always-held adapter, and do not guess from terminal text. An adapter that holds
forever is a deliverable that cannot fail and cannot work; naming the gap is
better than shipping a permanent hold.

**Neither option is authorization to bypass approval or refusal controls, and no
courier is launched by this amendment.**

## Amendment 2 — 2026-09-10 — the always-held adapter A1 warned about was ALREADY IN THE TREE; readiness returns to the critical path

**Raised by Principal DECISION msg_1a688b58-72b2-44c5-a229-0a19d5cda6b6 under
`corr_runtime-recovery-20260910`, from a goal-backward review of the active
completion chain.**

### The omission, in bytes

`cmd/zeo/bridge_watcher.go` constructs `NewBoundTerminalTransport` **without
setting `Readiness.Observe`**. `bound_terminal.go:378-409` **deliberately leaves
it nil.** `Deliver` pastes and then **ALWAYS refuses submission at line 463**.
**No non-test readiness implementation exists in `cmd/zeo` or in
`internal/unattendedbridge`.**

**Consequence, stated plainly: a final canonical resolver, plus the receiver
result CLI, plus every adapter test green, STILL CANNOT PRODUCE UNATTENDED
DELIVERY.** The production sender is structurally inert.

### Why this belongs in THIS ruling and not only in a stream SOW

**Amendment 1 already forbade the exact artifact that was sitting in the tree
while it was written:** *"do not ship an always-held adapter ... An adapter that
holds forever is a deliverable that cannot fail and cannot work."* A permanent
nil observer is that adapter. **The ruling stated the prohibition in the
abstract and neither Principal nor Master traced the send path to find the
concrete instance already present.** A prohibition written without checking
whether the thing prohibited already exists is a rule aimed at the future that
misses the present.

**This is HOLLOW under CLAUDE.md's Level-4 rule** — trace the data to its
endpoint; a chain ending in a nil is hollow no matter how green the types are.
**Master's own failure is specific: I reviewed and sequenced the receiver and
resolver work for multiple rounds without once asking whether the sender they
feed could send.** Grading the parts against their own tests is not grading the
goal.

### Disposition

1. **R441 readiness / native-channel resolution returns to the EXPLICIT CRITICAL
   PATH, ahead of any supervisor install.** Always-held is not a solution; that
   is restated, not newly decided.
2. **Reassess the previously proven actual Claude native courier one-way
   delivery (SOW-66).** Its known limitation — no native reply awaited after
   exit — **no longer blocks a roundtrip**, because the durable receiver-result
   path is now authorized: **the native send completes and exits; the real
   receiving Master, Sparring or Principal independently submits the exact
   fence, attempt and result to canonical storage; the watcher reads it after
   courier exit.** The proven one-way channel and the durable receiver result
   **compose** into the roundtrip neither provides alone.
3. **VERIFY THIS EXACT COMPOSITION BEFORE SELECTING IT.** If a different
   supported channel is chosen, **file the concrete evidence and bring a
   ruling** — no silent substitution.
4. **Two hard prohibitions: no substring readiness heuristic, and no permanent
   nil observer.** §2 already bans readiness by substring; a nil observer that
   always refuses is the same evasion with the opposite sign — a safety
   mechanism with no liveness.
5. **Channel coverage is treated explicitly PER ACTUAL SEAT.** For the present
   Codex TUI **there is still no demonstrated unattended inbound channel**; it
   is not assumed. The Operator-requested Claude Principal is a **possible**
   reviewed handover destination **once real identity, ResumeReceipt and
   authority are verified**; until then the live root remains under active
   oversight and **is never resumed or adopted through a new app-server**.

### What this amendment does not license

It claims **no unsupported external SendMessage API**, **impersonates no
sender**, and **changes no permission mode**. The bounded courier invokes its own
provider-native tool under the existing recipient and payload guard. **No courier
is launched by this amendment.** Existing bound-terminal static and isolated
tests remain useful but **are not deployment readiness**.

## Amendment 3 — 2026-09-10 — a state nothing advances is the same defect as an observer that never reports

**Raised by Principal EVIDENCE msg_1cc280f6-e430-4c74-afde-c178017a1a97 under
`corr_runtime-recovery-20260910`, from an EXECUTED isolated controller-recovery
run against pristine `56cdede` (request `5ac6f39a…`, log 13724 bytes SHA256
`4bc33ebe0fff2b16761fbea63749d7eccd7a8ea1eceb6bde6a43ae5923bcd0e3`, full log
read, no fixture error, three sibling cases passing).**

### The executed defect

A valid receipt and a valid `STATUS_REPORTED` were persisted; a `CONTROL_CONSUMED`
event was then committed, modelling a crash before `COMPLETED`. A fresh `Store`
and `Controller` `Tick` **leave `CONTROL_CONSUMED` forever** — `controller.go`
handles pending, dispatching, injected and overdue, and its **`default` returns
nil.**

**This is a SECOND crash window, distinct from PutReceipt-before-consumption.**
It is the worse of the two: the receipt is valid, the work is genuinely done, and
the system will never say so.

### The generalization this amendment adds

Amendment 2 forbade **a permanent nil observer**. That prohibition was correct and
too narrow. The same defect has now appeared three times in one engagement in
three different costumes:

1. an **always-held adapter** — Amendment 1 forbade it in the abstract while the
   artifact already sat in the tree;
2. a **nil `Readiness.Observe`** whose `Deliver` refused unconditionally;
3. a **nil `default` transition** for a lifecycle state that is reachable and
   durable.

**RULE: no reachable state may exist that nothing advances. An unhandled
`default` that returns nil is a PERMANENT HOLD wearing the syntax of a
no-op.** A switch over lifecycle states either handles every reachable state or
**refuses explicitly and loudly** on the ones it does not — silence is not a
safe default, because a stalled pipeline and a healthy idle one are
indistinguishable from outside.

**Corollary — audit, do not patch.** When one instance is found, every switch on
lifecycle state in that scope is audited for a silent nil default. Three
instances arrived one at a time precisely because each was fixed as an incident
rather than as a class.

### The bound on the repair, so the cure is not worse

Resuming a stalled terminal transition must **resume from the EXISTING validated
durable receipt, with NO re-poll and NO re-send** — the receipt is already the
evidence, and a re-send would be a duplicate external effect for a completed act,
which RULING-440 Amendment 2 forbids independently. **Per-kind outcome and
handover verification are enforced on the recovery path exactly as on the live
path.** **An invalid or missing receipt MUST NOT ADVANCE** — a fix that advances
unconditionally converts a stall into a FABRICATED COMPLETION, which is worse
than the stall it replaces. **Both sides of the consumption boundary are tested**,
since the window is defined by that boundary.
