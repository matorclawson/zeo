**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent native qualification input review

Reviewed private org packet `5add0c736aad3a2dc280f9e53e48f1340f0e15ff`, all twelve
files beneath `tools/stream-instruments/native-qualification-inputs-20260912-v1/`,
against runtime `c1c1ec1f2475a6a005e6ff5376be429e3ef5705c`. This is independent
static source review commissioned by Principal. No candidate, instrument, VM,
signing operation or credential inspection was executed; no live admission,
elder acceptance or fresh native result is asserted.

**Verdict:** the packet is suitable as inert preparation. No blocking mismatch
was found in its supplied controller, transport, probe or cutover field shapes.
Actual qualification remains pending. In addition to the packet's declared
private crash fixture, the outside-guest approval signer needs an explicit
compatible implementation/venue before the recovery procedure is executable.
The ordinary host `daemon approve` invocation does not automatically supply it.

## Complete input descent

| Frozen input | Actual consumer and disposition |
| --- | --- |
| `admission-ledger-v1.json` | Deliberately private index, not `nativeci.CustodyQualification`. All eight evidence names match `internal/nativeci/custody_qualification.go`; null evidence and NOT_OBSERVED remain unaccepted. Listed isolated receipts are historical construction evidence, not guest acceptance. |
| `controller-custody-v1.json.in` | `nativecontroller.Config` and `Policy` in `protocol.go`; repository, 300-second bound and both fixed probe arguments match. The probe implementation reads `/private/etc/zeo-native/qualification-v1.json`; its actual UID/GID, setuid, sudo and vsock checks are distinct. |
| `controller-swift-v1.json.in` | Same Config, with 1800-second policy. All five commands resolve against the frozen Makefile/Swift paths. `verify-operator-shell` supplies the seven suite chain and output directory; team tests execute the separately compiled result. InstallerLayout is a compile check. Locked renderer tests remain explicit. |
| `controller-service-window-v1.json.in` | Same Config. `go-unit1-gate-macos` builds and invokes the actual launchd opt-in; `verify-operator-window` retains console prerequisites, real app interaction and required screenshots. No stub replaces these targets. |
| `guest-contract-v1.json.in` | Private instrument source `209a24f8a252fd2ed326f2ce1c6dcf4f338be228`, `guest-probe/probe_darwin.go:25`. Schema and all five fields match. Actual load requires root-owned regular 0644 leaf and protected ancestors, valid fresh VM name, UID greater than 501 and observed config digest. |
| `probe-request-v1.json.in` | `nativecontroller.Request.Validate`; probe action requires empty work identities and zero source length. `controller.go:169` returns READY with empty log without executing the policy. The packet explicitly does not treat READY as custody acceptance. |
| `protected-transport-v1.json.in` | `internal/nativeci/protected_transport.go` and `model.go`. SSH executable, identity, known-hosts, host alias, config object/digest and signed qualification fields align. This fragment is not a complete admitted native plan. Final policy/config/manifest and stopped template still need sealing. |
| `sshd-zeoctl-v1.conf.in` | Fixed account ForceCommand, public-key-only authentication, root-protected key location and explicit forwarding/PTY/tunnel refusals agree with the intended guest endpoint. Global PermitUserEnvironment placement is stated. Complete actual guest configuration and authentication behavior remain required. |
| `sudoers-zeoctl-v1.in` | Exact root controller path plus sole empty argument string denies command arguments. This agrees with `ServeFixed`, which requires Darwin, real/effective root and zero arguments. The fragment does not establish absence of other sudo grants. |
| `authorized-key-v1.in` | Restrict plus the same forced controller command; invalid public-key placeholder cannot authenticate. Account-wide ForceCommand is also retained. An existing admitted public key must be supplied; no key is generated. |
| `cutover-rehearsal-plan-v1.json.in` | `runtimecutover.Plan` in `plan.go`; all fields and relay/immutable/append modes align. Protected daemon and surviving pane are nonvacuous. Paths, process identities, exact source and certificate-backed signature remain unresolved; placeholders fail before a transition. |
| `next-native-qualification-steps-20260912-v1.md` | Full 219-line procedure read. Orders trusted provisioning, RPC closure, actual custody proof, Swift/service/window qualification and real standalone recovery. Separately names signature authority, UI observation and crash-fixture prerequisites. Does not claim its construction evidence completes them. |

## Concrete pending signer wiring

