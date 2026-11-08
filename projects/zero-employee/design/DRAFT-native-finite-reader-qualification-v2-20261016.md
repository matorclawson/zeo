# Finite native qualification reader and admission boundary

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT for SOURCE/DESIGN review; no native qualification or operational adoption.

sow: zeo-rt#682 continuing #675/#681. This supplements the receiving-v1 note.
Binding reviews are zc-rt673-native-v4-v1, zc-rt673-c5-clarify-v1,
zc-rt676-ownerabi-b8ca-v1 and the later assertion-kill correction. Assigned
harness source is9ac8dfc85fa454713c2ee1bb6481112ec306c944. Owner P2-2 source
is org@deb0e937405180b8812266b01147f36b6eaeffef, evidence681/native-owner-proposal-v2.
Its rawBSD is deliberately NOT the new absence adapter: missing pre-kinfo
refuses before the BSD call, so a post-Wait ESRCH cannot reach an absence result.
Do not turn that diagnostic error string into an absence decision.

## One typed result; raw evidence before policy

The next separately versioned integrated candidate will replace the map/error
join with a typed NativeRead record. It contains schema/API/arg1, request
sequence, requested PID, actual caller UID, signed returned byte count or null
when uncalled, numeric errno or null, compiled sizeof, before/after kernel
release/build/host/boot and Mach continuous clock/timebase, nullable identity,
and an explicit outcome PRESENT, ABSENT_CANDIDATE or UNKNOWN. Error text is
diagnostic only; the adapter never parses it. An independent field records the
reason and failed stage. ABI identity carries PID/UID/RUID/birth/raw state,
kinfo corroboration and partial SID coverage. Group scope remains GROUP_ONLY.

Call order is important. Capture kinfo-before if available, then make the exact
arg1 BSD call regardless of a missing kinfo-before; capture the raw return and
numeric errno immediately with cgo's two-value form. For a successful-sized
BSD result, REQUIRE valid same-caller kinfo-before and kinfo-after, BSD and
kinfo PID/birth agreement, both actual UIDs, unchanged caller EUID and context.
Missing or changed kinfo on a positive result is UNKNOWN with null identity.
For 0/ESRCH after Wait, missing kinfo is expected but supplies NO absence proof:
only the supervisor's prior unreaped same-PID/birth/UID witness can admit the
raw candidate, as described below. EPERM/ENOMEM/short/oversized/unknown shapes
remain UNKNOWN. The uncalled native byte count stays null, never invented zero.

The wire always records the compiled SDK sizeof, expected136 on the observed
arm64 target. Receiving requires equality to that reviewed artifact's recorded
value; a positive integer alone is insufficient. Failed reads never serialize
zero-filled identities. SID -1/ESRCH on the same zombie is a partial diagnostic;
it cannot prove absence, and no PGID/SID substitution repairs missing coverage.

## A persistent reader process with a bound around every request

A Go context does not interrupt a blocking C call. The proposed supervisor
therefore starts ONE dedicated reader process per disposable fixture before
release. It persists across live, zombie and post-Wait reads; spawning a reader
for each sample would change the timing and could hide the required transition.
Only the exact pinned qualifier executable can be that worker. The worker is
not a public process-query service and accepts no PID/selector/buffer CLI args.

The supervisor creates and owns both fixture and reader with exec.Cmd. A
private inherited pipe sends one fixed bootstrap: schema, nonce, actual
supervisor PID/birth/UID, fixture PID/birth/UID and exact target context. Before
binding, the reader checks its actual parent and UID, and checks that the LIVE
fixture's kinfo parent is that supervisor, with matching PID/birth and both UIDs.
It accepts exactly that one PID for its lifetime; no rebinding or arbitrary
enumeration. The nonce only prevents crossed/stale responses; it is not an OS
security boundary between seats sharing UID504. Provider/claim credentials are
not forwarded. Only literal real-HOME/compiler/runtime paths enter the worker.

Proposed fixed bounds, all to be pinned in source rather than environment:
reader startup1s, one request250ms, reap-after-kill1s, response8192bytes,
one outstanding request, per-child5s, at most8192 samples,16 iterations per
shape, two shapes and whole qualification300s. Startup must positively
acknowledge its bootstrap before fixture release. Parent starts the request
deadline BEFORE enqueue/write; bounded write and bounded decode are both in
that interval. It checks exact sequence, request kind and target context.
Duplicates, stale/out-of-order responses, malformed UTF-8/JSON, excess bytes or
deadline terminate that child's qualification. No cache counts as a fresh read.

