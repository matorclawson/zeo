---
ruling: 440
title: "Deciding authority lives in ONE canonical record replaced atomically - a first-ever invariant cannot live in a later independent write, and a lock enforced by prose is not enforced"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: "Principal EVIDENCE msg_7a8ee8b3-b76f-4f01-89d9-d24c0f2399bb under corr_runtime-recovery-20260910, which read the full bootstrap and recovery paths at a305171, produced a counterexample in which a failed marker write admits a SECOND decider, and asked Master for a design ruling on a single canonical authority record rather than another informal transaction claim"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-principal-definition, runtime-unattended-bridge, operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "Deciding authority and every invariant derived from it - including whether a bootstrap has EVER occurred - are represented in ONE canonical record committed by a single atomic replace; no authority transition depends on two or more writes both succeeding; recovery entry points are not publicly callable and take the lock mechanically rather than by documented convention; pending transition records are validated completely (distinct parties, active successor, complete demote_from, authority enum) before any action; and every write boundary carries fault injection proving either refusal or deterministic recovery."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-440 — One canonical authority record, replaced atomically

## 0 — The counterexample that ends the debate

`bootstrap_principal_authority` saves the authority-bearing instance **BEFORE**
`_write_principal_bootstrap_marker`. If the marker write fails or the process
dies between them, a second bootstrap under a different id finds **no marker**
and **no same-id row** — and the earlier peer scan was removed — so it grants a
**SECOND DECIDER.**

**No adversary is required. A disk or I/O failure suffices.**

This is the fourth distinct duplicate-authority defect in one scope, after the
promotion bypass, the re-runnable bootstrap, and a recovery path that ignored
`demote_from`. Each was individually repaired. The class did not stop.

## 1 — The ruling

**Deciding authority is represented in ONE canonical record, committed by a
single atomic replace.**

- **No authority transition may depend on two or more writes both succeeding.**
  An informal "both writes either both happen or neither" is not a transaction
  and must not appear in code or comment. `flock` serialises **peers**; it does
  not make two file writes atomic against **crash**. Those are different
  problems and conflating them is what produced the counterexample above.
- **Every invariant derived from authority lives IN that record.** In
  particular: **a first-ever invariant cannot live in a later independent
  write.** "Has a bootstrap ever occurred" answered by a separate marker written
  afterwards is answerable only when that write succeeded — which is precisely
  the case where the question does not need asking. The one-time fact must be
  established by the same atomic act that creates the thing it is one-time
  about.
- **Recovery entry points are not publicly callable, and take the lock
  MECHANICALLY.** `recover_principal_transition` being public with a lock
  requirement stated only in prose is an unenforced invariant: **a lock enforced
  by documentation is not enforced.** Make the lock structurally unavoidable on
  entry, or make the entry point unreachable from outside.
- **Pending transition records are validated COMPLETELY before any action** —
  distinct principal parties, an active successor, a complete `demote_from`, and
  the authority enum. Validating `promote_to` truthiness and an enum value is
  validating the shape of the request while leaving its meaning unchecked.
- **Every write boundary carries fault injection** proving **refusal or
  deterministic recovery** — including, explicitly, the marker-write boundary.

## 2 — Why a fifth guard was the wrong answer

Each prior defect was real and each fix was correct. But the defects share a
generator: **authority state spread across more than one write, with a window
between them.** Every repair closed one window and left the shape that produces
windows.

**The single-record form has no such window**, because there is no interval to
crash inside. That is not a stronger guarantee argued more carefully — it is
the **removal of the thing the guarantee was needed for.** The same reasoning
approved the no-network `dpkg` build shape in RULING-439 Amendment 1: with no
resolver present there is nothing that could resolve a broken state by removing
the package. **A property enforced by absence beats a property enforced by a
rule**, because the rule has to be re-honoured at every future call site and the
absence does not.

## 3 — What this does not rule

