# Native absence qualification receiving contract

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT source integration only; no native run or adoption.

sow: zeo-rt#675 continuing #673. Governing dispositions are Council
zc-rt673-native-v4-v1 and zc-rt673-c5-clarify-v1. This note assigns integration
boundaries for the accepted rasa-bench contribution, not a new process service.
Immutable source base is org292501eb, evidence/zeo-rt/sow673-20261016/native-v4/
observer.go, SHA256 17395fa3727ec58aff847dc5438bce2e734f285d6c5bb679dce088ffecb82d48.
All originals and the consumer's refusal of native absence remain unchanged.

Runtime owns the native call and its result schema. Rasa-bench owns disposable
fixture/harness and packaging source in an isolated copy, returning exact frozen
source before integration. No duplicate fixture writer or simultaneous edits to
the same source tree. Runtime integrates a separately versioned candidate, then
requests independent source review before target-kernel execution. The previous
v4 fixture point is insufficient for allowlisting.

The ABI call must use the compiled SDK PROC_PIDTBSDINFO, selector argument exactly
1, zero errno before call, and buffer exactly sizeof(struct proc_bsdinfo). Return
raw signed byte count, numeric errno or null, expected bytes and exact API token
`darwin.proc_pidinfo.PROC_PIDTBSDINFO.arg1/v1`. A successful-sized response is
PRESENT only if pbi_pid equals the requested PID. Preserve canonical birth sec/
usec, pbi_uid AND pbi_ruid, raw status/flags and the SDK state-map provenance.
An error/partial result carries no zero-filled identity. Arg0 contrast belongs
only to the qualification fixture, never an absence decision.

Only 0 bytes AND numeric ESRCH3 is an absence candidate. It remains UNKNOWN
unless prior PRESENT bound that exact PID, birth and both UIDs to the actual
caller, the release/build pair is in a separately reviewed qualified set, and
two ordered post-present reads agree within one host/boot context. A different
positive birth is explicit PID_REUSED, not a fabricated absent native identity.
EPERM, ENOMEM, short/oversized result, unknown errno, malformed PID/UID/birth,
unsupported kernel/build or context change remains UNKNOWN. getsid or arg0
failure is never departure evidence. A same-birth zombie is PRESENT even when
SID is unavailable; getsid success proves neither process presence nor ownership.

Each result must include kern.osrelease, kern.osversion and
kern.bootsessionuuid, actual caller UID and the native Mach clock context.
No qualified kernel/build pair is adopted in this draft. The initial target is
Darwin27.0.0, with its exact osversion still to be recorded in the admitted run.
Reviewer observations on25.6.0 cannot qualify27.0.0 or any later build. Record
before/after context; refuse a mismatched/partial context. No wall-clock-only
elapsed-time or caller-declared kernel version can replace native context.

Process-group enumeration is explicitly GROUP_ONLY. It is never full session
coverage: a same-session member in another PGID is not covered, and a zombie
with missing SID remains partial. No root SID/PGID substitution, hidden drop or
complete session claim. Keep raw evidence rows and overall UNKNOWN when required
coverage is incomplete. This diagnostic grants no cleanup, exemption, attribution,
lease or registry authority. The original EPERM result is not forgiven.

The fixture matrix must include one PID followed live, then genuinely unreaped
zombie with the SAME birth, then reaped by its owner, then two ordered arg1
0/ESRCH reads. Compare arg0 and getsid while that same zombie is present; compare
bsdinfo birth with kinfo_proc birth. Include exact/short/long buffers, a separately
owner-approved read-only foreign-UID EPERM control, and exact group boundaries
32 accepted/33 refused including the group root. No peer-job read or signal;
the foreign control is named, read-only, separately bound before execution.

C5 stress uses many children and iterations with at least two child exit shapes.
Poller must be running before each exit release and observe same-birth LIVE then
ZOMBIE before wait-enter. Stop and positively join the poller before Wait; leave
the in-wait interval unobserved. Any prewait ESRCH, EPERM, short return, other
errno or birth change FAILS qualification. Publish state/error sample counts,
per-child transition coverage, actual iteration bounds and two post-Wait reads.
No sampled transition means NOT_SHOWN, never a relaxed pass. An instrumentation
error must not strand children; retain/reconcile uncertain custody without broad
signals or a blind replay.

Packaging requires darwin&&cgo tags and an unsupported-platform stub. Only the
disposable qualification entry is reachable; no arbitrary PID/argument, dynamic
source loader or original-case replay. Bound bytes, child count and total time;
pin source/module/entry/tool copies before use and validate expected input hashes
and tree rather than trusting a printed constant. No claim credentials, provider
environment or private candidate body is forwarded or published.

The previously unpublished finite-native-steps-v1.py and its two directly pinned
dependencies are now preserved as existing custody source for independent review,
without installing or changing them. This does NOT make their legacy arg0/ENOENT
identity/absence behavior suitable for the new API. Their outer custody uses a
process-table metadata hint and filters kernel reads/signals to verified owned
candidates; it is not the proposed bounded group diagnostic. Neither its
`identity() -> None` nor its `wait_departure()` result may serve as the new
zombie-visible absence witness. The new original-diagnostic finite receiving
must receive its own review; publication alone closes only source visibility.

Next gates: exact contribution/integrated source review, independently reviewed
target-kernel fixture execution and raw evidence, explicit allowlist/wire decision,
then separately reviewed finite diagnostic entry and concrete ceilings/hard60s
receiving. No original AX diagnostic, paid episode, live callback, installed helper,
licensed training or production/studio action is authorized by this note.