`cmd/zeo-cutover/main.go:60` routes `daemon approve` to
`runtimecutover.WriteApproval`. At `authority.go:121-130`, that function loads
the prepared plan and calls `Plan.Validate` before opening the private key.
`plan.go:62-65` requires the plan UID to equal the signer's effective UID;
the installation-parent loop also resolves the plan's guest filesystem paths
locally and requires them already provisioned and canonical.

Consequently, an ordinary host UID501 cannot use this command unchanged to sign
a plan for the required fresh guest UID greater than 501. Merely transferring
the guest plan to a differently located host directory also fails its exact
directory binding. This is a concrete source constraint, not an observed
credential refusal and not evidence that the established key is unavailable.

Before rehearsal, identify and qualify a compatible existing signing venue or
a separately reviewed exact-byte approval signer outside the candidate guest.
It must retain the production Approval serialization, prepared plan digest,
runtime root, reference, explicit action set, expiry and nonce, and the existing
trusted Ed25519 authority. Approval validation inside the guest remains intact.
Do not solve this by copying the private key into the guest, changing the plan
UID merely to satisfy the signer, generating a substitute anchor, or considering
a source build receipt a signature. This review commissions no signer change.

## Privilege, transport and evidence boundaries

`ServeFixed` verifies the configured directory-service identity and rejects root,
admin and access groups; the configured IDs are not accepted just because JSON
declares them. Root owns the fixed config, jobs/control artifacts and framed
outcome. Source bundle interpretation and candidate commands occur after the
credential drop. The runner drops supplementary groups; candidate timeout and
the separate cleanup deadline remain mandatory. The eight-category ledger
requires evidence beyond the probe's own successful output.

The host transport uses its fixed SSH vector with no agent, proxy, multiplexing,
local command, forwarded channel or ambient config/key lookup. The guest's
ForceCommand substitutes for the supplied SSH command; production does not
dispatch the requested command through candidate shell text. Local installed
sshd_config(5) confirms ForceCommand itself does not disable forwarding, which
is why the fragment's separate controls matter. Local sudoers(5) confirms the
empty-argument restriction. Neither local manual establishes the actual guest's
effective configuration: retain `sshd -t`, `sshd -T -C`, full sudo policy review,
unauthorized authentication and forwarding tests before admitting it.

Static Git diffs from recorded controller source
`6aa34c0452a2b362ab6d4b4c1f10b68e8c10b17c` to `c1c1ec1` are empty for
`internal/nativecontroller`, the controller/runner commands and
`internal/nativeci/protected_transport.go`. This supports the packet's bounded
protocol-source reuse statement. It does not extend those artifact receipts to
current Swift/cutover binaries or prove actual RPC closure. Original instrument
codec source was read: canonical-config uses production validation and exact
JSON serialization; decode requires zero recorded transport exit, bound outcome,
exact log size/digest and no trailing bytes. New run requests and source bundles
still need their exact identities; the supplied availability request cannot run
the two custody commands by itself.

## Before-bootstrap interruption and current remaining gates

`transition.go:140-151` records old-writer-fenced, completes accepted-work
snapshot, then invokes `Engine.AfterFence` before `startCandidate`.
`startCandidate` records candidate-bootstrap-intent before launchctl bootstrap.
The proposed private fixture therefore has a real deterministic stop seam.
It must use `ExecRunner`, actual process/service observations, signature checks
and readiness, stop the exact process at that seam, and let an independent
observer verify writer absence before recovery. No candidate-bootstrap intent
may be retrospectively relabelled as the required earlier crash boundary.

The standalone CLI constructs `ExecRunner` and consumes signed approval plus
current inspected event hash for recovery; it does not call a relay for recovery
authority. The actual guest proof must still show both relays unavailable,
one resumed writer, preserved A acknowledgement, one pending B effect and no
ambiguous C replay, plus the separate restored-old/new-custody-epoch scenario.
Source tests with injected OS observations do not supply that evidence.

Principal's newer reported free capacity is **40.48 GiB**, still insufficient
for the 60 GB virtual-cap requirement under RULING-432 and its retained reserve
policy. The packet's 18,689,468 KiB entry is a historical observation, not the
current obstacle measurement. No native start is admitted by this review.
Remeasure and bind the complete capacity calculation before any start.

Remaining executable obligations are therefore: capacity; actual protected
provisioning and RPC closure; eight independently reviewed custody categories;
fresh Swift/toolchain mechanical and rendered window proof; a qualified signed
candidate; the existing-authority approval signing path described above; the
separately qualified real crash fixture; and observed offline recovery. Keep
their states pending until the specific observations and receiving checks exist.
