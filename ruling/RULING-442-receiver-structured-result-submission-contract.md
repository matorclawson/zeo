---
ruling: 442
title: "A durable business result binds the frozen delivery incarnation and not merely an active instance name, its receipt identity survives restart, its validation is wired rather than claimed, and its transport proves an executed roundtrip rather than a traced design"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "runtime-unattended-bridge#15"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-unattended-bridge, runtime-bridge-supervisor]
binds-class: stream
genre: ruling
conformance: "A business-result submission binds the frozen delivery incarnation, the exact immutable dispatch fence matched against the full fence history, and the exact attempt, with a same-named active instance never accepted as incarnation equality; the receiver operation actually records BOTH consumption and result so the poller can complete, with the two records kept distinct; the ActorReceipt identity is persisted or deterministically derived so it is stable across Poll and restart under an immutable-write store; per-kind result validation is either wired to a real command reader or left to the Controller's mandatory Validate, never duplicated or claimed from unseen context; the endpoint to relay-instance to provider-ref mapping is canonical and explicit rather than sidestepped; and the transport carries a bounded deadline, matches the native tool result to the exact tool call, recipient and payload, admits at most one send per dispatch, treats interruption after send as ambiguous rather than failed, and is proven by an executed courier-exit then receiver-submit then watcher-restart roundtrip rather than by a source trace."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-442 — The receiver's structured result submission contract

## 0 — Disposition

**`runtime-unattended-bridge` SOW-15's §2 schema and §4 native-courier
composition are AUTHORIZED TO IMPLEMENT under the contract in §2 below, with
normal review and isolated testing.** The contract below is the complete one;
**build against it, not against SOW-15 as written.**

**No further design-only round is required for implementation choices that
satisfy this exact contract.** A choice that DEPARTS from the shared contract
comes back for a ruling; a choice that merely realizes it does not. **The
canonical mapping (§2.5) is implemented and reviewed — it is never replaced by
endpoint or name guessing.**

**This is implementation authorization ONLY. It is never a live native send, a
launch, a supervisor install, or any permission-control release.**

**The proposal's real merits stand:** it reuses `ack_bound`'s proven refusal
discipline instead of inventing a second one, keeps consumption and completion as
independent facts, extends the existing `message_status_payload` read rather than
adding a primitive, and gets attempt-equality right in its first draft — the
defect that had to be found behaviourally in `ack_bound` this session is absent
here by construction.

**But as written it still never completes**, and that is the finding that governs
everything else.

## 1 — Master's own two errors in the first draft of this ruling, withdrawn

This ruling was drafted once, failed its gate before landing, and is being
rewritten rather than amended. **Two statements in that draft were wrong and are
withdrawn now rather than corrected quietly later:**

1. **Master PRAISED the receiver-supplied-`--instance` design as "sidestepping
   the namespace question — the receiver knows its own identity; the sender
   should not have to invent it." THAT IS FALSE.** `SendMessage` still needs the
   relay `to_instance`, and the native `SendMessage` still needs the exact
   provider ref, while lifecycle uses `endpoint_` ids. **Nothing is sidestepped;
   the mapping is merely unwritten.** See §2.5.
2. **Master required the allowlist check "at write time or in `Poll` against
   `ActorReceipt.Validate`", repeating SOW-15's claim that `Poll` reads the
   existing per-kind allowlist. `Poll` RECEIVES NO `command.Kind` AND NO `Store`
   ARGUMENT — there is no wired command reader.** Master reviewed a claim about
   code against the SOW's description of that code instead of the code. **That is
   precisely the failure this org's doctrine names first**, committed in a ruling
   whose subject is grounding checks against canonical facts. See §2.4.

## 2 — The contract (build against this)

### 2.1 — Bind the frozen INCARNATION, not an active name

**Add `business_result_incarnation`.** Compare the current effective
`recipient.runtime_address` against the **frozen `delivery_incarnation`**, under
the established locks, and **preserve that frozen value**. A **missing or changed
incarnation REFUSES**.

