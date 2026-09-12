**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD

# Real native cutover crash fixture revision 2

Revision2 preserves revision1 at native-cutover-crash-20260912-v1 unchanged.
It fixes failed-empty Git status acceptance in the build script and adds actual
post-stale-refusal process, launchd registration and live socket status checks.
The guest contract and journal checkpoint schemas remain version1; use this
revision's newly qualified harness digest in the root-protected contract.

PROVES: a real runtimecutover Engine stops the old launchd writer, durably records
the accepted-work snapshot, loses its own process to SIGKILL, and a separate
standalone CLI recovers while both relay services are unavailable.

PAID-FAILURE: the elders' both-relays-unavailable requirement cannot be discharged
by the existing injected Runner/Ready relay.Store tests. R435/436/437 additionally
require actual isolated guest custody, not a host invocation or a synthetic PASS.

proven-at: UNPROVEN. This revision was authored without candidate execution,
compilation, signing, key creation, installation, or guest mutation. The pure tests
and crossbuild are a prerequisite; they are not actual Darwin behavior evidence.

## Scope and the exact boundary

The private executable accepts only `rehearse` or its internal
`after-fence-child` mode. Configuration is the root-protected public0644 file
`/private/etc/zeo-native/cutover-qualification-v1.json`. No command-line path, key,
runner, readiness, service, or UID override exists. The `.in` template is
deliberately invalid until actual public admission facts replace every marker.

The parent invokes the same protected executable as a child. The child uses
`runtimecutover.Engine{Runner: runtimecutover.ExecRunner{}, OperatorApproval: ...}`
with production signature, fleet, process, journal, state and readiness validation.
It sets only the existing AfterFence seam. That seam checks the exact
`accepted-work-preserved` event with writer `none`, writes/fsyncs its event digest,
actual PID and ps birth, and sends SIGKILL to itself. It never bootstraps the
candidate. A return from the signal call is an error, not permission to continue.

The surviving parent requires the actual wait status to be SIGKILL, its own
deadline still live, the matching child PID/CID, and the exact unchanged journal.
It records full actual launchctl/ps output and requires launchctl exit113, both
original and candidate executable census results `no`, and a Unix service socket
ENOENT/ECONNREFUSED. Timeout, permission failure, malformed/empty census and any
other registration error refuse. Here **unavailable means the two relay services
are stopped and their front door cannot be reached**; the pinned executable
artifacts intentionally remain readable because recovery verifies and launches
the selected writer from them. This is not a claim that the executable files
were deleted or that another undisclosed relay endpoint is closed.

The parent then invokes the protected, separately built public `zeo-cutover daemon
recover` executable with the signed receipt and exact current event, once for
recovery and twice again for repeat recovery. Each must produce real
`candidate-ready`/`candidate` state. A final invocation with the old fence digest
must return the production stale-event refusal and leave the journal unchanged.
After that refusal, the driver reobserves the sole candidate PID/birth, requires
the launchd registration to name that PID, verifies socket ownership/mode0600,
and uses the existing service.Call API for a fresh status request. The response
must match the request/API, ready state and exact clean source identity. Another
full census/PID/birth observation brackets this service check; the final journal
digest must still match. Closed sockets, unregistered services and restarted
candidates cannot be hidden behind an unchanged journal.
Full output and every event are retained. Neither a zero exit nor the final
`REAL_CRASH_AND_CLI_BOUNDARIES_OBSERVED` file claims accepted-work delivery,
native custody, release qualification or rendered acceptance by itself.

Run the entire `rehearse` action as **one** controller job. Splitting apply and
recovery into two jobs permits controller cleanup to kill protected fleet
processes between boundaries, invalidating the scenario. The controller job must
budget at least 540 seconds for this action plus fixture setup and inspection.
The child has a 90-second context and parent wait a 100-second deadline; each
public recovery process has a 90-second deadline and a one-second pipe-drain
limit. A deadline causes refusal and leaves reconciliation evidence; it never
turns an externally killed child into the intended crash result. No broad PID,
UID or process-name signal is issued by this instrument.

## Exact build and receiving recipe

