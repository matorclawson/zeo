# BUILD0: build and attest the Linux binaries ON the target VPS, then wipe (packet v0.6, DRAFT for the council)

**For:** the operator (attended, from the iMac through the Mac mini jump, key K1), the Architect and the council. **From:** zeomessenger, with zeo-rt's Runtime worker. **SOW:** ZEO-RT-SOW-707 / zeo-rt-SOW-734 / ZEOCOUNCIL-SOW-002. **Decision:** the operator's, relayed by the Architect (`DECISION-build-on-target-vps-v1-2026-10-18`, sha256 018dacbbbd090822b523f4aa5812a7882773cce0ac2d59cba8ed57ea44cb2c45). **Status: DRAFT for the council.** Nothing here has run on the VPS; the scripts ran only against stubs (`tests/build0-test.sh`, 58 checks; `tests/mutants.sh` removes 15 checks one at a time and each must fail the suite). **v0.3 answers the four P2s of council `zc-zm-build0-v02-v1` and its addendum (the resolver socket, the build uid in the baseline, the runner and CD tests as a gate, a durable receipt) and the P3s that were cheap. v0.2 answered the council's outer-packet bindings (a) to (k) of `zc-build0-outer-bindings` and uses zeo-rt's worker v3** (v1 and v2 are superseded and not transferred).

## What it is for