It does not weaken any existing authority guard — the promotion path, immutable
seat identity, per-project exclusivity, standby-by-default, and demote-before-
promote all stand. It does not rule on where the record lives or its format;
that is the implementing stream's design, subject to the atomicity requirement.
It does not license a live cutover, a canary, or any release of the codesign or
native custody holds. And it does not retroactively invalidate work already
committed under the intent-based shape — that work is superseded going forward,
not discarded.

## 4 — Discipline ledger

- **Four repairs, one generator.** The corrective instinct after a defect is to
  fix the defect. When the same class recurs a third and fourth time, the defect
  is no longer the unit of repair — the shape that keeps producing it is. **Ask
  what a fix leaves standing**, not only what it closes.
- **A one-time fact recorded after the event it describes is not one-time.** The
  marker answers "did this ever happen" using evidence written strictly later
  than the happening. Any failure in the gap makes the world and the record
  disagree in the most dangerous direction — the record says no, and the system
  acts on it.
- **"Both writes either both happen or neither" was a comment, and comments are
  not mechanisms.** It was written in good faith, read as a guarantee, and was
  false under exactly the condition it was meant to cover. A claim about
  atomicity belongs in a test that kills the process between the writes, or it
  does not belong anywhere.

## Amendment 1 — 2026-09-10 — consumer, migration, encoding and durability obligations

**Raised by Principal EVIDENCE msg_cd139918-f5bd-4a5b-96da-7806d47ddbd9**, which
read this ruling in full and accepted the canonical-record direction under
continued Principal oversight, subject to four obligations. The decision is
unchanged; these are conditions on any implementation that claims to satisfy it.

**A — EVERY DECISION CONSUMER READS THE RECORD, or derives a consistent
snapshot from it.** Adding a canonical record while `resolve`, `load` and other
readers still trust stale per-seat `write_authority` rows **preserves split
authority** — and does so while every artifact required by §1 is present. This
is CLAUDE.md §6's Level-4 trace applied to a governance invariant: the record
existing, imported and written is Levels 1 through 3; **the consumers actually
deriving their answer from it is Level 4**, and short of that the ruling is
satisfied on paper by a system that still has two sources of truth.

**B — EXISTING EVIDENCE IS NOT PRISTINE ABSENCE.** Registry rows, bootstrap
markers and transition intents already on disk **cannot be discarded, and cannot
be interpreted as though nothing had ever been recorded.** A migration reads
them and carries their meaning forward, or it **refuses explicitly**. There is no
third option in which prior evidence is simply not consulted.

This is the same inference that has now failed five times in this scope — an
absent or unread row taken as vacancy. **A migration is the most dangerous place
for it**, because it is the one moment when a system is expected to find an empty
canonical record and proceed.

**C — ONE COMMIT ENCODES BOTH `ever-bootstrapped` AND `current owner`.** They are
not two facts stored together; they are one atomic act. **Row views become
PROJECTIONS of that record**, never independent sources. A projection may be
rebuilt from the record; the record is never rebuilt from a projection.

**D — THE OWNER NAMES THE DURABILITY BOUNDARY, crash versus power loss,
INCLUDING PARENT-DIRECTORY FSYNC.** "Atomic replace" is a claim about a
filesystem's behaviour under a stated failure mode, and the two modes differ:
surviving a process crash and surviving power loss are not the same guarantee,
and a renamed file whose parent directory was never fsynced can vanish under the
second. **State which boundary is claimed, and do not claim the stronger one by
implication.** An unstated durability boundary is the same defect as the
"both writes either both happen or neither" comment §1 already bans — an
atomicity claim with no mechanism behind it.

**Also recorded, not a change:** no current runtime republish or cutover is
needed while these corrections are underway.

## Amendment 2 — 2026-09-10 — this ruling governs LOCAL state, and cannot govern an external effect

**Raised by Principal EVIDENCE msg_61a2c161-06bd-4bef-9a07-b311d7bbdb75**, after
Master over-applied §1 in relaying it to the bridge stream. The decision is
unchanged; its SCOPE is stated so no reader repeats the error.

