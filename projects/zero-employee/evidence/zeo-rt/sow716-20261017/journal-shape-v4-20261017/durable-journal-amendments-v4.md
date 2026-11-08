# Journal v4 bounded recovery and read-only start decision

Created: 2026-10-17 · Last-updated: 2026-10-17 · Status: DRAFT

sow: zeo-rt-SOW-716

PROPOSED, NOT IMPLEMENTED OR ADOPTED. Answers zc-rt716-journal-v3-1206-v1
(ans_632c7d4831d82193). Immutable predecessor: org221788d9c8ddc1694d3d2bd65b687963f7f88d87,
projects/zero-employee/evidence/zeo-rt/sow716-20261017/journal-shape-v3-20261017/durable-journal-amendments-v3.md,
SHA2561206639115ed467578df3565302a38f59359b58867b13765adf657e3862d1a29.
Retains v2/v3 except the specific changes below. No root writer, unit, journal
schema or native holder-proof port is supplied. All required native cases are
NOT_RUN and activation remains NOT_READY until their mechanisms are bound.

## P2-1: truncation and a finite operation budget

Treat every truncation as loss of all prior reservation beyond the new EOF.
Under the SAME writer lock, immediately re-reserve the remaining bounded
post-effect budget and sync its reservation metadata after truncation and BEFORE
any further append, including TAIL_QUARANTINED. Failure is recovery_unavailable/
HOLD; do not append, switch, retry fsync or resume using an old reservation claim.
This applies within the current recovery operation, not merely before the next
deployment. A full filesystem can therefore prevent recovery: this is an explicit
failed receiving outcome, never a claimed guaranteed rollback.

The initial proposed profile permits at most ONE automatic recovery entry and
ONE successful torn-tail quarantine per original forward operation. PENDING
binds that policy, original identity and reservation plan. Add a schema-versioned
RECOVERY_ENTERED event which durably burns the entry before switch/service effects.
No second automatic entry or quarantine is admitted for that original. A crash
during entry/quarantine persistence whose entry consumption cannot be proved
does NOT restore a zero allowance: it is UNKNOWN/HOLD and automatic recovery
refuses. Restart loops and boot retries cannot append more attempts. Later owner
reconciliation requires a separately reviewed bounded recovery authorization
linked to this same original; it cannot reset its attempted floor or authorize
a new forward deployment. That owner extension is unbound, not a retry escape.

Framing repair cannot append RECOVERY_ENTERED behind a torn tail. The one-use
quarantine leaf therefore has a bounded protected context/consumption header,
initialized and synced before PENDING. The ordinary writer consumes that leaf
and syncs the retained tail/context before truncation; it never resets/recreates
it for this original. Partial/unobserved consumption is UNKNOWN and denies
another automatic quarantine. After successful repair/re-reservation, append
and sync RECOVERY_ENTERED and TAIL_QUARANTINED before switch/service effects.
A consumed leaf without a completed corresponding entry after a crash is HOLD,
not permission to repeat repair. This leaf only denies unsafe repeated repair;
it is not another journal/sync authority or an alternate rollback-intent channel.
Its exact header encoding/order also requires writer-shape and native review.
The trusted fold/SEGMENT_ANCHOR must carry the burnt entry/quarantine allowance,
original identity and one-use leaf binding. Rotation, restart, cursor repair
or missing archive coverage cannot restore an allowance or prove absence.

Proposed maximum encoded journal record size is4096 bytes INCLUDING its LF in
the new schema. Reserve seven such slots per forward original, block-rounded:

| Slot | Maximum use |
| --- | --- |
| 1 | PENDING |
| 2 | PROVED or FORWARD_FAILED, mutually exclusive |
| 3 | RECOVERY_ENTERED, at most one |
| 4 | TAIL_QUARANTINED, at most one |
| 5 | ROLLBACK_PENDING, at most one |
| 6 | ROLLED_BACK or RECOVERY_FAILED, mutually exclusive |
| 7 | One post-terminal continuation anchor |