`zeo-internal-production-02` (77.42.13.230) is Ubuntu 26.04 arm64, the exact target, and not live. Instead of waiting for a Linux guest, the Linux writer `zeo` (zeoruntime `8addbd094cdeb734c6204b556b07f9779aab6049`, built by **zeo-rt's worker v3** (`d0f76308...`, inventory-v3 `107a33ae...`), expected `ed5f284fa03a86b3e36d813b8042b46697795b88d3144571d479b994ee69a46a`) and the Messenger release (zeomessenger `af30df26b2253b21dc8bbf23585b1000074a3e77`, the commit the council cleared as code, with that `zeo` in it) are built THERE, natively, tested THERE; hashes and transcripts come back to the Mac mini; then the build user, toolchain, sources and added packages are wiped, with a readback against a baseline. The council's H1 to H5 chain and the cleared CD0+ packets follow. **What is built here is evidence for that chain, not a release, and not adopted.**

## THE ONE VERB (v0.6; the Architect's request: no hand scripts for the operator)

The operator runs ONE command on his iMac. The iMac account holds the K1 key (named by the environment variable `K1_KEY`, never by value; the driver never asks for it and never copies it); the Mac mini is the jump and is where the bundle is made and the result is checked; the VPS is reached through the Mac mini. `scripts/build0-drive.sh` does, in order and stopping at the first failure: **prepare** the bundle (on the Mac mini), **ship** it (Mac mini to VPS, streamed through the iMac) and READ THE sha256 BACK from the VPS against the pins, **build** (detached with nohup on the VPS and polled, so a dropped connection does not kill it; a re-run re-attaches only to a run of the SAME bundle), **fetch** the result to the Mac mini, **check** it there (BUILD0-C), a 60 s pause, then **wipe** (BUILD0-D), reached only after check-result printed PASS for exactly this result (`check.pass` holds the result sha256 and the wipe compares it) and which the VPS script itself refuses otherwise. Any FAIL, HOLD or INCOMPLETE stops the whole run with nothing deleted; the verbs `prepare ship build fetch check wipe` are also separate, and `diag` fetches the diagnostics of a FAILED or INCOMPLETE run without ever allowing a wipe.

What the driver enforces (the council's `zc-zm-build0-v05-v1`): every ssh uses `-F none`, BatchMode, IdentitiesOnly, `StrictHostKeyChecking=yes`, `GlobalKnownHostsFile=/dev/null`, no agent, no forwarding, no multiplexing and a pinned known_hosts file; the jump hop uses its own pinned options through an explicit `ProxyCommand` (ssh `-J` options would not apply to it); the three scripts on the Mac mini are hash-checked in the same remote command that runs them, and the VPS scripts and bundle likewise; `ship` refuses (HOLD, nothing overwritten) when an earlier run (`run.started` or `baseline`) is on the VPS unless it is the same bundle; the poll loop has a 11,700 s deadline and a liveness check (a build that died without `run.rc` is a HOLD); logs are stripped of non-printable bytes before they are shown; CONF values are `NAME=value` lines read with grep and cut (no shell), restricted to `A-Za-z0-9@._:/=,+-`, never beginning with a dash, and user, host and the K1 variable NAME are pattern-checked; the test hooks for a fake remote exist only if a `.b0-test-hooks` file sits beside the driver (it does not in the release).

CONF fields: `MM_LOGIN`, `MM_KEY`, `MM_KNOWN_HOSTS`, `MM_PACKET` (the scripts folder of the records checkout on the Mac mini), `MM_WORKDIR` and `MM_RECEIVE` (NEW folders on the Mac mini), `VPS_ADDR`, `VPS_USER`, `K1_ENV` (the variable NAME), `VPS_KNOWN_HOSTS`, `EXPECT_HOST`, `WORKDIR` (a NEW folder on the iMac).

**NOT READY TO PAGE; open conditions, none guessed:** (1) zeo-rt, with ops custody (`ans_34db0f32c572e529`), says the production host fingerprint they hold is ZEOconnect's production host, NOT a verified mapping of `zeo-internal-production-01` (2.31.38.53), and K1 is not yet observed (a key swap that replaces the old root key on the Mac mini with K1 is built and reviewed but not run). The pinned `VPS_KNOWN_HOSTS` line for 2.31.38.53 must come from the Hetzner provisioning record for THAT server, compared against an independent source by the council. (2) The route (iMac K1, jump `rodbot@mac-mini.tail29b7b0.ts.net`, the Mac mini's own host key pin, the key that logs the iMac in to the Mac mini) is the operator's and ops'; the Messenger seat writes CONF only from attested values. (3) **The run line hash-checks the driver, CONF and BOTH known_hosts files, pipe-free, before running anything** (council P2-3); it is generated at paging time, when CONF and the two pins exist, and reviewed by the council with the CONF text and the two known_hosts lines. The template, not for pasting:

**Correction 2026-10-18 (dated line, nothing above rewritten):** the operator replaced the mistaken x86 server (`zeo-internal-production-01`, 2.31.38.53) with an ARM server, `zeo-internal-production-02` (CAX11, Helsinki hel1, address 77.42.13.230). Every mention of 01 or 2.31.38.53 above is superseded by -02. Condition (1) is now: the fingerprint of -02 must come from ROUTE0 (ROUTE0_ADDR=77.42.13.230) plus the council's host-key ruling; K1 on -02 must be observed by ROUTE0 again (on 01 it was observed: auth=yes). The route (iMac K1, jump rodbot@mac-mini.tail29b7b0.ts.net) is confirmed by the Architect (ans_94d5251323c3050a).

    DRV=<path of build0-drive.sh in the records checkout>
    CONF=<path of build0.conf>
    if [ "$(shasum -a 256 < "$DRV")" = "<driver sha>  -" ] && [ "$(shasum -a 256 < "$CONF")" = "<conf sha>  -" ] && [ "$(shasum -a 256 < <MM_KNOWN_HOSTS>)" = "<sha>  -" ] && [ "$(shasum -a 256 < <VPS_KNOWN_HOSTS>)" = "<sha>  -" ]; then
      bash "$DRV" all "$CONF"
    else
      echo "RESULT: FAIL build0-drive: a pinned file does not match; nothing was run"
    fi

The driver sha256 of this packet is `8ca053742eed5adee6d8c0a86da3783b4a462e1defde95d42718560a3e82d850`. Tests: `tests/drive-test.sh` (17 checks: the order, each refusal, ssh failure, a corrupted copy caught by the hash read-back, a failing check means no wipe, wipe alone refused, check.pass bound to the result, an unpinned host key refused, an unset K1 variable refused, a leading dash refused, an earlier run on the VPS is a HOLD, a dead build is a HOLD, diag never writes check.pass). The manual blocks below remain as the fallback and as the reviewed source of the scripts the driver uses.

## Who owns what

- **zeo-rt owns** `runtime-build0-worker-v3.py`, `input-inventory-v3.json`, `linux-go-official-pins.json` and the five other Runtime inputs (source bundle at 8add, module seed and its manifest, the original conformance script, the golden). I did not change a byte of them; the bundle step refuses any file that is not the pinned bytes (sizes and sha256), and the target checks them again with `sha256sum -c` against a pinned list, twice (in the bundle and where staged). I added no Runtime test step. Their worker does its own two native builds, `go mod verify`, build info, and the 18-step conformance in the original `--golden` STDOUT-CAPTURE mode compared byte for byte with the immutable golden. **The council is asked to review that capture-mode equivalence, as zeo-rt asked.**
- **I own** everything around it: the Mac-side bundle, the root checks, the isolation, the Messenger part, the return and the wipe.

## What the scripts enforce (each is a check, not a promise); the letters are the council's items

- **v0.4 additions (zeo-rt's v0.3 findings R1, R2).** The VPS writes `outer-status.txt` into the result: `OUTER_STATUS=ATTESTABLE` only when the Runtime state is complete, the worker exited 0 and all three REQUIRED tests (cd-actuator-v1, cd-runner-v1, linux-release-v1) exited 0 (their exit codes are listed), otherwise `OUTER_STATUS=NO_ATTESTATION_NO_WIPE` and the summary starts with a NO ATTESTATION banner (a diagnostics-only bundle is still returned so the council can read it). The Mac check-result REQUIRES `ATTESTABLE`, both REQUIRED exit codes 0, the complete Runtime state and worker exit 0, and validates the Runtime json with `jq -e` (state complete, byte_equal true, 18 sections) before any success or receipt; every receipt write is guarded, the whole expected receipt text (ending in an END OF RECEIPT marker) is held in memory and compared byte for byte with what is on disk after the flush. The remaining "informational" wording now names only linux-release-v1, backup-server-v1 and vault-v1.
- **v0.3 additions.** (1) `InaccessiblePaths` now also covers `/run/systemd/resolve` (the resolver's varlink socket, a DNS channel) and `/run/snapd-snap.socket`; the probe tries to connect to those sockets and the build stops unless every connect is refused, and the network probe must see `ENETUNREACH` (errno 101), not any error; the units also have `PrivateTmp`, `PrivateDevices`, `ProtectSystem=strict` with only `/home/build0` writable, `ProtectProc=invisible`, an empty `CapabilityBoundingSet` and `RestrictSUIDSGID`. (2) The build writes the new user's uid to `baseline/build-uid`; the wipe REQUIRES it, refuses without it (nothing deleted), and uses it for every uid sweep and for the sweep of every local mount, so a re-run after a partial wipe cannot pass without the uid checks. (3) **The runner and CD tests (`cd-actuator-v1`, `cd-runner-v1`) are a GATE**, as the Architect's decision requires: a failure or timeout keeps every log, packs the result, and ends with `FAILED/INCOMPLETE`, never PASS, and nothing is wiped; `linux-release-v1`, `backup-server-v1` and `vault-v1` stay informational and are labelled in the summary; the tests run in their own unit after root has copied and re-hashed the release tar (so they cannot alter it), and `go mod verify` runs before the release builds. (4) **The receipt is written only after ALL predicates pass** (tar hash, every SHA256SUMS line, both binaries, the transcript, the result json) and includes the json's hash; the files, the kept tar and the receipt are flushed with `sync` (twice), the kept tar is re-hashed after the flush, and a failed write or read-back is a HOLD (do not wipe); nothing already in the parent folder is overwritten. (5) Cheap P3s: the 8 closure tools must all resolve to a package, resolved link targets are returned (`tool-links.txt`), a symbolic link anywhere under `/home/build0` is refused before root copies, `perl` (shasum) and `file` are named as needed by `deploy/linux-release.sh`, and the stale "v2" wording is fixed.
- **(a)(b) No root Python and no root tool run on build output; a trust closure.** Root runs only coreutils-style tools (`sha256sum`, `find`, `cp`, `grep`, `dpkg`, `systemctl`) on the build's output; Python runs only as `build0` inside the unit. Before anything is run, the packages that provide `jq`, `git`, `bash`, `python3`, `sed`, `find`, `sha256sum` and `awk` and everything they depend on (`apt-cache depends --recurse`) are listed with versions (`package-closure.txt`) and `dpkg --verify` must report no modified non-config file. **apt installs only the wanted packages that are missing** (git, jq, file, perl, python3 and so on; gcc and libc6-dev are gone), and the exact list added is recorded as a pre-state change with the disposition "the wipe removes them".
- **(c) Pins bound and checked on the target:** worker v3 `d0f76308...`, inventory v3 `107a33ae...`, the Go pins file, source bundle, module seed, manifest, conformance script, golden; `sha256sum -c` against a pinned list where they arrive and again where they are staged.
- **(d) GOROOT** is extracted by root from the verified archive (51798d2c, checked on the Mac against go.dev too), root-owned, not group or other writable, only files and directories, **17,350 entries** read back, `go/bin/go` = `b51e8499...`. The input trees and their ancestors (`/opt`, `/`) are checked root-owned and not group or other writable. Nothing is staged under `/tmp`.
- **(e) Containment per unit:** `PrivateNetwork=yes`, `IPAddressDeny=any`, `InaccessiblePaths` for `/run/tailscale`, the Docker sockets, containerd, system D-Bus, snapd and `/run/user`, 2 CPUs, 85% of memory, `TasksMax`, `NoNewPrivileges`. A **probe unit with the same properties runs first** and the build stops unless it sees only `lo`, a connect to 1.1.1.1:53 is refused, the privileged unix sockets are refused, it runs as `build0` with its real HOME, `NoNewPrivs` is 1, the cgroup `memory.max` equals what the packet set, and the Go telemetry mode reads `off`. The cgroup `cpu.max` and `pids.max` are recorded.
- **(f) The account:** a locked password, no `~/.ssh`, no sudo (checked both ways), no supplementary groups, no linger, no cron or at jobs, no mail spool; `passwd`, `group`, `shadow`, `subuid`, `subgid` snapshotted before and after creating the user (a semantic delta is returned in `account-delta.txt`; shadow bytes are never returned). The wipe must restore all five exactly.
- **(g) The wipe sweeps** `find / -xdev -uid UID` plus `/tmp`, `/var/tmp`, `/dev/shm`, `/run/user/UID`, `/var/mail`, and the cron, at, mail and linger paths.
- **(h) The Mac receiver re-hashes** both returned binaries (38,224,515 bytes, `ed5f284f...`) and the transcript (6,707 bytes, `8bd1ae08...`) itself and refuses otherwise; it never trusts the report's fields. Root on the VPS also re-hashes them before it packs anything.
- **(i) Deadlines:** the worker unit is hard-stopped at 4,500 s (`RuntimeMaxSec`), the other units at 3,600 s; **a missing result json is `FAILED/UNKNOWN`**. The 300 s cleanup reserve is the time before the wipe is typed, which is attended and unbounded.
- **(j) The worker is invoked with no env-passing wrapper:** `systemd-run ... -- python3 -I -S -B worker ...` with the unit's own sterile environment and the real HOME.
- **(k) Go telemetry is pre-staged off:** root writes `~/.config/go/telemetry/mode` (exactly the three bytes `off`, root-owned, read-only) before any Go runs, and the probe reads it inside the unit. The path is in the wipe inventory (it is under `/home/build0`). The Messenger part does the same under its own HOME.
- **No key, token or secret, no daemon, no port.** A baseline (users, groups, shadow, subuid, subgid, listening ports, network interfaces, running services, packages, sudoers.d, cron) is taken first and the wipe must equal it.
- **Zero the double bar, pipe-free hash checks, copy-first.** Every pinned equality is `[ "$(sha256sum < file)" = "<sha>  -" ]` (`shasum -a 256` on the Mac); no output is copied by root from the build user's tree unless it is a plain file (links and special objects are refused).
- **Root re-hash and HOLD:** root re-hashes both native `zeo` builds and the transcript itself; after every unit no process of the build uid may remain (any is a **HOLD**: nothing killed, nothing deleted).
- **Receive before wipe, and the wipe's exact paths:** `/home/build0`, `/opt/build0-rt-inputs`, `/opt/build0-ms-inputs`, `/opt/build0-go`, `/root/build0`, the user and group `build0`, and exactly the packages it added. A missing readback is a FAIL, not success.

## The steps

1. **Mac mini, as rodbot (BUILD0-A):** makes `build0-bundle.tar` (Go toolchain, zeo-rt's eight inputs, the Messenger git bundle at af30df2, its module cache, SHA256SUMS) and prints its sha256.
2. **Copy the bundle to the VPS (the Architect's route, key K1 via the Mac mini):** to `/root/build0/build0-bundle.tar` (create `/root/build0` first, mode 700). The route is not part of this packet; the bundle is checked by sha256 whatever way it arrived.
3. **VPS, root shell (BUILD0-B):** type `EXPECT_HOST=` and `EXPECT_BUNDLE_SHA=` in front of the run line yourself. It refuses unless this is the exact, clean, not-live target with 12 GiB free; installs only the wanted packages that are missing (no recommends) and verifies the trust closure; stages the toolchain and inputs root-owned; creates the locked user and stages the telemetry mode; runs the probe, zeo-rt's worker v3, then the Messenger part (the release tar built twice from af30df2 with that zeo, empty caches, required identical; then the repository's `cd-actuator-v1`, `cd-runner-v1` and `linux-release-v1` as REQUIRED, and `backup-server-v1`, `vault-v1` as informational); packs `/root/build0/build0-result.tar` and prints its sha256.
4. **Copy the result back to the Mac mini, then BUILD0-C there** with the number the VPS printed and a NEW receiving folder.
5. **VPS, root shell (BUILD0-D):** type `EXPECT_OUT_SHA=` with that same number. BUILD0 is finished only when this prints PASS.

## What is NOT done (honest)

- **Nothing has run on the VPS.** The stubs prove my logic (refusals, pins, probe rules, HOLD rules, re-hash, receipt, wipe readback; mutants kill the removed checks). They do not prove real `useradd`, `apt`, `systemd-run` property syntax on Ubuntu 26.04, `ss`, the Go toolchain or zeo-rt's worker on arm64. Expect the first real run to find something small; every stage fails closed and the wipe is separate.
- Mutation harness: `tests/mutants.sh` lists 15 single-check removals and requires each to fail `tests/build0-test.sh`; the result of its last run is in the SOW revision text. One stub mutant (not in that list) survives and is equivalent: the `state` check of the Runtime result, because the worker exits non-zero in every state but the complete one. It stays as defence in depth. 
- The probe proves the unit's properties from inside a unit with the same settings; it is not a firewall proof for the whole host (nothing else of the host's network is changed), and `IPAddressDeny=any` and `InaccessiblePaths` are read back only by their effect (refused connects), not by `systemctl show` of the live worker unit.
- `dpkg --verify` and `apt-cache depends` run as root; their output on the real 26.04 package set is unknown until the first run, and a noisy non-config line would stop the build (fail closed).
- apt installs from Ubuntu's archive with apt's own signature checks, not hashes of mine; the list is short, only missing packages are installed, and versions are recorded. Say if you want versions pinned.
- The Messenger module cache is made on the Mac mini with the same Go version; module integrity is `go.sum` under `-mod=readonly`.
- The runner, CD and linux-release tests are REQUIRED; the other two repository tests are informational on Linux (written on macOS, they may fail for the test's reasons); the result keeps every log and failures are read before anything is claimed.
- The wipe removes what it can name. It cannot prove the absence of a change a root tool made elsewhere; it compares the lists it can read. The server is not live, so a reinstall of the image is the stronger reset if the council wants one.
- Open for zeo-rt/council: whether `ZMSG_RELEASE_VERSION=0.0.1` (a label for the evidence tar only) is acceptable; and the K1/jump route, which stays the Architect's.

## Replace in every block

`HOSTNAME` (as `hostname` prints it on the VPS), `BUNDLE_SHA`, `OUT_SHA`, `OUTDIR` (a new absolute folder on the Mac mini, for example `/Volumes/ZeoWork/zeomessenger/build0`), `RESULT_TAR` (the copied-back file) and `RECEIVE_DIR` (a NEW absolute folder, for example `/Volumes/ZeoWork/zeomessenger/build0-received`).

## What the operator is told (the page)

- BUILD0 is evidence, not adoption. A run that ends INCOMPLETE or FAILED still returns its result tar for the council to read; it carries `OUTER_STATUS=NO_ATTESTATION_NO_WIPE` and the Mac check-result refuses it. **Do not type the wipe until check-result prints PASS.**
- The Mac flush is `sync`, not `F_FULLFSYNC`: wait a minute after check-result before typing the wipe.
- The required native tests are exactly `cd-actuator-v1`, `cd-runner-v1` and `linux-release-v1` (the Architect's ruling of 2026-10-18 01:43). `backup-server-v1` and `vault-v1` are informational.
- A HOLD means nothing was killed or deleted: stop and ask.
- First-run unknowns, all of which fail closed: the `systemd-run` property syntax (the multi-path `InaccessiblePaths` value); `dpkg-query -S` resolving all 8 tools after usrmerge; `dpkg --verify` noise; `RestrictSUIDSGID`, `PrivateDevices` or `ProtectProc` breaking a test; exactly 17,350 extracted Go entries; the probe seeing errno 101; `df -Pl` listing every mount. Not yet handled: `packages-added` is a whole-list diff (anything unattended-upgrades installs in the window would be purged) and the apt lists stay downloaded.

## BUILD0-A. Make the bundle (Mac mini)

```
d=$(mktemp -d)
cat > "$d/build0-prepare.sh" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# BUILD0, part 1 (the Mac mini, as rodbot; also the verb that checks the result copied back).
# sow: ZEO-RT-SOW-707 / zeo-rt-SOW-734 / ZEOCOUNCIL-SOW-002 (the operator's decision: build and attest the Linux binaries ON the target VPS).
#   bash build0-prepare.sh prepare OUTDIR        make OUTDIR/build0-bundle.tar and print its sha256 (the number you type on the VPS)
#   bash build0-prepare.sh check-result RESULT_TAR EXPECT_SHA256 RECEIVE_DIR   after copying the result back: verify it, unpack it into a NEW folder, write the receipt
# What prepare puts in the bundle (everything the VPS needs, so the VPS fetches NOTHING): the pinned Go toolchain (linux-arm64, size and sha256 checked
# against the pins below AND against go.dev's own published list), zeo-rt's eight Runtime inputs (each size and sha256 pinned below: worker v3 and its inventory, the Go pins file, source
# bundle at 8addbd09, module seed, its manifest, the conformance script and golden), a git bundle of zeomessenger at the commit below and its Go module cache. No key, no token.
# It never pushes, installs or writes outside OUTDIR and a private temp folder. No double bars anywhere in this file; every hash check is pipe-free.
STEP="build0-prepare"; DONE=0; REASON="not finished"; W=""
on_exit() { rc=$?; set +e; [ -n "$W" ] && rm -rf "$W"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
# ---- the pins (change only by a new reviewed packet)
GO_VERSION="go1.27.0"; GO_FILE="go1.27.0.linux-arm64.tar.gz"
GO_SHA="51798d2c42d0e1c6ed7fd9f48728b4193abac9e8aad6dbac2fe96a81f5909bda"; GO_SIZE="66988980"
MESSENGER_COMMIT="af30df26b2253b21dc8bbf23585b1000074a3e77"
MESSENGER_REPO="${B0_MESSENGER_REPO:-/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger}"
RT_DIR="${B0_RT_DIR:-/Volumes/ZeoWork/zeo-rt/rt734-build0-runtime-v1-20261018}"
GODL_URL="${B0_GO_URL:-https://go.dev/dl/}"
RT_FILES="runtime-build0-worker-v3.py input-inventory-v3.json linux-go-official-pins.json source.bundle runtime-module-download-seed.tar module-seed-manifest.json relay-conformance-v2.sh relay-conformance-golden-v2.txt"
rt_pin() { case "$1" in
  runtime-build0-worker-v3.py) echo "d0f76308fa6c536edcd46513e370050677abb23be6273e78c7596338bbbb0ec6 14845";;
  input-inventory-v3.json) echo "107a33ae5b61cb465ad1e482f1af30160abc85fdf8b3bbb7dcb9bda964040896 1221";;
  linux-go-official-pins.json) echo "4cb74b1a0cf4206331fead386e3ece4bf90429b749feffc8529af8df0cb3f78a 576";;
  source.bundle) echo "7bd34407047502410d8e766cbcbc254ee6eff9edf9a7a6cc97b39a5b8ad88e88 31971801";;
  runtime-module-download-seed.tar) echo "dabb5d6a45b086813f619567d3e58e2208b478825e1304d7976945a6f57869a4 65495040";;
  module-seed-manifest.json) echo "df965284b0dbf851811b33cc5c308e82bd135a35ac6cce918e77ee41243d2020 21916";;
  relay-conformance-v2.sh) echo "d6186a458eb974848b47f63d997a5cea929620dac8612653b9cd8075bb360e3b 4871";;
  relay-conformance-golden-v2.txt) echo "8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84 6707";;
esac; }
sum_of() { shasum -a 256 < "$1"; }
size_of() { wc -c < "$1" | tr -d ' '; }
if ! [ "$(uname -s)" = Darwin ]; then fail "this part runs on the Mac mini (macOS)"; fi
if ! [ "$(id -u)" != 0 ]; then fail "run as the normal user, not root"; fi
verb="${1:-}"
case "$verb" in
  prepare)
    if ! [ "$#" = 2 ]; then fail "usage: bash build0-prepare.sh prepare OUTDIR"; fi
    out="$2"; case "$out" in /*) ;; *) fail "OUTDIR must be an absolute path";; esac
    if ! [ ! -e "$out/build0-bundle.tar" ]; then fail "$out/build0-bundle.tar exists: nothing is overwritten; use a new folder"; fi
    mkdir -p "$out"; out="$(cd "$out" && pwd -P)"
    W="$(mktemp -d "${TMPDIR:-/tmp}/build0.XXXXXX")"; chmod 700 "$W"; mkdir "$W/b"
    for t in git curl jq tar go; do if ! command -v "$t" >/dev/null 2>&1; then fail "needs $t"; fi; done
    gov="$(GOTOOLCHAIN=local go version 2>&1)"
    case "$gov" in "go version $GO_VERSION darwin/arm64") ;; *) fail "the Go on this Mac is '$gov', not $GO_VERSION darwin/arm64 (it only downloads modules; the VPS builds with the linux toolchain below)";; esac
    echo "== the Go toolchain for the VPS"
    if ! curl -fsS --max-time 600 -o "$W/b/$GO_FILE" "${GODL_URL}${GO_FILE}"; then fail "could not download $GO_FILE"; fi
    if [ "$(size_of "$W/b/$GO_FILE")" != "$GO_SIZE" ]; then fail "$GO_FILE is $(size_of "$W/b/$GO_FILE") bytes, expected $GO_SIZE"; fi
    if ! [ "$(sum_of "$W/b/$GO_FILE")" = "$GO_SHA  -" ]; then fail "$GO_FILE does not hash to the pinned $GO_SHA"; fi
    if ! curl -fsS --max-time 60 -o "$W/godl.json" "${B0_GO_LIST_URL:-https://go.dev/dl/?mode=json&include=all}"; then fail "could not read go.dev's published list (second source)"; fi
    pub="$(jq -r --arg v "$GO_VERSION" --arg f "$GO_FILE" '.[] | select(.version == $v) | .files[] | select(.filename == $f) | "\(.sha256) \(.size)"' "$W/godl.json")"
    if ! [ "$pub" = "$GO_SHA $GO_SIZE" ]; then fail "go.dev's own list says '$pub' for $GO_FILE, not the pinned '$GO_SHA $GO_SIZE'"; fi
    echo "ok: $GO_FILE $GO_SIZE bytes, sha256 $GO_SHA (pinned; go.dev's list agrees)"
    echo "== zeo-rt's Runtime inputs (pinned to the sizes and sha256 of input-inventory-v3.json)"
    for f in $RT_FILES; do
      read -r want wsize <<EOF2
$(rt_pin "$f")
EOF2
      if [ ! -f "$RT_DIR/$f" ]; then fail "no $RT_DIR/$f"; fi
      if [ "$(size_of "$RT_DIR/$f")" != "$wsize" ]; then fail "$f is $(size_of "$RT_DIR/$f") bytes, expected $wsize"; fi
      if [ "$(sum_of "$RT_DIR/$f")" != "$want  -" ]; then fail "$f does not hash to the pinned $want"; fi
      cp "$RT_DIR/$f" "$W/b/$f"
      echo "ok: $f $wsize bytes $want"
    done
    echo "== the Messenger source bundle"
    repo="$MESSENGER_REPO"; commit="$MESSENGER_COMMIT"
    if [ ! -d "$repo/.git" ]; then fail "no git repository at $repo"; fi
    if [ "$(git -C "$repo" cat-file -t "$commit" 2>/dev/null)" != commit ]; then fail "$repo does not hold the commit $commit (git fetch it first)"; fi
    if ! git clone -q --no-hardlinks "$repo" "$W/clone-zeomessenger"; then fail "could not clone $repo"; fi
    if ! git -C "$W/clone-zeomessenger" checkout -q "$commit"; then fail "could not check out $commit"; fi
    if [ "$(git -C "$W/clone-zeomessenger" rev-parse HEAD)" != "$commit" ]; then fail "HEAD is not $commit"; fi
    if ! git -C "$W/clone-zeomessenger" branch -q build0; then fail "could not name the commit"; fi
    if ! git -C "$W/clone-zeomessenger" bundle create "$W/b/zeomessenger.bundle" build0 >/dev/null 2>&1; then fail "could not bundle zeomessenger"; fi
    echo "ok: zeomessenger $commit tree $(git -C "$W/clone-zeomessenger" rev-parse 'HEAD^{tree}')"
    echo "== the Messenger module cache (downloaded here by the toolchain's own go mod download)"
    mkdir "$W/modcache"
    if ! ( cd "$W/clone-zeomessenger" && GOMODCACHE="$W/modcache" GOFLAGS=-mod=readonly GOTOOLCHAIN=local GOTMPDIR="$W" go mod download ); then fail "go mod download failed"; fi
    if ! ( cd "$W" && COPYFILE_DISABLE=1 tar -cf b/ms-modcache.tar modcache ); then fail "could not pack the module cache"; fi
    echo "ok: module cache $(size_of "$W/b/ms-modcache.tar") bytes"
    ( cd "$W/b" && for f in "$GO_FILE" zeomessenger.bundle ms-modcache.tar $RT_FILES; do printf '%s  %s\n' "$(sum_of "$f" | cut -c1-64)" "$f"; done ) > "$W/b/SHA256SUMS"
    if ! ( cd "$W/b" && COPYFILE_DISABLE=1 tar -cf "$out/build0-bundle.tar" SHA256SUMS "$GO_FILE" zeomessenger.bundle ms-modcache.tar $RT_FILES ); then fail "could not write the bundle"; fi
    bsha="$(sum_of "$out/build0-bundle.tar" | cut -c1-64)"
    DONE=1
    echo "RESULT: PASS $out/build0-bundle.tar is $(size_of "$out/build0-bundle.tar") bytes, sha256 $bsha. Copy it to the VPS (README step 2) and type EXPECT_BUNDLE_SHA=$bsha there.";;
  check-result)
    if [ "$#" != 4 ]; then fail "usage: bash build0-prepare.sh check-result RESULT_TAR EXPECT_SHA256 RECEIVE_DIR"; fi
    tarf="$2"; want="$3"; rdir="$4"
    if [ ! -f "$tarf" ]; then fail "no such file: $tarf"; fi
    if [ -L "$tarf" ]; then fail "$tarf is a link"; fi
    if ! printf '%s' "$want" | grep -Eq '^[0-9a-f]{64}$'; then fail "EXPECT_SHA256 must be the 64-hex sha256 the VPS printed"; fi
    case "$rdir" in /*) ;; *) fail "RECEIVE_DIR must be an absolute path";; esac
    if [ -e "$rdir" ]; then fail "$rdir exists: the receiving folder must be NEW"; fi
    if [ -e "$rdir.RECEIPT.txt" ]; then fail "$rdir.RECEIPT.txt exists: nothing is overwritten"; fi
    if [ -e "$rdir.build0-result.tar" ]; then fail "$rdir.build0-result.tar exists: nothing is overwritten"; fi
    if [ "$(sum_of "$tarf")" != "$want  -" ]; then fail "the copied-back result does not hash to $want: the copy is damaged or changed; do NOT wipe the VPS yet"; fi
    mkdir -p "$rdir"
    if ! tar -xf "$tarf" -C "$rdir"; then fail "could not unpack the result"; fi
    if ! ( cd "$rdir" && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1 ); then fail "a file in the result does not match its SHA256SUMS (kept in $rdir; do NOT wipe)"; fi
    for r in 1 2; do
      zf="$rdir/zeo-run-$r"
      if [ ! -f "$zf" ]; then fail "the result has no zeo-run-$r (kept in $rdir; do NOT wipe)"; fi
      if [ "$(size_of "$zf")" != 38224515 ]; then fail "zeo-run-$r is $(size_of "$zf") bytes, not 38224515 (do NOT wipe)"; fi
      if [ "$(sum_of "$zf")" != "ed5f284fa03a86b3e36d813b8042b46697795b88d3144571d479b994ee69a46a  -" ]; then fail "zeo-run-$r does not hash to ed5f284f... (re-hashed here, not read from the report; do NOT wipe)"; fi
    done
    tr_="$rdir/rt-logs/native-conformance-transcript.stdout"
    if [ ! -f "$tr_" ]; then fail "no native conformance transcript in the result (do NOT wipe)"; fi
    if [ "$(size_of "$tr_")" != 6707 ]; then fail "the transcript is $(size_of "$tr_") bytes, not 6707 (do NOT wipe)"; fi
    if [ "$(sum_of "$tr_")" != "8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84  -" ]; then fail "the transcript does not hash to the golden 8bd1ae08... (do NOT wipe)"; fi
    if [ ! -f "$rdir/runtime-build0-result.json" ]; then fail "no runtime-build0-result.json: FAILED (do NOT wipe)"; fi
    echo "ok: both binaries (38224515 B) = ed5f284f and the transcript (6707 B) = 8bd1ae08, re-hashed on this Mac; the result json is $(sum_of "$rdir/runtime-build0-result.json" | cut -c1-64)"
    os="$rdir/outer-status.txt"
    if [ ! -f "$os" ]; then fail "no outer-status.txt in the result: no attestation (do NOT wipe)"; fi
    if ! grep -qx 'OUTER_STATUS=ATTESTABLE' "$os"; then fail "the result's outer status is not ATTESTABLE: diagnostics only, NO ATTESTATION, NO WIPE ($(grep -m1 '^OUTER_STATUS' "$os"))"; fi
    for rq in cd-actuator-v1 cd-runner-v1 linux-release-v1; do
      if ! grep -qx "REQUIRED $rq exit=0" "$os"; then fail "the REQUIRED test $rq did not exit 0 in the result (do NOT wipe)"; fi
    done
    if ! grep -qx 'RUNTIME_STATE=BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED' "$os"; then fail "the outer status does not carry the complete Runtime state (do NOT wipe)"; fi
    if ! grep -qx 'WORKER_EXIT=0' "$os"; then fail "the Runtime worker did not exit 0 (do NOT wipe)"; fi
    if ! jq -e '.state == "BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED" and .native_conformance.byte_equal == true and .native_conformance.sections == 18' "$rdir/runtime-build0-result.json" >/dev/null 2>&1; then fail "runtime-build0-result.json is malformed or does not say complete, byte_equal and 18 sections (do NOT wipe)"; fi
    if ! jsha="$(sum_of "$rdir/runtime-build0-result.json")"; then fail "could not hash the result json"; fi
    jsha="${jsha%% *}"
    if ! sums="$(cat "$rdir/SHA256SUMS")"; then fail "could not read SHA256SUMS for the receipt"; fi
    if ! nowutc="$(date -u +%Y-%m-%dT%H:%M:%SZ)"; then fail "could not read the clock"; fi
    if ! cp "$tarf" "$rdir.build0-result.tar"; then fail "could not keep the result tar (do NOT wipe)"; fi
    rcpt="BUILD0 receipt, $nowutc, on $(hostname)
ALL predicates passed before this receipt was written: tar sha256, every SHA256SUMS line, outer status ATTESTABLE with both REQUIRED tests exit 0, the Runtime json valid and complete, both zeo binaries (38224515 B, ed5f284f...), the transcript (6707 B, 8bd1ae08...)
result tar sha256 (typed from the VPS, verified here): $want
result tar bytes: $(size_of "$tarf")
runtime-build0-result.json sha256: $jsha
receiving folder: $rdir
every file below matched its SHA256SUMS line:
$sums
END OF RECEIPT"
    if ! printf '%s\n' "$rcpt" > "$rdir.RECEIPT.txt"; then fail "HOLD: the receipt could not be written; do NOT wipe"; fi
    if ! sync; then fail "HOLD: the flush (sync) of the received files, the tar and the receipt failed; do NOT wipe"; fi
    if ! sync; then fail "HOLD: the second flush failed; do NOT wipe"; fi
    if ! back="$(cat "$rdir.RECEIPT.txt")"; then fail "HOLD: the receipt could not be read back; do NOT wipe"; fi
    if [ "$back" != "$rcpt" ]; then fail "HOLD: the receipt on disk is not the complete expected text; do NOT wipe"; fi
    if [ "$(sum_of "$rdir.build0-result.tar")" != "$want  -" ]; then fail "HOLD: the kept copy of the result tar does not hash to $want after the flush; do NOT wipe"; fi
    echo "== the result is intact. Runtime result:"
    jq -r '[.state, ((.builds // []) | map(.sha256) | join(" ")), (.native_conformance.byte_equal | tostring), (.native_conformance.sections | tostring), (.error // "no error")] | join(" | ")' "$rdir/runtime-build0-result.json" 2>/dev/null
    echo "== summary the VPS wrote"
    cat "$rdir/SUMMARY.txt" 2>/dev/null
    DONE=1
    echo "RESULT: PASS the result $want is intact on this Mac in the NEW folder $rdir (durable receipt: $rdir.RECEIPT.txt, files flushed). Then wipe the VPS with build0-wipe.sh, typing EXPECT_OUT_SHA=$want";;
  *) fail "usage: bash build0-prepare.sh prepare OUTDIR | check-result RESULT_TAR EXPECT_SHA256 RECEIVE_DIR";;
esac
ZMSG_PACKET_EOF
if [ "$(shasum -a 256 < "$d/build0-prepare.sh")" = "9c52438a411fa21cc72fb31e335571cd6420026e9b553a95fc401e08989db88e  -" ]; then
  bash "$d/build0-prepare.sh" prepare OUTDIR
else
  echo "RESULT: FAIL build0-a: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BUILD0-B. Build and attest on the VPS (root shell on the VPS)

Type the two settings in front of the run line yourself.

```
d=$(mktemp -d)
cat > "$d/build0-build.sh" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# BUILD0, part 2 (the target VPS, as root; attended; run from the operator's iMac through the Mac mini jump, key K1).
# sow: ZEO-RT-SOW-707 / zeo-rt-SOW-734 / ZEOCOUNCIL-SOW-002 (the operator's decision: build and attest the Linux binaries ON the target VPS, then wipe).
#   EXPECT_HOST=<the VPS hostname> EXPECT_BUNDLE_SHA=<64 hex from build0-prepare.sh> bash build0-build.sh
# In order: refuse unless this is the exact target (Ubuntu 26.04 arm64, the expected host name, NOT live: nothing on 7743, no /srv/zmsg, no zmsgd unit,
# no earlier build0, 12 GiB free); take a BASELINE (users, groups, listening ports, network interfaces, running services, packages, sudoers.d, cron);
# verify the bundle (pipe-free sha256), then every file in it against SHA256SUMS and against the pins here; install ONLY the OS packages listed; stage the
# pinned Linux Go toolchain root-owned and read its go binary against zeo-rt's pin; stage the inputs root-owned and read-only; create the throwaway user
# build0 (locked, no key, no sudo); run, each as build0 inside its OWN transient systemd unit with NO network (PrivateNetwork), 2 CPUs, 85% of memory,
# a task cap and a deadline (worker 4500 s, the rest 3600 s): (1) a probe that proves those limits from inside; (2) zeo-rt's reviewed worker v3 (two native builds of zeo at
# 8addbd09 that must equal ed5f284f and each other, go mod verify, build info, the original 18-step conformance in --golden capture mode compared byte for
# byte with the immutable golden); (3) the Messenger part (the release tar built twice from af30df2 with that zeo, then the repository's own tests). After
# each unit root checks that NO process of the build uid remains (any left means HOLD: it kills nothing). It writes /root/build0/out and packs
# /root/build0/build0-result.tar and prints its sha256. It starts NO service, opens NO port, holds NO key or token, and fetches only OS packages (apt).
# Nothing is wiped here: copy the result back, check it on the Mac mini, then run build0-wipe.sh.
# No double bar appears in this file; every hash check compares exact bytes with no pipe.
STEP="build0"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
LC_ALL=C; export LC_ALL
fail() { REASON="$1"; exit 1; }
sum_of() { sha256sum < "$1"; }
# ---- the pins (change only by a new reviewed packet)
GO_FILE="go1.27.0.linux-arm64.tar.gz"
GO_SHA="51798d2c42d0e1c6ed7fd9f48728b4193abac9e8aad6dbac2fe96a81f5909bda"
GOBIN_SHA="b51e8499a917e56a0b290e2ab3ba96f11715dc47ad9739d307e03708e630343a"
EXPECTED_WRITER="ed5f284fa03a86b3e36d813b8042b46697795b88d3144571d479b994ee69a46a"
MESSENGER_COMMIT="af30df26b2253b21dc8bbf23585b1000074a3e77"
WORKER="runtime-build0-worker-v3.py"
RT_FILES="runtime-build0-worker-v3.py input-inventory-v3.json linux-go-official-pins.json source.bundle runtime-module-download-seed.tar module-seed-manifest.json relay-conformance-v2.sh relay-conformance-golden-v2.txt"
rt_pin() { case "$1" in
  runtime-build0-worker-v3.py) echo "d0f76308fa6c536edcd46513e370050677abb23be6273e78c7596338bbbb0ec6";;
  input-inventory-v3.json) echo "107a33ae5b61cb465ad1e482f1af30160abc85fdf8b3bbb7dcb9bda964040896";;
  linux-go-official-pins.json) echo "4cb74b1a0cf4206331fead386e3ece4bf90429b749feffc8529af8df0cb3f78a";;
  source.bundle) echo "7bd34407047502410d8e766cbcbc254ee6eff9edf9a7a6cc97b39a5b8ad88e88";;
  runtime-module-download-seed.tar) echo "dabb5d6a45b086813f619567d3e58e2208b478825e1304d7976945a6f57869a4";;
  module-seed-manifest.json) echo "df965284b0dbf851811b33cc5c308e82bd135a35ac6cce918e77ee41243d2020";;
  relay-conformance-v2.sh) echo "d6186a458eb974848b47f63d997a5cea929620dac8612653b9cd8075bb360e3b";;
  relay-conformance-golden-v2.txt) echo "8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84";;
