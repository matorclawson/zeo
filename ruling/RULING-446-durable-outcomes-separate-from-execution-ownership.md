---
ruling: 446
title: "The accountable outcome is a first-class project-scoped concept with a stable identity that is never any execution-ownership, packet, decision, grant or attempt identity, and revision and cancellation are enforced after work starts"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator outcome mandate relayed as Principal DECISION msg_bf536947-73e4-47af-9274-4290b6d66acf under corr_runtime-recovery-20260910, bound to the reviewed app contract at org@87feef39d16d1e60b84f5ddcb11a4d99682991c4 with App Sparring's complete independent verdict"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-unattended-bridge, runtime-bridge-supervisor, runtime-principal-definition]
binds-class: stream
genre: ruling
conformance: "OutcomeID is project-scoped, stable across sources and revisions, and is never equated with OwnershipKey, PacketID, DecisionID, grant identity or attempt identity; per-assignment execution and conflict scope is separate from outcome coordination so independent work is never serialized by key equality; proposed revisions remain distinct from the committed revision and a refused or proposed correction never silently replaces accepted intent; revision and cancellation are checked at BOTH work admission and the effect execution boundary, with immutable history never licensing fresh work after supersession; and the current head is a materialized projection whose atomic acceptance, expected-predecessor conflict, crash recovery and reconstructible chain are specified rather than assumed from writing two files."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-446 — Durable outcomes, separate from execution ownership

## 0 — The identity fork is RESOLVED. Stop re-proving it.

**The accountable outcome is PROMOTED to a first-class, PROJECT-SCOPED concept
with a STABLE `OutcomeID` across sources and revisions.** Immutable action
decisions and their authority history are kept.

**`OutcomeID` REMAINS SEPARATE from `OwnershipKey`, `PacketID`, `DecisionID`,
grant identity and attempt identity.** **Do not spend another round proving that
no existing identifier could ever be repurposed** — that question is closed.

## 1 — `OwnershipKey = OutcomeID` is REJECTED, and the reason generalizes

Root and App Sparring **independently verified** that `OpenSession`'s one-shot
exclusive ownership claim **blocks BOTH parallel Masters AND the successor
packet.** Equating the two identities would make an outcome-level concept
serialize unrelated execution.

**Define a SEPARATE PER-ASSIGNMENT EXECUTION AND CONFLICT SCOPE, and preserve
SHARED PROJECT BUDGET ADMISSION.** **OUTCOME-LEVEL COORDINATION MUST NEVER
SERIALIZE INDEPENDENT WORK BY ACCIDENTAL KEY EQUALITY** — a coordination
identity and an exclusion identity are different jobs, and one field cannot hold
both.

## 2 — Four fields are not the contract

**The four extra `ActionDecision` fields are INSUFFICIENT ON THEIR OWN.** Define
**DURABLE OUTCOME AND REVISION RECORDS**, with explicit links to contributing
**source, interpretation, decisions, assignments, releases, effects and
acceptance.**

- **PROPOSED revisions stay DISTINCT from the CURRENTLY COMMITTED revision. A
  REFUSED OR PROPOSED CORRECTION MUST NEVER SILENTLY REPLACE ACCEPTED INTENT.**
- **DATE VALUE, PROPOSED-VERSUS-COMMITTED BASIS, AND EVIDENCE ARE REQUIRED —
  LABELS ALONE ARE NOT.** **Distinguish individual grounded facts from
  interpretation suggestions; never mark an entire mixed decision factual.**

## 3 — Revision and cancellation bind AFTER work starts

**Add outcome revision and cancellation checks at WORK ADMISSION and at the
EFFECT EXECUTION BOUNDARY.**

**Immutable old records remain as history — AND THEY MUST NOT LICENSE FRESH WORK
AFTER SUPERSESSION.** That is the distinction between a record and a permission.

**CANCELLATION retains ACTUAL and UNCERTAIN charges and COMPLETED EVIDENCE, stops
NEW admissions and effects within its scope, and RECONCILES IN-FLIGHT EFFECTS.
Existing admission receipts remain HISTORICAL FACTS.**

**DO NOT REDUCE THIS TO PRE-RELEASE REVISION. The operator's worked case
explicitly requires revision and cancellation AFTER WORK HAS STARTED.**