The conservative journal bound is7*4096=28672 bytes, plus filesystem block
rounding and the separately pinned conversion-metadata reserve. An anchor may
only follow terminal settlement; it does not permit rotation mid-operation.
Any additional event kind, larger encoding, second reconciliation or quarantine
requires a new reviewed bound/profile. Required evidence must show that no
branch silently exceeds this count. Interrupted/ambiguous writes do not permit
reuse of consumed or uncertain slots. Exhaustion means HOLD/recovery_unavailable.

Before PENDING, exclusively pre-create and allocate ONE protected quarantine leaf
and seven protected cursor-temp leaves, as well as the
active journal reservation. Bind their names/inodes/pins to the operation plan;
do not adopt an existing caller-created leaf. Sync leaves and directory before
effect. Rename consumes a cursor-temp slot; no fresh inode allocation is assumed
possible after the effect. These objects are the ordinary writer's bounded
resources, not an independent emergency journal. Cursor leaves are4096 bytes
each; quarantine is8192 bytes (at most4096 context/header plus4096 suffix).
Refusal persistence retains its
separate finite, reserved profile; unavailable required refusal capacity refuses
before PENDING. No on-demand allocation is counted as an established reserve.

Unwritten-to-written extent conversion can need filesystem metadata. Pin and
test the actual ext4/XFS conversion reserve, mount/kernel/storage configuration
and free inode/cursor/quarantine capacity. Record allocation at reservation and
helper entry using the admitted allocation observation (for example st_blocks
plus validated extent coverage); st_blocks alone is not proof of coverage or
durability. ENOSPC during a supposedly reserved append is a lost-reservation
failure, not success or a retry. Test close/reopen and reboot persistence.

A short journal write poisons the current operation/segment and exposes UNKNOWN/
HOLD, preserving the tail. It does not immediately continue through the automatic
quarantine path on that poisoned descriptor. A torn tail discovered after a crash
may use the single bounded quarantine path only when its allowance is proved;
after truncation it must re-reserve as above. Oversized or invalid complete
records remain integrity refusals. Poisoned-segment continuation remains a
blocking owner design item; no visible bytes become historical sync proof.

## P2-2: the service gate never performs reconciliation effects

ExecStartPre is STRICTLY READ-ONLY: bounded observation/decision only, no journal
append, current-link switch, recovery, systemctl invocation or side-effectful
status repair. Failure/timeout prevents ExecStart and does not consume a record
or recovery entry. Automatic Restart= or StartLimit loops cannot grow the journal.
The gate has its own pinned finite bound within TimeoutStartSec; no ignored
failure prefix. Actual root credential/sandbox access and merged unit require
review/native qualification; no root access is granted by this proposal.

A separate ordinary root helper/reconcile entry performs the effectful bounded
transaction under the existing lock. It may request a service start only from
outside that service's start job. Neither the gate nor a same-unit start hook
may synchronously restart zeort.service and wait on its own job. The separate
reconcile leg has its own admitted deadline and settled-job observations.

The gate can admit an exact recorded GOOD predecessor without an active holder
only after validating its sealed artifact, service/instance, current selection,
trust generation and applicable schema/store/deployment fences. Deployment HOLD
continues to forbid forward work; it need not forbid starting that proven good
artifact. An incompatible predecessor or unresolved current selection refuses.
This explicitly supersedes v3's blanket HOLD refusal for a known-good start.
No missing history creates GOOD, and raw ready=true is not that proof.

A forward candidate or unsettled rollback start still requires the separately
reviewed native active-operation/holder/start-handoff mechanism from v3. It is
UNBOUND/NOT_READY today. A good-predecessor shortcut cannot be used to label a
failed candidate good. Gate success is never a deployment completion receipt.