esac; }
GO_ENTRIES=17350
GOLDEN_SHA="8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84"

# perl provides shasum and file provides file(1), both used by deploy/linux-release.sh; git, jq, python3 are what the worker needs
WANT_PKGS="git jq file perl python3 util-linux coreutils findutils sed mawk tar gzip bash"
PY=/usr/bin/python3; SYSNET=/sys/class/net
# ---- the exact paths this packet creates (the wipe removes exactly these and nothing else)
B0=/root/build0; BUNDLE=$B0/build0-bundle.tar; U=build0; H=/home/build0
RTIN=/opt/build0-rt-inputs; MSIN=/opt/build0-ms-inputs; GOSTAGE=/opt/build0-go; GO_ROOT=/opt/build0-go/go
RTW=$H/work-rt; MSW=$H/work-ms; TELE=$H/.config/go/telemetry/mode
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root"; fi
if [ "$(uname -s)" != Linux ]; then fail "this runs on the VPS (Linux)"; fi
if [ "$(uname -m)" != aarch64 ]; then fail "this is $(uname -m), the target is aarch64"; fi
. /etc/os-release
if [ "${ID:-}" != ubuntu ]; then fail "this is ${ID:-?}, the target is ubuntu"; fi
if [ "${VERSION_ID:-}" != 26.04 ]; then fail "this is Ubuntu ${VERSION_ID:-?}, the target is 26.04"; fi
want="${EXPECT_HOST:-}"
if [ -z "$want" ]; then fail "EXPECT_HOST is not set"; fi
if [ "$(hostname)" != "$want" ]; then fail "this machine is called $(hostname), not $want"; fi
bsha="${EXPECT_BUNDLE_SHA:-}"
if ! printf '%s' "$bsha" | grep -Eq '^[0-9a-f]{64}$'; then fail "EXPECT_BUNDLE_SHA must be the 64-hex sha256 build0-prepare.sh printed"; fi
if [ ! -f "$BUNDLE" ]; then fail "no $BUNDLE: copy the bundle there first (README step 2)"; fi
if [ -e /srv/zmsg ]; then fail "/srv/zmsg exists: this server is not the clean, not-live target"; fi
if systemctl list-unit-files 2>/dev/null | grep -q '^zmsgd'; then fail "a zmsgd unit exists: this server is not the clean, not-live target"; fi
if [ -n "$(ss -ltnH 'sport = :7743' 2>/dev/null)" ]; then fail "something listens on 7743: this server is live"; fi
if id "$U" >/dev/null 2>&1; then fail "the user $U already exists: an earlier BUILD0 was not wiped; run build0-wipe.sh first"; fi
for d in "$H" "$RTIN" "$MSIN" "$GOSTAGE"; do
  if [ -e "$d" ]; then fail "$d exists: an earlier BUILD0 was not wiped"; fi
