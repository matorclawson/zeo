sow: zeo-rt-SOW-734

# Runtime writer input for operator-owned BUILD0

DRAFT FOR MESSENGER COMPOSITION AND COUNCIL REVIEW. NOT EXECUTED ON VPS.
Authority: Architect operator decision018dacbb, msg-architect-20261017T233713Z-03f0a0.
This replaces the guest wait for BUILD0. It does not waive the four source/adoption P2s.

Runtime supplies exact source8add, worker, offline module-download seed and two immutable test inputs.
The input inventory pins every file. Binary archives/source bundle remain private delivery files, never records payload.
Go ROOT and full Linux Go executable SHA, plus full /usr/bin/jq SHA, are REQUIRED reviewed outer inputs.
They are intentionally NOT invented from the Darwin tool pin. The outer author must pin official Linux
Go1.27.0 archive size/hash, verify copied archive using coreutils sha256sum -c against a separately pinned list file without a shell pipe, and read
back extracted executable/version. Pin /usr/bin/python3, Git, bash, jq and GNU test tools from the target
OS or reviewed public packages; publish actual hashes/versions in the transcript.

Interface, invoked by the outer packet through the NEW no-key build user:
  /usr/bin/python3 -I -S -B runtime-build0-worker-v3.py WORK_ROOT INPUT_ROOT GO_ROOT GO_BINARY_SHA256 JQ_BINARY_SHA256
WORK_ROOT must be absent and canonical, writable only by that real account; INPUT_ROOT is distinct,
root-staged/pinned and read-only during the run. Use a sterile environment with HOME from passwd,
not a synthetic HOME. Root/worker/UID ownership readback and exact group/UID supervision belong to the outer packet.
No SSH agent/keys/tokens/credentials go into the account or environment. No network service starts.
The build user must have no network reach or tailnet capability; GOPROXY/GOSUMDB off is additional
application behavior, not a network-security proof. Bind firewall/cgroup/finite deadline and read them back.
Two CPU, at most the target's admitted memory,12GiB declared scratch, and4500s execution plus300s root cleanup/receiving reserve for the WHOLE
stage including children are proposed for outer review, not an adopted scheduler profile. Require actual
free-space/fill observation and sufficient room for both isolated caches before source payload work.

Each native build uses separate clone, output, module cache, empty Go cache and TMPDIR; source exact
8add/treee31d, no tags, no alternates, Git on PATH, full porcelain empty before and after. Controlled Go
recipe is the exact prior recipe with GOENVoff/GOTOOLCHAINlocal/modreadonly/linuxarm64/CGO0/v8.0,
GOEXPERIMENT unset and no ldflags/version override. No network fetching. Each result must equal
ed5f284fa03a86b3e36d813b8042b46697795b88d3144571d479b994ee69a46a AND the two native results must agree.
Any discrepancy fails the stage; no re-labelling or deployment. go mod verify and full build-info logs retained.

Conformance uses original pinned relay-conformance-v2.sh --golden solely as STDOUT CAPTURE mode;
it NEVER writes or regenerates the golden fixture. The wrapper compares the ENTIRE captured normalized
transcript byte-for-byte to the original pinned golden and requires18sections. This mode distinction must
be explicitly reviewed by Messenger/Council. It avoids discarding the successful transcript (normal mode
removes its scratch). No new script body or guessed test pass is substituted. Every synthetic step's exit
and output remains in the captured transcript. Native stdout/stderr, command and transcript/golden hashes
are preserved. Actual result remains ABSENT until the operator executes the reviewed outer packet.

Outputs: runtime-build0-result.json, all logs including native-conformance-transcript.stdout/.stderr,
two exact binaries and input/tool/OS/user/source metadata. On ANY failure or interruption mark incomplete,
retain logs and do not deploy. The worker does not attest its own whole-UID quiescence or root wipe.

Mandatory outer receiving BEFORE wiping:
1. Root independently observes all throwaway-UID tasks, including escaped/reparented descendants.
   Remaining tasks mean HOLD; no broad kill or destruction of unknown work.
2. Return outputs/transcripts to a NEW Mac-mini receiving directory; size/hash check each file against
   target report and durably record the receipt. No production store/key/secret bytes are in the outputs.
3. Only after receiving succeeds, remove exactly the freshly created account/home, WORK_ROOT, INPUT_ROOT,
   Linux Go staging/extraction/archive, all caches/tmp/sources and newly added temporary restrictions/unit.
   Outer packet MUST enumerate exact canonical paths/account identity and before-state; never recursive
   delete a pre-existing or guessed parent. Read back account absence, paths absent, no build-UID tasks,
   no newly listening service and no active build cgroup/unit. Missing readback is UNKNOWN, not success.