Use an immutable principal-reviewed source archive of this directory and an
exact clean runtime commit with the qualified Linux arm64 worker image
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`.
The root must choose and freeze the actual runtime and instrument commits before
submitting a plan; a moving branch is not a build input. Existing qualified
instrument request15958e79 used runtime aff172583c345d01f73814ae89bce17f7aba5679,
but that receipt does not qualify this newly authored fixture.

Within the isolated worker, with no host mounts or credentials, create a new
private GOMODCACHE and GOCACHE. In the exact clean runtime checkout seed only
already locked dependencies using `GOTOOLCHAIN=local GOWORK=off
GOPROXY=https://proxy.golang.org GOSUMDB=sum.golang.org GONOPROXY=none
GONOSUMDB=none GOPRIVATE=none GOFLAGS=-mod=readonly go mod download`, then
`go mod verify` and recheck source/go.mod/go.sum. This network cache-seed phase is
separate from the offline build below; it introduces no new dependencies.

Invoke, as the isolated unprivileged build UID:

```sh
/bin/sh INSTRUMENT_DIRECTORY/test-build-admission-v1.sh INSTRUMENT_DIRECTORY/build-instrument-v2.sh
/bin/sh INSTRUMENT_DIRECTORY/build-instrument-v2.sh EXACT_RUNTIME_CHECKOUT EXACT_RUNTIME_SHA INSTRUMENT_DIRECTORY NEW_OUTPUT_DIRECTORY
```

The first command exercises the actual v2 script using inert Git/Go fixtures:
an empty-output failure on the first Git status, an empty-output failure on the
final Git status, and a successful clean control. No real Git/build or service
mutation occurs in those fixtures. Retain its full log; all three cases must
pass. The build script checks the Git command's exit before checking output
emptiness, at both boundaries. Run these tests only in the isolated worker.

The second script materializes a private module snapshot, compares all four Go source
hashes, runs pure Linux race tests, crossbuilds the Darwin arm64 harness with
CGO0, and builds the separate public CLI from the clean VCS checkout. Build and
test phases use GOPROXY=off/GOSUMDB=off/GOWORK=off/-mod=readonly. Receive both
artifacts, every metadata/hash file, runtime archive SHA, full test/build log and
controller-signed receipt. The harness has dual runtime/instrument provenance
and deliberately no false runtime-only VCS stamp; the public CLI must carry the
exact clean runtime commit. Verify source, digest, size, Go1.27 and Darwinarm64
metadata before protected transfer. Do not execute either artifact on the host.

Any Woodpecker plan must base64-wrap its inner shell script, bind that script's
SHA256, and invoke its filename. Literal `${...}` shell syntax cannot be placed
inside a workflow command even when shell-quoted: workflow interpolation occurs
before shell parsing. Preserve the earlier v1/v2 packets as history.

Transfer only through the previously admitted protected SSH/controller route
after that route itself is qualified. Root provisioning must install these
public artifacts at the fixed contract paths, root-owned and not writable by
the candidate build UID, with separately received digest bindings. No guest
agent, unrestricted SSH fallback, source signing, or activation is implied by
this recipe. R436's eight custody categories remain separate prerequisites.

## Actual fixture prerequisites and independent truth

1. Capacity and the protected controller route are admitted. In the credential-
   free guest, actual getuid/geteuid/getgid/getegid and an empty supplementary
   group list match the dedicated UID>501/GID. The fixture additionally requires
   AF_VSOCK local CID>2 and not UINT32_MAX. These are guards, not substitutes for
   full custody proof. The root-protected fixture parent and its ancestors have
   no group/world write bits; per-case root/cutover directories are build-owned
   0700. The evidence child must not exist. Rerunning the same case refuses.
2. Establish an actual Aqua/login domain for that UID, an actual old runtime
   launchd writer and actual protected tmux fleet pane(s). Capture PID, birth,
   command and pane identities. The fixture does not invent these processes or
   approve their identity. Stage immutable original/candidate plist copies and
   exact original binary/source commit. Stage the qualified candidate with its
   real certificate-backed signature, team, identifier and certificate SHA1.
3. Use the actual relay.Store to establish A already acknowledged, B accepted
   pending, and C with an ambiguous delivery attempt, with original payload bytes
   and a separate, monotonically recorded actual recipient effect ledger. The
   existing private next-native-qualification-steps revision1 specifies these
   cases. Include the real relay-state anchor in the signed plan. Observe A is
   not delivered twice, B is neither lost nor duplicated, and C is not blindly
   replayed. Preserve the real recipient observations across all three recovery
   invocations. A snapshot that only records seed filenames is insufficient.
4. Prepare the plan with the production tool under the actual fixture identity.
   Bind exact prepared plan bytes and signature-valid, unexpired operator approval
   permitting apply and resume-candidate (also restore-old for the separately
   planned restore scenario). Provision only the existing public verification
   anchor in the guest; no private operator key goes into the guest.
5. Run `/opt/zeo-native/bin/native-cutover-crash-v2 rehearse` as the dropped build
   identity inside the admitted job. Read the entire returned log, all evidence
   files, original and epoch snapshots, readiness receipts, journal chain, actual
   final process census and recipient ledger before accepting any claim. Check
   actual fleet PID/birth/pane continuity and sole-writer state old→none→candidate.
   The harness records actual full process census and candidate PID/birth after
   each recovery, refusing an old writer or changed candidate identity. Independently
   check those observations and the unchanged external recipient ledger. Preserve
   controller cleanup evidence separately.

The independent stale-snapshot regression still requires a second **fresh** case:
restore old before candidate bootstrap, have restored old acknowledge A and
accept B, then fence/resume again. Check the new epoch preserves the later bytes
and advanced acknowledgement. This harness proves the requested fatal boundary;
the existing Engine regression plus the separately reviewed real epoch case
remain necessary for that adjacent contract.

## Known finite prerequisites, credentials and recovery

The independently observed `WriteApproval` API currently calls Plan.Validate,
which requires EUID equal the guest UID and canonical guest install parents on
the signing machine. Stock host UID501 approval therefore cannot sign this
UID>501 guest plan while keeping the key outside the guest. A separately admitted
exact-byte approval signing path or compatible existing signing venue is still
required. This fixture does not weaken that check, create an approval, substitute
a trust key, or put the private key in the guest. The principal owns the bounded
tooling/admission correction. The principal has assigned the explicit offline
approval API/CLI correction to session_migration under SOW34; integrate its exact
reviewed contract before calling the signing procedure usable.

That worker's proposed command, pending its import and qualification, is:

```sh
zeo-cutover daemon approve-offline-v1 --plan LOCAL_TRANSPORTED_PLAN_JSON --plan-sha256 EXACT_PLAN_BYTES_SHA256 --directory SIGNED_REMOTE_DIRECTORY --operator-authority MATCHING_PLAN_AUTHORITY --operator-private-key EXISTING_SIGNER_LOCAL_KEY --approval-output NEW_SIGNER_LOCAL_OUTPUT --approval-expires RFC3339 --allow-action apply --allow-action resume-candidate --allow-action restore-old
```

Invoke only a separately admitted, received qualified tool in the signing venue;
this recipe does not authorize candidate host execution. The public receipt keeps
the existing `zeo.runtime-cutover-approval/v1` schema. Transfer the unchanged plan
and resulting public receipt to the guest; never transfer the signing key. The
harness and Engine consume that unchanged receipt, and live UID/filesystem checks
remain enforced when applying or recovering. Actions must match the actual
operator authorization; omit restore-old when it was not granted, and do not
attempt a restore scenario using an apply/resume-only receipt.

The principal's fresh 2026-09-12 read-only identity enumeration found one valid
existing Developer ID Application identity for Rodrigo Rivera, team4CY8NU24K8,
fingerprint18518F308DBD22D522C9E89E627278C81D5BC754. Enumeration does not prove
private-key access or signing success. SOW17's older automatic classifier denial
occurred before signing and remains separate history. Do not claim missing
credentials from either observation; perform only the separately admitted exact
signing transaction when its artifact/authority prerequisites exist.

After any refusal, retain the case, journal, process census, approval and full
logs. Do not delete snapshots or retry apply against the same directory. If no
candidate intent exists, inspect the current permitted recovery choices and use
the actual signed restore-old or resume-candidate path. Once candidate bootstrap
is ambiguous, never automatically restore old. A stopped controller/job may have
cleaned up the build UID's processes; reconcile actual process state and retain
that cleanup evidence before any new recovery. No template/forensic VM deletion
or broad cleanup is authorized by this document.

## Capacity update from the admitted trim

Principal-provided receipt root `ROOT/capacity-trim-20260912-v1` records fstrim
27.4GiB discarded and host free space18,541,024→42,451,296KiB; zeoci host allocation
33,965,356→10,057,532KiB. This is actual reclaimed space, not native admission.
R432 section3 caps the **configured sparse virtual disk** at
min(80GiB, measured free after pull−30GiB floor−8GiB fleet aggregate). Current
nativeci/diskguard.go floors free bytes to whole GiB before applying this formula:
the reported ~40.48GiB becomes40, yielding cap2. Existing protected template-v2
disk.img has a60,000,000,000-byte logical disk (~55.88GiB), with53,101,776 allocated
512-byte blocks (~25.32GiB). Its allocated/APFS-clone cost is not the configured
virtual maximum. runner.go passes the computed cap into Tart set --disk-size.
Therefore the current floor passes but the fresh clone cap cannot accommodate
this template. None of the four retained VMs becomes expendable through the trim.
A fresh post-pull capacity measurement meeting the configured template maximum,
an explicitly ruled capacity reconciliation, or an independently admitted venue
is still required. Do not create a too-small clone to discover this by mutation.
