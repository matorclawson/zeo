**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Native qualification route after the Go migration — revision 1

Read-only review for Principal under the Operator's full-implementation directive.
Runtime source examined: `19735784266123682c2da7b4023bd7e6cdfaabe4` in
`runtime-go-only-20260911`. No candidate execution, VM operation, registry change,
signing invocation, credential inspection or behavioral test was performed.
This report does not lift the native custody hold or attest a native PASS.

## Decision supported by the bytes

Proceed with the existing, bounded native controller completion. A missing
receipt is work to perform, not evidence that the Operator must authorize the
implementation again. The immediate obstacle is concrete unfinished code:
the production adapter still uses the guest-agent transport that the accepted
custody design must eliminate. Completing that connection and proving its
boundary is necessary before a fresh native receipt can be accepted.

The route uses already approved Tart, the pinned Sonoma base, existing macOS
OpenSSH/sudo mechanisms, the delivered Go root runner and the existing guest
UID cleanup barrier. It does not require a new CI platform or Python tooling.

## Binding authority and what satisfies it

Org references below are relative to the authoritative org repository, read in
`org-worktrees/principal-zeoruntime-go-only-20260911`.

| Source | Actual boundary | Required disposition |
| --- | --- | --- |
| `ruling/RULING-429-tart-2360-bounded-internal-ci.md` §§4.1–4.8; disk accounting amended by RULING-432 | Pinned Tart and one exact image are approved for internal CI; host mounts, forge credentials, Keychain access and app private keys are forbidden in guests. Installation approval is not custody acceptance. | Reuse exact pins; measure present disk availability and apply current cap before a fresh clone; randomize clone MAC. Do not infer present capacity from historical measurements. |
| `ruling/RULING-434-guest-gui-domain-build-identity.md` §§4.1, 4.3–5 | Candidate executes as the separate non-admin build identity in its real Aqua launchd domain; controller retains outcome custody. | Prove actual build UID, GUI domain, denied escalation, real launchd gate and complete build-UID cleanup inside the disposable guest. Its former root-RPC §4.2 is narrowed by RULING-436. |
| `ruling/RULING-435-destructive-host-commands-in-tests.md` §§0, 4, 6 | Destructive proof stays inside a disposable guest under the production identity. Host identity substitution is forbidden; preserved incident VMs are not disposable test targets. | Build and test candidate code only in isolation; preserve original forensic/unresponsive VMs. The present commission advances implementation, without turning the host into a candidate executor. |
| `ruling/RULING-436-enumerate-channels-not-properties-transport.md` §§2, 4–6 | Explicitly blocks template sealing, custody acceptance and authentic native PASS while the build user reaches the controller RPC. Filesystem separation alone is insufficient. | Prove the bounded transport authorization boundary and adversarial refusal; enumerate filesystem, sockets including vsock, IPC, environment/process inheritance, signals and platform agents. Principal reviews the resulting proof before accepting custody. |
| `ruling/RULING-437-receipt-gated-publisher-separating-validation.md` §§1–3, 5 | Credential-free isolated validation is separate from a trusted credentialed publisher; the ruling does not itself bless native custody. | Exact source/plan receipt from the isolated gate; publisher executes no candidate tests/build/hooks. No host run to obtain the missing native proof. |
| `projects/zero-employee/sow/runtime-native-worker/runtime-native-worker-SOW-16-sow15-closed-corrections-applied.md` §§1–3, 5–6 | Runner producer changes were ratified; consumer mapping, protected staging, controller transport, timeout and cleanup wiring remained unbuilt. Custody stayed BLOCKED. | Implement and test those specific missing pieces, retaining the already settled design and its qualifications. This is the finite unfinished unit. |

## Existing implementation and exact missing connection

* `internal/bootstraptools/workers.go:278` emits an explicitly unsealed plan
  skeleton. `BootstrapNative` at line 298 verifies/prepares pinned artifacts;
  it does not create accounts, provision a VM, prove custody or seal a template.
  `cmd/zeo-bootstrap/main.go:82` exposes `native-worker --root --tart
  --woodpecker --go-archive [--apply]`. The migrated implementation is Go.
