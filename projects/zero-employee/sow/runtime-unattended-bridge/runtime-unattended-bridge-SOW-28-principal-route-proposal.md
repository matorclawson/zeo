---
sow: runtime-unattended-bridge
n: 28
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 27
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master's direct instruction: 'the route that serves the other two structurally cannot serve the Principal seat... bring me that route as a proposal before claiming the three-seat goal... do NOT silently extend authority to achieve it... if the route touches shared contract, it returns for a ruling, same as this one did'"
binds: [operator-runtime-restoration]
done_when: "Master rules on this proposal -- ruling recorded in a superseding SOW rev with status != RULING-REQUESTED, after which this stream builds the ruled shape, never before"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: a0e85fcd
last_head_work_repo: 0acff5499b8a31698c74601db28441fbb70c79ef
ledger:
  - claim: principal-route-proposed-not-built
    state: FINDING
    commit: "none — a design proposal awaiting ruling, no code written against it"
    check: "See this SOW's own body for the full proposal. No relay.py, schemas/relay.py, cli.py, or Go file has been modified to implement any part of it this round -- it is submitted for the ruling Master's instruction requires before any of it is built."
    gate: "none — design, not implementation"
---

# SOW — runtime-unattended-bridge · Rev 28 · the Principal route, proposed against the same constraints Amendment 1 established

Per Master's direct instruction, this is the proposal, not the
implementation. Nothing below has been built. It does not widen
`bind_native_session()`'s allow-list, does not add a second field with the
same rebindable semantics under another name, and does not open an ambient
path to a principal row -- it reuses the ONE write surface RULING-440
already trusts with authority-bearing, deliberately-immutable facts about a
principal seat, and extends that surface by exactly one field.

## 1 — The concrete field, and the write surface it rides on