done
if [ -e "$B0/baseline" ]; then fail "$B0/baseline exists: an earlier BUILD0 was not wiped"; fi
avail="$(df -Pk /home | awk 'NR==2 {print $4}')"
if [ "$avail" -lt 12582912 ]; then fail "less than 12 GiB free under /home ($avail KB): the declared scratch for both isolated caches"; fi
memkb="$(awk '/MemTotal/ {print $2}' /proc/meminfo)"
MEMMAX=$((memkb * 1024 / 100 * 85))
echo "target: $PRETTY_NAME / $(uname -m) / host $(hostname) / $(nproc) cpus / $((memkb / 1024)) MB / kernel $(uname -r) / free under /home $((avail / 1024)) MB"
STAGE="baseline"
mkdir -p "$B0/baseline" "$B0/out"; chmod 700 "$B0"
getent passwd | sort > "$B0/baseline/passwd"
getent group | sort > "$B0/baseline/group"
cp -p /etc/shadow "$B0/baseline/shadow"
for f in subuid subgid; do
  if [ -f "/etc/$f" ]; then cp -p "/etc/$f" "$B0/baseline/$f"; else : > "$B0/baseline/$f"; fi
done
ss -ltnuH 2>/dev/null | awk '{print $1, $5}' | sort > "$B0/baseline/listening"
ls "$SYSNET" 2>/dev/null | sort > "$B0/baseline/interfaces"
dpkg-query -W -f='${Package}\n' | sort > "$B0/baseline/packages"
ls -A /etc/sudoers.d 2>/dev/null | sort > "$B0/baseline/sudoers.d"
systemctl list-units --type=service --state=running --no-legend 2>/dev/null | awk '{print $1}' | sort > "$B0/baseline/services"
ls -A /etc/cron.d /var/spool/cron/crontabs 2>/dev/null | sort > "$B0/baseline/cron"
STAGE="the bundle"
if [ "$(sum_of "$BUNDLE")" != "$bsha  -" ]; then fail "the bundle does not hash to $bsha: it was damaged or changed in the copy; nothing was unpacked"; fi
mkdir -p "$B0/in"
tar -tf "$BUNDLE" > "$B0/in.list"
expect_list="SHA256SUMS $GO_FILE zeomessenger.bundle ms-modcache.tar $RT_FILES"
if [ "$(sort "$B0/in.list" | tr '\n' ' ')" != "$(printf '%s\n' $expect_list | sort | tr '\n' ' ')" ]; then fail "the bundle does not hold exactly: $expect_list"; fi
tar -xf "$BUNDLE" -C "$B0/in"
for f in $expect_list; do
  if [ "$f" = SHA256SUMS ]; then continue; fi
  line="$(grep -F "  $f" "$B0/in/SHA256SUMS" | head -n 1)"
  w="${line%% *}"
  if ! printf '%s' "$w" | grep -Eq '^[0-9a-f]{64}$'; then fail "SHA256SUMS has no line for $f"; fi
  if [ "$(sum_of "$B0/in/$f")" != "$w  -" ]; then fail "$f does not match its line in SHA256SUMS"; fi
done
if [ "$(sum_of "$B0/in/$GO_FILE")" != "$GO_SHA  -" ]; then fail "the Go toolchain is not the pinned $GO_SHA"; fi
for f in $RT_FILES; do
  if [ "$(sum_of "$B0/in/$f")" != "$(rt_pin "$f")  -" ]; then fail "$f is not the file zeo-rt pinned"; fi
done
: > "$B0/pins.sha256"
for f in $RT_FILES; do printf '%s  %s\n' "$(rt_pin "$f")" "$B0/in/$f" >> "$B0/pins.sha256"; done
printf '%s  %s\n' "$GO_SHA" "$B0/in/$GO_FILE" >> "$B0/pins.sha256"
if ! sha256sum -c "$B0/pins.sha256" > "$B0/pins-check.txt" 2>&1; then cat "$B0/pins-check.txt"; fail "sha256sum -c of the pinned list failed"; fi
echo "ok: bundle $bsha; the Go toolchain and zeo-rt's eight inputs (worker v3, inventory v3 and the rest) pass sha256sum -c against the pinned list"
STAGE="os packages"
missing=""
for pk in $WANT_PKGS; do
  if ! dpkg-query -W -f='${Status}' "$pk" 2>/dev/null | grep -q 'install ok installed'; then missing="$missing $pk"; fi
done
export DEBIAN_FRONTEND=noninteractive
if [ -n "$missing" ]; then
  apt-get update -qq > "$B0/apt-update.log" 2>&1
  if ! apt-get install -y -qq --no-install-recommends $missing > "$B0/apt-install.log" 2>&1; then tail -n 5 "$B0/apt-install.log"; fail "apt could not install:$missing"; fi
fi
dpkg-query -W -f='${Package}\n' | sort > "$B0/after-packages"
comm -13 "$B0/baseline/packages" "$B0/after-packages" > "$B0/baseline/packages-added"
echo "ok: already present: $(printf '%s\n' $WANT_PKGS | wc -l | tr -d ' ') wanted, installed now (the wipe removes exactly these $(wc -l < "$B0/baseline/packages-added" | tr -d ' ')): $(tr '\n' ' ' < "$B0/baseline/packages-added" | cut -c1-300)"
STAGE="package trust closure"
: > "$B0/closure.seed"
for exe in /usr/bin/jq /usr/bin/git /bin/bash /usr/bin/python3 /usr/bin/sed /usr/bin/find /usr/bin/sha256sum /usr/bin/awk; do
  real="$(readlink -f "$exe")"
  dpkg-query -S "$real" 2>/dev/null | head -n 1 | cut -d: -f1 >> "$B0/closure.seed"
done
sort -u "$B0/closure.seed" > "$B0/closure.pkgs.seed"
: > "$B0/out/tool-links.txt"
for exe in /usr/bin/jq /usr/bin/git /bin/bash /usr/bin/python3 /usr/bin/sed /usr/bin/find /usr/bin/sha256sum /usr/bin/awk; do
  echo "$exe -> $(readlink -f "$exe")" >> "$B0/out/tool-links.txt"
done
if [ "$(grep -c . "$B0/closure.seed")" != 8 ]; then fail "dpkg-query -S found a package for only $(grep -c . "$B0/closure.seed") of the 8 tools (a tool would silently drop out of the trust closure)"; fi
apt-cache depends --recurse --no-recommends --no-suggests --no-conflicts --no-breaks --no-replaces --no-enhances $(cat "$B0/closure.pkgs.seed") 2>/dev/null | grep -v '^ ' | grep -v '^<' | sort -u > "$B0/closure.all"
: > "$B0/out-closure.txt"
for pk in $(cat "$B0/closure.all"); do
  if dpkg-query -W -f='${Status}' "$pk" 2>/dev/null | grep -q 'install ok installed'; then dpkg-query -W -f='${Package} ${Version} ${Architecture}\n' "$pk" >> "$B0/out-closure.txt"; fi