Actuator death without reboot requires an independent recovery trigger. Proposed
native profile: an adopted separately managed actuator unit has an OnFailure
link to a distinct bounded root reconcile unit; that unit waits only for actual
lock release within its bound, reconciles the original, then requests service
start outside zeort's start job. The precise units/custody are NOT ADOPTED.
Qualification must kill the actuator with no reboot and observe that trigger,
bounded original recovery and no self-job deadlock. A directly invoked helper
without a qualified death trigger is NOT_READY for activation. Expired or uncertain
automatic allowance stays HOLD rather than being retried by the failure unit.

## P2-3: decidable native outcomes

V2's per-boundary crash matrix at immutable f58e282f/2c924580 remains required:
PENDING write/data sync/cursor, switch, restart, health, rollback, anchor and
delivery loss. Replace its switch-before-restart Before-only row with the
read-only gate/separate reconcile cases here, and its terminal/cursor ENOSPC row
with v3's data-synced rollback-intent authority. No boundary is collapsed into
an aggregate pass or silently dropped.

| Fault or boundary | Required outcome |
| --- | --- |
| Reservation ENOSPC before PENDING | Pre-effect refusal, no forward effect and no new attempted-floor burn |
| Unsupported FS, overflow or unknown reserve bound | NOT_READY refusal, no PENDING/effect |
| Missing sealed predecessor | NOT_READY refusal, no PENDING/effect |
| Guest unrelated fill after reservation | Reserved appends succeed; failures of unreserved objects follow their explicit refusal/uncertainty rule |
| Reserved append ENOSPC or reservation coverage lost | Lost-reservation poison/HOLD; recovery_unavailable, no continued append |
| Journal short write or data-sync EIO | Poison/UNKNOWN/HOLD; no same-descriptor sync retry or success from readable bytes |
| Torn tail after switch on a full filesystem | Preserve/quarantine within allowance; truncate then immediate re-reserve; if that fails, no further append/switch, recovery_unavailable/HOLD |
| Reconcile/quarantine allowance exhausted or uncertain | No automatic entry, append or switch; HOLD/recovery_unavailable with original retained |
| Rollback intent data sync0 then cursor failure | Recorded predecessor recovery permitted; cursor loss does not veto durable intent |
| Rollback intent data sync fails or unobserved | No rollback switch; write-free recovery_unavailable metadata |
| Read-only gate fails or times out during boot/manual/automatic restart | ExecStart does not run; no journal growth, no same-unit systemctl job |
| Reconcile entry requests start | Outside zeort start job; bounded lock/job settlement, no self-wait |
| Actuator dies without reboot | Independent adopted failure trigger invokes bounded reconcile of the same original; absent mechanism means profile NOT_READY before activation |
| Reboot after old deadline expired | Fresh bounded recovery leg only if allowance remains proved; otherwise HOLD; no forward authority renewal, original floors/fences preserved |
| Kernel holder/start handoff cannot be proved | Candidate start refused as NOT_READY; no PID/age/token/busy-lock substitute |
| Good predecessor start under deployment HOLD | Only exact sealed compatible recorded GOOD may start; no forward admission or completion regrade |

Host exhaustion needs its own result. Guest preallocation does not reserve a
sparse/CoW backing image's physical capacity. Native venue acceptance must prove
backing capacity allocation/reservation and pin its actual I/O failure policy.
If host-full is reported to the guest as EIO, poison/HOLD is required. A backend
that pauses the guest instead of reporting an error can suspend guest deadlines;
without an admitted host-side bound/retention mechanism that profile is NOT_READY.
No QEMU setting or Pomar backend behaviour is assumed or changed here.

All cases remain NOT_RUN. Pomar Ubuntu26.04 ARM64/systemd/root venue,85percent
capacity floor, host-storage guarantee, death trigger, holder proof, poisoned
continuation, signing/bootstrap/store custody remain unbound blockers. The
operator's ENG/Pomar placement stands; no Hetzner CI box or live unit/storage
change follows. Next: scoped Council review of these three P2 corrections,
then concrete native mechanism binding before any effect-bearing writer.