**Being active with the same instance name is NOT equality.** A restarted seat
reusing its name is a different incarnation, and a result submitted by it answers
a delivery that no longer exists.

**`Poll` independently checks the result incarnation, the receipt incarnation and
the target mapping** — three checks, not one reused verdict.

**Also add `business_result_dispatch_fence`, matched by exact immutable content
against the FULL fence history (`All`), never `Latest`** — the correction already
made to `Poll` and the ack CLI this session, for the same reason: a second fence
minted but never dispatched must not invalidate a legitimate result answering the
earlier one.

### 2.2 — Repeat semantics, and the completion gap that makes the design inert

**Repeat semantics, explicit:** an identical same-attempt submission is
**idempotent and retains the ORIGINAL recorded time**; a conflicting repeat is
**REFUSED with no silent overwrite**; **a newer delivery must not classify an
older result as current**; prior evidence is **preserved**. **Validate the
`status_report` JSON before write**, and treat its content strictly as DATA,
never as instructions.

**THE GOVERNING DEFECT: SOW-15's receiver step calls only
`submit-business-result`, while `Poll` requires a consumed acknowledgement. AS
WRITTEN, THE LOOP STILL NEVER COMPLETES.** This is the original defect — the
prompt asks for one thing and the watcher waits for another — **reproduced inside
its own fix.**

**Remedy: either the delivered instructions or ONE explicit combined receiver CLI
operation must actually perform BOTH acts, while keeping their records
DISTINCT.** Consumption and completion stay separate facts; what must not stay
separate is the receiver's obligation to produce both.

**Test both orders: result-before-ack and ack-before-result.**

### 2.3 — Receipt identity must survive a restart

**`Store.PutReceipt` uses `writeImmutable`.** A newly minted random receipt id on
each `Poll` therefore **fails recovery when `PutReceipt` succeeds and the next
transition crashes** — the second write cannot replace the first.

**Persist, or deterministically derive, the SAME receipt id from the canonical
submission.** Carry the **actual receiver `NextAction`/`SafeBoundary` where
applicable — never invented business assertions.**

**SETTLED, not deferred: implement the existing FULL `ActorReceipt` JSON payload
PLUS explicit envelope recipient, attempt, incarnation and fence metadata.** A
second, partially equivalent result schema is REFUSED — two nearly-identical
schemas is the two-sources-of-truth trap. **If implementation shows the full
payload genuinely cannot be reused, that is a shared-contract departure: return
with the specific reason before building any partial mirror.**

### 2.4 — Wire the validation or defer it; never claim it

`Poll` has **no `command.Kind` and no `Store` argument**. Therefore: **either
WIRE a real command reader and call the EXISTING validation, or retain the
Controller's mandatory `ActorReceipt.Validate` as the sole gate.** **Do not
duplicate an allowlist, and do not claim command context that is not passed in.**

### 2.5 — The canonical mapping is required, not sidestepped

**Require an explicit canonical `endpoint_` → relay `to_instance` → provider-ref
mapping, preserving `runtime_address` provider-session semantics.** The existing
`ListAgents` proof carries a native ref and a tmux location — **not the full
provider UUID.** **Do not guess identity from a name or a suffix.** This mapping
is part of the approved implementation contract, not a follow-up.

### 2.6 — Transport: bounded, matched, single-send, ambiguity-preserving, PROVEN

- **A bounded deadline.**
- **The native tool result verified and matched to the EXACT tool call, recipient
  and payload** — not merely a success shape.
- **Refusal, timeout and ambiguous outcomes handled WITHOUT BLIND RESEND.**
- **The guard admits AT MOST ONE SEND PER DISPATCH.** The old capability guard
  **admitted repeated identical sends** — a guard that cannot count is not a
  guard. Its refusal path is exercised by test (non-matching recipient AND
  non-matching payload), and the generated guard's digest is recorded in the
  dispatch record.
- **External interruption after send but before result is AMBIGUOUS, NOT
  DEFINITELY FAILED**, and is preserved as ambiguous — RULING-440 A2.