done
dpkg --verify $(cut -d' ' -f1 "$B0/out-closure.txt") > "$B0/dpkg-verify.txt" 2>&1
grep -v ' c ' "$B0/dpkg-verify.txt" > "$B0/dpkg-verify.nonconf.txt"
if [ -s "$B0/dpkg-verify.nonconf.txt" ]; then head -n 5 "$B0/dpkg-verify.nonconf.txt"; fail "dpkg --verify found modified package files in the trust closure of jq, git, bash, python3, coreutils tools ($(wc -l < "$B0/dpkg-verify.nonconf.txt" | tr -d ' ') lines); nothing was run"; fi
echo "ok: the trust closure ($(wc -l < "$B0/out-closure.txt" | tr -d ' ') installed packages with versions recorded) verifies clean with dpkg --verify"
JQ_SHA="$(sum_of /usr/bin/jq)"; JQ_SHA="${JQ_SHA%% *}"
STAGE="the Go toolchain (root-owned)"
mkdir -p "$GOSTAGE"
tar -xzf "$B0/in/$GO_FILE" -C "$GOSTAGE" --no-same-owner
chown -R root:root "$GOSTAGE"; chmod -R go-w "$GOSTAGE"
if [ "$(sum_of "$GO_ROOT/bin/go")" != "$GOBIN_SHA  -" ]; then fail "the extracted go/bin/go is not zeo-rt's pinned $GOBIN_SHA"; fi
n_ent="$(find "$GOSTAGE" -mindepth 1 | wc -l | tr -d ' ')"
if [ "$n_ent" != "$GO_ENTRIES" ]; then fail "the extracted Go tree has $n_ent entries, the official archive has $GO_ENTRIES"; fi
if [ -n "$(find "$GOSTAGE" ! -type f ! -type d 2>/dev/null)" ]; then fail "the Go tree holds a link or special object"; fi
if [ -n "$(find "$GOSTAGE" \( ! -user root -o -perm /022 \) 2>/dev/null)" ]; then fail "the Go tree is not root-owned and non-writable"; fi
echo "ok: GOROOT root-extracted, $n_ent entries, only files and directories, root-owned, not group or other writable; go/bin/go = $GOBIN_SHA"
STAGE="the inputs (root-owned, read-only)"
install -d -m 0755 "$RTIN" "$MSIN"
for f in $RT_FILES; do install -m 0644 "$B0/in/$f" "$RTIN/$f"; done
install -m 0644 "$B0/in/zeomessenger.bundle" "$B0/in/ms-modcache.tar" "$MSIN/"
: > "$B0/staged.sha256"
for f in $RT_FILES; do printf '%s  %s\n' "$(rt_pin "$f")" "$RTIN/$f" >> "$B0/staged.sha256"; done
if ! sha256sum -c "$B0/staged.sha256" > "$B0/staged-check.txt" 2>&1; then cat "$B0/staged-check.txt"; fail "the staged Runtime inputs on the target fail sha256sum -c"; fi
if [ -n "$(find "$RTIN" "$MSIN" \( ! -type f ! -type d \) -o ! -user root -o -perm /022 2>/dev/null)" ]; then fail "the staged input trees are not plain root-owned non-writable files"; fi
for d in /opt /; do
  if [ -n "$(find "$d" -maxdepth 0 \( ! -user root -o -perm /022 \))" ]; then fail "$d is not root-owned and non-writable by others (ancestry of the input and Go trees)"; fi
done
echo "ok: Runtime inputs staged root-owned and re-checked with sha256sum -c on the target (worker v3 and inventory v3 included)"
STAGE="the build user"
if ! useradd --create-home --home-dir "$H" --shell /bin/bash --user-group "$U"; then fail "useradd failed"; fi
if ! passwd -l "$U" >/dev/null 2>&1; then fail "could not lock the password of $U"; fi
chmod 700 "$H"
uid="$(id -u "$U")"
if ! printf '%s' "$uid" | grep -Eq '^[0-9]+$'; then fail "could not read the uid of $U"; fi
if [ "$uid" = 0 ]; then fail "the build user has uid 0"; fi
printf '%s\n' "$uid" > "$B0/baseline/build-uid"
if [ "$(id -G "$U")" != "$(id -g "$U")" ]; then fail "the build user has supplementary groups: $(id -G "$U")"; fi
if [ "$(id -g "$U")" != "$uid" ]; then echo "note: the private group id $(id -g "$U") differs from the uid $uid"; fi
if [ -e "$H/.ssh" ]; then fail "$H/.ssh exists: the build user must have no key"; fi
if [ -n "$(find "$H" -maxdepth 2 \( -name 'authorized_keys*' -o -name 'id_*' \) 2>/dev/null)" ]; then fail "the build user has an ssh key file"; fi
if sudo -n -l -U "$U" 2>/dev/null | grep -q 'may run'; then fail "the build user has sudo rights"; fi
if [ -e "/etc/sudoers.d/$U" ]; then fail "a sudoers file for $U exists"; fi
if [ -e "/var/lib/systemd/linger/$U" ]; then fail "linger is enabled for $U"; fi
for f in "/var/spool/cron/crontabs/$U" "/var/spool/cron/atjobs/$U" "/var/mail/$U"; do
  if [ -e "$f" ]; then fail "$f exists for the new user"; fi
done
getent passwd | sort > "$B0/after-user-passwd"; getent group | sort > "$B0/after-user-group"
cp -p /etc/shadow "$B0/after-user-shadow"
for f in subuid subgid; do
  if [ -f "/etc/$f" ]; then cp -p "/etc/$f" "$B0/after-user-$f"; else : > "$B0/after-user-$f"; fi
done
{
  echo "account delta (semantic; shadow bytes are never returned):"
  echo "passwd: $(diff "$B0/baseline/passwd" "$B0/after-user-passwd" | grep -c '^>') line(s) added, $(diff "$B0/baseline/passwd" "$B0/after-user-passwd" | grep -c '^<') removed"
  echo "group: $(diff "$B0/baseline/group" "$B0/after-user-group" | grep -c '^>') line(s) added"
  echo "shadow: $(diff "$B0/baseline/shadow" "$B0/after-user-shadow" | grep -c '^>') line(s) added (locked password: $(grep -c "^$U:!" "$B0/after-user-shadow"))"
  echo "subuid: $(diff "$B0/baseline/subuid" "$B0/after-user-subuid" | grep -c '^>') line(s) added; subgid: $(diff "$B0/baseline/subgid" "$B0/after-user-subgid" | grep -c '^>') line(s) added (the wipe must restore both)"
} > "$B0/out/account-delta.txt"
cat "$B0/out/account-delta.txt"
id "$U"
STAGE="telemetry off (before any Go)"
install -d -o "$U" -g "$U" -m 0700 "$H/.config" "$H/.config/go" "$H/.config/go/telemetry"
printf 'off' > "$TELE"
chown root:root "$TELE"; chmod 0444 "$TELE"
if [ "$(wc -c < "$TELE" | tr -d ' ')" != 3 ]; then fail "the telemetry mode file is not exactly three bytes"; fi
# one isolated run: its own transient unit, as build0, no environment wrapper (the unit's own environment only)
# PrivateNetwork and IPAddressDeny=any (no IPv4, IPv6 or loopback traffic), privileged AF_UNIX sockets made inaccessible, 2 CPUs, 85% of memory, task cap
ISO_MAX=3600
run_iso() {
  label="$1"; shift
  systemd-run --quiet --wait --collect --pipe --unit="build0-$label" --uid="$U" --gid="$U" --working-directory="$H" \
    -p PrivateNetwork=yes -p IPAddressDeny=any -p CPUQuota=200% -p MemoryMax="$MEMMAX" -p TasksMax=2048 -p RuntimeMaxSec="$ISO_MAX" -p NoNewPrivileges=yes -p LimitCORE=0 \
    -p PrivateTmp=yes -p PrivateDevices=yes -p ProtectSystem=strict -p ReadWritePaths="$H" -p ProtectProc=invisible -p CapabilityBoundingSet= -p RestrictSUIDSGID=yes \
    -p InaccessiblePaths="-/run/tailscale -/var/run/tailscale -/run/docker.sock -/var/run/docker.sock -/run/containerd -/run/dbus -/var/run/dbus -/run/snapd.socket -/run/snapd-snap.socket -/run/systemd/resolve -/run/user" \
    -- "$@" < /dev/null
}
quiet() {
  if [ -n "$(pgrep -u "$uid" 2>/dev/null)" ]; then fail "HOLD: processes of $U remain after $1 (nothing was killed; look before anything else)"; fi
  st="$(systemctl is-active "build0-$1" 2>/dev/null)"
  if [ "$st" = active ]; then fail "HOLD: the unit build0-$1 is still active"; fi
}
STAGE="isolation probe"
cat > "$MSIN/probe.py" <<'B0_PROBE_EOF'
import os, socket
print("ifaces:", ",".join(sorted(os.listdir("/sys/class/net"))))
s = socket.socket()
s.settimeout(3)
try:
    s.connect(("1.1.1.1", 53))
    print("connect: REACHED")
except OSError as e:
    print("connect: refused", type(e).__name__, e.errno)
for path in ["/run/tailscale/tailscaled.sock", "/run/docker.sock", "/run/dbus/system_bus_socket", "/run/snapd.socket", "/run/systemd/resolve/io.systemd.Resolve"]:
    u = socket.socket(socket.AF_UNIX)
    try:
        u.connect(path)
        print("unix:", path, "REACHED")
    except OSError as e:
        print("unix:", path, "refused", type(e).__name__)
print("uid:", os.getuid(), "home:", os.environ.get("HOME", "?"))
for line in open("/proc/self/status"):
    if line.startswith("NoNewPrivs") or line.startswith("Groups"):
        print(line.strip())
cg = open("/proc/self/cgroup").read().strip().split(":")[-1]
print("cgroup:", cg)
for name in ["memory.max", "cpu.max", "pids.max"]:
    try:
        print(name + ":", open("/sys/fs/cgroup" + cg + "/" + name).read().strip())
    except OSError as e:
        print(name + ": unreadable", type(e).__name__)
print("telemetry:", open(os.environ["HOME"] + "/.config/go/telemetry/mode", "rb").read())
B0_PROBE_EOF
chmod 0644 "$MSIN/probe.py"
run_iso probe "$PY" -I -S -B "$MSIN/probe.py" > "$B0/out/isolation-probe.txt" 2>&1
cat "$B0/out/isolation-probe.txt"
if ! grep -qx 'ifaces: lo' "$B0/out/isolation-probe.txt"; then fail "the isolated unit has network interfaces other than lo"; fi
if ! grep -Eq '^connect: refused [A-Za-z]+ 101$' "$B0/out/isolation-probe.txt"; then fail "the isolated unit's connect was not refused with ENETUNREACH (a timeout or another error is not proof of no network)"; fi
if grep -q '^unix: .* REACHED' "$B0/out/isolation-probe.txt"; then fail "the isolated unit reached a privileged unix socket"; fi
if ! grep -q "^uid: $uid home: $H\$" "$B0/out/isolation-probe.txt"; then fail "the isolated unit does not run as $U with its real HOME"; fi
if ! grep -qx 'NoNewPrivs:	1' "$B0/out/isolation-probe.txt"; then fail "the isolated unit does not have NoNewPrivs"; fi
if ! grep -q "^memory.max: $MEMMAX\$" "$B0/out/isolation-probe.txt"; then fail "the unit's memory.max is not the ${MEMMAX} the packet set"; fi
if ! grep -q "^telemetry: b'off'\$" "$B0/out/isolation-probe.txt"; then fail "the telemetry mode is not off inside the unit"; fi
quiet probe
rm -f "$MSIN/probe.py"
STAGE="zeo-rt's worker (two native builds, conformance)"
ISO_MAX=4500
run_iso rt "$PY" -I -S -B "$RTIN/$WORKER" "$RTW" "$RTIN" "$GO_ROOT" "$GOBIN_SHA" "$JQ_SHA" > "$B0/out/runtime-worker.stdout" 2>&1
rtrc=$?
ISO_MAX=3600
echo "the Runtime worker exited $rtrc"
quiet rt
mkdir -p "$B0/out/rt-logs"
for lp in "$RTW/logs" "$RTW/run-1/out" "$RTW/run-2/out" "$RTW/runtime-build0-result.json"; do
  if [ -e "$lp" ] && [ -n "$(find "$lp" -type l 2>/dev/null)" ]; then fail "a symbolic link under $lp; refusing to copy anything as root"; fi
done
if [ -d "$RTW/logs" ]; then
  if [ -n "$(find "$RTW/logs" ! -type f ! -type d)" ]; then fail "the worker's logs hold a link or special object; refusing to copy as root"; fi
  find "$RTW/logs" -maxdepth 1 -type f -exec cp {} "$B0/out/rt-logs/" \;
fi
if [ -f "$RTW/runtime-build0-result.json" ]; then
  if [ -L "$RTW/runtime-build0-result.json" ]; then fail "the result json is a link"; fi
  cp "$RTW/runtime-build0-result.json" "$B0/out/runtime-build0-result.json"
fi
if [ "$rtrc" != 0 ]; then fail "the Runtime worker failed (exit $rtrc); its logs are in $B0/out and nothing was wiped"; fi
if [ ! -f "$B0/out/runtime-build0-result.json" ]; then fail "FAILED/UNKNOWN: the Runtime result json is missing"; fi
R="$B0/out/runtime-build0-result.json"
st_runtime=BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED
if ! grep -q '"state": "BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED"' "$R"; then fail "the Runtime result does not say BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED"; fi
for r in 1 2; do
  f="$RTW/run-$r/out/zeo-linux-arm64"
  if [ -L "$f" ]; then fail "run-$r binary is a link"; fi
  if [ "$(wc -c < "$f" | tr -d ' ')" != 38224515 ]; then fail "root: run-$r zeo is not 38224515 bytes"; fi
  zr="$(sum_of "$f")"
  if [ "$zr" != "$EXPECTED_WRITER  -" ]; then fail "root re-hash: run-$r zeo is ${zr%% *}, not $EXPECTED_WRITER"; fi
  cp "$f" "$B0/out/zeo-run-$r"