4. Bind both native build hashes and transcript in the one adoption record. Existing source P2 CHANGES,
   copy validation, Council verdicts and RN1 pin decision remain separate. No CD0/RN1/RN2 automatically.

This child authoring contribution runs no VPS command. Root K1/jump routing and full attended-packet
construction are Messenger's existing assignment, not an instruction for Runtime to access the server.

## Official tool input and current selection

V3 supersedes V1/V2 before execution after Council zc-rt734-build0-rt-v1. No native execution occurred.
Official metadata: https://go.dev/dl/?mode=json&include=all
Archive: go1.27.0.linux-arm64.tar.gz,66988980B, SHA256
51798d2c42d0e1c6ed7fd9f48728b4193abac9e8aad6dbac2fe96a81f5909bda.
Verified ELF go/bin/go member:15793848B, SHA256
b51e8499a917e56a0b290e2ab3ba96f11715dc47ad9739d307e03708e630343a.
Full archive is privately staged on Mac; neither archive nor binary is copied into records. Outer packet
checks the copied archive and extracted executable again. input-inventory-v3.json defines ONLY the
selected current transfer inputs; do not transfer the superseded v1 worker. jq/Python/bash/Git/Linux
OS provenance and all account/network/finite supervision/return/wipe predicates remain outer obligations.

## V3 required amendments to the outer packet

The input root and GOROOT, including every ancestor through filesystem root, must be root-owned
and not group/other-writable. No symlinks or special objects anywhere in these trees. Do not
stage under writable /tmp. Root stages HOME/.config/go/telemetry/mode with exactly three bytes
`off` before ANY Go invocation; retain the real fresh account HOME. The worker checks it before
Go starts, preventing telemetry children escaping killpg. Record this path in the wipe inventory.
The worker captures the golden before untrusted execution, verifies the immutable pin at comparison,
rehashes copied script before/after and original golden after execution, refuses script stderr, and
reports Python/Git/bash/jq versions. The original script coverage still omits mode/content checks;
077 umask does not prove resistance to an unsafe caller umask. Neither this stricter check nor
Council capture equivalence is a native result. The module seed is35 verified modules,14 linked.

1. Prefer NO root Python. If root Python is unavoidable, it is a reviewed trust root: executable,
   stdlib, lib-dynload/hashlib/libcrypto closure, pinned Python/SSL Debian packages and clean
   dpkg --verify, executable checked by pinned coreutils hash-list BEFORE first root invocation.
2. Bind resolved executable/link targets and package versions/verification for jq/libjq/libonig,
   git/libpcre2/zlib, bash/libtinfo, coreutils/findutils/sed and awk/mawk alternatives. Include
   their transitive loader/library closure. Any package installation is a recorded pre-state
   change with explicit keep/wipe disposition, never an undeclared dependency.
3. Pin current worker-v3 bytes AND inventory-v3 file in the independently reviewed outer page,
   verify on target before execution. Canonical root-only GOROOT extraction from exact archive
   needs full tree inventory readback (official archive17350entries); bin/go hash alone is partial.
4. Containment belongs to the unit: PrivateNetwork=yes and IPAddressDeny=any, including IPv6 and
   loopback; deny privileged AF_UNIX sockets with reviewed InaccessiblePaths including tailscaled
   LocalAPI, Docker and system D-Bus. Read back effective restrictions; UID firewall alone is partial.
5. Fresh build user has no keys/supplementary groups/sudoers/linger/cron/at. Privately snapshot
   passwd/group/shadow/subuid/subgid before/after; never return secret shadow bytes in transcript.
   Record semantic deltas and hashes privately; account deletion must restore added subordinate IDs.
6. After whole-UID quiescence, sweep files owned by the fresh build UID across relevant filesystems
   with bounded find -xdev plus /tmp,/var/tmp,/dev/shm,/run/user/UID,/var/mail checks. Unknown
   ownership/path or incomplete sweep means HOLD; never delete a guessed or pre-existing parent.
7. Mac receiver INDEPENDENTLY rehashes both binaries:38224515B each, ed5f284fa03a86b3e36d813b8042b46697795b88d3144571d479b994ee69a46a.
   Transcript6707B SHA8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84;
   hash exact result JSON bytes and every returned file, fsync receipt before wipe; report fields
   are comparison inputs, never independent proof of the received bytes.
8. Proposed outer budget4500s plus300s cleanup reserve requires target owner review; per-step
   limits total about3555s plus bounded seed work. Hard outer timeout remains mandatory. Absent/
   truncated/malformed result JSON, early preflight failure, missing whole-UID proof or failed
   return/wipe is FAILED/UNKNOWN, never COMPLETE. Early failure may have only stderr and outer receipt.
9. Worker invocation uses -I -S -B and sterile explicit HOME/PATH/environment; no env-passing wrapper.

This is a composition checklist, not a runnable root page, adopted allocation or permission to access VPS.
