sow: pomar-guest-SOW-01

# Ubuntu ARM64 guest: execution gap and proposed first slice

Status: source proposal only. No qualified guest, approved artifact closure,
resource reservation, installed provider or job admission is established here.
Pomar owns venue/recipe agreement; Runtime owns admission. The assignment is
`matorclawson/org-zeroemployeeorg@b1c5aa4e6b8200a2e97ac0fad6ef22f1b453d92f:projects/pomar/sow/pomar-guest/pomar-guest-SOW-01-pinned-ubuntu-arm64-guest-and.md`.

## Existing execution path

At source baseline `9bb86164745502d87756ce778083a5dca1fd5553`:

- `internal/smoke/pins.go` identifies Containerization 0.45.0's `vminitd`
  as guest PID 1. `BootSmoke.swift` and `Helper.swift` use its init filesystem
  through `ContainerManager`. Adding an Ubuntu OCI catalogue entry does not
  establish systemd as PID 1 or a functioning system service manager.
- `Rootfs.swift` builds ext4 files and uses APFS `clonefile` for attempts.
  Guest ext4 does not turn sparse or shared host backing into reserved space.
  This route cannot establish Runtime's journal allocation/durability guarantee.
- The existing helper provides command execution, input transfer and teardown
  through Containerization. A new boot path must supply those mechanisms;
  reusing its command-line arguments does not supply its control protocol.

## Proposed source boundary

