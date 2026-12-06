# ENG native outer wrapper: v8 preparation

SOW: zeoapp#295, in response to Runtime654 message
`msg-zeo-rt-rt654-v8-caller-shape-source-preparation`.
Contract reference supplied by Runtime:
`rodriveracom/org-zeroemployeeorg@3ce39a4d1:projects/zero-employee/evidence/zeo-rt/sow654-20261016/V8-SUPERVISOR-BOUNDARY.md`.
This reference was supplied by its owner; the full record is not present in the
App records clone. The directly received command shape governs this preparation.

`scripts/eng-capacity-v8.sh` replaces only the outer ordinary native admission
command, on ENG-UK-0006 as zeobuild UID504. It accepts the original job and SOW
plus the unchanged absolute executor and arguments. It requires Runtime's actual
immutable executable path and SHA256 in `ZEO_BUILD_ADMISSION_HELPER` and
`ZEO_BUILD_ADMISSION_SHA256`, and checks the fixed Unix service socket. Neither
value is guessed or installed by the App. A matching file/socket alone does not
prove a supported live service; Runtime's tested pin and readback are still
required before invoking it.

The existing transport remains SSH to `zeobuild@100.125.183.112` with BatchMode
and ConnectTimeout. Stage the reviewed script in the existing approved App tree,
then invoke its absolute path through `/bin/bash`, with the two owner-supplied
pin variables set only for that process. Keep the executor stdin bytes, cwd,
source checks, TMP/cache paths, Xcode/SDK environment, two Swift workers and log
collection unchanged. The wrapper does not consume stdin or redirect output;
it execs the helper. SSH/coordinator exits remain actual transport/helper exits,
never inferred native PASS or normal release. No automatic retry is added.

Request: CPU2, memory12884901888 bytes (12GiB), scratch2147483648 bytes (2GiB),
wait1h. These are declared conservative estimates, not measured peaks or hard
process limits. The Runtime service owns atomic admission, peer UID checks,
pressure/fairness and release accounting. No new caller uses the retired
dt-host-lock command, and no host scheduler or additional lock slots are added.

The App's full-gate executor runs `make verify` sequentially. Inspection of the
Makefile and all `scripts/` and `app/` source found no inner obsolete lock,
host-lock-held, DT_SKIP, HOST_LOCK or verify-held path. Its old executor merely
hashed the retired helper and node; the prepared successor drops those obsolete
attestations. Historical executor, logs and receipts remain unchanged. Nested
claim reuse is therefore absent in this App path; do not invent an environment
marker or skip flag. If nesting is introduced later, it must call Runtime's
`verify-held` with the actual requested tuple before sharing an allocation.

The outer App wrapper is not a detached-process supervisor. Runtime's v8 helper
must retain its own unresolved/orphan handoff while claim ancestry is live and
preserve UNKNOWN_START after transport loss. The App cannot turn SSH departure
into free capacity or a native result. If any executor adds survivor management,
it must use the owner-required `retain --reason descendants_unreconciled` before
its ancestry departs; that is not implemented or claimed here.

Validation at preparation: source inspection, shell syntax and source-static
only. No helper invoked, service changed, native code executed, successful
migration or native gate claimed. Still required: actual Runtime binary pin,
service readback and confirmation of this outer-boundary interpretation, then
ordinary exact-source native execution. The unchanged native supervisor/signal
and survivor cases belong to Runtime's v8 qualification, not an App substitute.