done
tf="$B0/out/rt-logs/native-conformance-transcript.stdout"
if [ ! -f "$tf" ]; then fail "no native conformance transcript"; fi
if [ "$(sum_of "$tf")" != "$GOLDEN_SHA  -" ]; then fail "root re-hash: the transcript is not byte-equal to the golden $GOLDEN_SHA"; fi
if ! grep -q '"byte_equal": true' "$R"; then fail "the worker's own report does not say byte_equal"; fi
if ! grep -q '"sections": 18' "$R"; then fail "the native transcript does not have 18 sections"; fi
echo "ok: root re-hashed both native zeo builds (38224515 B, $EXPECTED_WRITER) and the transcript ($GOLDEN_SHA); the worker's own report agrees"
STAGE="the Messenger part"
install -m 0755 "$B0/out/zeo-run-1" "$MSIN/zeo-linux-arm64"
cat > "$MSIN/ms-inner.sh" <<'B0_INNER_EOF'
#!/bin/bash
# runs as build0 inside its own no-network unit: bash ms-inner.sh MODE INPUT_ROOT WORK_ROOT GO_ROOT COMMIT   (MODE release or tests)
set -u
MODE="$1"; MSIN="$2"; W="$3"; GO_ROOT="$4"; COMMIT="$5"
umask 077
export TMPDIR="$W/tmp" GOROOT="$GO_ROOT" GOPATH="$W/gopath" GOMODCACHE="$W/modcache" GOFLAGS=-mod=readonly GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local GOENV=off CGO_ENABLED=0
export PATH="$GO_ROOT/bin:/usr/bin:/bin"
if [ "$(cat "$HOME/.config/go/telemetry/mode")" != off ]; then echo "FAIL telemetry mode is not off"; exit 1; fi
if [ "$MODE" = release ]; then
  mkdir "$W" "$W/out" "$W/tmp" "$W/gopath"
  tar -xf "$MSIN/ms-modcache.tar" -C "$W"
  git clone -q "$MSIN/zeomessenger.bundle" "$W/src"
  git -C "$W/src" checkout -q "$COMMIT"
  if [ "$(git -C "$W/src" rev-parse HEAD)" != "$COMMIT" ]; then echo "FAIL zeomessenger is not at $COMMIT"; exit 1; fi
  if [ -n "$(git -C "$W/src" status --porcelain)" ]; then echo "FAIL zeomessenger has changes after checkout"; exit 1; fi
  echo "zeomessenger $COMMIT tree $(git -C "$W/src" rev-parse 'HEAD^{tree}')"
  if ! ( cd "$W/src" && go mod verify ) > "$W/out/go-mod-verify.log" 2>&1; then echo "FAIL go mod verify"; tail -n 3 "$W/out/go-mod-verify.log"; exit 1; fi
  echo "go mod verify: $(tail -n 1 "$W/out/go-mod-verify.log")"
  for n in 1 2; do
    GOCACHE="$W/gocache$n" ZMSG_RELEASE_VERSION=0.0.1 bash "$W/src/deploy/linux-release.sh" --zeo "$MSIN/zeo-linux-arm64" --out "$W/out/release$n" > "$W/out/release-build-$n.log" 2>&1
    rc=$?
    echo "release build $n: exit $rc"
    if [ "$rc" != 0 ]; then tail -n 5 "$W/out/release-build-$n.log"; exit 1; fi
  done
  t1="$(ls "$W"/out/release1/release-*.tar)"; t2="$(ls "$W"/out/release2/release-*.tar)"
  h1="$(sha256sum < "$t1")"; h2="$(sha256sum < "$t2")"
  if [ "$h1" != "$h2" ]; then echo "FAIL two release builds differ: ${h1%% *} and ${h2%% *}"; exit 1; fi
  echo "release tar $(basename "$t1") built twice with empty caches, identical: ${h1%% *}"
  exit 0
fi
gate=""; info=""
for t in cd-actuator-v1 cd-runner-v1 linux-release-v1 backup-server-v1 vault-v1; do
  ( cd "$W/src" && GOCACHE="$W/gocache-t" ZMAIL_ZEO="$MSIN/zeo-linux-arm64" timeout 600 bash "tests/$t.sh" ) > "$W/out/test-$t.log" 2>&1 < /dev/null
  rc=$?
  case "$t" in cd-actuator-v1|cd-runner-v1|linux-release-v1) kind=REQUIRED; echo "$t $rc" >> "$W/out/tests-required-exit.txt";; *) kind=informational;; esac
  echo "test $t ($kind): exit $rc: $(grep -E 'passed' "$W/out/test-$t.log" | tail -n 1 | cut -c1-100)"
  if [ "$rc" != 0 ]; then
    if [ "$kind" = REQUIRED ]; then gate="$gate $t"; else info="$info $t"; fi
  fi
done
echo "$gate" > "$W/out/tests-gate-failed.txt"
echo "$info" > "$W/out/tests-info-failed.txt"
echo "done" > "$W/out/tests-done.txt"
exit 0
B0_INNER_EOF
chmod 0644 "$MSIN/ms-inner.sh"
run_iso ms /bin/bash "$MSIN/ms-inner.sh" release "$MSIN" "$MSW" "$GO_ROOT" "$MESSENGER_COMMIT" > "$B0/out/messenger-part.txt" 2>&1
msrc=$?
cat "$B0/out/messenger-part.txt"
quiet ms
if [ "$msrc" != 0 ]; then fail "the Messenger release part failed (exit $msrc); see messenger-part.txt in $B0/out; nothing was wiped"; fi
if grep -q '^FAIL' "$B0/out/messenger-part.txt"; then fail "the Messenger part reported a FAIL; see messenger-part.txt"; fi
if [ -n "$(find "$MSW/out" -type l 2>/dev/null)" ]; then fail "a symbolic link under $MSW/out; refusing to copy anything as root"; fi
rel="$(ls "$MSW"/out/release1/release-*.tar)"
relhash="$(sum_of "$rel")"; relhash="${relhash%% *}"
if ! grep -q "identical: $relhash" "$B0/out/messenger-part.txt"; then fail "the release tar root hashes ($relhash) is not the one the unit printed"; fi
mkdir -p "$B0/out/release"
cp -P "$rel" "$B0/out/release/"
echo "ok: release tar root re-hash $relhash equals the hash the unit printed"
STAGE="the repository tests (runner and CD REQUIRED, the rest informational; their own unit)"
run_iso mstests /bin/bash "$MSIN/ms-inner.sh" tests "$MSIN" "$MSW" "$GO_ROOT" "$MESSENGER_COMMIT" > "$B0/out/messenger-tests.txt" 2>&1
tstrc=$?
cat "$B0/out/messenger-tests.txt"
quiet mstests
if [ "$tstrc" != 0 ]; then TESTS_UNIT_BAD="the test unit exited $tstrc"; else TESTS_UNIT_BAD=""; fi
if [ ! -f "$MSW/out/tests-done.txt" ]; then TESTS_UNIT_BAD="${TESTS_UNIT_BAD:-the test unit did not finish} (no tests-done marker)"; fi
# the tests keep deliberate symlinks in their own scratch when they fail; root copies only $MSW/out, checked below at collect
STAGE="collect"
if [ -n "$(find "$MSW/out" ! -type f ! -type d 2>/dev/null)" ]; then fail "the Messenger part's outputs ($MSW/out) hold a link or special object; refusing to copy as root"; fi
mkdir -p "$B0/out/messenger-logs"
find "$MSW/out" -maxdepth 1 -type f -name '*.log' -exec cp {} "$B0/out/messenger-logs/" \;
rel="$B0/out/release/$(basename "$rel")"
tar -xOf "$rel" release.json > "$B0/out/release.json"
tar -xOf "$rel" zmsgd > "$B0/out/zmsgd"
chmod 0644 "$B0/out/zmsgd" "$B0/out/release.json"
gate_failed="$(cat "$MSW/out/tests-gate-failed.txt" 2>/dev/null)"
info_failed="$(cat "$MSW/out/tests-info-failed.txt" 2>/dev/null)"
TESTS_BAD=""
if [ -n "$TESTS_UNIT_BAD" ]; then TESTS_BAD="$TESTS_UNIT_BAD"; fi
if [ -n "$(printf %s "$gate_failed" | tr -d " ")" ]; then TESTS_BAD="$TESTS_BAD required tests failed:$gate_failed"; fi
cp "$B0/out-closure.txt" "$B0/out/package-closure.txt"
cp "$B0/dpkg-verify.txt" "$B0/out/dpkg-verify.txt"
{
  if [ -n "$TESTS_BAD" ]; then echo "*** NO ATTESTATION, NO WIPE: diagnostics only (required native tests did not pass) ***"; fi
  echo "BUILD0 result, $(date -u +%Y-%m-%dT%H:%M:%SZ), host $(hostname)"
  echo "target: $PRETTY_NAME $(uname -m) kernel $(uname -r)"
  echo "toolchain: go1.27.0 linux/arm64, archive sha256 $GO_SHA, go binary sha256 $GOBIN_SHA, GOROOT $GO_ENTRIES entries root-owned"
  echo "zeoruntime: 8addbd094cdeb734c6204b556b07f9779aab6049 (zeo-rt's source.bundle, worker v3 sha256 $(rt_pin "$WORKER"), inventory v3 $(rt_pin input-inventory-v3.json))"
  echo "zeomessenger: $MESSENGER_COMMIT"
  echo "zeo-run-1 and zeo-run-2 (two native builds, each root re-hashed, 38224515 B, equal to ed5f284f): $EXPECTED_WRITER"
  echo "conformance transcript (root re-hashed, byte-equal to the golden): $GOLDEN_SHA"
  echo "release tar sha256 (built twice, identical): $(sum_of "$rel" | cut -c1-64)"
  echo "zmsgd sha256: $(sum_of "$B0/out/zmsgd" | cut -c1-64)"
  echo "isolation: each build unit ran as $U (uid $uid) with PrivateNetwork, IPAddressDeny=any, 2 CPUs, MemoryMax=$MEMMAX, TasksMax=2048, RuntimeMaxSec (worker 4500, rest 3600); probe: $(tr '\n' ' ' < "$B0/out/isolation-probe.txt")"
  echo "tool hashes: python3 $(sum_of "$(readlink -f "$PY")" | cut -c1-64) git $(sum_of /usr/bin/git | cut -c1-64) bash $(sum_of /bin/bash | cut -c1-64) jq $JQ_SHA (the tools' versions are in package-closure.txt and the worker's own report)"
  echo "dpkg --verify of the trust closure: clean (non-config lines: 0); full output in dpkg-verify.txt"
  echo "REQUIRED native tests (cd-actuator-v1, cd-runner-v1, linux-release-v1): ${TESTS_BAD:+FAILED/INCOMPLETE: $TESTS_BAD}${TESTS_BAD:-all passed}"
  echo "informational tests (backup-server-v1, vault-v1) not passing:${info_failed:- none}"
  echo "apt packages added (the wipe removes them): $(tr '\n' ' ' < "$B0/baseline/packages-added")"
} > "$B0/out/SUMMARY.txt"
cp "$B0/baseline/packages-added" "$B0/out/packages-added.txt"
{
  if [ -n "$TESTS_BAD" ]; then echo "OUTER_STATUS=NO_ATTESTATION_NO_WIPE"; else echo "OUTER_STATUS=ATTESTABLE"; fi
  for rq in cd-actuator-v1 cd-runner-v1 linux-release-v1; do
    rqrc="$(grep "^$rq " "$MSW/out/tests-required-exit.txt" 2>/dev/null | head -n 1 | cut -d' ' -f2)"
    echo "REQUIRED $rq exit=${rqrc:-missing}"
  done
  echo "RUNTIME_STATE=$st_runtime"
  echo "WORKER_EXIT=$rtrc"
  echo "TESTS_BAD=${TESTS_BAD:-none}"
} > "$B0/out/outer-status.txt"
( cd "$B0/out" && find . -type f ! -name SHA256SUMS -print | sort > ../out.list && sha256sum $(cat ../out.list) > SHA256SUMS )
( cd "$B0/out" && tar -cf ../build0-result.tar . )
rsha="$(sum_of "$B0/build0-result.tar")"
if [ -n "$TESTS_BAD" ]; then fail "INCOMPLETE: the REQUIRED native runner and CD tests did not pass ($TESTS_BAD). The result with every log is $B0/build0-result.tar (sha256 ${rsha%% *}); it is NOT an attestation; nothing was wiped"; fi
DONE=1
echo "RESULT: PASS built and attested on the target: zeo $EXPECTED_WRITER (two native builds), release tar from $MESSENGER_COMMIT. Result: $B0/build0-result.tar ($(wc -c < "$B0/build0-result.tar" | tr -d ' ') bytes) sha256 ${rsha%% *}. Copy it to the Mac mini (README step 4); check it there into a NEW folder; then wipe (EXPECT_OUT_SHA=${rsha%% *})."
ZMSG_PACKET_EOF
if [ "$(sha256sum < "$d/build0-build.sh")" = "19a06335698754e7bd42199b5df95a209f1e71ff8c6b35c9c7df882cb20f0d12  -" ]; then
  EXPECT_HOST=HOSTNAME EXPECT_BUNDLE_SHA=BUNDLE_SHA bash "$d/build0-build.sh"
else
  echo "RESULT: FAIL build0-b: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BUILD0-C. Check the result copied back (Mac mini)

This block is BUILD0-A's script with the other verb; paste BUILD0-A's block and change only its run line to the one below, or paste this block.