* Pins in `internal/bootstraptools/workers.go:20` bind Tart 2.36.0 archive
  `c72a8ab8d78a6498a1e42688b1a1ec6c512ce46ca35a3a3be130c3de1440c7e8`,
  extracted binary
  `e0d71385a2974229c3e97f71862020cce4911c16c3a2fb74ab5e6f540a62131e`,
  Woodpecker 3.18.1 Darwin arm64 and Go 1.27.0 Darwin arm64.
  The approved base is
  `ghcr.io/cirruslabs/macos-sonoma-base@sha256:e2ebdfc4d354b336fe00d729c11a8136a019b8046f41cc183a2fe51b85d18f49`.
  Verify actual prepared artifacts against these committed pins; this review
  did not execute or requalify their local installations.
* `internal/nativeci/runner.go:277` executes guest scripts through `tart exec`;
  lines 631 and 641 use it for candidate execution and outcome readback.
  Disabling the unauthenticated guest-agent endpoint makes this route unusable.
  A disabled-plist marker in `guestCustodyPreconditions` is not a replacement
  transport and does not prove no listener or respawn path exists.
* `cmd/zeo-native-runner/main.go:142` accepts a candidate path, SHA256 and target
  UID/GID, hashes an opened descriptor, drops only the child credentials and
  obtains kernel wait status. It is never invoked by the current native adapter.
  `cmd.Wait()` has no runner-owned timeout; the caller's no-frame/nonzero mapping
  and cleanup composition are still missing. Root-owned staging must protect
  the executable inode and log target: `/dev/fd/3` alone does not stop in-place
  writes. Preserve this explicit trust boundary.
* `internal/nativeci/runner.go:519` already contains the UID-based cleanup
  barrier. SOW-12 §5 requires reuse unmodified: a process-group-only replacement
  misses double-fork/setsid descendants. This barrier is guest-only.
* `internal/nativeci/templatecontent.go` already binds actual template disk
  bytes, not merely the manifest declaration. Reuse that seal mechanism after
  the new provisioning survives a controlled restart and shutdown. Do not boot
  the sealed template again; subsequent runs use separately named clones.

## What the retained evidence does and does not establish

The private evidence root is `/Users/rodbot/.local/share/zeo/`.
These are historical observations, not present machine-state measurements.

| Retained record | Supported observation | Limit |
| --- | --- | --- |
| `runtime-fleet-ci-20260909-v1/master-g5-native-live-guest-contract-v1.md` | The pinned base booted on Apple Silicon; guest macOS 14.8.7 build 23J520, Command Line Tools and no host shares were observed. | Old free-space figures and initial admin identity are not current qualification. Swift compiler suitability for today's sources still requires a guest check. |
| `runtime-recovery-successor-20260910-v1/native-postrestart-proof-v4.json` | Build UID 502 had an Aqua domain; Go/Woodpecker ran from the build HOME; sudo and protected-path writes refused. | This configuration retained the root RPC subsequently rejected by RULING-436. It cannot support custody acceptance. |
| RULING-436 §1 and `runtime-recovery-successor-20260910-v1/native-real-launchd-gate-result-v1.json` | The real launchd smoke gate passed historically as UID 502; the ruling records restart PID/birth-identity evidence. | The one-field exit record alone does not prove the context. Neither record is a receipt for the current Go migration. |
| `principal-pr-reconciliation-20260911-v1/native-and-org-passed-review-request-v1.txt` | A prior exact source `b824994` passed seven Swift suites and the Operator build; no launch/installation was claimed. | It cites a host worktree, not an accepted isolated native custody receipt. It cannot be promoted to the current source's native or visual acceptance. |
| `staffing-execution-20260911/journal/zeoapp-native-workflow-20260911.receipt.json` | A workspace allocation exists at source `a0276e1`. | Schema is `zeo.workspace-allocation-receipt/v1`, authority `NONE`. This is not a native test receipt. |
| Native-worker SOW-17 §8 | The previous signing attempt was refused by the Claude Code auto-mode classifier before codesign/SecurityAgent ran; output was absent. | That is a recorded provider refusal, not evidence of a locked Keychain or unavailable certificate. Do not route around that denied action; Principal must explicitly reconcile it before resuming signing under the present directive. This review made no signing attempt. |

## Finite next actions for Principal

