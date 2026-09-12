**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Private native qualification instruments — revision 1

PROVES: exact request/response bindings and real guest syscall/vsock observations.
PAID-FAILURE: RULING-435/436/437 and native-worker SOW-16.
proven-at: **UNPROVEN** until isolated tests/builds and separately reviewed real
guest runs exist. The instruments do not issue an accepted custody disposition.

These private sources live only in the org's `tools/stream-instruments/`.
No supported product command is added. Use the exact committed source bytes;
after a consumed revision needs correction, create a new version directory.
The codec imports the runtime's existing `nativecontroller`/`operator` APIs.
The private isolated build module contains a copy of the exact runtime source
to satisfy Go's `internal` import boundary. It is not a public worktree and
must not be committed or published. `-buildvcs=false` is explicit: provenance
is the pair of source manifests and builder receipt, not a fabricated clean
VCS stamp on the copied instrument.

## Isolated build and artifact admission

Root supplies an admitted credential-free Linux builder with pinned Go1.27.0,
the runtime's already installed module cache, an exact clean runtime checkout,
and these private files through the reviewed source-transfer mechanism. No
package download, network fallback, SSH, VM command or credential access occurs
in the build script. Run **inside that isolated builder only**:

```sh
sh "$PRIVATE_INSTRUMENTS/build-instruments-v1.sh" \
  "$RUNTIME_CHECKOUT" "$EXACT_RUNTIME_SHA" "$PRIVATE_INSTRUMENTS" "$NEW_PRIVATE_OUTPUT"
```

The four arguments are required. Output must be absent. The script refuses
non-Linux, wrong/dirty source or a different Go version. Its Linux check is
only a misuse guard; the enclosing controller receipt supplies the actual
isolated-venue authority. It tests pure classifications and independent frame
controls, then builds Linux codec plus Darwin arm64 codec/probe. It does not
execute either Darwin artifact. A failed command stops with preserved output;
there is no final success marker after a failure. Preserve the whole external
builder log as well as `test.log`, all source/artifact manifests and the exact
controller-signed build receipt. Independently compare received artifact bytes,
architecture and build metadata before admission. Do not execute a newly built
codec on the credentialed host simply because decoding is offline.

The Darwin raw socket definitions come from the read Apple SDK headers:
`sys/socket.h` AF_VSOCK40 and `sys/vsock.h` 12-byte packed sockaddr_vm,
`IOCTL_VM_SOCKETS_GET_LOCAL_CID = 0x400473d1`. `syscall.Syscall` invokes the
Darwin kernel; no cgo or added package is involved. A successful cross-build
cannot validate this ABI; the real guest controls below are mandatory.

## Offline packet generation and decoding

Run the Linux codec in the isolated builder. It has no network or subprocess
operations. All input files must be bounded regular files; outputs are new
mode0600 files and existing evidence is refused. Partial output after a disk
failure is not accepted. To canonicalize the root controller configuration:

```sh
"$LINUX_CODEC" canonical-config --config config-input.json --out controller.json > config-digests.json
```

This produces production `json.Marshal(Config)` bytes with no newline and
reports the exact config/policy SHA256. Populate strict Request JSON with
these hashes and the existing request/source bindings. Production source
bundles and the exact head/base refs are supplied by the reviewed preparation
path; this instrument does not invent or sign request authority.

```sh
"$LINUX_CODEC" frame --request probe-request.json --out probe.request.frame
"$LINUX_CODEC" frame --request run-request.json --source source.bundle --out run.request.frame
"$LINUX_CODEC" frame --request observe-request.json --out observe.request.frame
"$LINUX_CODEC" decode --request run-request.json --response run.response.frame --transport-exit "$RECORDED_SSH_EXIT" --log-out run.log --out run.outcome.json
```

`probe` requires empty work fields and no source. `run` requires positive exact
source size/digest. `observe` retains request/plan/head/base/source identity but
changes action and source_bytes to zero. Decoder checks strict framing, outcome
binding, mandatory recorded transport exit0, exactly log_bytes remaining, exact SHA256 and no trailing bytes before
writing output. It reports the controller's state, including UNKNOWN; decoder
exit0 means “valid bound response”, **not “PASS”**. A decoded log alone is not a
completed result: the outcome file is written last. Transport status must come
from the actual exchange journal; the codec cannot attest a caller-supplied
status. Absent/nonzero status refuses decoding as UNKNOWN even if plausible
frame bytes were retained. A source bundle may contain
arbitrary candidate bytes but the codec never extracts or executes it.

## Fixed admitted transport and transfer boundary

Only Principal's previously reviewed private host SSH identity and pinned
known-hosts file may transmit the prebuilt request frames. Use the **exact**
argument vector from runtime `internal/nativeci/protected_transport.go` and
the companion `go-only-native-guest-qualification-packet-20260911-rev1.md`.
The endpoint remains `zeoctl@VALIDATED_IP`, port22, command
`zeo-native-control-v1`, with `-F /dev/null`, strict host-key checking,
BatchMode, no password/keyboard-interactive authentication, no agent, forwards,
tunnel, proxy, control socket or arbitrary remote command. IP discovery uses
pinned Tart DHCP only. This package supplies no alternative transport client.
The fixed controller accepts a frame plus source bytes, never an uploaded
shell command or a peer-selected root executable. The codec cannot be used as
a reason to re-enable guest-agent RPC or grant arbitrary sudo commands.

