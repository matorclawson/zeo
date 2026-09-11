---
sow: runtime-unattended-bridge
n: 26
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 25
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master's return of SOW-25: 'the argument for it rests on an enumeration that is wrong... there are eleven functions touching runtime_address... the omission is the safety-critical half... resubmit with the complete consumer set, the orthogonality argument re-made against the authority cluster specifically, and explicit confirmation that submit_business_result consumes it'"
binds: [operator-runtime-restoration]
done_when: "Master rules on this resubmission -- ruling recorded in a superseding SOW rev with status != RULING-REQUESTED, after which this stream builds the ruled shape, never before"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d26e3389
last_head_work_repo: 4d26632f8b6ace4ecb05d1b7545c59a0a976bde3
ledger:
  - claim: complete-runtime-address-consumer-set-read-directly-and-reconciled-against-master-enumeration
    state: FINDING
    commit: "none — re-reading of already-committed source, no code change"
    check: "Every line matching runtime_address in src/zero_employee/relay.py read directly this round (grep -n runtime_address, then each surrounding function body read in full): _validate_principal_authority_record (483-586), _project_principal_authority_snapshot (631-714), _rebuild_decider_instance_from_record (727-801), register (909-1304, both its principal and non-principal branches), bootstrap_principal_authority (1305-1465), promote_principal_authority (1466-1635), begin_delivery_attempt (1996-2152), ack_bound (2289-2454), submit_business_result (2455-2651), mark_delivery_failed (2765-end). mark_delivered (2696-2764) read in full and confirmed to contain ZERO references to runtime_address in its current body, matching Master's own finding exactly -- this stream's SOW-25 claim that mark_delivered freezes the value was factually wrong; the freeze happens in begin_delivery_attempt. heartbeat, _commit_decider_lifecycle_if_current, retire, and mark_faulted (1636-1776) were also read and confirmed to contain NO runtime_address references, closing the remaining candidates in the surrounding lifecycle-function neighborhood rather than stopping at Master's own ten named sites."
    gate: "none — a corrected recon finding, verified by the grep and the read-back cited above"
  - claim: submit-business-results-own-consumption-confirmed
    state: FINDING
    commit: "zero-employee (already committed this session, unchanged by this rev)"
    check: "grep -n 'recipient.runtime_address != msg.delivery_incarnation' src/zero_employee/relay.py -> three matches: line 2336 (ack_bound's own docstring naming the check), line 2403 (ack_bound's actual check), line 2575 (submit_business_result's actual check, byte-identical shape). Confirmed directly: this stream's own function, written this session, is a real, present-tense consumer of runtime_address's delivery-path meaning -- not archaeology, current code this stream itself extended."
    gate: "none — confirmed by direct grep against the current committed file"
---

# SOW — runtime-unattended-bridge · Rev 26 · the terminal-binding proposal, resubmitted against the complete consumer set

Per Master's return of SOW-25, this rev does not weaken the proposed field
or its design. It corrects the argument: the orthogonality claim is now
made against every function that touches `runtime_address`, including the
six-function authority cluster SOW-25 omitted entirely, and one place
where the omission changes the proposal itself (§5).

## 0 — What was wrong with SOW-25's enumeration, named directly

SOW-25 claimed four consumers and, worse, misattributed one of them:
`mark_delivered` does not reference `runtime_address` anywhere in its
current body — the freeze SOW-25 credited to it actually happens in
`begin_delivery_attempt`, a function SOW-25 never named at all. That was a
recall error, not a reading error: the correct function existed in this
same session's own earlier reading, and SOW-25 stated the wrong one
anyway. The complete, corrected set below was built by grepping
`runtime_address` across the whole file fresh, this round, then reading
every surrounding function in full — not by recalling SOW-25's own list
and patching it.

## 1 — The complete consumer set, by cluster

**A. THE DELIVERY-PATH CLUSTER** (SOW-25's original scope, now correctly
attributed):

- `begin_delivery_attempt` (line 2145): `msg.delivery_incarnation =
  recipient.runtime_address` — freezes the occupant's live value at the
  moment a delivery attempt begins, BEFORE the transport effect.
- `ack_bound` (line 2403): `if recipient.runtime_address !=
  msg.delivery_incarnation` — refuses if the CURRENT value disagrees with
  the FROZEN one ("same id, different occupant").
- `submit_business_result` (line 2575) — **this stream's own function,
  written this session**: the byte-identical check,
  `if recipient.runtime_address != msg.delivery_incarnation`. Confirmed
  directly (ledger claim 2). **What this implies:** this is not
  archaeology. This stream is, right now, a live, first-party consumer of
  `runtime_address`'s delivery-path meaning, which is exactly why SOW-25's
  reading of that meaning was accurate AS FAR AS IT WENT — the error was
  treating it as the field's ONLY meaning, generalizing from code this
  stream itself had just written to a universal claim without checking
  whether the same field carried the same meaning elsewhere in the file.
