# Ordinary ENG build admission

Operator p0 2026-10-16 replaces the old whole-host mutex. This is an ordinary
native development resource coordinator, not a new provider, credential,
remote transfer, source publication or hostile-tenant isolation contract.

The same implementation is exposed as `zeo ci capacity` and as a small
`zeo-build-admission` operational helper. Runtime CLI source is not installed
merely because the helper is qualified. All quantities are explicit bytes.

The one host service listens on a Unix socket under its owned canonical root.
The server alone writes a private durable claims snapshot. Public status
redacts lease tokens; Unix peer UID, caller process birth and recorded child
parentage bind an admission. Seats on one UID are cost-centre conventions,
not independent security principals. It cannot dispatch an arbitrary remote
caller or change any caller's admitted job class.

## Service and client

`serve --root ROOT --disk-root BUILD_DISK --cpu 14 --memory 47244640256
--scratch 214748364800 --disk-floor 21474836480 --memory-free-floor 10
--load-ceiling 32 --legacy-lock /tmp/ducktyper-host-lock
--legacy-profiles EXACT_PROFILES.json`

On measured ENG-UK16CPU/48GiB this leaves2CPU/4GiB system reserve. The high
load32 guard is a separate overload refusal, not the old .67/core low-load
prerequisite. Memory pressure must be measurable and at least10percent free;
unknown observations refuse admission. Scratch requests must fit both the
reservation budget and actual available bytes above the20GiB floor. The
budget is resource sums, not a fixed number of slots. Requests are soft
conservative reservations, not an aggregate kernel CPU/RAM limiter; child
thread flags and separate peak/pressure measurement still matter.

`run --root ROOT --job STABLE_ORIGINAL --seat SEAT --sow SOW --cpu 2
--memory 12884901888 --scratch 2147483648 --wait 1h -- /absolute/tool args...`

A low active dominant resource share wins before another seat borrows more;
arrival time breaks ties. No per-class exclusive lock is used. Every WAITING
claim has its exact capacity/pressure/unknown reason. Use `status --root ROOT`
for JSON including requests, origins, times, observations and terminal results.
The client never turns a queue timeout into permission. The original ID is
idempotent and conflicting PID/birth/command/resource reuse refuses.

A child waits behind a pipe until its process-group identity is durable,
then execs the exact supplied argv. Unknown network acknowledgment never
launches a duplicate. Signal forwarding affects only that client's own group;
a surviving group retains the claim. A dead client with unknown start retains
resources until explicit recovery; restarting the broker never expires it.
Cooperative native jobs must not escape into unrelated daemon process groups.
This is not a sandbox or a general guarantee against malicious detached work.

## Existing originals and owner integration

Never edit the old pinned helper or reclaim its live marker. During migration,
read-only legacy observation reserves the exact owner-declared demand. Any
unknown legacy job blocks new grants with `legacy_demand_unknown`, rather than
pretending it uses no capacity. Active originals finish normally. No new caller
adopts the obsolete exclusive helper.

App replaces its outer ordinary native helper invocation with `run` at its
existing transport and exact source/command/resource scope. It creates no
new account or execution authority and preserves actual old outcomes.

DuckTyper must migrate main hostLock commands, push-gate's independent entry,
Makefile checks and process supervision together. An outer `run` claim is
validated in nested in-process paths with `verify-held --root ROOT --cpu N
--memory BYTES --scratch BYTES`. Environment strings alone never suffice:
the server verifies live RUNNING claim, peer UID, token and actual ancestry.
Nested `run` uses the same verified outer reservation, refuses a larger request
and never acquires a second claim. No DT_HOST_LOCK_SKIP or forged held marker
is set. Until these paths converge, a migrated outer wrapper must not invoke
a still-exclusive inner path and claim the migration complete.

Live adoption requires exact helper source/binary hashes, user-domain service
readback, two actual overlapping claims and normal terminals from both owner
callers. One inert render control and overlapped repeat measure the original
interference hypothesis; one pair proves no general performance guarantee.