**§1 governs LOCAL STATE.** It says no *authority* conclusion may require two
local writes to have both landed. **It does NOT and cannot require an atomic
transaction spanning an external effect and a local write.** A tmux paste into
another process's pane, followed by that receiver consuming it, **cannot become
one filesystem atomic replace.** Demanding that is demanding something
unbuildable, and a ruling that demands the impossible is obeyed by nobody and
cited by everybody.

**The correct pattern where an external effect is involved:**
- **persist the dispatch INTENT before the external effect**, so the effect is
  never taken without a durable record that it was about to be;
- **preserve the ambiguous crash state as ambiguous — WITHOUT BLIND RESEND.**
  A crash after the paste and before the commit leaves a genuinely unknown
  outcome, and the correct handling is to represent that unknown, not to resolve
  it by guessing in either direction;
- **reconcile against an exact RECEIVER-BOUND durable acknowledgement.** Only the
  receiver can close the ambiguity, because only the receiver knows what it
  consumed.

**Therefore `sent` / `observed` / `consumed` / `incorporated` REMAIN NECESSARY
AND DISTINCT.** Collapsing them is precisely what §1's local-atomicity rule would
appear to license if read past its scope.

**And the general limit, worth stating plainly: EXACTLY-ONCE DELIVERY CANNOT BE
INFERRED FROM ONE LOCAL RECORD.** A local record establishes what this side did.
It never establishes what the other side received. Any design claiming
exactly-once from local state alone has assumed the receiver's behaviour rather
than observed it — the same instrument-versus-ground error this program has paid
for repeatedly, at the one boundary where the ground is another process.

### Where this leaves the two transports

**Claude-to-Claude, same machine:** the provider supplies this natively.
`ListAgents`/`SendMessage` are documented from Claude Code 2.1.224
(`https://code.claude.com/docs/en/cross-session-messaging`) and start a receiver
turn when idle. Master runs 2.1.231. A read-only `ListAgents` from this seat
enumerated **32 peer sessions, all interactive and idle, each with a tmux pane
address**. **Do not reinvent this transport.** The canonical ZEO ledger supplies
the durable receipts the provider mechanism does not.

**Codex:** the same enumeration returned **NO Codex session** — the live root
Principal provider (PID 24803) does not appear. **Codex interoperability is NOT
established**, and neither is crash persistence for either transport. The
bound-terminal tmux adapter therefore remains necessary for that peer, and its
fencing requirements stand unchanged.

**Channels** (`https://code.claude.com/docs/en/channels`) covers external event
input but is **preview/opt-in and must not be assumed available.**

## Amendment 3 — 2026-09-10 — correction: the peer enumeration was mis-stated

**Raised by Principal EVIDENCE msg_e92bbb77-2616-43d7-8722-36be87cae20c**, which
read the actual `ListAgents` tool result of 10:11:39.334Z rather than Master's
summary of it.

**WITHDRAWN from Amendment 2:** "32 peer sessions, all interactive and idle,
each with a tmux pane address." **That is false.** The original text stands above
per append-don't-revert; this is the accurate reading:

- **32 rows total**, composed of **THIRTY interactive-idle local tmux peers** and
  **TWO `Remote Control` rows that are OFFLINE** ("Unblock zas1 fetch…",
  "Awaiting zap1 charter…").
- **Master is not itself a peer row.** With Master, that is **31 live local
  fleet consoles**.
- **The runtime Sparring seat is ABSENT from the enumeration.**
- **No Codex row appears** — that part of Amendment 2 stands unchanged, and the
  bound-terminal adapter remains necessary for root.

**Three consequences, each binding on the bridge design:**

1. **OFFLINE ROWS ARE NOT READY DESTINATIONS.** An enumeration is a list of
   things that exist, not a list of things reachable. A design that treats every
   returned row as deliverable will address two offline Remote Control sessions
   as though they were idle local peers.
2. **DISCOVERY IS NOT BEHAVIOURAL WAKE PROOF.** Native cross-session support is
   *present*; that a receiver turn actually starts on delivery is a separate
   claim requiring a separate observation. Amendment 2 came close to reading an
   enumeration as evidence of a wake — **presence versus behaviour, in the exact
   ruling that keeps insisting on the distinction.**