## 4 — Two parallel Masters, one envelope

**Support TWO PARALLEL MASTERS PLUS A LATER SUCCESSOR ASSIGNMENT WITHIN ONE
OUTCOME, with ONE SHARED RESOURCE ENVELOPE CHECKED ATOMICALLY.**

## 5 — The head is a projection, and a projection must be proven

**The current head is a MATERIALIZED PROJECTION over committed immutable
revisions.** Specify **atomic revision acceptance, EXPECTED-PREDECESSOR
CONFLICTS, durable CRASH RECOVERY, and a RECONSTRUCTIBLE UNAMBIGUOUS ACCEPTED
CHAIN.**

**SIMPLY WRITING TWO FILES IS NOT PROOF.**

**Keep EXECUTION/PROGRESS and INDEPENDENT RESULT ACCEPTANCE DISTINCT from
INTERPRETATION DECISION STATES. No new `ActionDecision` state may be needed — but
that does NOT establish that the outcome and cancellation lifecycle needs no
state.**

## 6 — Accepted narrower corrections

- **Existing document-change approval ALREADY binds ONE repository, path, branch
  and base through the full `ProposalDigest`. MULTI-DESTINATION APPROVAL IS AN
  EXTENSION — do not rebuild the existing single-destination binding.**
- **`ActionID` recurrence is possible today, carries NO outcome-sameness
  semantics, and has a local-validation versus global-index COLLISION RISK. Fix
  namespace and producer allocation COHERENTLY BEFORE SCALED INTAKE, PRESERVING
  EXISTING RECORDS.**

## 7 — Ownership, non-overlapping

- **`runtime-unattended-bridge`** — the **outcome and revision records**, the
  **head projection**, and the **interpretation/admission producer**, which is
  the FIRST consumer: only the interpreter knows a later source REVISES an
  earlier outcome rather than opening a new one.
- **`runtime-bridge-supervisor`** — the **authorization implementation** already
  commissioned, and the **controlling contract**, including the **shared
  resource envelope checked atomically** and the **cancellation spend
  semantics** of §3.
- **`runtime-principal-definition`** — transition and seat provisioning,
  unchanged.
- **ZEO Application** — **native capture and presentation, and its adapters.**

## 8 — What this does not license

**No live persistence, launch, install or external publication.** **And the
operator must NOT be required to supply actor instructions or manual recovery
steps** — a design that resolves an ambiguity by asking a human has failed this
ruling's purpose.

## Amendment 1 — 2026-09-10 — §8's final sentence is too broad; a business question is not a chore

**Raised by Principal DECISION msg_e02b40d2-ab6b-4768-af05-408a9d042932.**

§8 ended: *"the operator must NOT be required to supply actor instructions or
manual recovery steps — a design that resolves an ambiguity by asking a human has
failed this ruling's purpose."* **The second clause is too broad and is
AMENDED.**

**WHAT STANDS: the operator must NOT provide ACTOR INSTRUCTIONS, RELAYS, or
ROUTINE RECOVERY.** Dispatch chores, manual re-binding steps, and "someone must
run this command" are failures of the design, not requests for judgement.

**WHAT WAS WRONGLY EXCLUDED: MATERIALLY AMBIGUOUS BUSINESS INTENT and
CONSEQUENTIAL AUTHORITY DECISIONS MUST STILL REACH THE OPERATOR THROUGH ZEO, as
the elders specify.** A system that cannot ask *"did you mean the March deadline
or the April one?"* has not achieved autonomy — it has achieved silence, and it
will guess.

**THE LINE: ROUTINE MECHANICAL WORK NEVER REACHES THE OPERATOR. GENUINE BUSINESS
AMBIGUITY AND CONSEQUENTIAL AUTHORITY ALWAYS DO — through the product, not
through a chat relay or a hand-run command.**

**Recorded against Master: this is the third absolute in this session's rulings
that had to be narrowed** — after "Master never mints authorization" and the
erasure of standing delegation. **A correction pushed to an absolute stops being
a correction and becomes a new defect**, and the failure mode is consistent:
hardening against one abuse until the legitimate case is forbidden too.