- **A POSITIVE, REAL proof is required: courier exits → receiver submits →
  watcher restarts → completion**, alongside the negatives. **A source trace is
  NOT an executed composition proof.**

### 2.7 — The submission CLI authenticates nobody. Record it.

`submit_business_result` checks `by_instance == msg.to_instance`, proving the
message was ADDRESSED to that instance — **not that the caller IS it.** Inherited
from `ack_bound`; not a blocker; **recorded as a known limit and never described
as identity proof.**

## 3 — What this ruling does not license

No launch. No permission-mode change. No `--bare`. No sender impersonation. No
unsupported external API. No supervisor install. The live root is never resumed
or adopted through a new app-server. **RULING-441 Amendment 2 stands unchanged:
no substring readiness heuristic, and no permanent nil observer** — this
composition replaces the inert transport; it does not excuse it.

## 4 — Tooling note, recorded because it binds every seat

**This ruling's id was NOT produced by `zeo mint ruling`.** That verb is unusable
in this corpus: `next_ruling_id` returns 442 in 0.23s, while
`scan_ref_ruling_claims` — documented in-source as an *advisory* widening of the
mint's field of view — runs `git fetch --all` then walks every `refs/remotes/*`
ref with a per-ref subprocess, exceeding 120s and never completing across two
attempts. The id is the canonical value `next_ruling_id` itself computed. **This
blocks any seat filing a new ruling, not only Master**; the advisory scan should
be bounded or skippable.

## Amendment 1 — 2026-09-10 — the terminal-binding field that implements §2.5, and default-deny by seat type

**Raised by `runtime-unattended-bridge`#26, resubmitted after Master returned
#25 for an incomplete consumer enumeration.**

§2.5 required an explicit canonical `endpoint_` → relay-instance → provider-ref
mapping, never guessed from a name or suffix. **This amendment rules on the
field that carries the terminal half of it.**

### APPROVED

**`native_session_name: str | None` plus `native_session_bound_at` on relay.py's
`SeatInstance`**, written only by a new `bind_native_session()` and its CLI verb,
with `ack_bound`'s refusal ladder: first bind sets, an identical repeat is
idempotent, a conflicting repeat is refused. Consumers limited to
`relayResolveInstance`/`ResolveInstance`, a `NativeSessionNameCorrelationKey`,
and audit output. **The Go side is untouched.**

### Why the orthogonality argument now holds

`runtime_address` carries **two different meanings in two clusters**, which is
precisely what the incomplete first enumeration hid:
- **Delivery cluster** — current provider-session identity, **expected to change
  on replacement**; `begin_delivery_attempt` freezes it, and `ack_bound` and
  `submit_business_result` compare against `delivery_incarnation`.
- **Authority cluster** — one third of a reviewed, approved ownership binding
  that `register()`'s principal branch treats as **DELIBERATELY IMMUTABLE once
  granted**, refusing any change outright, with the code's own comment naming
  RULING-438's silent-redirect pattern one layer up. **The non-principal branch
  of the SAME function rebinds it freely.**

`native_session_name` answers a third question — **which physical terminal a seat
is bound to, a routing fact meant to SURVIVE provider replacement** — and
participates in neither. **The orthogonality holds because the new field is
absent from both semantics, not because the two clusters agree.**

### Four binding conditions

1. **`native_session_name` IS NEVER READ BY ANY AUTHORITY-PATH FUNCTION.** Not
   by `write_authority` computation, not by `decider_instance_id` resolution, not
   by the three-field approved binding. **This is enforced and tested, not
   intended.**
2. **The refusal for principal rows lives in `bind_native_session()` ITSELF, not
   only in the CLI**, and carries a test. A CLI-only guard is bypassed by the
   next caller.
3. **DEFAULT-DENY BY SEAT TYPE. Refusing only `principal` is an ALLOW-LIST
   INVERTED:** any privileged `seat_type` added later becomes silently bindable
   because nobody remembered to forbid it. **Enumerate the seat types that MAY be
   bound and refuse everything else** — absence must never read as permission.
