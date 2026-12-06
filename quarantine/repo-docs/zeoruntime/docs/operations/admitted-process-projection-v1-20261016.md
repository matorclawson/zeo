# Read-only owned session-root projection

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: SOURCE CANDIDATE, not installed or a paid AX grant.

sow: zeo-rt#669. Council zc-rt669-proj-v3-v1 confirms the design and two
explicit write deltas. The existing authenticated start now records canonical
kernel UID/PID/PPID/PGID/SID, boot and birth(seconds,microseconds), with a durable
launch occurrence before releasing GO. The client replaces Setpgid with Setsid;
it does not set both. Its child becomes group/session leader without a controlling
terminal. Admitted jobs must use explicit stdio, not rely on the coordinator's
terminal/session. Original IDs, gated exec, group signal forwarding, native
waiter/end, unknown retention and restart semantics remain in force.

`zeo ci capacity admitted-processes --root ROOT --json` uses a separate GET
`/v1/admitted-processes` on the existing Unix socket. The helper equivalent is
`admitted-processes` with the same flags. Native socket UID scopes output; a seat
name or JSON file cannot confer authority. It returns only bounded owned live
session roots, never a process table, argv/env, tokens or private output.
There is no registration writer, descendant scanner, ancestry walk or lease.

The envelope is `zeo.admitted-processes/v1`, implementation
`owned-live-session-roots-v1`, coverage `OWNED_LIVE_SESSION_ROOTS`. Roots carry
job_id, launch occurrence and canonical process identity. `complete` means the
caller UID's nonterminal owned claims are accounted for by these roots or explicit
gaps; it does NOT mean every same-UID process is owned. A consumer must match its
complete independent local native observations to a live owned session leader
at both brackets, require member SID=root PID and birth>=root birth, and never
exempt its own AX job/root/evaluator/worker/session. Only that reviewed join can
classify another admitted session's rows. No producer-supplied member list exists.
Root-only use without that qualified consumer remains PARTIAL/NON-ADMITTING.

Legacy/unsupported metadata, retained/ambiguous claims, nonleader, dead/reused
root, permission error or changed state gives explicit incomplete/error. Precise
metadata unavailable to a foreign UID does not silently break ordinary admission
or fabricate a birth. A peer root exiting while children wind down makes that
whole session UNKNOWN; an AX refusal then is expected. A peer/candidate setsid
escape creates another session, outside coverage. Caller label/group strings
cannot excuse it. Old RUNNING claims cannot be retroactively given identities
by a read or repeated start. Lost start ACK never permits a second original.

Each response binds native host/boot, fresh service incarnation, current mutation
revision, wall observations and raw canonical decimal uint64 Mach-continuous
start/end ticks plus actual uint32 timebase. Durations use checked integer math.
Collection must finish within 2 seconds; native gate logs collection latency.
The consumer validates freshness independently at each receipt, exact host/boot/
service/timebase agreement, no future ticks, wall-clock health, and full order:
producer-before, local-before, candidate, local-after, producer-after. A long
candidate does not age the already consumed before-read. A Darwin build without
cgo or a different OS returns unsupported, never a substitute clock.

The endpoint copies claims under the existing mutex, samples outside it, then
revalidates state. It never ticks, schedules, persists, reconciles, grants, ends,
signals or renews a claim. Only bounded in-memory PID and aggregate UID rate
counters change: at most 2/sec, burst 2, 60/minute, 512 PID/256 UID entries.
HTTP429 `capacity.projection_rate_limited` is an error, never an empty projection.
Claims<=512 and response<=2MiB; failures stop the read. Existing status/admission
are separate. Relevant caller-UID claim/fault/incarnation changes conservatively refuse.
The reported revision is a coarse serial that also counts unrelated persists;
it alone does not invalidate an unchanged relevant snapshot. Legacy status
keeps its resource view but omits launch identities. The launch occurrence is
nonsecret correlation only, never a bearer credential or authentication; an
untrusted JSON file or possession of any identity field grants no authority.

Source/native producer and consumer review, exact qualified helper/service
receiving, native owner adoption, and fresh operator spend approval are still
required. No installed behavior, hostile-UID isolation, provider-key safety,
signed release or paid AX execution is established by this source.

Zombie roots are not live coverage. Installation must verify cgo=1 through the
qualified binary build metadata; cgo=0 is an explicitly unsupported projection,
and its ordinary admission fallback is exercised by the publication gate.