On timeout/protocol failure, close pipes and signal ONLY the exact exec.Cmd
reader process, then require positive Wait within the reap bound. Never signal
by PID/group inferred from a sample, never stop a peer. If the reader cannot be
joined, mark retention before returning3; outer capacity remains held with
custody_unreconciled. A lost retain ACK remains uncertainty, never a normal
release. The owned fixture is separately closed/killed and reaped through its
own exec.Cmd; cleanup failure also retains. No replacement reader, restart or
retry in that original. Subsequent work requires explicit reconciliation and
a new frozen original. The finite steps helper is supplementary outer custody;
its old arg0/ENOENT identity semantics cannot become the new absence witness.

Only positive child Wait receipts establish that these two owned subprocesses
were reaped. Reader shutdown and fixture reaping are separate from whether a
sample establishes absence. A failed sample can have positive cleanup and
still fail qualification. No implementation or run is claimed by this design.

## Qualification evidence cannot bootstrap operational authority

An empty operational allowlist caps every consumer result at UNKNOWN. To avoid
circular admission, the proposed fixed --qualify entry can collect RAW fixture
evidence on one pinned release/build before it is operationally qualified. Its
output explicitly says QUALIFICATION_ONLY_NOT_ADOPTED; no consumer callback or
ordinary PID input exists. The supervisor may label 0/numericESRCH3 as a RAW
ABSENT_CANDIDATE only after its prior live/unreaped witness and stable context.
It never emits operational ABSENT or supplies a consumer state_map. This
separation needs explicit Council agreement before implementation/execution.

The initial qualification settings pin actual target release AND osversion,
not a Darwin-major wildcard. A bootstrap readback determines those exact bytes;
source freezes them before the candidate is admitted. Any drift or host/boot
change fails the original. A later separately reviewed allowlist artifact can
name that exact pair ONLY after the complete raw target evidence passes. No
current kernel/build pair is admitted by this note or by a compile result.

The supervisor binds the first successful unreaped PRESENT witness; all later
pre-Wait rows must match it. A positive changed birth is PID_REUSED/UNKNOWN,
not absence. Resume polling BEFORE Release; record read-start after
ExitRequested and then a same-birth zombie for the causal transition, with
per-state/per-child/per-shape counts. Pause and positively join polling before
Wait; the Wait interval stays unobserved. Two NEW ordered post-Wait arg1 reads
must each be exactly0/numericESRCH3 under the same context and prior witness.
Any pre-Wait error or absent candidate fails. Zero aggregate transition count
for either shape is NOT_SHOWN/FAIL; timing difficulty never relaxes that rule.

Contrast commands are finite fixed enums only: same owned zombie arg0 and
getsid, and exact short/long buffer controls. Arg0 must return0/ESRCH and
getsid-1/ESRCH on that same unreaped PID/birth; short buffer must report ENOMEM,
long must return exactly compiled sizeof. Unexpected observations are published
as failures, not mapped away. A foreign-UID EPERM control remains BLOCKED until
the owner supplies a separately approved exact live fixture PID/birth/UID,
context and lifetime. Runtime does not search peer processes or borrow another
account. If that approved kernel call does not yield EPERM, the expected control
fails; no simulated errno or permission workaround replaces it.

## Delivery and falsification

Before native execution: publish every integrated source/module/worker/entry/
settings/tool pin; obtain exact source and receiving review; build CGO1 on the
target; admit one fixed qualification original through existing OWN504 ENG
capacity. Publish raw per-sample logs, contrasts, buffer controls, subprocess
Wait/retention receipts, counts and hashes. No original AX replay, provider,
paid episode, installed callback, launchd change or studio action is part of
this fixture gate.

Pure faults must kill PID/UID/RUID/birth/context/sizeof/errno/bytecount changes,
unsupported kernel, missing prior witness, one instead of two post-Wait reads,
pre-Wait absence, stale sequence, oversized response and timeout/reap failures.
Existing v5 five classifier controls plus eight assertion kills stay pinned and
unchanged. New worker fault tests must show a blocked reader yields bounded
UNKNOWN, a positively reaped reader releases cleanup only, and an unjoined
reader retains. Panic/fatal/build/timeout/signal are INVALID mutation kills.

Runtime owns typed ABI, worker custody/settings, controls and final execution;
rasa-bench owns its assigned harness/fixture/packaging source. No duplicate
fixture writer. Outstanding review decisions are the proposed finite protocol
and explicit raw-qualification/operational-admission separation. Foreign-UID
fixture binding is separately missing. Until those are settled, actual native
qualification remains NOT_RUN and operational mapping remains UNKNOWN.
