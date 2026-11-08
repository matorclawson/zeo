sow: zeo-rt-SOW-734

Created: 2026-10-17 · Last-updated: 2026-10-17 · Status: HELD

# Capacity owner amendments v2

Additive replacement for the corresponding v1 sections6507418c at47450d3d;
unchanged measurement/independence/refusal/single-store clauses still apply.
Addresses zc-rt734-capacity-6507-v1 B1/B2/B3 and P2/P3. This is proposed SHAPE,
not proof an interim guard or registry is installed. Migration is the separately
explicit operator maintenance scope; normal source/build jobs get no exception.

## B1: first release is an interim guard on existing routes

The next implementation/delivery unit is an enforceable interim floor guard
for BOTH existing buildadmission and zeo job/sshgate ENG-UK routes, BEFORE
cross-host registry/enrollment/global placement. It uses existing owner-controlled
local route configuration and existing native producer/authority. It must not
wait for new observer credentials or a fleet database. A missing configuration
binding means refusal, never old behavior, warning-only or route fallback.

Each route's protected configuration names all relevant system, source, tool,
input, output and scratch volumes and shared domains with expected filesystem/
volume/container/mount identities and EVERY policy applying to each. The native
check is performed by the existing route owner in the local serialized grant/
start path, not by a caller preflight script. sshgate must call the same bounded
native check before its own launch rather than treating native pool use as
implied. No shell branch, requested disk root, successful SSH connection or known
working directory bypasses it. Direct arbitrary command execution is not added.

Expected mount point must actually be a mounted filesystem with the configured
volume UUID and mount identity. A directory that remains after an unmount MUST
refuse instead of reporting the boot volume. Symlink, changed fsid/device/mount,
wrong UUID/ownership, inaccessible root, failed native reading, missing relevant
volume or stale observation all refuse the host before a new ordinary job.
Unavailable relevant volume explicitly makes the host INELIGIBLE. WORK free
space never masks a required system/source/tool volume above its floor.

No new freshness authority is needed for the interim local synchronous reading:
read through the route owner's bounded native call during its serialized local
admission, attach local monotonic start/end and boot/mount generation, and
recheck freshly at the writer START transition. No stored caller timestamp or
previous poll supplies freshness. Proposed native call ceiling is2s per reading
with an owner-configured total bounded check; timeout always refuses. These are
proposed implementation constants requiring exact source/native review; not
claims of currently enforced deadlines. Fleet receipt-age and skew policy stays
a separate later enrollment issue and cannot defer this guard.

Interim binding table (configuration missing any actual identity/policy refuses):

| Route | Required backing volumes/domains | Applicable policies |
| --- | --- | --- |
| ENG buildadmission | actual Data/system/tool/source domain and actual output/scratch WORK UUIDFCD8BE0B-D6E7-4C45-8D5B-33BE16BCCCDF; any additional input backing | installed native absolute minimum on its bound domain AND every operator/provider floor bound to each domain |
| ENG sshgate | same relevant domains, plus actual checkout/temp/output backing if different | every bound operator/provider/local floor; no laxer choice than pool route |
| matormini ordinary gates | actual system/tool/input/WORK and repo-only AIPEMedia1 when source is there | every bound policy; under an adopted85percent policy reported86 makes it ineligible |
| iMac | all owner-registered relevant backing, presently unavailable | missing binding or reading refuses, host remains visible |

Do not infer actual identity or85percent denominator from this table. Owner
configuration must pin the existing source arithmetic and absolute policy to
each domain. Missing policy or unknown denominator refuses immediately, so an
unbound value cannot permit work. Current reported20GiB native config and Pomar
integer85 source need owner/readback binding before exact route activation;
Council explicitly did not verify those deployed bytes. The first mitigation
must ship exact bindings plus positive/refusal native evidence, or be reported
NOT_ADOPTED; a source-only guard is not claimed as incident remediation.

## B2: writer transition, lease and abandon fence

Admission persists one grant on (job key, attempt, owner/recipient, host boot,
resources/volume bindings, policy/observation generation, token, lease_end).
Re-sending the same exact request key returns the SAME grant/token/lease;
a conflicting reuse refuses. A grant response lost after durable publication is
recovered by that idempotent lookup, never a second grant. The writer must not
extend a lease merely because a requester lives or polls status.