For an existing supervisor that has observed escaped/orphaned child work,
`retain --root ROOT --reason descendants_unreconciled` is called while the
reporter still has verified claim ancestry. The broker persists a sticky hold
before acknowledging it. The outer client can exit, but end/restart/owner loss
cannot free that reservation merely because its original group disappeared.
No file deletion or claim expiry is a recovery procedure. Reuse needs a later
owner-native quiescence/custody reconciliation; the identity-bound native recovery procedure below records a deliberate
owner action, never an unproved force-release or an execution success. Preserve DuckTyper's existing
supervisor checks, and report unresolved handoff before its owner process exits.

V9 closes the unacknowledged-retain boundary: supervisors keep their claim
ancestry live and retry the same retain until durable ACK or proved native
quiescence. Additionally the helper/broker retains exit3, signal/unclassified
termination, interrupted context and EVERY lost active client, even when its
original process group is gone. It never treats an empty group as proof that
escaped native work/custody ended. This is conservative loss handling, not a
sandbox guarantee. Normal exec-contained foreground exit0/1/2 can release only
once the recorded group is gone; pre-exec failures can release because their
command gate never opened. No recorded hold is cleared by timeout or rollback.

The outer helper preserves INT/TERM/HUP identity when forwarding to its own
recorded group and returns128+that signal. Native outcome and held resource
custody are separate: an interrupted signal result still retains UNKNOWN_START;
it is not converted into a successful release or silently rewritten to TERM.
Nested shared execution stays in the outer recorded group; no fake acquired
lease or unregistered detached subgroup is created by an adapter.

The standalone zeo-build-admission executable has an explicit native-owner-only
capacity bootstrap distribution policy. It is excluded from Runtime installer
names, all release manifests and aliases; no controller/signing/package lane is
created. The operator's scoped ordinary host action binds exact reviewed source,
qualified helper hash and owner launchd service. Source availability is not a
new managed Runtime release, protected signing receipt or publisher permission.


## Bounded state and deliberate native recovery

The broker keeps active claims plus the latest500 terminals in claims.json.
Older terminal audit records rotate through eight1MiB closed JSONL segments
plus one current segment. Tokens are omitted. Every original ID is durably
hashed into a separate SQLite registry before grant; compacted IDs refuse
replay forever within this service root. The registry refuses new IDs at
one million IDs or128MiB rather than expiring identity or blocking restart.
The active/waiting set is capped at512. A bounded64MiB legacy snapshot bridge
records old IDs before compaction; new snapshots stay within the8MiB wire bound.
Aging applies to the oldest waiter per seat; dominant share still decides
between seats. An oversized aged request can pause borrowing until it fits.

A recorded group0 means the child command never passed the durable-start pipe
gate. Cancelling or losing that original safely closes its reservation. A
nonzero started group and any lost active custody remain held, even if empty.
Birth identity uses a fixed C locale/UTC; existing pre-UTC originals retain
legacy interpretation until terminal. Request PIDs are checked against kernel
Unix peer PIDs, including inheritance and retention.

For UNKNOWN_START, the native account owner first inspects the original,
its process group, known escaped work and any GUI/provider custody using the
existing owner-native tools. This ordinary shared-UID service cannot itself
prove absence of arbitrary detached work. Preserve that observation in an
owned evidence record with its SOW and immutable locator. No timeout, missing
PID alone, caller seat label or status hash grants reconciliation.

`reconcile-template --root ROOT --job ORIGINAL --sow SOW` emits a read-only
JSON template with native_quiescence_confirmed=false. After actual quiescence,
the owner fills evidence_ref, current observed_at and known_survivors (PID plus
UTC birth), then explicitly sets native_quiescence_confirmed=true. Store the
file as an owned regular JSON file. Run `reconcile --root ROOT --job ORIGINAL
--evidence OWNED_JSON --confirm-native-quiescence ORIGINAL`. The server binds
kernel UID/PID, host, all original identity fields, fresh observation and
canonical evidence digest; live original/group/known witnesses refuse it.
It persists RECONCILED with actor/evidence and original outcome retained or
unknown_native_outcome. It never writes exit0. This is an evidence-backed
native owner attestation, not a hostile-tenant or detached-GUI proof.

A stale legacy marker is handled only through DuckTyper's existing native
host-lock status/stale-owner reclamation procedure, after that owner verifies
no original work/custody remains. This broker never removes the legacy marker,
starts a replacement job, or stops another owner's process to clear it.
Durable-write faults latch capacity.durable_state_unavailable in status and
stderr and require owner repair/restart; successful responses never erase it.