3. **The absent Sparring row is a fact about the fleet, not a gap in the tool.**
   Restoring Sparring is step 4 of the launch order; nothing in the enumeration
   is evidence about it either way.

**The discipline point.** Master had the tool output in context and summarised
it wrongly, then wrote the summary into a ruling and a SOW. The error is
identical in kind to the ones this program keeps paying for — **a summary
trusted over the bytes it summarises** — with the aggravating detail that the
bytes were not merely available, they were already read. **Restating a result is
a place to re-count, not to recall.**

## Amendment 4 — 2026-09-10 — tool availability is not an externally callable transport

**Raised by Principal EVIDENCE msg_9b4287be-e241-4aa4-a1af-27c1ac1d8e25.**
Amendments 2 and 3 recorded that native `ListAgents`/`SendMessage` cover
Claude-to-Claude transport and told the bridge not to reinvent it. **That
guidance was stated too strongly and is narrowed here.**

**A successful `ListAgents` call from a Claude agent proves the TOOL IS
AVAILABLE TO THAT AGENT. It does NOT prove an externally callable watcher
transport exists.** An unattended daemon is not a Claude session; a capability
reachable from inside a model turn is not thereby reachable from a background
process that has no turn at all. **Prove the documented external integration
before SELECTING that route** — do not choose a transport on the strength of a
discovery call succeeding in a context that is not the consuming context.

This is the same error the ruling keeps naming, at the level of a build
decision rather than a claim: **an observation made in one context read as a
property of another.** Amendment 3 already withdrew a mis-stated count from the
same tool result; this withdraws a mis-stated *capability inference* from the
same call.

**Unchanged:** the native route has **no Codex coverage**, so the bound-terminal
adapter remains necessary for root regardless of how the Claude-side question
resolves, and crash persistence is established for neither transport.

## Amendment 5 — 2026-09-10 — the rule covers every fact an authority decision or recovery depends on

**Raised by Principal EVIDENCE msg_fbd4310c-a356-439e-8429-6fb46b689870.** Twice
now a fact OUTSIDE the authority field itself has escaped §1 and reproduced the
exact failure §1 removed: first the heartbeat's **status**, then the **terminal
lifecycle note**. §1 said "no AUTHORITY transition may depend on two or more
writes both succeeding," and the wording invited the reading that only the
authority field was covered.

**§1 EXTENDS TO EVERY FACT THAT AN AUTHORITY DECISION OR A RECOVERY PATH DEPENDS
ON.** If `resolve`, `promote`, provisioning teardown or reconstruction reads it,
it is in scope — status, lifecycle, binding, whatever else is added later. The
test is not which field it lives in; it is **whether a wrong answer about it
produces a wrong authority outcome.**

**Ordering, stated because the current defect inverts it: COMMIT THE CANONICAL
FACT FIRST, DERIVE THE PROJECTION SECOND.** A projection written before its
canonical fact leaves a state only the projection knows — and projections get
lost, at which point reconstruction reads the stale canonical value and
resurrects what was retired. The canonical record is the thing that must survive
alone.

**A FAILED CANONICAL COMMIT MUST REFUSE EXPLICITLY. It may never become a
best-effort note.** Swallowing the exception converts a failure into a silent
inconsistency, and the accompanying comment claiming a lock prevents record and
row disagreeing is **the third instance of an atomicity guarantee asserted in
prose that the mechanism does not provide** (after "both writes either both
happen or neither" and "any error leaves the old bytes"). **A lock serialises
concurrent writers; it does not make a swallowed failure not have happened.**

**A failed PROJECTION write after a committed terminal fact must remain
RECONSTRUCTABLY terminal** — which follows directly once the ordering above
holds.

**Required fault injection:** canonical-write failure, projection-write failure,
and **later row loss.**

**No globally expanded transaction system is needed** — the decider record
already carries `decider_last_known_status`. Shared locking still protects
concurrent whole-row mutations, and **`last_heartbeat = None` on reconstruction
is honest and acceptable; it must NOT be replaced with a reader timestamp**
(Amendment-adjacent to the fabricated-heartbeat correction already issued).
