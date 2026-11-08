# Journal v3 recovery reservation and every-start barrier

Created: 2026-10-17 · Last-updated: 2026-10-17 · Status: DRAFT

sow: zeo-rt-SOW-716

PROPOSED SHAPE ONLY. No writer, root helper, unit, filesystem, authority port
or production action is implemented or adopted by this document. This additive
amendment answers zc-rt730-journal-v2-2c92-v1 / ans_3de2b44a06a71701. Its
predecessor is immutable org f58e282fa73a905ffd01e2306110fea1d15267c1,
projects/zero-employee/evidence/zeo-rt/sow730-20261017/durable-journal-amendments-v2.md,
SHA256 2c924580c19d9d9f2b688191c5fe0361cf7da38b76c5fffaf699cfa2010b4b5c.
The v2 genesis, chain/anchors, floors, canonical codec, custody, fences,
quarantine, unknown-sync and retention rules remain. Conflicting v2 headroom,
emergency-writer, cursor and Before-only barrier passages are superseded here.
Frozen diagnostic codec v1 is not made a continuous-deploy journal by this text.

## Reserve before PENDING in the ordinary writer

The one protected writer holds its existing exclusive lock throughout reservation,
forward attempt and recovery. Before PENDING it validates the complete trusted
chain and seals both candidate and adopted good predecessor. Under that lock it
reserves actual active-journal extents, not a free-space estimate, using
fallocate(FALLOC_FL_KEEP_SIZE) beyond the current EOF. O_APPEND must consume those
same reserved extents. Reservation and its required metadata sync must complete
before PENDING; PENDING data sync and the initial cursor publication still must
complete before any forward effect.

The profile must derive a checked, finite byte bound from the maximum complete
encoded records, including framing/LF, and the maximum event count on every
forward/recovery path. It includes PENDING, forward terminal/failure,
ROLLBACK_PENDING, rollback terminal, TAIL_QUARANTINED and continuation anchor.
It must also bind quarantine/cursor leaves, directory metadata and refusal-sink
capacity; reserving the journal alone does not reserve those objects. Unknown
bounds, arithmetic overflow, unsupported allocation or exhausted required
metadata capacity refuse before effect. No unbounded event loop consumes the
reserve and no mid-operation rotation moves appends onto an unreserved inode.
Fresh preallocation is required after truncation or any reservation-invalidating
reconciliation, before another operation. Preallocation is never a sync proof.

The initial native profile is a private ext4 or XFS journal on the admitted guest,
with exact kernel/mount/storage pins and one writer. Btrfs/ZFS/other CoW or remote
filesystems are NOT_READY; no allocation guarantee is inferred across shared
extents, VM image layers or host exhaustion. A dedicated journal filesystem/quota
with exclusive writer capacity is an alternative needing its own accepted
profile, not a silent fallback. The guest and backing-host failure domains both
need receiving tests. No spare capacity means no admission; the 85% venue floor
is unchanged and independent of this reservation.

