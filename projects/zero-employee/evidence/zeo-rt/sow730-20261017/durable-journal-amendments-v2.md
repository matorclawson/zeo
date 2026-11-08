# Release journal v2 bootstrap, crash and storage amendments

sow: zeo-rt-SOW-716 / checkpoint730

PROPOSED, NOT ADOPTED OR IMPLEMENTED. This supersedes the conflicting parts of
the725 durable shape and supplements CDv3. It addresses
zc-rt724-codec-3bd3-v1, zc-rt722-codesign-8a12-v1 and
zc-rt725-durable-6928-v1. The frozen v1 codec3bd3 is diagnostic only; neither
its zero-floor genesis nor its4096-record scan is accepted for continuous CD.

## Versioned bootstrap and continuation

Use a new schema version; do not reinterpret recorded v1 bytes. The operator-once
bootstrap supplies a protected service/instance identity, adopted statement
digest, adopted sequence, trust generation and fence. GENESIS binds all of
these; attempted_floor=good_floor=adopted sequence, good_statement=adopted
statement. Its predecessor is the explicit all-zero chain value, ordinal1.
No empty/missing history creates this event automatically. If an actual adopted
statement or custody/sequence proof is unavailable, bootstrap is NOT_READY.
The previously signed sequence range cannot become admissible by resetting
the journal. Initial compatibility/migration of the running release is an
explicit receiving decision, not an unsigned genesis exception.

Reserve SEGMENT_ANCHOR in v2 before implementing rotation. It continues the
global ordinal and previous digest, binds the preceding segment identity/end
offset/hash, and carries the full fold state: service/instance, generation,
fence, attempted/good floors and good statement, HOLD, active operation id,
statement, sequence, predecessor, event and outcome. The preceding trusted
fold must equal the anchor snapshot; an arbitrary caller-supplied snapshot
cannot initialize root authority. Old segments remain at stable names and
readable while readers can hold them; no rename-away or eviction substitutes
for reviewed archival/index retrieval. A derived index can accelerate a query
only when its complete committed segment coverage is proved. Missing archive,
coverage gap or exhausted bounded lookup is incomplete/HOLD, never absence.
An anchor does not erase historical operation/statement identity checks.

The codec will explicitly refuse overlong lines as record_size rather than
retryable unavailable. Specify canonical UTF-8 bytes, fixed field order,
decimal unsigned integers, Go-compatible JSON escaping and one LF, with frozen
cross-language vectors. DisallowUnknownFields and length guards remain defence
layers behind canonical equality, not independently claimed mutation kills.

## Protected writer and cursor

Keep the existing fixed protected ancestor/dirfd/lock profile; exact root0600
single-link leaves in a root0700 directory. Segment append flags are
O_WRONLY|O_APPEND|O_NOFOLLOW|O_NONBLOCK|O_NOCTTY|O_CLOEXEC, followed by descriptor
type/owner/mode/link checks; all new leaves use exclusive creation. Directory
sync after genesis, cursor and segment creation is REQUIRED in the admitted
Linux profile, not optional "where supported". Other profiles are unavailable.
One bounded record is issued in one write; short writes are not completed by
blindly appending another record. The write lock is never reclaimed by age/PID.

Before forward PENDING: validate complete root chain and actual original-id
lookup, signature/trust/fence/HOLD/schema/store compatibility, and seal the
candidate and previously good rollback artifact. Check storage headroom for
the signed maximum record/terminal/rollback/cursor/rotation/refusal budget with
a declared margin. Headroom is an admission refusal aid, not an ENOSPC proof.
Append PENDING, sync data, publish/sync cursor and directory; only successful
returns under the same lock/deadline authorize the forward switch. No reread
can retroactively regrade a failed or unobserved sync.

The cursor supports lockless observation; it is not a second journal authority.
Under the writer lock, complete chain-valid root-written suffix records past
the cursor are accepted as observed facts with UNKNOWN effect, resynced as a
new recovery transaction, then reconciled. Do not infer their original fsync
or effect outcome. Preserve attempted floors and original identities. Cursor
repair itself cannot switch current or restart a service.

Never append after a non-LF tail. Under lock, validate the longest complete
chain prefix; copy only its bounded torn suffix (at most4096bytes) to a fresh
protected quarantine leaf, sync leaf and directory, then ftruncate the segment
to the last valid LF and sync it. Append/sync TAIL_QUARANTINED with original
segment, offset, suffix length and digest and the retained operation context;
then reconcile that context before admitting forward work. Any failed or
unobserved quarantine/truncate/sync stays UNKNOWN/HOLD; no blind repeat, no
clearing of a possibly durable floor, and no hand deletion or silent repair of
a complete invalid record. A malformed mid-file record is an integrity refusal.

## Crash trigger and bounded rollback