```
d=$(mktemp -d)
cat > "$d/build0-prepare.sh" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# BUILD0, part 1 (the Mac mini, as rodbot; also the verb that checks the result copied back).
# sow: ZEO-RT-SOW-707 / zeo-rt-SOW-734 / ZEOCOUNCIL-SOW-002 (the operator's decision: build and attest the Linux binaries ON the target VPS).
#   bash build0-prepare.sh prepare OUTDIR        make OUTDIR/build0-bundle.tar and print its sha256 (the number you type on the VPS)
#   bash build0-prepare.sh check-result RESULT_TAR EXPECT_SHA256 RECEIVE_DIR   after copying the result back: verify it, unpack it into a NEW folder, write the receipt
# What prepare puts in the bundle (everything the VPS needs, so the VPS fetches NOTHING): the pinned Go toolchain (linux-arm64, size and sha256 checked
# against the pins below AND against go.dev's own published list), zeo-rt's eight Runtime inputs (each size and sha256 pinned below: worker v3 and its inventory, the Go pins file, source
# bundle at 8addbd09, module seed, its manifest, the conformance script and golden), a git bundle of zeomessenger at the commit below and its Go module cache. No key, no token.
# It never pushes, installs or writes outside OUTDIR and a private temp folder. No double bars anywhere in this file; every hash check is pipe-free.
STEP="build0-prepare"; DONE=0; REASON="not finished"; W=""
on_exit() { rc=$?; set +e; [ -n "$W" ] && rm -rf "$W"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
fail() { REASON="$1"; exit 1; }
# ---- the pins (change only by a new reviewed packet)
GO_VERSION="go1.27.0"; GO_FILE="go1.27.0.linux-arm64.tar.gz"
GO_SHA="51798d2c42d0e1c6ed7fd9f48728b4193abac9e8aad6dbac2fe96a81f5909bda"; GO_SIZE="66988980"
MESSENGER_COMMIT="af30df26b2253b21dc8bbf23585b1000074a3e77"
MESSENGER_REPO="${B0_MESSENGER_REPO:-/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger}"
RT_DIR="${B0_RT_DIR:-/Volumes/ZeoWork/zeo-rt/rt734-build0-runtime-v1-20261018}"
GODL_URL="${B0_GO_URL:-https://go.dev/dl/}"
RT_FILES="runtime-build0-worker-v3.py input-inventory-v3.json linux-go-official-pins.json source.bundle runtime-module-download-seed.tar module-seed-manifest.json relay-conformance-v2.sh relay-conformance-golden-v2.txt"
rt_pin() { case "$1" in
  runtime-build0-worker-v3.py) echo "d0f76308fa6c536edcd46513e370050677abb23be6273e78c7596338bbbb0ec6 14845";;
  input-inventory-v3.json) echo "107a33ae5b61cb465ad1e482f1af30160abc85fdf8b3bbb7dcb9bda964040896 1221";;
  linux-go-official-pins.json) echo "4cb74b1a0cf4206331fead386e3ece4bf90429b749feffc8529af8df0cb3f78a 576";;
  source.bundle) echo "7bd34407047502410d8e766cbcbc254ee6eff9edf9a7a6cc97b39a5b8ad88e88 31971801";;
  runtime-module-download-seed.tar) echo "dabb5d6a45b086813f619567d3e58e2208b478825e1304d7976945a6f57869a4 65495040";;
  module-seed-manifest.json) echo "df965284b0dbf851811b33cc5c308e82bd135a35ac6cce918e77ee41243d2020 21916";;
  relay-conformance-v2.sh) echo "d6186a458eb974848b47f63d997a5cea929620dac8612653b9cd8075bb360e3b 4871";;
  relay-conformance-golden-v2.txt) echo "8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84 6707";;
esac; }
sum_of() { shasum -a 256 < "$1"; }
size_of() { wc -c < "$1" | tr -d ' '; }
if ! [ "$(uname -s)" = Darwin ]; then fail "this part runs on the Mac mini (macOS)"; fi
if ! [ "$(id -u)" != 0 ]; then fail "run as the normal user, not root"; fi
verb="${1:-}"
case "$verb" in
  prepare)
    if ! [ "$#" = 2 ]; then fail "usage: bash build0-prepare.sh prepare OUTDIR"; fi
    out="$2"; case "$out" in /*) ;; *) fail "OUTDIR must be an absolute path";; esac
    if ! [ ! -e "$out/build0-bundle.tar" ]; then fail "$out/build0-bundle.tar exists: nothing is overwritten; use a new folder"; fi
    mkdir -p "$out"; out="$(cd "$out" && pwd -P)"
    W="$(mktemp -d "${TMPDIR:-/tmp}/build0.XXXXXX")"; chmod 700 "$W"; mkdir "$W/b"
    for t in git curl jq tar go; do if ! command -v "$t" >/dev/null 2>&1; then fail "needs $t"; fi; done
    gov="$(GOTOOLCHAIN=local go version 2>&1)"
    case "$gov" in "go version $GO_VERSION darwin/arm64") ;; *) fail "the Go on this Mac is '$gov', not $GO_VERSION darwin/arm64 (it only downloads modules; the VPS builds with the linux toolchain below)";; esac
    echo "== the Go toolchain for the VPS"
    if ! curl -fsS --max-time 600 -o "$W/b/$GO_FILE" "${GODL_URL}${GO_FILE}"; then fail "could not download $GO_FILE"; fi
    if [ "$(size_of "$W/b/$GO_FILE")" != "$GO_SIZE" ]; then fail "$GO_FILE is $(size_of "$W/b/$GO_FILE") bytes, expected $GO_SIZE"; fi
    if ! [ "$(sum_of "$W/b/$GO_FILE")" = "$GO_SHA  -" ]; then fail "$GO_FILE does not hash to the pinned $GO_SHA"; fi
    if ! curl -fsS --max-time 60 -o "$W/godl.json" "${B0_GO_LIST_URL:-https://go.dev/dl/?mode=json&include=all}"; then fail "could not read go.dev's published list (second source)"; fi
    pub="$(jq -r --arg v "$GO_VERSION" --arg f "$GO_FILE" '.[] | select(.version == $v) | .files[] | select(.filename == $f) | "\(.sha256) \(.size)"' "$W/godl.json")"
    if ! [ "$pub" = "$GO_SHA $GO_SIZE" ]; then fail "go.dev's own list says '$pub' for $GO_FILE, not the pinned '$GO_SHA $GO_SIZE'"; fi
    echo "ok: $GO_FILE $GO_SIZE bytes, sha256 $GO_SHA (pinned; go.dev's list agrees)"
    echo "== zeo-rt's Runtime inputs (pinned to the sizes and sha256 of input-inventory-v3.json)"
    for f in $RT_FILES; do
      read -r want wsize <<EOF2
$(rt_pin "$f")
EOF2
      if [ ! -f "$RT_DIR/$f" ]; then fail "no $RT_DIR/$f"; fi
      if [ "$(size_of "$RT_DIR/$f")" != "$wsize" ]; then fail "$f is $(size_of "$RT_DIR/$f") bytes, expected $wsize"; fi
      if [ "$(sum_of "$RT_DIR/$f")" != "$want  -" ]; then fail "$f does not hash to the pinned $want"; fi
      cp "$RT_DIR/$f" "$W/b/$f"
      echo "ok: $f $wsize bytes $want"
    done
    echo "== the Messenger source bundle"
    repo="$MESSENGER_REPO"; commit="$MESSENGER_COMMIT"
    if [ ! -d "$repo/.git" ]; then fail "no git repository at $repo"; fi
    if [ "$(git -C "$repo" cat-file -t "$commit" 2>/dev/null)" != commit ]; then fail "$repo does not hold the commit $commit (git fetch it first)"; fi
    if ! git clone -q --no-hardlinks "$repo" "$W/clone-zeomessenger"; then fail "could not clone $repo"; fi
    if ! git -C "$W/clone-zeomessenger" checkout -q "$commit"; then fail "could not check out $commit"; fi
    if [ "$(git -C "$W/clone-zeomessenger" rev-parse HEAD)" != "$commit" ]; then fail "HEAD is not $commit"; fi
    if ! git -C "$W/clone-zeomessenger" branch -q build0; then fail "could not name the commit"; fi
    if ! git -C "$W/clone-zeomessenger" bundle create "$W/b/zeomessenger.bundle" build0 >/dev/null 2>&1; then fail "could not bundle zeomessenger"; fi
    echo "ok: zeomessenger $commit tree $(git -C "$W/clone-zeomessenger" rev-parse 'HEAD^{tree}')"
    echo "== the Messenger module cache (downloaded here by the toolchain's own go mod download)"
    mkdir "$W/modcache"
    if ! ( cd "$W/clone-zeomessenger" && GOMODCACHE="$W/modcache" GOFLAGS=-mod=readonly GOTOOLCHAIN=local GOTMPDIR="$W" go mod download ); then fail "go mod download failed"; fi
    if ! ( cd "$W" && COPYFILE_DISABLE=1 tar -cf b/ms-modcache.tar modcache ); then fail "could not pack the module cache"; fi
    echo "ok: module cache $(size_of "$W/b/ms-modcache.tar") bytes"
    ( cd "$W/b" && for f in "$GO_FILE" zeomessenger.bundle ms-modcache.tar $RT_FILES; do printf '%s  %s\n' "$(sum_of "$f" | cut -c1-64)" "$f"; done ) > "$W/b/SHA256SUMS"
    if ! ( cd "$W/b" && COPYFILE_DISABLE=1 tar -cf "$out/build0-bundle.tar" SHA256SUMS "$GO_FILE" zeomessenger.bundle ms-modcache.tar $RT_FILES ); then fail "could not write the bundle"; fi
    bsha="$(sum_of "$out/build0-bundle.tar" | cut -c1-64)"
    DONE=1
    echo "RESULT: PASS $out/build0-bundle.tar is $(size_of "$out/build0-bundle.tar") bytes, sha256 $bsha. Copy it to the VPS (README step 2) and type EXPECT_BUNDLE_SHA=$bsha there.";;
  check-result)
    if [ "$#" != 4 ]; then fail "usage: bash build0-prepare.sh check-result RESULT_TAR EXPECT_SHA256 RECEIVE_DIR"; fi
    tarf="$2"; want="$3"; rdir="$4"
    if [ ! -f "$tarf" ]; then fail "no such file: $tarf"; fi
    if [ -L "$tarf" ]; then fail "$tarf is a link"; fi
    if ! printf '%s' "$want" | grep -Eq '^[0-9a-f]{64}$'; then fail "EXPECT_SHA256 must be the 64-hex sha256 the VPS printed"; fi
    case "$rdir" in /*) ;; *) fail "RECEIVE_DIR must be an absolute path";; esac
    if [ -e "$rdir" ]; then fail "$rdir exists: the receiving folder must be NEW"; fi
    if [ -e "$rdir.RECEIPT.txt" ]; then fail "$rdir.RECEIPT.txt exists: nothing is overwritten"; fi
    if [ -e "$rdir.build0-result.tar" ]; then fail "$rdir.build0-result.tar exists: nothing is overwritten"; fi
    if [ "$(sum_of "$tarf")" != "$want  -" ]; then fail "the copied-back result does not hash to $want: the copy is damaged or changed; do NOT wipe the VPS yet"; fi
    mkdir -p "$rdir"
    if ! tar -xf "$tarf" -C "$rdir"; then fail "could not unpack the result"; fi
    if ! ( cd "$rdir" && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1 ); then fail "a file in the result does not match its SHA256SUMS (kept in $rdir; do NOT wipe)"; fi
    for r in 1 2; do
      zf="$rdir/zeo-run-$r"
      if [ ! -f "$zf" ]; then fail "the result has no zeo-run-$r (kept in $rdir; do NOT wipe)"; fi
      if [ "$(size_of "$zf")" != 38224515 ]; then fail "zeo-run-$r is $(size_of "$zf") bytes, not 38224515 (do NOT wipe)"; fi
      if [ "$(sum_of "$zf")" != "ed5f284fa03a86b3e36d813b8042b46697795b88d3144571d479b994ee69a46a  -" ]; then fail "zeo-run-$r does not hash to ed5f284f... (re-hashed here, not read from the report; do NOT wipe)"; fi
    done
    tr_="$rdir/rt-logs/native-conformance-transcript.stdout"
    if [ ! -f "$tr_" ]; then fail "no native conformance transcript in the result (do NOT wipe)"; fi
    if [ "$(size_of "$tr_")" != 6707 ]; then fail "the transcript is $(size_of "$tr_") bytes, not 6707 (do NOT wipe)"; fi
    if [ "$(sum_of "$tr_")" != "8bd1ae08392259959c6652a52f2ce1016f36f657f39d73bdf25470c05496ed84  -" ]; then fail "the transcript does not hash to the golden 8bd1ae08... (do NOT wipe)"; fi
    if [ ! -f "$rdir/runtime-build0-result.json" ]; then fail "no runtime-build0-result.json: FAILED (do NOT wipe)"; fi
    echo "ok: both binaries (38224515 B) = ed5f284f and the transcript (6707 B) = 8bd1ae08, re-hashed on this Mac; the result json is $(sum_of "$rdir/runtime-build0-result.json" | cut -c1-64)"
    os="$rdir/outer-status.txt"
    if [ ! -f "$os" ]; then fail "no outer-status.txt in the result: no attestation (do NOT wipe)"; fi
    if ! grep -qx 'OUTER_STATUS=ATTESTABLE' "$os"; then fail "the result's outer status is not ATTESTABLE: diagnostics only, NO ATTESTATION, NO WIPE ($(grep -m1 '^OUTER_STATUS' "$os"))"; fi
    for rq in cd-actuator-v1 cd-runner-v1 linux-release-v1; do
      if ! grep -qx "REQUIRED $rq exit=0" "$os"; then fail "the REQUIRED test $rq did not exit 0 in the result (do NOT wipe)"; fi
    done
    if ! grep -qx 'RUNTIME_STATE=BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED' "$os"; then fail "the outer status does not carry the complete Runtime state (do NOT wipe)"; fi
    if ! grep -qx 'WORKER_EXIT=0' "$os"; then fail "the Runtime worker did not exit 0 (do NOT wipe)"; fi
    if ! jq -e '.state == "BUILD_AND_NATIVE_CONFORMANCE_COMPLETE_NOT_ADOPTED" and .native_conformance.byte_equal == true and .native_conformance.sections == 18' "$rdir/runtime-build0-result.json" >/dev/null 2>&1; then fail "runtime-build0-result.json is malformed or does not say complete, byte_equal and 18 sections (do NOT wipe)"; fi
    if ! jsha="$(sum_of "$rdir/runtime-build0-result.json")"; then fail "could not hash the result json"; fi
    jsha="${jsha%% *}"
    if ! sums="$(cat "$rdir/SHA256SUMS")"; then fail "could not read SHA256SUMS for the receipt"; fi
    if ! nowutc="$(date -u +%Y-%m-%dT%H:%M:%SZ)"; then fail "could not read the clock"; fi
    if ! cp "$tarf" "$rdir.build0-result.tar"; then fail "could not keep the result tar (do NOT wipe)"; fi
    rcpt="BUILD0 receipt, $nowutc, on $(hostname)
ALL predicates passed before this receipt was written: tar sha256, every SHA256SUMS line, outer status ATTESTABLE with both REQUIRED tests exit 0, the Runtime json valid and complete, both zeo binaries (38224515 B, ed5f284f...), the transcript (6707 B, 8bd1ae08...)
result tar sha256 (typed from the VPS, verified here): $want
result tar bytes: $(size_of "$tarf")
runtime-build0-result.json sha256: $jsha
receiving folder: $rdir
every file below matched its SHA256SUMS line:
$sums
END OF RECEIPT"
    if ! printf '%s\n' "$rcpt" > "$rdir.RECEIPT.txt"; then fail "HOLD: the receipt could not be written; do NOT wipe"; fi
    if ! sync; then fail "HOLD: the flush (sync) of the received files, the tar and the receipt failed; do NOT wipe"; fi
    if ! sync; then fail "HOLD: the second flush failed; do NOT wipe"; fi
    if ! back="$(cat "$rdir.RECEIPT.txt")"; then fail "HOLD: the receipt could not be read back; do NOT wipe"; fi
    if [ "$back" != "$rcpt" ]; then fail "HOLD: the receipt on disk is not the complete expected text; do NOT wipe"; fi
    if [ "$(sum_of "$rdir.build0-result.tar")" != "$want  -" ]; then fail "HOLD: the kept copy of the result tar does not hash to $want after the flush; do NOT wipe"; fi
    echo "== the result is intact. Runtime result:"
    jq -r '[.state, ((.builds // []) | map(.sha256) | join(" ")), (.native_conformance.byte_equal | tostring), (.native_conformance.sections | tostring), (.error // "no error")] | join(" | ")' "$rdir/runtime-build0-result.json" 2>/dev/null
    echo "== summary the VPS wrote"
    cat "$rdir/SUMMARY.txt" 2>/dev/null
    DONE=1
    echo "RESULT: PASS the result $want is intact on this Mac in the NEW folder $rdir (durable receipt: $rdir.RECEIPT.txt, files flushed). Then wipe the VPS with build0-wipe.sh, typing EXPECT_OUT_SHA=$want";;
  *) fail "usage: bash build0-prepare.sh prepare OUTDIR | check-result RESULT_TAR EXPECT_SHA256 RECEIVE_DIR";;
esac
ZMSG_PACKET_EOF
if [ "$(shasum -a 256 < "$d/build0-prepare.sh")" = "9c52438a411fa21cc72fb31e335571cd6420026e9b553a95fc401e08989db88e  -" ]; then
  bash "$d/build0-prepare.sh" check-result RESULT_TAR OUT_SHA RECEIVE_DIR
else
  echo "RESULT: FAIL build0-c: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## BUILD0-D. The wipe (root shell on the VPS)

```
d=$(mktemp -d)
cat > "$d/build0-wipe.sh" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# BUILD0, part 3 (the target VPS, as root): WIPE what part 2 created, then PROVE it by readback.
# sow: ZEO-RT-SOW-707 / zeo-rt-SOW-734 / ZEOCOUNCIL-SOW-002.
#   EXPECT_OUT_SHA=<64 hex of build0-result.tar> bash build0-wipe.sh
# Run it ONLY after the result was copied back to the Mac mini and `build0-prepare.sh check-result` said PASS there with the same number: it refuses to
# delete the result unless the file on the VPS still hashes to the number you type. It kills NOTHING: if any process of build0 or any build0-* unit remains it
# stops (HOLD) with nothing deleted. It removes exactly: the user build0 and its home /home/build0 (work roots, caches, sources); /opt/build0-rt-inputs, /opt/build0-ms-inputs;
# /opt/build0-go (the Go toolchain); /root/build0 (the bundle, the unpacked inputs, the logs, the result); and exactly the OS packages part 2 added (from its own list). Then it READS BACK against the baseline taken before part 2: the user and group are gone, no file owned by the old uid is left
# on this filesystem, the passwd and group lists equal the baseline, the listening ports equal the baseline, the running services equal the baseline, sudoers.d
# and cron equal the baseline, the package list equals the baseline, and no Go toolchain or source folder is left. Any difference is a FAIL that names it.
# No double bar appears in this file; the hash check compares exact bytes with no pipe.
STEP="build0-wipe"; STAGE="start"; DONE=0; REASON="not finished"
on_exit() { rc=$?; set +e; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -u
LC_ALL=C; export LC_ALL
fail() { REASON="$1"; exit 1; }
sum_of() { sha256sum < "$1"; }
B0=/root/build0; U=build0; H=/home/build0; RES=$B0/build0-result.tar
RTIN=/opt/build0-rt-inputs; MSIN=/opt/build0-ms-inputs; GOSTAGE=/opt/build0-go; SYSNET=/sys/class/net
STAGE="checks"
if [ "$(id -u)" != 0 ]; then fail "run as root"; fi
if [ "$(uname -s)" != Linux ]; then fail "this runs on the VPS (Linux)"; fi
want="${EXPECT_OUT_SHA:-}"
if ! printf '%s' "$want" | grep -Eq '^[0-9a-f]{64}$'; then fail "EXPECT_OUT_SHA must be the 64-hex sha256 of build0-result.tar (the one check-result approved on the Mac)"; fi
if [ ! -d "$B0/baseline" ]; then fail "no $B0/baseline: there is nothing of BUILD0 here to wipe (or it was wiped already)"; fi
if [ -f "$RES" ]; then
  if [ "$(sum_of "$RES")" != "$want  -" ]; then fail "$RES does not hash to $want: it is not the result you approved on the Mac; NOTHING was deleted"; fi
else
  fail "no $RES: the result is missing, so it cannot be checked against the copy; NOTHING was deleted"
fi
uid="$(cat "$B0/baseline/build-uid" 2>/dev/null)"
if ! printf '%s' "$uid" | grep -Eq '^[0-9]+$'; then fail "the build uid was not recorded in the baseline: the sweeps cannot be done honestly; NOTHING was deleted"; fi
if [ "$uid" = 0 ]; then fail "the recorded uid is 0; NOTHING was deleted"; fi
if id "$U" >/dev/null 2>&1; then
  if [ "$(id -u "$U")" != "$uid" ]; then fail "the user $U has uid $(id -u "$U"), not the recorded $uid; NOTHING was deleted"; fi
fi
MOUNTS="$(df -Pl 2>/dev/null | awk 'NR>1 {print $6}' | sort -u)"
echo "the result on the VPS is the one approved ($want); wiping"
STAGE="processes and user"
if [ -n "$uid" ]; then
  if [ -n "$(pgrep -u "$uid" 2>/dev/null)" ]; then fail "HOLD: processes of $U are still running; nothing was killed or deleted (look at them first)"; fi
fi
if [ -n "$(systemctl list-units --all --no-legend 'build0-*' 2>/dev/null)" ]; then fail "HOLD: a build0-* unit is still loaded; nothing was deleted"; fi
if [ -n "$uid" ]; then
  userdel -r -f "$U" 2>/dev/null
  if getent group "$U" >/dev/null 2>&1; then groupdel "$U" 2>/dev/null; fi
fi
rm -rf "$H" "$RTIN" "$MSIN" "$GOSTAGE"
STAGE="packages"
if [ -s "$B0/baseline/packages-added" ]; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get purge -y -qq $(cat "$B0/baseline/packages-added") > "$B0/apt-purge.log" 2>&1
  apt-get clean >/dev/null 2>&1
fi
STAGE="readback"
probs=""
add() { probs="$probs$1; "; }
if id "$U" >/dev/null 2>&1; then add "the user $U still exists"; fi
if getent group "$U" >/dev/null 2>&1; then add "the group $U still exists"; fi
for d in "$H" "$RTIN" "$MSIN" "$GOSTAGE"; do
  if [ -e "$d" ]; then add "$d still exists"; fi
done
if [ -n "$uid" ]; then
  if [ -n "$(pgrep -u "$uid" 2>/dev/null)" ]; then add "processes of the old uid $uid exist"; fi
fi
if [ -n "$(systemctl list-units --all --no-legend 'build0-*' 2>/dev/null)" ]; then add "a build0-* unit is loaded"; fi
if [ -n "$uid" ]; then
  for m in $MOUNTS; do
    left="$(find "$m" -xdev -uid "$uid" 2>/dev/null | head -n 3 | tr '\n' ' ')"
    if [ -n "$left" ]; then add "files owned by the old uid $uid remain on $m: $left"; fi
  done
  for d in /tmp /var/tmp /dev/shm /run/user/$uid /var/mail; do
    if [ -e "$d" ]; then
      left="$(find "$d" -uid "$uid" 2>/dev/null | head -n 3 | tr '\n' ' ')"
      if [ -n "$left" ]; then add "files owned by the old uid $uid remain under $d: $left"; fi
    fi
  done
  if [ -e "/run/user/$uid" ]; then add "/run/user/$uid exists"; fi
  for f in "/var/spool/cron/crontabs/$U" "/var/spool/cron/atjobs/$U" "/var/mail/$U" "/var/lib/systemd/linger/$U"; do
    if [ -e "$f" ]; then add "$f exists"; fi
  done
fi
if [ -n "$(find / -xdev \( -name 'go1.27.0*' -o -path '*/work-rt' -o -path '*/work-ms' \) 2>/dev/null | grep -v '^/root/build0' | head -n 1)" ]; then add "a Go toolchain or a source folder remains outside /root/build0"; fi
getent passwd | sort > "$B0/now-passwd"; getent group | sort > "$B0/now-group"
ss -ltnuH 2>/dev/null | awk '{print $1, $5}' | sort > "$B0/now-listening"
ls "$SYSNET" 2>/dev/null | sort > "$B0/now-interfaces"
dpkg-query -W -f='${Package}\n' | sort > "$B0/now-packages"
ls -A /etc/sudoers.d 2>/dev/null | sort > "$B0/now-sudoers.d"
systemctl list-units --type=service --state=running --no-legend 2>/dev/null | awk '{print $1}' | sort > "$B0/now-services"
ls -A /etc/cron.d /var/spool/cron/crontabs 2>/dev/null | sort > "$B0/now-cron"
cp -p /etc/shadow "$B0/now-shadow"
for f in subuid subgid; do
  if [ -f "/etc/$f" ]; then cp -p "/etc/$f" "$B0/now-$f"; else : > "$B0/now-$f"; fi
done
for pair in shadow:shadow subuid:subuid subgid:subgid passwd:passwd group:group listening:listening interfaces:interfaces packages:packages sudoers.d:sudoers.d services:services cron:cron; do
  b="${pair%%:*}"; n="${pair#*:}"
  if ! cmp -s "$B0/baseline/$b" "$B0/now-$n"; then
    if [ "$b" = shadow ]; then add "shadow differs from the baseline (bytes not shown)"; else add "$b differs from the baseline: $(diff "$B0/baseline/$b" "$B0/now-$n" | head -n 3 | tr '\n' ' ')"; fi
  fi
done
if [ -n "$probs" ]; then fail "the readback found: $probs"; fi
echo "readback: user, home, files by uid, passwd, group, listening ports, running services, sudoers.d, cron and the package list all equal the baseline"
STAGE="the working folder"
rm -rf "$B0"
if [ -e "$B0" ]; then fail "$B0 could not be removed"; fi
DONE=1
echo "RESULT: PASS BUILD0 is wiped from this server and the readback equals the baseline taken before it; the approved result ($want) is the copy on the Mac mini."
ZMSG_PACKET_EOF
if [ "$(sha256sum < "$d/build0-wipe.sh")" = "c60abd181b7e091756d4500a8a53118377d712c993c77e5b896904bae47cf6ba  -" ]; then
  EXPECT_OUT_SHA=OUT_SHA bash "$d/build0-wipe.sh"
else
  echo "RESULT: FAIL build0-d: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## Pinned scripts

`SHA256SUMS` beside this file; from the packet folder `shasum -a 256 -c SHA256SUMS` must say OK for every line. Every block checks its own script's sha256 with no pipe and runs only on equality.