- `mark_delivery_failed` (comment only, ~line 2823): mentions
  `runtime_address` in a docstring aside ("a recipient that never gets a
  runtime_address across many tick() passes"); its actual code CLEARS
  `delivery_incarnation` (the frozen copy), never reads
  `recipient.runtime_address` directly.
- `mark_delivered`: **zero occurrences**, confirmed by reading its
  complete current body. SOW-25's claim that it consumes this field was
  wrong.

For this cluster, re-confirmed against the corrected function set: `runtime_address`
means **current provider-session identity** — expected, by design, to
change whenever the underlying provider process is replaced (crash,
restart, model-session rotation), and checked for EQUALITY against a
frozen snapshot specifically to detect that change and refuse a stale
delivery outcome.

**B. THE AUTHORITY CLUSTER (RULING-440) — entirely absent from SOW-25:**

- `_validate_principal_authority_record` (line 493, function 483-586):
  validates that the canonical authority record's schema carries
  `decider_runtime_address` as one of eight required addressing fields
  (`_DECIDER_ADDRESS_FIELDS`), checked for structural presence/nullness
  consistency alongside `decider_instance_id`/`decider_write_authority`/
  `decider_last_known_status`. A SHAPE check, not a live comparison.
- `_project_principal_authority_snapshot` (line 706-707, function
  631-714): **the sole `write_authority` computation point.** Treats
  `(runtime, runtime_address, conversation_id)` as, in the function's own
  words, "the identity binding write_authority was granted to." When a
  live row's `runtime_address` disagrees with the canonical record's
  `decider_runtime_address`, this function does not compare-and-refuse —
  it **one-way projects** the record's value onto the row
  (`updates["runtime_address"] = record["decider_runtime_address"]`),
  because "the canonical record wins outright here rather than raising on
  a mismatch... there is no legitimate path left by which the row could be
  ahead."
- `_rebuild_decider_instance_from_record` (line 787, function 727-801):
  reconstructs a MISSING row from the record's own recorded
  `decider_runtime_address`, for the case where the record names a decider
  but no live registry row exists for it at all.
- `register()`, principal branch (lines 1130-1176, inside 909-1304):
  **the safety-critical site.** For `seat_type == "principal"`, treats
  `(runtime, runtime_address, conversation_id)` as an **immutable ownership
  binding** once approved. A plain re-registration that would CHANGE any
  of the three is refused outright: "an ownership binding is immutable via
  register(); an actual rebind is a reviewed new-instance transition,
  never a side effect of this function." The function's own comment names
  the threat model directly: without this check, "a plain re-registration
  could silently move an existing principal instance id onto a different
  runtime, thread, or conversation... this is RULING-438's failure
  pattern, one layer up." `register()`, non-principal branch (line 1286):
  by contrast, `runtime_address` is freely rebound on every call
  (`thread_id if thread_id else existing.runtime_address`) — matching
  cluster A's meaning exactly. The split is BY SEAT_TYPE, inside the same
  function.
- `bootstrap_principal_authority` (line 1394, function 1305-1465): the
  FIRST-EVER grant of authority. Captures `runtime_address=thread_id`
  (caller-supplied) directly into the `SeatInstance` AND into the
  canonical record's own `decider_runtime_address`, in the same
  validated, atomic write — this is the moment the "approved binding"
  register() later treats as immutable is actually established.
- `promote_principal_authority` (function 1466-1635): transitions
  authority to a new decider. **Takes no runtime, thread, or address
  parameter at all.** The new decider's approved binding is derived
  entirely from that instance's OWN already-established row — "taken from
  `inst`'s OWN already-raw row... immutable since (the ownership-binding
  check in `register()`)... never from anything the caller of THIS
  function supplies." On demotion, every address field is nulled outright.

For this cluster, `runtime_address` is not "current provider session,
freely mutable, expected to change." It is **one-third of a reviewed,
approved identity binding that deciding authority was granted to**, and it
is deliberately, structurally **immutable** outside of an explicit,
audited, new-instance authority transition. `register()`'s own commentary
names exactly the failure this immutability prevents: a silent redirect of
an authority-holding seat onto a different runtime/session — RULING-438's
pattern recurring at the authority layer.

**No other function in the 400-2850 line range references
`runtime_address`** — `heartbeat`, `_commit_decider_lifecycle_if_current`,
`retire`, and `mark_faulted` were read in full and confirmed clear, closing
the neighborhood around the authority cluster rather than stopping at the
functions already named.

## 2 — The orthogonality argument, re-made against the authority cluster

