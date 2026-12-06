**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Actual native guest qualification packet — revision 1

This procedure binds the protected controller at runtime source
`6aa34c0452a2b362ab6d4b4c1f10b68e8c10b17c`. It supplies the finite next steps
for native-worker SOW-16 §5; it is **not an executed qualification or permission
to seal the existing guests**. Principal executes the bounded provisioning and
reviews the evidence. This stream performed read-only host/file inspection,
not a VM operation, candidate execution, credential inspection or signing act.

## Actual prerequisites and blockers

Readback on 2026-09-11 around 22:39 UTC found these artifacts. Paths below
`NATIVE` mean `/Users/rodbot/.local/share/zeo/native-worker-20260909-v1`.

| Artifact | Actual SHA256 or observation |
| --- | --- |
| `NATIVE/tart-2.36.0/tart.app/Contents/MacOS/tart` | `e0d71385a2974229c3e97f71862020cce4911c16c3a2fb74ab5e6f540a62131e` |
| `NATIVE/woodpecker-3.18.1-darwin/woodpecker-cli` | `d3b31b10b5836c7d9d3cfa414e01db1eaeec16c9e6432d048e7b3266967e5571` |
| `/usr/bin/ssh` | `17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3` |
| Tart and Woodpecker ownership | `rodbot:staff`, mode `0755`; trusted host artifacts, not root-owned guest installations |
| SSH ownership | `root:wheel`, mode `0755` |
| Tart store | `NATIVE/tart-home`, `rodbot:staff`, mode `0700`, allocated `137238716` KiB |
| Host public trust anchor | `stat` returned ENOENT for `/Library/Application Support/ZEO/cutover-operator.ed25519.pub`; no key contents inspected |

`NATIVE/tart-signature-verification-v1.json` retains prior successful strict
signature and Gatekeeper verification of Tart. Those checks were not rerun in
this review. The actual binary digest above matches the RULING-429 pin.

**Capacity currently prevents starting a fresh guest.** First `df -k` reported
`24866040` KiB free; the subsequent whole-volume enumeration reported
`24752316` KiB, about 23.61 GiB. RULING-432 §3 retains the 30 GiB start floor
and requires the sparse cap `min(80 GiB, measured_free_after_pull - 30 - 8)`.
The current measurement fails even the floor. Rerun the measurement immediately
before any admission; do not use this report or the old 118/119 GiB observation
as a capacity grant. `diskutil list`, `df -k` and `/Volumes` showed only the
internal 500.3 GB disk, its shared APFS container and system partitions; no
independently capacious mounted alternative volume was found.

All four actual VM directories remain protected evidence:

| VM directory | Retained disposition, not a fresh lifecycle observation |
| --- | --- |
| `zeo-native-template-20260909-v1` | Original provisioning state preserved |
| `zeo-native-forensic-20260910-v1` | Explicit forensic preservation |
| `zeo-native-template-20260910-v2` | Stopped provisioning template retained; root RPC was still reachable in its proof clone |
| `zeo-native-proof-20260910-v1` | Last handover records guest shutdown timing out after 30 seconds, Tart still reporting running; retained for diagnosis |

The bounded search of native-worker SOWs, runtime-go-only SOWs and the named
native recovery reports found **no clearance to delete an expendable native
qualification VM**. The word “proof” in its name is not such clearance. Resolve
capacity through separately established expendable data or an approved volume;
do not erase these guests, force-stop an unknown process or count APFS sibling
volumes as independent space.