A root oneshot reconcile unit is ordered Before=zeort.service, and every helper
entry reconciles under the same lock before forward admission. A reboot or
Restart= must not run an unproved current candidate before this barrier. If
the helper finds switch/health/terminal ambiguity, retain the original id,
journal FORWARD_FAILED crash_unknown, and attempt the sealed recorded good
predecessor automatically within the original total/recovery budget. A failed
candidate never becomes predecessor. ROLLBACK_PENDING must itself be synced
before the rollback switch. Automatic recovery respects both deployment fences
and schema/store incompatibility holds. Success of recovery retains HOLD and
both attempted/good floors; it does not turn the forward attempt into PROVED.

Storage failure policy is explicit: if post-effect ENOSPC leaves the protected
rollback-pending and terminal leg writable, automatic recovery proceeds. If
rollback intent cannot be durably recorded, do not perform an unjournalled
switch or report recovery complete: expose recovery unavailable/HOLD, retained
original and potentially running failed candidate, requiring admitted owner
reconciliation. This is a receiving failure, never a claim of N5 success.
Whether a separately preallocated emergency intent channel should permit a
rollback when every ordinary journal write fails is an OPEN DESIGN DECISION;
it is not invented as another root writer here. fsync EIO poisons that segment:
do not retry fsync on the same descriptor or adopt visible bytes as success.

SIGHUP/SIGPIPE/client disconnect cannot cancel the admitted recovery leg;
stdout failure is metadata delivery loss. SIGTERM after PENDING is deferred
to the bounded recovery leg. systemctl client death does not cancel its job:
settled job, actual MainPID and executable/pidfd observation decide. Health
uses uidzeort, fixed socket and sealed executing context; require the response
binding and pidfd-confirmed executable hash, not legacy ready=true.

## Required fault cases and assertions

| Boundary/fault | Required retained state and permitted act |
| --- | --- |
| PENDING write before data sync, including ENOSPC/short write | No forward effect; quarantine torn bytes or retain complete unknown fact, preserve original, reconcile under lock |
| Data sync before cursor publication | Complete suffix is a fact with unknown prior effect; new recovery sync/cursor, no blind activation |
| Cursor publication before switch | Original pending; prove actual current/MainPID predecessor before any explicit pre-switch abandonment; attempted floor stays burnt |
| Switch before restart, including reboot | Before= barrier and helper entry reconcile; never boot an unproved candidate without it |
| Restart before health | Observe settled job/MainPID/pidfd; unknown health triggers automatic admitted predecessor recovery |
| Health before PROVED sync | Health observation cannot grade original PROVED; reconcile, no second activation |
| Mid-rollback or rollback terminal append ENOSPC | Original remains failed/HOLD; compare actual sealed predecessor/current; no second speculative switch |
| PENDING append ENOSPC | Pre-effect refusal/unknown retained tail; no forward switch and no invented floor from a partial record |
| Terminal append/cursor temp ENOSPC | Preserve unknown outcome; attempt recovery only with durable rollback intent, otherwise explicit recovery unavailable/HOLD |
| New segment before dir sync; anchor write before cursor | Retain old stable segment; unknown new segment cannot replace chain authority; reconcile under lock |
| Journal/cursor/quarantine fsync EIO | Poison affected descriptor/segment; UNKNOWN/HOLD; no same-fd fsync retry or visibility-based success |
| Refusal sink absent/full/unwritable | Fail pre-effect closed; do not switch, silently drop or admit without required refusal persistence |
| SIGHUP/SIGPIPE/disconnect after pending | Admitted bounded recovery continues; status of same original recovers delivery loss |
| Concurrent cursor/tail changes | Return retained observations with inflight_tail and incomplete lookup, never proved absence |

For the separate refusal sink, the deployment profile must declare byte/record
bounds and reserved headroom; unknown bound is NOT_READY. Under the writer
lock fold a stable inode/offset/hash prefix. Rotate to a fresh protected sink
only with exclusive creation, required sync/dir sync, and retention of the old
inode; concurrent writers holding it may append, so its remaining suffix must
be folded before archive/cleanup. No lost suffix or implicit reset.

Lockless status bounds reads to the observed cursor offset, validates its final
digest and segment chain, then repeats cursor observation. Report "as of
ordinal N/hash H" with inflight/unknown flags; never treat a stable cursor as
historical sync proof or a missing query as absent with incomplete coverage.

Discriminating source controls must separately kill bounded-reader growth,
completion sequence/floor omission, rollback/recovery without prior failed
state, ancestor/pattern bypass, and write/sync/order/reconcile omissions.
Build failure, panic or outer timeout is INVALID, not a kill. Native Linux
kernel/root/systemd/pidfd/power-loss receiving and operator-once bootstrap/
signing/migration remain separately unbound. No effect-bearing implementation
or production action is authorized by this proposal.