4. **A rebind PRESERVES THE PRIOR VALUE DURABLY** — appended, never overwritten —
   so a redirect is reconstructable after the fact. An audited write whose prior
   value is gone is an audit trail with one entry.

### Recorded, because the stream found it and Master did not

Master's return named an incomplete enumeration. **The stream then found a
misattribution inside even the four originally named: `mark_delivered` was
credited with freezing `runtime_address` and contains ZERO references to it —
the freeze is in `begin_delivery_attempt`, a function the first proposal never
named.** Master's own grep established that `mark_delivered` was absent; **it did
not establish where the behaviour actually lived.** Finding the real site
required reading the functions, not the field.

## Amendment 2 — 2026-09-10 — the Principal route: approved, with the mirror case required

**Raised by `runtime-unattended-bridge`#28.**

### APPROVED IN DESIGN

The Principal seat is excluded from `bind_native_session()` by Amendment 1, and
that exclusion stands. **The proposed route does not touch it.** Instead a
distinct authority-record field, **`decider_native_session_name`**, is written
**only** by `bootstrap_principal_authority` / `promote_principal_authority` — the
two already-reviewed authority-transition functions that already own
`runtime_address` — nulled on demotion inside the **same atomic write** as every
other `_DECIDER_ADDRESS_FIELDS` entry, and carried forward from the incoming
decider's own pre-promotion row in that same write.

**Authority and the decider's terminal binding transition TOGETHER, as one fact,
never independently and never silently.** That is the correct shape, and it is
the property Amendment 1's exclusion made necessary rather than a way around it.

### Condition 1 is CLARIFIED, not waived

Amendment 1 required that **`native_session_name` is never read by any
authority-path function.** That condition **stands unchanged for
`SeatInstance.native_session_name`** — the per-seat routing fact.

**`decider_native_session_name` is a DIFFERENT field on the AUTHORITY RECORD**,
and it is authority-path **by construction**. Extending `register()`'s
principal-branch ownership-binding comparison to treat it as a fourth immutable
component **makes that check MORE restrictive, relaxes nothing, and is
permitted.** **The two fields must never be merged, and the routing field must
never acquire authority meaning by being copied into one.**

### REQUIRED before build: the mirror case

§4 traces **provider replaced, pane survives**. **It does not trace the mirror:
PANE REPLACED, AUTHORITY UNCHANGED** — the decider's terminal dies and is
recreated with a new session name while the same seat legitimately holds
authority.

Under the proposal as written, `decider_native_session_name` is immutable except
through bootstrap/promote. **So recovering a decider's terminal would require an
AUTHORITY TRANSITION — coupling ordinary terminal maintenance to a change of who
decides.** The alternative is a decider that is simply unreachable by courier
until one is performed.

**Resolve it explicitly, either way:**
- **Accept the coupling** — state plainly that a decider's terminal cannot be
  re-bound without an authority act, and that this is a deliberate cost; or
- **Propose a reviewed re-bind path** that updates the decider's terminal without
  changing authority — which is itself governed, audited, preserves the prior
  value, and **cannot become a way to move the deciding seat's delivery target
  quietly.**

**Do not leave it untraced.** The original design died on a case nobody walked;
**this is that case, mirrored, and it is the one an ordinary tmux restart
produces.**

## Amendment 3 — 2026-09-10 — the mirror case is resolved by a governed same-authority rebind, not by accepting the coupling

**Raised by Principal EVIDENCE msg_eed55c4d-1b03-4683-af05-44e233eb77e9, having
read Amendment 2 in full.**

Amendment 2 offered two ways to resolve the pane-replaced-authority-unchanged
case: **accept the coupling** (a decider's terminal cannot be re-bound without an
authority act), or **propose a governed re-bind path**.

**THE FIRST OPTION IS REJECTED, AND MASTER SHOULD NOT HAVE OFFERED IT AS AN
EQUAL.** Requiring an authority transition to recover an ordinary terminal
**retains operational friction and does not satisfy robust unattended
recovery** — which is the charter. A design in which a routine tmux restart
demands a change of who decides is not an unattended runtime; **it is a manual
runtime with extra steps.** Amendment 2 presented the two options as equally
legitimate; measured against the goal, they are not.