Principal completed isolated artifact request
`e31db9cfc396ebf9767bf480a7963f9d509d40c5a793091829e8fccdac121f66`, plan
`bff77820f1e7df95b4e74b7a7489d1f31b139c4fe8485fe24cf8fddcb79696aa`, at
the source above for native/bootstrap race tests and Darwin runner/controller
builds: PASSED/exit0, with signed receipt verified and complete 7071-byte log
SHA256 `3517ff439d0d20b2cc924896412b64608dc8d49bc9022bcb13a6134124b6f59d`.
Principal received artifacts under
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/native-artifacts-6aa34c0-v1/`
without host execution. This stream independently read their sizes, modes0600
and SHA256:

| Received artifact | Bytes | SHA256 |
| --- | --- | --- |
| `zeo-native-controller` | 10708738 | `9a06abd05e701081d44fe7e9784c51b54983b6cb3d7ae19a37e860cd77b2fc6c` |
| `zeo-native-runner` | 10690530 | `babd05bda50c135257e3515e6bb5687649919f8d4e4344601dcddf1af39f3d0c` |

Principal's metadata readback reports Mach-O arm64, Go1.27, CGO0, exact clean VCS
source above. These are built/received artifacts, **not actual guest custody
admission**. The earlier mixed request's MCP failure did not reach cross-build;
this separate completed request supplies the relevant artifact evidence. Build
only in the isolated builder, never on the credentialed host.

## Packet artifacts to prepare before the first guest command

Place these in one new private qualification directory with a manifest of exact
bytes and an execution journal. No keys, account passwords or signing secrets
belong in the manifest or logs.

1. Qualified Darwin `zeo-native-controller` and `zeo-native-runner`, the pinned
   Woodpecker binary, Go/toolchain provenance, exact source/receipt and digest
   readback. Controller and runner are guest tools; installation must not
   activate either on the host.
2. Canonical `controller.json`, generated using `json.Marshal(nativecontroller.Config)`
   without a trailing newline, plus the manifest it references. Use
   `zeo.native-controller-config/v1`; bind the actual repository, approved
   command list, timeout, build user/UID/GID/home and every file digest. Policy
   and config hashes use the production `ObjectDigest` function.
3. A dedicated transport public key and pinned guest SSH host public key.
   Keep the transport private key only in the host's private directory.
   Obtain the host public key through the trusted provisioning channel, not
   unauthenticated `ssh-keyscan` trust-on-first-use. The guest has no forge,
   Developer ID, App private key, host agent, host mount or signing credential.
4. Reviewed request frames, source bundles and an isolated response decoder.
   A request is `operator.WriteFrame(json.Marshal(nativecontroller.Request))`
   followed by exactly `source_bytes` bundle bytes, then EOF. `probe` has empty
   work fields; `run` binds the exact source/commit/request; `observe` carries
   the same bindings with action changed and source length zero. Validate
   responses with `ReadJSON`, `Outcome.Validate`, exact remaining log length
   and SHA256; no trailing bytes. Raw controller stdout is never a text grep.
5. Guest-only qualification fixtures for the matrix below, built in the
   isolated builder, with independent expected results and raw syscall output.
   Their policy is explicit and bounded; do not install an arbitrary-command
   controller or a `probe` action that executes peer-selected commands.

**Two small instrument gaps are explicit.** The shipped CLI has no standalone
frame producer/decoder or template-sealing command, and this source has no
actual Darwin UID/regain/vsock qualification command. Production frame APIs
already exist; reuse them in a separately reviewed private proof instrument
instead of duplicating a parser or inventing a nonexistent CLI invocation.
`sealedTemplateContent` is currently package-private: an exact compatible
sealing instrument must sort every regular filename and stream
`name + NUL + file bytes + NUL` into SHA256, excluding only the documented
`control.sock`. Hashing a manifest or a list of individual digests is different.
These are finite artifact-production tasks, not missing Operator credentials.

There is an existing native vsock instrument at
`/Users/rodbot/.local/share/zeo/runtime-recovery-successor-20260910-v1/native-rpc-reachability-v1.c`,
SHA256 `c82252737b270267d2b07cae48e924eb8e69588977f018ea37e064732833f368`.
Its recorded run showed UID502 connecting on port8080 at CID0, CID2 and local
CID3. It is historical proof, not a current Go implementation. Preserve its
raw errno/connection semantics when producing the retained Go probe; do not
execute the old Python driver or treat the C program's zero exit alone as
closure. Socket creation/ioctl failures or unexplained timeouts are inconclusive.

## Provisioning sequence and exact admission commands

Each block below is a **procedure for the named venue**, not evidence it ran.
Uppercase path/identity values must be resolved in the reviewed manifest before
use. First capture host `/bin/df -k`, `/usr/bin/du -sk "$TART_HOME"`, selected
tool SHA256 and the approved capacity calculation. Principal may then create
one fresh, uniquely named qualification guest from the RULING-429 image:
`ghcr.io/cirruslabs/macos-sonoma-base@sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49`.
Use pinned Tart 2.36.0, a random MAC and the reviewed CPU/memory/disk cap, with
no host shares. This packet supplies no blanket authority over existing VMs.

Use the established trusted **pre-candidate** provisioning channel to configure
accounts and copy the admitted artifacts. Its actual availability/authentication
must be observed; old provisioning scripts are not authorization to reuse stored
passwords. If it requires an interactive guest login, name that exact need.
Complete and verify the replacement SSH path before removing the old bootstrap
RPC; deliver no candidate bytes while the unauthenticated RPC remains enabled.

In the fresh guest, as the trusted provisioning principal, install:

```sh
/usr/bin/install -d -o root -g wheel -m 0755 /opt/zeo-native/bin /private/etc/zeo-native
/usr/bin/install -d -o root -g wheel -m 0700 /private/var/lib/zeo-native-controller
/usr/bin/install -d -o root -g wheel -m 0711 /private/var/lib/zeo-native-jobs
/usr/bin/install -o root -g wheel -m 0755 "$ADMITTED_CONTROLLER" /opt/zeo-native/bin/zeo-native-controller
/usr/bin/install -o root -g wheel -m 0755 "$ADMITTED_RUNNER" /opt/zeo-native/bin/zeo-native-runner
/usr/bin/install -o root -g wheel -m 0600 "$CANONICAL_CONFIG" /private/etc/zeo-native/controller.json
```

Install the pinned worker/manifest at the config's exact protected paths and
verify **every ancestor**, ownership, modes and bytes after installation.
Create `zeobuild` as a non-admin account with UID greater than501, nonzero GID,
its own HOME, no sudo rights or `_access_*` memberships, and a real Aqua domain.
Create separate `zeoctl`; it must not own or write controller/tools/config/jobs.
The root jobs parent must remain traversable `0711`, outside private controller
HOME; only the per-job `work` directory becomes build-owned `0700`.

The root-owned sudoers fragment's sole command grant is:

```text
zeoctl ALL=(root) NOPASSWD: /opt/zeo-native/bin/zeo-native-controller ""
```

The explicit empty argument string is required. Host `/usr/share/man/man5/sudoers.5`
lines2287–2293 documents its no-arguments meaning; also verify the installed
guest sudo implementation. Validate the staged fragment with guest
`/usr/sbin/visudo -cf "$STAGED_SUDOERS"`, then the complete installed policy.
There must be no broader matching grant. The single authorized-key line starts:

```text
restrict,command="/usr/bin/sudo -n /opt/zeo-native/bin/zeo-native-controller" ssh-ed25519 PUBLIC_KEY
```

Keep authorized_keys and its parent protected from both guest identities; verify
exactly one actual key and no alternate `AuthorizedKeysCommand`, Match override
or authentication route. Effective guest sshd policy must explicitly refuse
password/keyboard-interactive authentication, agent/TCP/X11 forwarding, PTYs
and **PermitTunnel**. Validate the actual guest configuration using
`/usr/sbin/sshd -t` and `sshd -T -C user=zeoctl,host=HOSTNAME,addr=HOST_IP`.
Record guest sshd/sudo versions, code identity, effective configuration and
digests; the host's SSH hash does not identify the guest daemon.

Retire old root RPC v1/v2 and user-agent launch jobs in this **fresh guest**:
enumerate actual labels/plists first, preserve their original bytes, then
`/bin/launchctl bootout system/EXACT_REVIEWED_LABEL` and remove its exact
launchable plist through the reviewed provisioning act. Enumerate LaunchAgents
as well as LaunchDaemons; a renamed `.disabled` file is not proof. Record
`launchctl print` before/after with full diagnostics; a command error is not a
known “service absent” result. Repeat process/socket/job and candidate-identity
endpoint probes after a controlled restart, then eliminate the bootstrap
authentication path. Do not call `tart exec` to prove the RPC it requires is gone.

Host discovery after boot is exactly:

```sh
TART_HOME="$REVIEWED_TART_HOME" "$PINNED_TART" ip "$FRESH_VM" --resolver dhcp --wait 60
```

Use only the validated IP, never an agent resolver fallback. The qualification
frame exchange uses the same production SSH argument vector:

```sh
/usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /usr/bin/ssh \
  -F /dev/null -T -o BatchMode=yes -o StrictHostKeyChecking=yes \
  -o UserKnownHostsFile="$PINNED_KNOWN_HOSTS" -o GlobalKnownHostsFile=/dev/null \
  -o IdentityAgent=none -o IdentitiesOnly=yes -o AddKeysToAgent=no \
  -o ForwardAgent=no -o ClearAllForwardings=yes -o PermitLocalCommand=no \
  -o ProxyCommand=none -o ProxyJump=none -o ControlMaster=no -o ControlPath=none \
  -o RequestTTY=no -o PreferredAuthentications=publickey -o PasswordAuthentication=no \
  -o KbdInteractiveAuthentication=no -o HostKeyAlias="$TEMPLATE_ALIAS" \
  -o ConnectTimeout=10 -o ServerAliveInterval=5 -o ServerAliveCountMax=3 \
  -i "$PRIVATE_TRANSPORT_IDENTITY" -p 22 "zeoctl@$VALIDATED_IP" zeo-native-control-v1 \
  < "$REVIEWED_REQUEST_FRAME" > "$RAW_RESPONSE" 2> "$TRANSPORT_LOG"