**The claim from SOW-25 — "runtime_address always means provider-session
identity, expected to change on replacement" — is TRUE for cluster A and
FALSE, or at minimum critically incomplete, for cluster B.** In cluster B,
a `runtime_address` change is not a benign, expected event the system
gracefully detects and shrugs off (cluster A's behavior) — it is
**exactly the event `register()` exists to prevent from happening
silently**, because an unreviewed change there is an unreviewed authority
mutation, not a routine provider hiccup.

Given that correction, does `native_session_name` still avoid colliding
with `runtime_address`, now argued against cluster B specifically?

**Yes — because `native_session_name` is never read by, written by, or
referenced in any of the six cluster-B functions**, and because the actual
question each of them answers does not change meaning under this proposal:

- `_project_principal_authority_snapshot`'s projection and
  `_rebuild_decider_instance_from_record`'s reconstruction both operate
  entirely on the canonical record's own recorded fields
  (`decider_runtime`/`decider_runtime_address`/`decider_conversation_id`
  and the other five `_DECIDER_ADDRESS_FIELDS`) — `native_session_name`
  is not one of them, and nothing in this proposal adds it to that list.
- `register()`'s ownership-binding immutability check compares exactly
  three fields (`runtime`, `runtime_address`, `conversation_id`) against
  the approved binding — `native_session_name` is not a fourth field
  folded into that comparison anywhere in this proposal.
- `bootstrap_principal_authority`/`promote_principal_authority` establish
  and transition authority using that same three-field binding —
  untouched.

So structurally, there is no collision: cluster B's entire mechanism
continues to depend exclusively on `runtime_address`/`runtime`/
`conversation_id`, exactly as it does today, with or without
`native_session_name` existing at all.

**But the SAFETY REASONING behind cluster B's design — "an
authority-relevant identity field must never change as a side effect of an
ordinary call; a genuine change is a deliberate, reviewed, audited act" —
is a principle worth checking THIS proposal's own field against, not only
a boundary to avoid crossing.** §5 does that check directly, and it changes
the proposal.

## 3 — Confirmation: `submit_business_result` consumes it

Confirmed directly (ledger claim 2, §1A above): line 2575,
`if recipient.runtime_address != msg.delivery_incarnation`, byte-identical
to `ack_bound`'s own check. This stream wrote that function this session.
**What it implies:** the delivery-path reading of `runtime_address` in
§1A is not secondhand — this stream is a first-party author of code that
depends on it, which is exactly what made the omission of cluster B easy
to make (a correct, freshly-written fact about one cluster, over-applied
as if it were the field's only fact) and exactly why reading the WHOLE
file, not just the neighborhood of one's own recent work, is the discipline
that catches it.

## 4 — What happens when the provider is replaced but the pane survives (unchanged from SOW-25, now checked against cluster B too)

The trace from SOW-25 §4 stands, and is now checked against cluster B: a
provider replacement inside the same pane is a `runtime_address` change
for a **non-principal** seat (`master`/`sparring`/`stream`) — cluster A's
territory entirely. `register()`'s principal-branch immutability check
never runs for a non-principal seat_type; cluster B is not engaged by this
event at all. `native_session_name`, unaffected by the provider restart
(its own write path is entirely separate, per SOW-25 §1), continues to
correlate correctly. Nothing about including cluster B changes this trace's
conclusion — it changes what the trace is allowed to assume about the
field it is reasoning over.

## 5 — The one place the omission changes the proposal itself

Cluster B's existence surfaces a residual risk SOW-25 never considered,
because it never considered that `SeatInstance` includes `seat_type ==
"principal"` rows at all: **nothing in relay.py's schema structurally
prevents `native_session_name` from being bound for a principal instance.**
If it ever were, a `--rebind` of it — even though already gated behind
this proposal's own explicit, non-automatic, audited write discipline
(SOW-25 §1) — could redirect bound-terminal message delivery **intended
for the seat holding deciding authority** to a different physical
terminal. This is not an authority-GRANT risk (write_authority,
`decider_instance_id`, and the three-field approved binding remain
entirely ungoverned by this field, per §2) — it is a message-delivery
**misdirection** risk adjacent to it, surfaced only by reading cluster B
at all.

**Amendment to the proposal, in response:** `bind_native_session()` refuses
outright when the target instance's `seat_type == "principal"` —
structurally, the same way `register()`'s own ownership-binding check is
itself gated on `seat_type == "principal"`, just refusing in the opposite
direction (there, principal seats get MORE protection; here, principal
seats get NONE of this mechanism at all, because they have no legitimate
use for it in this system's current design — a principal seat is never a
bound-terminal native-courier dispatch target). If a real future need for
this on a principal seat ever arises, that is its own, separately-reviewed
extension, never a silent default.

## Resume pointer

Blocked on Master's ruling, on this corrected argument and the §5
amendment. If ruled as proposed, the next act is building exactly the
ruled shape — still nothing built this round.

**Channel audit:** all decisions, findings, and this escalation are filed
in this SOW chain — yes, this rev.