START is a WRITER transition, not host check-then-act: the host submits the exact
grant token/generation/attempt/recipient before lease_end; under the same writer
serialization, current boot/mount/policy/volume floors and held resources are
rechecked and START is durably authorized. Host does not execute without the
writer's acknowledgement for that exact start transition. At or after lease_end,
a never-started grant is EXPIRED and late START refuses; a live requester is not
a reason to hold a provably never-started grant forever. Exact lease duration is
an explicit owner route/class policy, not a caller-chosen unbounded value.

A lost START acknowledgement is AMBIGUOUS, not proof no process began. Retrying
that exact START key returns its same durable transition; it cannot produce a
new execution occurrence. Before any re-placement, the writer must durably
publish an ABANDON fence on (job key, attempt), invalidate that grant/start
capability and obtain host-side positive proof the old occurrence is absent or
quiescent. A host must validate the current fence/ack protocol when consuming a
start occurrence; a delayed old acknowledgement cannot authorize execution
after abandonment. Partitioned or rebooted hosts cannot self-start from stale
grants. If a fence cannot be confirmed to the old host, keep that attempt and
resources uncertain and do not move/replay it. Token/generation, finite lease,
receiver acknowledgement and one-shot occurrence consumption require exact
source/native race proof; they are not supplied by checking a wall clock alone.

Existing local buildadmission currently has no such never-started lease. The
interim native floor delivery must not claim that broader lease work already
exists. Its local START fence and the later distributed protocol are separately
reported capabilities. Current retained originals and unknown results are never
rewritten to EXPIRED/success by a newly proposed protocol.

## B3: policies bind by AND, never by placer preference

Registry and interim owner configuration each bind every volume AND shared
backing domain to a nonempty exact policy set. EVERY bound policy must pass.
No caller or placer picks a policy, chooses the laxer route, drops a required
volume or supplies its own denominator. No bound policy means refusal. Arithmetic
pins units, reserve, denominator and rounding to its actual policy/source
generation; equality cases are specified/tested for EACH. APFS shared-domain
reservations cannot be sold through multiple aliases. New portable placement
reuses the exact interim volume-policy bindings through explicit migration,
not a silently different set of thresholds.

## P2/P3 and concrete missing enrollment

GET /v1/status currently calls tick -> Schedule -> persist, so a read can move
WAITING to ADMITTED. Correct next read contract: GET has NO state transitions;
owner timer or authenticated POST performs reconciliation/scheduling/durable
writes. Do not build a fleet observer on existing mutating GET. Read-only Observe
and source planner tests do not prove this installed change.

For each host, the future registry must name actual observer principal, owner
UID, protected binary path/hash, output path/read ACL, pinned host key/hardware/
boot and recorder identity. The SINGLE adopted Ledger writer is the ONLY
observation recorder; a measurer submits authenticated bounded evidence, never
writes a second DB. The measurer credential is held only by its independent
owner, inaccessible to runner/seat UIDs, not returned in reports or inherited by
job children. These actual principals/paths/credentials have NOT been supplied;
no invented account or arbitrary existing root/Pomar service is enrolled here.
Sched8d7 is pure source normalization over owner-supplied samples, neither a live
measurer nor an adopted stored-observation reader. There is presently no such
stored producer running. Until owner enrollment/read adapter exists, live hosts
CLI remains UNAVAILABLE. This does NOT delay the local interim floor guard above.

Add mandatory NOT_RUN races: lease expiry just before late START; lost START
response; writer crash after durable grant before response; reboot between grant
and START; delayed old acknowledgement after ABANDON; two competing starts of
one occurrence; present-but-unmounted WORK; exact boundary/one-unit either side
for EACH actual denominator; status polls never admit/schedule; all-policy AND
with two conflicting thresholds and a missing policy. Prior two-candidate,
changed generation/mount, unknown coverage and durable-write failure cases stand.

Remaining734 stages are verified migration receiving, current-route interim
floor/source/native delivery and reviewed owner contract. Broader observer/
registry/lease/portable rollout are explicit dependencies, not claimed complete.
No service, policy, mount, credential, Studio or release is changed by this packet.