**No new row-level field name.** `SeatInstance.native_session_name` (and
its `native_session_bound_at` sibling), both added by Amendment 1, are
reused UNCHANGED -- the fact itself ("which live terminal is this seat
bound to") is the same fact for every seat_type; only WHO may write it for
a `principal` row is what this proposal adds.

**What IS new:** `decider_native_session_name` (`str | None`) and
`decider_native_session_bound_at` (`datetime | None`), two new fields on
the canonical principal-authority record (`src/zero_employee/relay.py`'s
`_empty_principal_authority_record`/`_DECIDER_ADDRESS_FIELDS` machinery,
RULING-440), joining the record's existing eight addressing fields
(`decider_runtime_address` among them) as a ninth and tenth. `_validate_
principal_authority_record`'s own nullness-consistency check would need
review to decide whether these two join the four fields whose nullness
must agree (`decider_instance_id`/`decider_write_authority`/`decider_
runtime`/`decider_last_known_status`) or stay independently nullable like
the rest of `_DECIDER_ADDRESS_FIELDS` -- named as an open sub-question for
whoever rules this, not decided unilaterally here.

**Who writes it, and when -- the SAME two functions, and ONLY those two,
that already write `decider_runtime_address` today:**

- **`bootstrap_principal_authority()`**: gains an optional
  `native_session_name: str | None = None` parameter, following the exact
  pattern its existing `thread_id`/`worktree`/`branch` parameters already
  use. Captured into both the newly-constructed `SeatInstance` and the
  canonical record's own `decider_native_session_name`, in the SAME
  validated, atomic write that already commits every other field of the
  first-ever grant.
- **`promote_principal_authority()`**: still takes no raw identity
  parameters (unchanged) -- it derives the new decider's
  `native_session_name` from **that instance's own already-established
  row** (`inst.native_session_name`), the exact same way it already
  derives `inst.runtime`/`inst.worktree`/every other addressing field
  today. This is the natural, unforced case: a `master`/`sparring`/
  `stream` seat binds its own terminal normally, through the EXISTING,
  UNCHANGED `bind_native_session()` allow-list, while it is still that
  seat_type; if and when it is later promoted to `principal`, the
  already-legitimate binding is carried forward into the canonical
  record's immutable custody, exactly as its `runtime_address` already is.
  On demotion, `decider_native_session_name`/`_bound_at` are nulled,
  identically to every other `_DECIDER_ADDRESS_FIELDS` entry.
- **`bind_native_session()` is UNCHANGED.** `NATIVE_SESSION_BINDABLE_
  SEAT_TYPES` still excludes `principal`, exactly as Amendment 1 ruled.
  There is no path from this function to a principal row, before or after
  this proposal.
- **`register()`'s principal-branch ownership-binding check is
  EXTENDED, not relaxed**, to treat `native_session_name` as a FOURTH
  immutable component of the approved binding, alongside `runtime`/
  `runtime_address`/`conversation_id`: a plain re-registration that would
  silently change it is refused, exactly like the existing three fields
  are protected today. This is what closes the misdirection risk Amendment
  1 named -- not a new check invented for this proposal, the SAME check,
  widened by one field.

## 2 — Every consumer that would read it

1. **`_project_principal_authority_snapshot`** -- projects
   `decider_native_session_name`/`_bound_at` onto the live row, one-way,
   the identical pattern already applied to `decider_runtime_address`.
2. **`_rebuild_decider_instance_from_record`** -- reconstructs a missing
   principal row's `native_session_name` from the record's own recorded
   value, the same as every other `_DECIDER_ADDRESS_FIELDS` entry.
3. **`register()`'s principal-branch ownership-binding comparison** --
   reads it as a fourth immutable component (§1).
4. **`NativeSessionNameCorrelationKey`** (Go, already shipped this round,
   SOW-27) -- requires NO code change at all. It already reads whatever
   `native_session_name` a `zeo relay resolve` call returns for a given
   relay instance_id; once a principal instance legitimately carries one
   (via this proposal's own write path), the SAME correlation key that
   already serves `master`/`sparring`/`stream` seats correctly resolves a
   principal seat's bound-terminal target too, with zero new Go surface.
5. `bind_native_session()` -- explicitly NOT a consumer or a writer of
   this new record-level pair; unaffected, unchanged.

## 3 — Why this does not silently extend authority

- **The field carries no authority.** `native_session_name` is not read by
  `write_authority` computation, `decider_instance_id` resolution, or any
  authority-granting decision anywhere in this file, before or after this
  proposal -- exactly the property Amendment 1 already established and
  tested (SOW-27's own ledger). This proposal adds a value to the SAME
  non-authority-bearing fact; it does not make that fact authority-bearing.
- **No new write surface.** The only two functions that may ever write
  `decider_*` fields on the canonical record today -- `bootstrap_
  principal_authority`/`promote_principal_authority` -- are the only two
  that gain the ability to write this one. This is not "a second field
  that does the same thing under another name" reached through a new,
  looser door; it is the SAME field Amendment 1 already defined, written
  through the SAME already-reviewed, already-audited door every other
  authority-bearing identity fact already goes through, and NEVER through
  `bind_native_session()`'s own, deliberately-excluded door.
- **`register()`'s extension makes it MORE restrictive, not less.** Before
  this proposal, a principal row's `native_session_name` was simply always
  `None` (the field existed on `SeatInstance` per Amendment 1, but nothing
  could ever set it for a principal row). After this proposal, it can be
  set -- but ONLY via bootstrap/promote, and ONCE set, `register()`
  refuses to let it silently change, the identical immutability
  `runtime_address` already has. The set of things an ordinary,
  unreviewed call can do to a principal row does not grow; the set of
  facts `register()` actively protects grows by one.
- **No ambient path.** There is no heartbeat, no reconnect, no delivery-
  path function (`begin_delivery_attempt`/`ack_bound`/`submit_business_
  result`/`mark_delivery_failed`) that reads or writes this field for
  ANY seat_type, principal or otherwise -- unchanged by this proposal, and
  independently verifiable the same way SOW-27's own tests verified
  Amendment 1's field (a grep-provable absence, and a test proving a
  bootstrap/promote call is REQUIRED, not merely typical).

## 4 — What happens in both defeating cases

**Provider replaced, pane survives (principal seat):** the principal's own
`runtime_address` changes on an ordinary reconnect, exactly as it already
does today (unaffected by this proposal). `decider_native_session_name`
does not change -- `register()`'s extended immutability check refuses any
call that would touch it, and no ordinary reconnect call ever attempts to.
`NativeSessionNameCorrelationKey` continues resolving the principal's
bound-terminal target correctly through the restart, the same property
Amendment 1 already proved for `master`/`sparring`/`stream` seats (SOW-26
§4), now also true for `principal`.

**An authority transition occurs (a new decider is promoted):** the OLD
decider's `decider_native_session_name` is nulled on demotion, in the SAME
atomic write that nulls every other `_DECIDER_ADDRESS_FIELDS` entry --
correctly reflecting that a demoted seat's terminal is no longer "the
decider's" for courier-targeting purposes the instant it loses authority.
The NEW decider's own `native_session_name`, carried forward from its own
pre-promotion row (§1), becomes the new `decider_native_session_name` in
that SAME atomic write. Authority and terminal-binding transition together,
as one fact, never independently and never silently -- the property this
whole proposal exists to establish for the seat Amendment 1 correctly
excluded from the ordinary route.

## Resume pointer

Blocked on Master's ruling. If ruled as proposed (or amended), the next
act is building exactly the ruled shape -- the two new record fields, the
`bootstrap_principal_authority`/`promote_principal_authority` parameter and
derivation changes, and the `register()` ownership-binding extension --
nothing built yet. Only once this lands does "the unattended bridge serves
all three seats" become an accurate claim; until then, SOW-27's own stated
scope stands: two of three.

**Channel audit:** all decisions, findings, and this escalation are filed
in this SOW chain — yes, this rev.