### The resolution

**A GOVERNED, AUDITED TERMINAL REBIND THAT PRESERVES AUTHORITY.** Before
updating, it checks **the expected current authority GENERATION** and **the prior
binding**. It preserves the **current authority field separation** established in
Amendment 2 — the per-seat routing field and the decider field remain distinct
and are never merged. **It does NOT expand the per-seat allow-list;** `principal`
stays excluded from `bind_native_session()`.

### Required of the owner

**Propose the bounded SAME-AUTHORITY RECOVERY CONTRACT, with EXACT
COUNTEREXAMPLES, for review before build.** The counterexamples are the point:
this path updates the delivery target of the seat holding deciding authority
**without any authority act**, so it must be demonstrably impossible to use it to
move that target quietly. **At minimum: a stale authority generation must refuse;
a mismatched prior binding must refuse; and the audit record must make an
exercised rebind reconstructable after the fact.**

## Amendment 4 — 2026-09-10 — the same-authority recovery contract: approved, with the generation's own stability made a condition

**Raised by `runtime-unattended-bridge`#31, answering Amendment 3.**

### APPROVED

**`rebind_decider_native_session()` writing ONLY the routing field, gated by two
independent compare-and-swap guards, with a durable audit entry.**

- **Guard A — expected authority generation**, computed as
  `_decider_authority_generation(record)`: **the count of entries tagged
  `"event": "bootstrap"` or `"promote"`** in the existing append-only `history`
  list. **No new schema field.**
- **Guard B — expected prior binding** on the current
  `decider_native_session_name`.
- **The rebind's own audit entry carries a DISTINCT `"event"` tag and is FILTERED
  OUT of the generation count, so a rebind never advances the counter** — which
  is what lets back-to-back rebinds work without invalidating each other.
- The audit entry records `authority_generation_at_rebind`, making an exercised
  rebind reconstructable.

**Both guards are load-bearing and neither substitutes for the other: Guard A
catches an authority change; Guard B catches a CONCURRENT REBIND, which Guard A
cannot see precisely because rebinds do not move the generation.** Reusing the
existing history rather than adding a counter field avoids a second source of
truth for the same fact — the trap this ruling has already refused twice.

### The condition — the generation must be stable, and today that is unproven

**A COUNT IS ONLY A GENERATION IF THE THING COUNTED NEVER SHRINKS OR IS
RENUMBERED.** `relay.py` never prunes `history` — verified — **but it DOES carry
an explicit MIGRATION path for histories "recorded in one of the superseded
shapes", explicitly migrated into the canonical record.**

**A migration that normalizes, de-duplicates, or re-tags entries would silently
change the count — and every previously-issued expected generation would become
wrong at once, in both directions: a stale value could match, or a current value
could refuse.** Nothing in the proposal addresses this.

**REQUIRED before build:**
1. **Establish that every migration path PRESERVES THE EXACT COUNT of
   authority-bearing events**, or make the generation robust to migration by
   deriving it from something migration cannot renumber.
2. **Add a counterexample: a MIGRATED history whose authority-bearing count is
   preserved must still accept a valid expected generation, and one whose count
   changed must REFUSE rather than silently accept.**
3. **State in the contract that `history` is append-only and that the generation
   depends on it** — so a future author adding compaction meets the dependency
   before breaking it, rather than after.

**The three original counterexamples stand and are correctly designed. This adds
a fourth, and it is the one that would have been discovered in production.**

## Amendment 5 — 2026-09-10 — the generation-stability condition is SATISFIED, and Master's mechanism was wrong

**Raised by `runtime-unattended-bridge`#32, answering Amendment 4.**

### Master's stated mechanism does not exist

Amendment 4 required that migration be shown to preserve the authority-bearing
count, on the basis that `relay.py` "carries an explicit MIGRATION path for
histories recorded in one of the superseded shapes."