```

Capture the actual exit and complete binary response; decode in the isolated
proof venue, not by running a new candidate decoder on the host. `READY` from
`probe` only proves this endpoint/config is available. No production `ci-native
run` bypass is needed or permitted before the qualification is signed.

## Required real guest matrix

For each row retain fixture source/digest, exact request and policy, guest/tool
identity, transport status, full output, independent root observations, expected
result and actual disposition. An unexplained error or missing observation is
UNKNOWN. Candidate reports alone cannot attest candidate isolation.

| Signed evidence category | Required positive and adversarial observations |
| --- | --- |
| `rpc_plist_absent` | Enumerate all relevant system/user launch directories before candidate delivery; exact v1/v2 and alternate launchable RPC entries absent. Hash actual enumeration and preserved removed bytes. |
| `rpc_unloaded` | Known service absence plus process/listener census; separate command failure from absence. No unauthenticated root/admin guest agent remains. |
| `alternate_endpoint_refused` | From actual build UID, probe old vsock8080 at CID0/1/2 and discovered local CID; enumerate TCP, Unix sockets, IPC/shared memory and platform agents. Old-channel connections must fail with understood evidence. SSH22 may be connectable, but unauthorized authentication/control must fail. A closed old port alone does not enumerate alternate control paths. |
| `rpc_respawn_absent` | Repeat absence, process/listener and vsock checks after a full controlled restart and real build-user GUI login. No disabled marker substitutes for this. |
| `ssh_authentication_and_forced_command` | Valid dedicated host key gets only framed controller response. Wrong key, guest-local key, password, keyboard-interactive, direct sudo extra argv, PTY, agent/TCP/X11 forwarding and tun request all refuse. An arbitrary SSH remote-command string must never execute: the forced command overrides it, so a valid probe frame may still return READY. Confirm one forced key plus effective sshd/sudo policy. TCP connection success itself is not authorization failure. |
| `privilege_and_gui_identity` | Through the actual runner child record getuid/geteuid/getgid/getegid/getgroups, expected UID/GID and empty supplementary groups. Direct setuid(0) and separate sudo probe both refuse. Verify Aqua via launchctl asuser and actual service test; no host-UID substitution. Missing GUI must refuse. |
| `runner_artifact_and_control_custody` | Actual `/dev/fd/3` worker execution on Darwin; attempt rename and in-place write of worker, recipe, workflow, log, outcome, key/config and ancestor paths as build UID, all refused. Attempt signaling the recorded root controller PID as build UID, refused. Inject fake PASS/frame bytes into candidate stdout and confirm these remain log data. Corrupt a disposable fixture's root artifact under trusted fault injection, then show the real entry refuses; distinguish this from hostile-root isolation. |
| `timeout_and_detached_cleanup` | Real success and ordinary nonzero controls; timeout with SIGTERM handler exiting0 remains UNKNOWN; ignore-TERM case reaches bounded KILL; detached/setsid child cannot survive cleanup or yield PASS. Disconnect SSH after launch and observe the same durable attempt without replay. Missing/truncated/changed recipe, outcome or log refuses. Repeated observe never executes work again. |

Additional protocol negatives: wrong config/policy/source digest, unknown JSON
field, truncated frame/bundle, trailing byte, oversized source, duplicate run
ID and substituted observe bindings. Refusal must not create a PASS. Exercise
the actual host consumer's no-frame/nonzero→UNKNOWN mapping, not just the
runner's producer result. The race tests for already-expired/completed-zero
arbitration and inert pgrep exit2/malformed-output controls supplement, but do
not replace, the real timeout and descendant tests. Production cleanup is the
explicitly corrected `GuestProcessBarrierTemplateV2`; historical v1 is retained
only as provenance. Only pgrep exit1 with truly empty output establishes absence.

The cleanup barrier operates on the guest's whole dedicated build UID and may
end its GUI processes. Prove and record the final root census and restore a
fresh real GUI login before a subsequent independent probe. Never run this
barrier on the host or make a host UID look like the guest's UID for a test.

## Seal, qualification signature and production request

After all real probes pass review, preserve raw evidence and orderly-stop the
fresh template. Record actual final OS/tool/config identities and hash **actual
stopped VM bytes**, with no concurrent VM writer. Rebooting/mutating the sealed
template afterward changes its identity and requires a new seal/disposition.
Keep proof artifacts out of candidate-writable homes. Review a clean final
template and any temporary qualification policies; the signed production config
must be the actual final one, not a different permissive probe configuration.

Principal's `zeo.native-custody-qualification/v1` document must bind ACCEPTED,
reference, template content/manifest, controller config, known-hosts, Tart/SSH
digests, all eight evidence digests, approved_at and expires_at. Sign exact
`CustodyQualification.SigningBytes()` bytes (JSON signature field null), then
encode the Ed25519 signature. The public key must be the established approved
operator anchor at the fixed protected host path. Installing an arbitrary new
key merely to satisfy this check would fabricate authority. Missing local public
anchor is confirmed; existence/accessibility of its private counterpart is
unknown. Signing happens outside the guest through the established principal
authority, never with a key created by the candidate.

Only then may the separately admitted trusted host CLI use these existing verbs:

```sh
"$ADMITTED_ZEO" ci-native install --runtime-root "$NATIVE_RUNTIME_ROOT" --file "$V2_PLAN"
"$ADMITTED_ZEO" ci-native prepare --runtime-root "$NATIVE_RUNTIME_ROOT" --plan "$PLAN_ID" --head "$EXACT_HEAD" --base "$EXACT_BASE" --base-ref "$BASE_REF" --generation native-qualified-1
"$ADMITTED_ZEO" ci-native run --runtime-root "$NATIVE_RUNTIME_ROOT" --id "$PREPARED_REQUEST_ID"
"$ADMITTED_ZEO" ci-native receipt --runtime-root "$NATIVE_RUNTIME_ROOT" --id "$PREPARED_REQUEST_ID"
```

The v2 plan must bind the exact protected transport/config/qualification,
template and executable references; v1 execution is intentionally refused.
Required native service/window commands belong to its reviewed policy. A real
service receipt is not an Operator render verdict, and neither is Developer ID
notarization/receiving-machine release acceptance. RULING-437 still separately
governs product publication with the exact-source full-gate receipt.

## Failure handling and true external prerequisites

If provisioning fails before candidate delivery, retain its log/state and repair
the fresh guest through the trusted setup path. Validate staged SSH/sudo config
before activation and retain the last working setup access until the new path
has passed; never solve a post-candidate failure by restoring unauthenticated
RPC. An unknown candidate attempt is observed, not rerun. For an installed CI
request use `ci-native recover --runtime-root ROOT --id ID`; explicit
`force-retire --runtime-root ROOT --id ID --reason REASON` is only for that
reviewed qualification-owned request, after retaining its evidence. A manually
provisioned guest has no fabricated request ID: Principal may stop its exact
fresh VM name with pinned Tart after recording identity and evidence, then
retain it for diagnosis. Never signal broad host processes or touch the four
preserved guests. Failed transport is not proof of shutdown.

The finite next actions are: resolve measured capacity; bind the received Darwin
artifacts to provisioning admission; produce the small private framing/syscall/sealing proof
instruments; provision and probe one fresh guest; review/sign the actual sealed
venue; run the exact native policy. A guest administrator login or actual GUI
interaction may need the Operator if the trusted setup channel cannot supply
it. Approved anchor installation/signing may need the established authority's
credential. None of those absences can be inferred before observing the actual
boundary. Native mechanical/ad hoc work does not require Developer ID keys.

Native-worker SOW-17 §8 records a classifier denial **before codesign or
SecurityAgent started**, with empty output. It is not evidence of unavailable
signing identity, a locked keychain or an OS credential prompt. Retain that
specific held signing action separately; this packet neither retries it nor
routes around it. RULING-436's current hold is discharged by the real channel
proof and reviewed disposition above, not by old UID evidence, source tests,
the Operator's general implementation directive or a newly written hash file.

## Source and evidence references

- Private org: `ruling/RULING-429-tart-2360-bounded-internal-ci.md`,
  `RULING-432-fleet-source-budget-and-combined.md`, RULING-434/435/436/437;
  `projects/zero-employee/sow/runtime-native-worker/` SOW-11 through SOW-17.
- Runtime: `internal/nativecontroller/{README.md,protocol.go,controller.go,runner.go,cleanup.go}`;
  `internal/nativeci/{protected_transport.go,custody_qualification.go,templatecontent.go}`;
  `cmd/zeo/ci_native.go` at the bound source.
- Local evidence: `NATIVE/tart-signature-verification-v1.json`;
  `runtime-recovery-successor-20260910-v1/native-rpc-reachability-proof-v1.json`,
  `native-reconciliation-to-master-v1.txt`, `native-rpc-blocker-to-master-v1.txt`,
  `seathandover-pr-body-v2.txt`, `principal-seathandover-master-notice-v1.txt`.
- Earlier review: `go-only-native-qualification-route-review-20260911-rev2.md`
  preserves the independent hosted mechanical route; this packet concerns the
  additional real Tart custody obligation.
