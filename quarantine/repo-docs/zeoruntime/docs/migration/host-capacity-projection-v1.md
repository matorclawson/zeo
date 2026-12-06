# Host capacity projection source boundary

Created: 2026-10-17. SOW: `zeo-rt-sched-SOW-01`.
Owner agreement: Runtime messages `ans_83569ec43ff82072` and
`ans_6eaad9daf7447879`; Council AMEND `zc-rtsched-hosts1-0710-v1`.

`internal/hostcapacity.Project` prepares a versioned, deterministic report from
typed owner inventory and observations. It performs no I/O or store write.
The JSON authority is `projection-only`. Unknown measurements carry `value:null`
and a named reason. Reports retain every supplied inventory host, including an
iMac entry with no adopted observer. Duplicate or unregistered observations
cannot silently supply capacity. Reports own their mutable output values.

The owner must authenticate the registry and independently adopt each observer
before invoking this package. A binding names its transport, pinned SSH host
key for remote observations, hardware UUID, boot incarnation, binary digest,
measurer UID and custody registration reference. The owner verifies protected
binary/output custody and a complete list of job, runner and seat UIDs. The
projection refuses a measurer on that list and identity or policy-generation
changes. These checks compare supplied inputs; a registration reference, UID,
digest or constructed Go struct is never proof of actual authority. Local
observers require the same custody and hardware/boot binding.

The runtime stamps `ReceivedAt` on receipt. Freshness uses that reader clock,
with an explicit owner policy generation, maximum age and host clock skew.
Receipt age equal to maximum age is accepted; age greater than it is stale.
A future runtime receipt is refused. A host time beyond receipt plus the skew
margin is future; equality is accepted. A host sample older than receipt minus
maximum age and skew is stale. The host timestamp never replaces the runtime
receipt clock. Claims have their own runtime receipt, admitted source reference
and generation; an old observation cannot freshen old claims.

CPU hardware threads, policy CPU budget, held claims and advisory 1/5/15 minute
load remain distinct. `cpu_unclaimed_allocatable_millis` is policy budget minus
held claims; it requires known hardware and adopted claims that include native,
retained and external demand. Load never becomes free CPU. Memory observations
name available-byte semantics and their measurement window. Neither a process
list nor transcripts supply running-job counts.

Disk observations cover only owner-mapped job volumes. The adapter must verify
actual mount/device identity before reading and supply APFS **container** used
and unprivileged available bytes, not volume `df` percentages. Missing mounts,
changed device/volume/container identities and network filesystems supply no
capacity. APFS container capacity is counted once even when multiple required
volumes share it; conflicting readings null both volume capacities and the
host disk sum. HFS uses its volume identity as backing identity. Other
filesystems require explicit future adoption. Integer fill is the overflow-safe
ceiling of `100*used/(used+available)`; effective capacity is that denominator,
not a claim about physical disk size or allocatable scratch after reserves.

This prepares source for the future `zeo hosts` adapter. Runtime confirms no
authoritative live host registry, observer principal or adapter is supplied yet.
No live CLI command, observer transport, authentication path, SQL schema or
writer is introduced. Pool aggregation remains unavailable. Unit fixtures are
synthetic and do not qualify host readings. Existing `zeo host`, provider-quota
`zeo capacity`, `zeo job` and the pure placement planner are unchanged.

The next owner-reviewed slice must make the floor refuse new work on the actual
admission route, including the existing ENG-UK gate route, with stale or unknown
required-volume facts refusing. Pomar's `pct > 85` rule, the native absolute
20 GiB floor and per-job disk reservations remain separate contracts. Admission
must atomically recheck actual capacity and claims. This projection applies no
placement rule and grants no reservation, runner, credential or deployment.

## Current Runtime observation boundary

The current-base package is a standalone typed input for a future
owner-adopted reader. The existing `buildadmission.Observation` reports a
different set of bounded admission measurements, such as free-memory percent
and free-disk bytes. Those fields do not establish observer custody, boot and
mount identity, independently received claim provenance or unprivileged raw
block counters. A Runtime `host.read` inventory receipt likewise does not
supply those bindings. Neither path is adapted automatically, and unavailable
fields must remain unavailable. The canonical resource-phase forecast consumes
separately accepted capacity, without inventing a claim or reservation from
this projection.

The earlier qualification base and all prior gate receipts are historical.
This successor uses the Runtime-approved comparison base
`5f001f8454260f287d3bc09cafe3347286f4e54d` and needs its own exact-head gate.