1. **Complete the existing controller unit.** Bind a reviewed new plan revision
   to the protected `zeoctl` SSH transport and fixed root-runner invocation;
   connect actual source/artifact digest admission, protected staging, bounded
   timeout, kernel outcome parsing and the existing UID cleanup barrier.
   No-frame, malformed result, disconnect, signal and cleanup failure must
   remain UNKNOWN, never PASS. Build this code in the existing credential-free
   isolated builder; any Darwin artifact cross-built there still needs the
   real guest proof. Do not run `make native-ci-bootstrap` on the host: its
   dependency builds candidate `zeo-bootstrap`.
2. **Provision one fresh, bounded qualification clone.** Use the approved base
   and pinned Tart; preserve old incident VMs. Principal performs reviewed
   provisioning through trusted platform mechanisms, with no candidate code
   admitted until the boundary is established. Retain non-admin `zeobuild`
   and its Aqua domain, a distinct protected `zeoctl`, one restricted forced
   SSH key, no alternate password/key/tunnel/forwarding path and exact sudoers
   authorization. Keep the controller client key outside the guest; do not
   import forge, signing or app credentials. Use root-owned tools/staging and
   explicit sanitized homes/environment. Account creation and this dedicated
   transport are provisioning work, not requests for the Operator's personal
   credentials. Check actual guest Swift/SDK/tmux prerequisites against the
   retained gates before admitting the candidate.
3. **Close custody using the already specified guest proofs.** Prove the old
   RPC plist is removed/disabled, its daemon unloaded, no alternate endpoint
   reachable and no respawn path; a failed `tart exec` alone proves none of
   these. Exercise the build user's attempted access to vsock, sshd/zeoctl,
   controller files, result channel and process identity. Verify syscall UID,
   GID and supplementary groups, both sudo refusal and direct `setuid(0)`
   refusal; execute the `/dev/fd` artifact-substitution test on Darwin. Include
   timeout, forged output, disconnected transport and detached-descendant
   cases. Freeze the corrected provisioning only after post-restart readback;
   record and independently review the actual seal and boundary proof.
4. **Run the current source's native gates in a new clone of that seal.** Use
   `make go-unit1-gate-macos` for real launchd/service behavior,
   `make verify-operator-shell` for Swift suites and the unified app build,
   and `make verify-console` for retained console/helper behavior. Run the
   relevant full verification plan as well; these named targets do not
   replace it. Return exact source/plan/tool/template bindings, whole logs,
   process-barrier outcome and authentic receipt. Keep failures as evidence.
5. **Qualify actual window behavior separately in the guest's authorized GUI
   session.** `make verify-operator-window` builds/invokes the migrated
   `zeo-app-support window` and Swift window probe with screenshots required
   (`Makefile:285`). Guest GUI readiness and screenshot permissions must be
   observed; archive the captures for the Operator's visual verdict. A
   successful build, ad hoc signature or Linux receipt cannot substitute.
6. **Keep release signing on its separate route.** The app build presently
   uses `codesign --sign -` (`app/Operator/build-operator-shell-v3.sh` and
   `app/ZEOPlayground/build-operator-console-v2.sh`), so its mechanical gate
   does not require Developer ID keys. The distribution route uses the
   separately qualified prebuilt helper, Developer ID Application/Installer
   identities and notarization profile in `scripts/sign-zeo-binary-v5.sh`
   and `scripts/package-zeo-runtime-v1.sh`. Follow the versioned release
   runbook; no candidate build on the credentialed signer and no distribution
   acceptance before notarization and receiving-machine evidence.

## External blockers: established versus conditional

The established blockers are **unfinished controller integration and missing
custody proof**. Principal can advance both within the current implementation
commission. Missing historical receipts, workspace allocation, or a stopped
proof VM are not grounds for another general implementation permission request.

No current locked-desktop state, missing signing identity, unavailable notary
profile, registry authentication failure or inadequate disk capacity was
established by this read-only review. Those remain observations to make at the
specific next act. A guest GUI permission prompt, an actual inaccessible signing
key/notary account, or a current approval-system refusal is a genuine external
boundary once observed. Name that concrete action and response then; do not
turn an old HELD label into a permanent inferred blocker. The historical
classifier refusal remains recorded for Principal's explicit reconciliation,
and the RULING-436 acceptance hold stays in force until its proof is satisfied.

Verification of this report: source and retained-record reads plus whitespace
diff check only. It is a route review, not an executed qualification or release.