Linux man-pages describes KEEP_SIZE preallocation beyond EOF for append use.
This motivates the proposed primitive; it does not prove the deployed storage
stack or persistence under crash. [fallocate(2)](https://man7.org/linux/man-pages/man2/fallocate.2.html)

## Rollback authority and storage failure

A successfully data-synced ROLLBACK_PENDING in the ordinary authoritative chain
authorizes the recorded sealed-predecessor recovery even if subsequent cursor
publication fails. Cursor delivery is derived metadata, not a second intent
authority. Failed/unobserved rollback-intent data sync does not authorize a
switch merely because its bytes can be read. No new emergency root writer,
independent journal or second lock/reconciler is proposed: that fork is CLOSED.

Post-effect ENOSPC may permit recovery only while the reserved intent and
remaining required records can still be durably written. EIO or lost reservation
poisons the affected operation/segment. Do not retry sync on the poisoned
descriptor, bless visible bytes, clear floors or switch without durable intent.
Report recovery_unavailable and HOLD; do not report UNDONE/recovery complete.
This response must be derivable in memory without another successful disk write:
original operation, statement, sequence, failed record/stage, observed errno,
poisoned segment, observed current target, and MainPID/executable hash classified
as candidate, predecessor or UNKNOWN. Missing observation stays UNKNOWN.

With an unterminated PENDING, no live holder and the candidate current, lockless
status is UNRESOLVED, never ordinary in-progress, PROVED or absence. Forward
admission refuses. When storage is restored, an explicit owner reconciliation
enters through the same ordinary helper/lock, preserves the uncertain original
and burnt attempted floor, records crash_unknown, and reconciles actual state.
It does not append to a poisoned segment. A fresh protected segment can continue
only through a reviewed recovery anchor binding the retained poisoned bytes,
last trusted prefix and UNKNOWN state; the exact poisoned-segment continuation
format remains a blocking writer-design item. No hand deletion/reset is allowed.

## Every service start must pass, including automatic restart

Before= alone is insufficient and a cached RemainAfterExit oneshot cannot supply
the barrier. The proposed service packet adds a finite, fixed, protected
ExecStartPre gate to zeort.service itself. Nonzero/timeout fails start; no '-'
ignore-failure prefix or relaxed success status is allowed. Upstream systemd
documents that ExecStart follows successful ExecStartPre commands; the actual
Ubuntu systemd version and merged unit must be pinned and tested, including
Restart= transitions. [systemd.service source](https://raw.githubusercontent.com/systemd/systemd/main/man/systemd.service.xml)

The gate must read the root0600 journal. Its credential/sandbox envelope needs
explicit packet review; borrowing uidzeort access or making the journal readable
is forbidden. A command credential prefix such as '!' changes user credentials;
it does not itself establish the remaining filesystem/sandbox permissions.
No executable path, root credential grant or unit installation is claimed here.

Two cases are required, both bounded:

1. With no active writer, the ordinary reconciliation entry establishes a trusted
   good statement/current artifact before the gate permits start. UNKNOWN/HOLD,
   unreadable history or an unproved current candidate refuses start.
2. For the actuator's own lock-held restart, a read-only gate must not wait on
   that writer lock. It must validate the exact journal operation and selected
   artifact, service/instance, generation/fence, allowed forward or rollback
   phase and deadline, plus actual live kernel lock-holder/process identity.
   PID text, lock-file existence, age, a caller token or 'lock busy' is not that
   proof. Reobserve identity and chain after reading; mismatch/death refuses.

The native holder-proof adapter and its start-handoff race semantics are UNBOUND.
No F_GETLK-for-flock assumption is made. Until a reviewed native mechanism proves
case2, this profile refuses activation; it cannot claim that an independent
oneshot or read-only PID check solves the actuator restart. A holder can die
after the gate observation: start success never proves deployment, and the
result remains UNKNOWN unless the authoritative operation durably completes.
Qualification must show how that race triggers bounded reconciliation and keeps
subsequent automatic starts closed, without deadlocking the lock-held actuator
or letting a service job escape the recovery envelope. Failure to prove that is
a deployment blocker, not a waived test or an invented supervisor authority.

Reboot reconciliation obtains a fresh bounded recovery deadline from the
admitted helper-entry profile. An expired prior monotonic deadline is neither
reused across boots nor renewed into forward authority. Original identity,
attempted/good floors, fences, schema compatibility and HOLD survive. A sealed
adopted predecessor is mandatory at bootstrap; unavailable custody is NOT_READY.

## Additional retained minor controls

A torn suffix longer than4096bytes is an integrity refusal, not silently trimmed.
Pre-switch cursor-temp ENOSPC refuses forward effect; a durably consumed attempted
floor remains burnt. Lower trust generations refuse. N2 staging opens include
O_NOCTTY and descriptor checks alongside the existing flags. Operation id remains
bound to its statement for replay; a different statement never reuses it.

## Native acceptance matrix required before writer adoption

| Case | Required observation |
| --- | --- |
| Reservation ENOSPC, unsupported FS, overflow or missing predecessor | No PENDING-authorized forward effect; retained refusal/unknown correctly distinguished |
| Unrelated fill after reservation, including backing-host exhaustion | Show exactly which writes remain possible; no unsupported durability guarantee |
| Short write, reserve loss, journal fsync EIO at each event | Poison/HOLD; no retry-sync or visible-byte success |
| Rollback intent data sync succeeds, cursor temp/rename/dir sync fails | Recovery uses durable journal intent; cursor failure does not veto it |
| Rollback intent data sync fails or is unobserved | No unjournalled switch; recovery_unavailable fields available without disk writes |
| Crash across every forward/rollback boundary and fresh boot | Same original/floors retained, bounded reconcile, no accidental PROVED |
| Boot, manual restart and repeated Restart= with failed/timeout gate | No candidate ExecStart; retained exact unit/version and process trace |
| Cached successful oneshot, then poisoned journal | Negative control still blocks a later start |
| Exact live actuator holds lock during restart | Gate/start complete without lock deadlock; no generic busy-lock acceptance |
| Holder dies or identity/operation changes before/during/after gate | No spoofed admission; UNKNOWN retained and subsequent starts closed; prove recovery envelope |
| Lockless unterminated PENDING without holder | UNRESOLVED; no absence or automatic forward retry |
| Torn suffix >4096, low generation, different statement on replay | Integrity/trust/replay refusal; no reset or silent repair |

These are required cases, NOT_RUN. Darwin source tests, unsigned cross-builds
and synthetic syscall models do not satisfy Linux root/systemd/storage receiving.
Pomar's Ubuntu26.04 ARM64 guest is not qualified and latest reported fill92%
exceeds85%; no4TB target is adopted. No Hetzner CI fallback, signed venue,
bootstrap/signing key, service/store installation or Studio access is granted.

Next decision: Council SHAPE AGREE/AMEND the reservation, cursor authority,
poisoned recovery and every-start requirements, explicitly retaining the native
holder-proof/continuation blockers. Then Runtime and Pomar bind those concrete
native mechanisms before effect-bearing writer implementation or qualification.