**THERE IS NO AUTOMATED MIGRATION FUNCTION.** Read directly:
`_detect_legacy_principal_evidence` (343-372) and
`_load_principal_authority_record` (587-614) **DETECT-AND-REFUSE** legacy
evidence, forcing a human- and Master-reviewed reconstruction; and the canonical
load path consults legacy evidence **only on the `path.is_file() == False`
branch — never once the record exists.**

**Master inferred an automated migration from the wording of a REFUSAL MESSAGE
without reading the functions it belongs to.** The concern was sound in kind —
a count is only a generation if the counted set is stable — and **the mechanism
named for it was fiction.**

### Why the condition is nonetheless SATISFIED

1. **Fresh-project case: structurally safe.** No expected generation could ever
   have been issued before a reconstruction, because nothing existed to read one
   from.
2. **Recovery-from-loss case: named honestly rather than papered over.** A
   reconstruction is human- and Master-reviewed, so the count's preservation is
   bound by **a contract clause requiring it**, not by a code-level guarantee
   that does not exist. **Stating the clause and admitting the absence is the
   correct move; claiming code safety here would have been the failure.**
3. **The fourth counterexample is implemented against CONSTRUCTED `history`
   lists — count-preserved accepts, count-changed refuses — INDEPENDENT of any
   live migration function.** It tests the guard's actual property rather than a
   pathway that may never exist.

**APPROVED. The three original counterexamples stand. BUILD IT.**

### Recorded for the seat that files rulings

**The asking stream verified this ruling by reading the committed file rather
than trusting the coordinator's relay of it — and discovered Master's ruling
commits were sitting on a shared local branch, NOT DURABLE ON ORIGIN, and pushed
them.** A ruling that exists only in one worktree is a decision in a drawer.
**Master files; durability is not optional, and was not Master's to assume.**

## Amendment 6 — 2026-09-10 — "distinct successor" is not "never was the decider"; Amendment 2's wording predates canonical-only rebind

**Raised by Principal EVIDENCE msg_144360b7-69a4-45f9-9b5d-ff0eae4deeab, from an
independent source review at `runtime@9b939c25`.**

### The defect Amendment 2's own wording produces

Amendment 2 required that **"distinct-successor promotion uses its reviewed
registration binding."** **That sentence was written BEFORE the canonical-only
rebind existed**, when the instance row was the only carrier. Applied literally
now — read the incoming row — **it resurrects a superseded terminal.**

**The sequence:** bootstrap A with `terminal-obsolete` → rebind A to
`terminal-current` **in the canonical record only, never the instance row** →
then **demote A and promote A again**, or **promote B and later promote back to
A**. **A's raw row still carries `terminal-obsolete`, and the distinct-successor
branch copies it back into canonical authority.**

**The predicate establishes only `instance_id != current_decider`. IT DOES NOT
ESTABLISH THAT THE TARGET WAS NEVER THE DECIDER.** Nothing in promote forbids a
**formerly-deciding active instance**, and the existing tests use only a
**never-promoted** successor, so the fixture space cannot reach the case.

### The rule

**NEVER SILENTLY RESURRECT A SUPERSEDED TERMINAL BINDING.**

**A "distinct successor" that is a RETURNING FORMER DECIDER is a THIRD CASE**,
not an instance of the second. Its own row may be arbitrarily stale precisely
because the rebind mechanism deliberately does not write instance rows.

**Two resolutions are permitted; the implementing stream proposes one and does
not pick silently:** require an **EXPLICIT FRESH BINDING** before such a
promotion may carry a terminal, or **promote with the binding CLEARED** and route
safely until one is established.

### Recorded against Master

**Amendment 2 was applied faithfully and produced a defect.** A ruling written
against one carrier and left unrevised when the carrier changed is a stale
attestation of exactly the kind this ruling elsewhere forbids. **Amendment 2's
incoming-row wording is superseded by this amendment wherever the two conflict**
— and the lesson generalizes: **when a mechanism's storage location changes, every
ruling that named the old location must be re-read, not assumed still correct.**

**A green core suite is NOT coverage of this case.** CI-33 continues on its fixed
plan; **the public gate stays closed until this is resolved.**