For owner review, propose a separate, explicit development smoke path using
Apple's existing Virtualization framework, without a new third-party VMM.
Its Linux boot loader accepts a kernel, optional initrd and command line with
a generic platform configuration ([Apple documentation](https://developer.apple.com/documentation/virtualization/vzlinuxbootloader)).
This establishes API feasibility only: the Ubuntu kernel/initrd, virtio devices,
root discovery and guest systemd capabilities still need real boot evidence.

The first implementation would validate a closed manifest before touching guest
state; attach a private per-run disk; boot Ubuntu's pinned kernel/initrd into
its real systemd; run one bounded smoke; stop the VM; and retain a teardown
receipt on every outcome. No existing class, catalogue default, owner socket,
caller authorization, signer or production admission changes are proposed.
Any edits in owner-only execution/provisioning paths require explicit delegation.

Record the host OS/build, framework identity, helper source/binary hash and
Virtualization entitlement with the manifest. Reject missing identities rather
than adopting whatever kernel or helper happens to be installed.

## Artifact closure proposed for review

This table distinguishes public discovery metadata from executable authority.
No artifact in it is approved for acquisition, build or execution by this note.

| Component | Candidate or requirement | Remaining closure |
| --- | --- | --- |
| Ubuntu | Official Ubuntu 26.04 ARM64 cloud image, published build 20260927 | Bind an immutable acquisition location and authenticate signed SHA256SUMS against an independently approved Ubuntu signing key. |
| Root image | Published `.img` SHA256 `63a93bd5a8d76e33b15ceb5daa3657bd79be804748051ab178e643b0f5da22e7` | Verify actual bytes and format; pin the reviewed raw conversion tool/recipe and resulting image hash if conversion is needed. |
| Kernel/initrd | Extract the matching Ubuntu boot artifacts from the authenticated image | Exact artifact paths, extracted hashes, boot arguments, device support and cgroup configuration remain unqualified. Do not reuse the historical Kata/vminit candidate as an Ubuntu pin. |
| Go | 1.27.0 Linux ARM64; official JSON advertises archive SHA256 `51798d2c42d0e1c6ed7fd9f48728b4193abac9e8aad6dbac2fe96a81f5909bda` | Owner/Architect pin approval, actual archive verification and installed binary hash. |
| CPython | Exactly 3.12.12 | Architect must select/approve a Linux build source and complete build/runtime dependency closure. Ubuntu's discovered default is 3.14.3, which does not satisfy this pin. |
| GNU make | Exactly 4.4.1 | Identify and review an archive snapshot package or another approved build; do not assume the Ubuntu snapshot supplies this version. |
| git, bash, OpenSSH, systemd | Exact package versions from one approved Ubuntu archive snapshot | Fix snapshot timestamp and authenticated package metadata; enumerate all package hashes/dependencies, systemd executable hash and required tools. |

Discovery sources: [Ubuntu release listing](https://cloud-images.ubuntu.com/releases/resolute/release/),
[checksum list](https://cloud-images.ubuntu.com/releases/resolute/release/SHA256SUMS),
[ARM64 package manifest](https://cloud-images.ubuntu.com/releases/resolute/release/ubuntu-26.04-server-cloudimg-arm64.manifest),
and [Go archive metadata](https://go.dev/dl/?mode=json&include=all).
The Ubuntu `release` alias moves: it is not an immutable pin. A matching
checksum-list entry alone is not signature authentication. Private discovery
receipts remain outside the public source tree.

## Finite receiving proposal

Request one concurrent VM, 2 vCPUs and 4 GiB guest RAM. Proposed hard envelope:
80 GiB total disk allocation, including a 32 GiB immutable prepared image,
one independent 32 GiB working disk, up to 15 GiB of inputs/build scratch,
and at most 1 GiB of logs/receipts. Refuse before creation if inputs or scratch
cannot fit. Preparation needs a separately approved bounded reservation; it
must not borrow the later smoke reservation implicitly. Boot deadline 180 s,
smoke deadline 120 s, stop/cleanup deadline 60 s; an unresolved stop quarantines
the run and prevents another launch. These are proposed limits, not allocations.

Use only the owner's distinct new-drive work area after Runtime/Pomar bind its
mount identity, UID, allocation, current floor fit and expiry. A read-only
2026-10-17 observation found macOS 27.0/build 26A428/ARM64, `df` reporting 83%
on system data and 6% on the external drive. The proposed work directory was
absent. These observations neither reserve capacity nor prove Pomar's admission
floor calculation or migration completion. No old-root launch is proposed.

For smoke-only work, require independently allocated working bytes and never
use `clonefile` as a reservation. APFS remains copy-on-write even when a file
has been fully written: this proposal makes no journal reserve, fsync or
host-full timing guarantee. The later journal acceptance stays NOT_READY until
the owner supplies and qualifies suitable backing plus its host-full behavior.
Do not treat a larger drive or guest `fallocate` as that qualification.

## Bounded smoke evidence

Bind all output and receipts to run ID, source head and manifest SHA256.

1. Record OS, ARM64 architecture, boot ID, running kernel identity and tool
   versions/hashes. Resolve `/proc/1/exe` and hash its target against the
   manifest's systemd binary. Require `systemctl is-system-running` to report
   running or degraded; for degraded, enumerate failed units for review.
   Verify the actual cgroup hierarchy/controllers and access required by units.
2. Run a uniquely named transient unit and retain its settled `Result=success`
   and `ExecMainStatus=0`. Keep the unit inspectable until evidence is captured.
3. Start a bounded long-running unit; record nonzero MainPID, `/proc` start
   identity and executable hash, and membership in that unit's actual cgroup.
   A unit name or process `comm` value alone is insufficient identity evidence.
4. Deliberately fail startup with `TimeoutStartSec` on a oneshot that cannot
   finish within that limit. Capture terminal `Result=timeout`. Bound polling
   independently so an unresponsive guest cannot hang the host indefinitely.
5. Stop test units, reset failed state and verify units/processes are absent.
   On failure or timeout still stop the VM, confirm executor termination, delete
   only this run's mutable disk and ephemeral access material, and check absence.
   Preserve failure evidence before deleting the run's writable data.

Use no host mounts or credentials, production inputs, tailnet membership or
inbound exposure. Guest control is an unresolved source interface: prefer a
reviewed bounded vsock protocol if it can supply execution and copy-by-hash;
if ephemeral SSH is required instead, obtain owner approval for isolated NAT,
host-key verification and a per-run key that is destroyed at teardown. Neither
route is implemented or authorized by this proposal. No guest networking or
keys are created during source planning.

## Subsequent acceptance and review holds

The smoke does not qualify Runtime admission. Follow with a reset contract
covering success, failure, timeout, guest crash, helper crash and interrupted
cleanup, with refusal while outcome is uncertain. Agree root-owned fixed fixture
paths/modes and their installation authority with the receiving owner. Then run
Runtime's exact acceptance for `/proc` identity, SO_PEERCRED, pidfd open/signal,
systemd gating/settlement, crash/fsync/lock/rollback and backing-store exhaustion.
Ordering via `Before=` alone is not a successful service-start gate.

Open decisions are the kernel/initrd and artifact closure, approved CPython/make
builds, guest control, storage guarantees, resource binding and Architect design
feedback. Council's mail feedback `zc-pomarguest-slice1-v1` supplies amendments
A1–A8; it does not bind this new source head or grant receiving authority.
Ledger requires an exact pushed corpus record plus SHA256SUMS and an Architect
publication-lane ruling before formal routing. The seat charter states one open
PR per repository; CONTRIBUTING serializes one ready PR, and Pomar identifies
#136 as draft. Architect routing must resolve this seat's publication lane and
shared-fork queue before a push or new PR; draft #136 alone does not settle that
decision. Preserve other seats' reviewed heads. Every commit and PR must carry
`sow: pomar-guest-SOW-01`; freeze any submitted review head.

Validation for this slice is source/document consistency only. No guest boot,
artifact authentication, native merge gate or acceptance result is claimed.
Run and retain the repository's committed-head `make verify` before presenting
an implementation as ready; obtain its finite build allocation first.


sow: pomar-guest-SOW-01

## Execution checkpoint — 2026-10-25T17:22:31Z

Seat: pomar-guest-maintainer; canonical mailbox pomar-guest, generation1 verified by zmsg whoami. Actor/provider: this active Codex tool session on Mac-mini.local, rodbot/UID501; no replacement notice received. No claim of an independently inspected Runtime actor lease. Source worktree remains fa34fe00bf11f9864ad2fa175aca8223b687dd64, clean. Active assignment SOW-01 rev3, PROGRESS.

Outcome owed: pinned Ubuntu26.04 ARM64 disposable CI guest, real systemd/toolchain smoke, reset contract and Runtime's actual Linux acceptance. Consumers cannot use a qualified guest yet. The four-file e667 correction is committed and has 13 isolated author fixtures; full owning gate remains incomplete, not accepted or published.

Governing decisions: Oct24 16:09 operator requires full exact-head owning gate PASS before opening a new PR. Architect msg-architect-architect-xcode-on-page-0632 assigns explicit full-Xcode gate after HUMAN licence acceptance; seats may not administer/accept terms. Seats'06:58 report says its own licence check stillEXIT69; it is not a current17:22 licence observation. Human acceptance has not been received. No failed licensed route retried. Frozen source scope, independent review and normal hook adoption remain binding.

Executed this cycle: resumed the existing inbox13647 to exit0/0 unread, verified mailbox identity, read the established gap report, inspected PR150's unchanged head4a5282cc881da1f16ccb2bd63a6fce3438b2c834 and performed a bounded shell/Git reproduction in NEW disposable own directories. No gate, push hook, source mutation, dependency installation or administrative action ran.

Result: PR150-equivalent cleanup of two variables leaves inherited GIT_INDEX_FILE able to redirect fixture git-add into an outer disposable repository's index. Its index SHA changed0881fbffc729d39b82a3de7a0f02faeacaf39eeba856e9c3692e89cb9e657a65 → e53eb6d95026d719140a1f90530368cf0e94ffc9cedbebaae7d8baf97e5f10c5 and ls-files gained fixture.txt. Control clearing all names returned by git rev-parse --local-env-vars retained identical outer index SHA b7d39664fbf8c16369fb4b2160ccc268fad1c91fc4080e98f5b2258bc4ac81b5. Both outer HEADs remained unchanged. This is conditional inherited-environment evidence, not a claim ordinary pushes always export GIT_INDEX_FILE. Reproduction EXIT0, log SHA2561041f1fd7d7fffd241bcf1394f5b91fe732681cb86d734dc4d20b3259bc3941b. Script and byte-matched log: /Volumes/ZeoWork/zeo-evidence/pomar-guest/hook-review-20261025/{reproduce.sh,result.log}.

Dependency contribution: sent one substantive reproduction to Pomar/Pomar-CC, stablekey pomar-guest-pr150-inherited-index-repro-20261025; no overlapping hook implementation claimed. Existing maintainer is the receiving owner. This is supporting review evidence, not Council approval. Full prior gate evidence remains /Volumes/ZeoWork/zeo-evidence/pomar-guest/own-lane-fa34-20261025/; third gate EXIT2,151401B SHA803db776741935f48331febba2d50ea8437e088916e32f62ebb72802ceca24e8, Swift test launch missing lib_TestingInterop before assertions.

Approved backlog inspected: supported zeo work view shows own pomar/pomar-guest/SOW1 PROGRESS. Previously read Pomar87rev12,91rev2 and Scheduler04rev6 retain their sole writers; no newly delegated guest source seam is established. Managed native receiver/profile work remains Root/Pomar-owned and NOT_BOUND in received records; it is distinct from ordinary author gate permission. Public artifact/build closure and usable Ubuntu guest remain unqualified; no acquisition, new dependency or VM authority inferred.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
| --- | --- | --- | --- | --- |
| e667 correction | Implemented; isolated fixtures pass; full gate fails in environment | fa34fe00; attempt3 EXIT2 and full log above | Confirm human licence resolution, qualify explicit Xcode closure, run one complete unchanged gate | Guest executes; operator resolves licence via Architect/seats |
| Hook publication safety | Maintainer PR open; additional review case reproduced | https://github.com/zeroemployeeorg/pomar/pull/150 at4a5282cc; repro log above | Maintainer disposition/fix, independent review, supported adoption for frozen candidate | Pomar/Pomar-CC |
| Ubuntu CI guest | Not usable; artifact and execution closure incomplete | Established ubuntu-arm64-execution-gap-v1.md; SOW01rev3 | Owner-approved pinned closure, boot/systemd/reset and actual Runtime acceptance | Guest with Pomar/Runtime receiving |
| Managed native receiving | Missing adopted contract in received records | Root/Pomar NOT_BOUND replies preserved in recovery plan | Actual maintained seam/profile adoption or exact source delegation/amendment | Root/Pomar; guest must not duplicate current implementer |

Next concrete delivery action: after confirmed authorized human licence acceptance, qualify the explicit Xcode compiler/SDK/Testing runtime/plugin closure and run ONE bounded full make verify on clean fa34; retain actual individual preflight exits and HEAD/DIRTY/host/start/end/EXIT/full-log SHA. Acceptance is full gate PASS, followed by normal supported publication and owner/Council source receiving; neither this review nor a green intermediate stage completes the guest mission.

Continuation: no build/gate job running. Existing Zeo Messenger incoming-mail wake is the established supported event mechanism; no new scheduler reservation or timed wake has been registered. Waiting condition is actual human licence resolution confirmation and the maintainer's hook disposition. Existing request msg-pomar-guest-pomar-guest-fa34-actual-gate-toolchain-unblock-20261025 plus Architect0632 and Seats0658 retain ownership. No claim of autonomous progress while no job runs.

Publication: this checkpoint is LOCAL pending permitted Ledger carry into the established projects/pomar/evidence/pomar-guest/pomar-guest-SOW-01/ubuntu-arm64-execution-gap-v1.md update and existing council index/docket. Do not republish source/private execution context or the separately held06e6239 provenance corpus. No new Council source case requested. No browser URL or integrated report claim yet. Existing council findings zc-pomarguest-slice1-v1 A1–A8 remain unresolved product requirements; rev3 documentary carry org PR1066 completed records-only, not source approval.

### Publication routing correction — Ledger response 2026-10-25T18:15:02Z

The checkpoint above retains its original evidence cutoff. Subsequent publication fact: Ledger explicitly returned NOT CARRIED (ans_057615577ea297f2). It reports this existing local gap-report path is absent on both org main and its records branch; the preceding request did not supply the complete original bytes. This is peer-reported remote absence, not independently verified by this seat. Ledger also identifies this path as outside the council-cleared main carry lane.

This complete file preserves the existing local report and appends the exact checkpoint. It is supplied for byte-exact filing on Ledger's records branch under the confirmed org path projects/pomar/evidence/pomar-guest/pomar-guest-SOW-01/ubuntu-arm64-execution-gap-v1.md. Branch publication, commit pin and main integration remain distinct. Ledger will return an actual commit-pinned URL after filing and ask the council for the lane line for main; no main acceptance or source approval is claimed. The earlier historical proposal remains historical, not current execution authority. The original checkpoint's local-publication description records its state at that cutoff and is superseded only by an actual later carry receipt.

## ENG-UK exact-head qualification — 2026-10-26T03:13:25Z evidence cutoff

sow: pomar-guest-SOW-01 rev3

Seat pomar-guest-maintainer (mail pomar-guest), active Codex author on Mat; gate provider ENG-UK-0006, rodbot UID503, macOS27.0.1/26A434. Operator02:47 rule supersedes the earlier Mat placement: Mat authors only; all gates/tests run in /Users/rodbot/zeo/seat-gates/pomar-guest, maximum20GiB, disposable checkout removed after evidence filing. No service, actor, credentials or native provider adoption moved.

Executed: fresh HTTPS clone of the seat fork; imported the exact verified complete source Git bundle, not an old worktree; reconstructed HEAD fa34fe00bf11f9864ad2fa175aca8223b687dd64/tree71458a62bd7e178bc1c549a6b0daf272cf286567, source clean, all four candidate blob SHA256 pins equal, full strict Git fsck successful. Existing full Xcode responds successfully on ENG with Swift6.4/SDK27 and matching Testing framework/runtime/plugin. No installation, licence acceptance, administrator action or global toolchain selection change occurred.

Attempt4 ended by its own conservative budget supervisor after a nonzero disk-usage measurement; the stderr was not retained, so its cause is unknown. Last recorded usage was below1GiB and a stopped-workspace measurement succeeded. This is an incomplete supervision attempt, not a source-test verdict. Its5443-byte log SHA2566814c28db811d65a3be955f65df8a641cdd6dd6f39048676309606cf65fcde0b and status remain filed. Added diagnostic capture and one bounded measurement recheck, then ran a new full attempt; no source/test/pin change or test skipping.

Attempt5 ran on ENG-UK from2026-10-26T02:56:02.636542Z to03:09:42.318458Z with clean HEADfa34. Full make verify, make-j1/Go2/Swift2, locked versions, matching full-Xcode framework/runtime/plugin, task-owned HOME/caches/config/temp,1800s bound and20GiB budget. It began before the newly announced GNU make4.4.1 PATH notice; the healthy existing invocation was preserved. Subsequent commands use the operator-announced tool PATH. Maximum observed workspace usage3106611200bytes; no budget threshold breach.

Observed: Go race suite, static ARM64 shim and locked Swift compilation/test linking passed. The Swift test bundle loaded and executed, resolving the former Mat CLT lib_TestingInterop launch failure on the mandated venue. Swift then recorded failures in launchCustodyIsPrivateExactAndNeverReplacesAnIncarnation (FenceIdentityTests.swift:196, caught .executable) and launchReceiptFullFlushFailureIsRetainedAndBlocksReplay (:300, two missing-receipt expectations). After over four minutes without visible output progress following these failures, the already-failing attempt was ended by SIGTERM to its exact helper process group. UID,parent,creation time and full executable path were validated and immediately rechecked; no children were present. Both make/helper groups were absent after reaping. The stop receipt is retained. Full Swift suite did NOT complete, signing was NOT reached, final make EXIT2; no full-gate PASS or baseline-main test is claimed.

Evidence: /Volumes/ZeoWork/zeo-evidence/pomar-guest/eng-fa34-20261026/attempt5/ contains complete make-verify.log,status.json,failed-gate-stop-receipt.json,budget-measurements.jsonl. Raw log83692bytes SHA2567f3749877501356129ce29a478805539d005e1265fea2cbf1bd45565a93140ea, remote/local hash match. Attempt4 is separately filed alongside. These are ordinary author-gate receipts, not native-provider/admission or usable guest acceptance.

Dependency investigation: failing FenceIdentityTests.swift and AgentLaunchCustody.swift are byte-identical in base d1c552db and candidatefa34 (Git blobs39d777f1bcad238e14f2db5643a2b5050ad24dc6 and7eea0a688f7c8f8f7984cc1ee6f39e55e769072a). Existing contributor worktree1045753a5e16cd001c8192ca60a2f0ee92e19acd contains an inert owned executable fixture and writeObserved, directly relevant to avoiding foreign SwiftPM-host observations. It was inspected read-only; no proof of its current adoption or gate success is inferred. A single substantive handoff to Pomar/zeroemployee/Architect asks for accepted receiving disposition and exact base/pin/SOW amendment before changes; no parallel implementation or out-of-scope cherry-pick. Reference msg-pomar-guest-pomar-guest-eng-fa34-fixture-failure-handoff-20261026.

| Work item | Delivery stage | Evidence | Remaining action | Owner/dependency |
| --- | --- | --- | --- | --- |
| Exactfa34 owning gate | Ran on ENG; failed in Swift fixtures | attempt5 EXIT2/logSHA above; source clean | Receive existing fixture fix/base, exact coverage/pins, then full gate | Pomar/zeroemployee receiving; guest gate |
| Prior Testing runtime gap | Resolved on ENG venue | Full-Xcode bundle compiled, loaded and executed | Retain same complete closure for qualified rerun | Guest; no Mat fallback |
| GitHub WIP backup hook | Source-corrected, adoption unproved | Existing63397088; Runtime02:15 disposition | Independent review/gate/quick-text integration/adoption | Pomar receiving; existing Runtime contributor |
| Crash preservation | Verified | Fork recordsbf472; complete source bundle498a42be | Supported source WIP publication after adoption | Guest with maintainer route |
| Original Ubuntu CI guest | Not usable/accepted | Charter/SOW and historical gap report retained | Approved artifact/boot/systemd/reset/Runtime acceptance | Guest with Pomar/Runtime |

Next concrete action: obtain owner-selected receiving fix/base and exact SOW/pin treatment for the known fixture work, then one clean full owning gate on ENG. Do not repeat the unchanged failing gate, waive assertions, claim a baseline failure without running it, create a competing writer or open a new PR before full PASS. Current source stays frozen and crash-bundled. Native guest image/tool/reset/admission closure remains unfinished independently of host gate progress.

Continuation: no gate remains running; the established Messenger incoming-mail wake carries owner decisions. No timed gate or scheduler wake registered. One ENG checkout deletion was started only after complete evidence filing and quiescence verification, under the operator's cleanup rule; its completion is recorded separately below. No Mat gate/build/test job or second deletion is started.