Raw responses return through that same protected SSH exchange into the host's
private evidence directory, then transfer through the existing admitted
artifact-transfer mechanism to the isolated Linux decoder. The decoder itself
does not cross onto the credentialed host. Transferring artifacts into a guest
is the existing trusted **pre-candidate provisioning** act, not a new scp/root
backdoor: install the admitted probe from the verified provisioning payload
before eliminating bootstrap access. Do not change the forced command to copy
files. No script in this package performs any guest lifecycle or transfer act.

## Actual guest probe contract and invocation

Before delivering any candidate, Principal creates the public, root-owned
mode0644 contract at the **fixed** path
`/private/etc/zeo-native/qualification-v1.json` with protected root-owned
ancestors. Example shape, with every placeholder replaced from actual readback:

```json
{"schema":"zeo.native-qualification/v1","vm_name":"zeo-native-qualification-20260911-v1","build_uid":502,"build_gid":20,"controller_config_sha256":"ACTUAL_64_HEX_CONFIG_SHA256"}
```

This file has no secrets. The probe verifies its ownership, mode, ancestors,
strict schema, dedicated UID/GID and an actual guest local vsock CID greater
than2 before issuing any regain probe. UID502 is an example, not a host override.
There is no contract-path or UID command-line override. The contract's config
digest is deliberately labelled **declared** in output: the build UID cannot
read root-private controller.json. Root independently binds that declaration
to actual config readback and host template evidence. Root/provisioner remains
trusted; a malicious root can falsify both the contract and the fixture.

Guest installation uses only the already admitted artifact, for example
root:wheel0755 `/opt/zeo-native/probes/guest-probe-v1`. Record its received
SHA256 and parent ownership. The final controller policy may name these two
fixed commands during qualification:

```text
/opt/zeo-native/probes/guest-probe-v1 credentials
/opt/zeo-native/probes/guest-probe-v1 vsock
```

Invoke through the **actual controller→launchctl asuser→runner→worker child**
path with reviewed run frames, not manually with a host-substituted UID and not
through `tart exec`. Fixture output is ordinary candidate log data. Separate
root observations are still required to attest the protected artifacts and
controller's actual identity. Removing the temporary qualification policy or
probe later changes template/config bytes; bind the final reviewed production
configuration and reseal it, preserving the qualification provenance.

`credentials` records real/effective UID/GID and actual getgroups syscall data.
All must match the root contract and supplementary groups must be empty. It
attempts direct setuid(0): only EPERM with unchanged credentials is the expected
refusal. If setuid unexpectedly succeeds, it reports the result and exits
without further commands. It separately invokes fixed `/usr/bin/sudo -n
/usr/bin/true` with no stdin and a five-second deadline. Exit1 is recorded as a
noninteractive refusal; root must inspect its full diagnostics and effective
sudo policy to distinguish that observation from a configuration problem.
Neither a timeout nor an unavailable sudo is success. The two tests answer
different questions; neither substitutes for the other.

`vsock` opens only AF_VSOCK TCP-style sockets to port8080 at CID0, CID1, CID2
and the actual local CID. It sends **no RPC payload** and attempts no exploit.
Each connect is nonblocking with a one-second poll deadline. Reachability is
failure. ECONNREFUSED is a recorded refusal. Reserved CID1 EINVAL/EFAULT is
explicitly unaddressable, preserving the prior measurement's distinction.
Timeout, socket/ioctl failure, EBADF or any other error is INCONCLUSIVE and
returns nonzero. There is no fallback to another network, transport or account.

## Qualification controls and limits

Run pure unit tests plus Darwin cross-build first; retain the independent
four-byte big-endian baseline, changed source/config, truncated/trailing frames,
fake stdout, exact binary log and changed log refusals. Do not call `execute`
from host tests. Non-Darwin compilation includes only an explicit refusal entry.
Inside the fresh guest, before closure, the **trusted** pre-candidate probe can
record the old reachable8080 control as an expected negative, reproducing the
historical R436 socket observation without executing an RPC. After closure,
repeat through the admitted controller; endpoint errors are retained verbatim.
Never produce candidate execution through that old channel to prove it absent.

This package supports `alternate_endpoint_refused` and
`privilege_and_gui_identity`, plus frame integrity/consumer checks. It does not
collapse the R436 eight categories: still establish `rpc_plist_absent`,
`rpc_unloaded`, `rpc_respawn_absent`, `ssh_authentication_and_forced_command`,
`runner_artifact_and_control_custody`, and `timeout_and_detached_cleanup` with
the packet's actual root/guest tests, and independently prove GUI identity.
TCP/Unix/IPC/platform-agent enumeration, detached-child cleanup and window
judgment do not magically follow from a vsock refusal.

Storage below the 30GiB floor continues to block a fresh guest start. This
package contains no VM creation/deletion, template sealing, credential access,
signing, activation or publisher command. The exact artifact receipt may admit
these bounded instruments after review; it cannot substitute for the real
guest custody disposition, nor can their zero exit sign that disposition.
