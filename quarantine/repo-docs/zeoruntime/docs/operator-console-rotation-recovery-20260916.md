# Principal console recovery after managed rotation — 16 September 2026

## Source and incident

Compared exact Git archives: current main ce13119c03eb950316542530a762f88dc1d7e881 and installed coordinator 9446498713f46c9713c7907f5ce04c3092716b26. Source archive SHA-256 values: main 4a684231d60d073ba378f5a6f2a48461fa83d1b7d4d9e3f1d075550c968fe3fa; V4 78e59a2384df3a63a70d8781b5db59a7ffd14ce4d33a51110a5d31379ee883ff.

Runtime completed rotation_4888eced248c72849d83 at 2026-09-15T21:31:34Z. Lifecycle generation 2 became ACTIVE, predecessor RETIRED, but relay still described the predecessor session. Merely changing the console endpoint fails its session match check. The supplied evidence reports main ce13119c's Linux/native qualification and publication complete; no requalification is part of this recovery.

## Scope

This adds `zeo principal reconcile-rotation` as an explicit local Operator recovery command. It changes only the address metadata of the existing relay decider after verifying lifecycle and organization evidence. It does not promote another relay instance, create a provider, change a capability lease, alter the organization binding, or restart the coordinator. It is callable by a new client against the existing coordinator's read APIs.

Required flags: `--runtime-root`, `--relay-root`, `--instance`, `--rotation`, `--authority`. Relay root must be the exact runtime-root/relay directory; binding root must be runtime-root/organization. The supplied rotation must be COMPLETE with an actual RETIRED predecessor, ACTIVE unexpired successor, increasing generation/epoch, matching plan identities, accepted handover/review/orientation receipts, and the authoritative organization binding. These observations are repeated under the relay principal lock immediately before the conditional canonical write.

The existing decider id, provider and workspace-write authority are preserved. Its predecessor session and worktree must match exactly. Canonical history retains old address fields and the rotation id. Native terminal attachment, old branch and old base SHA are cleared because lifecycle rotation does not prove those successor values. The canonical address change is atomic; instance metadata is a projection. Repeating recovery with the same rotation/session is idempotent but still requires current live verification. Unrelated address changes, expired binding, changed decider and ambiguous endpoints refuse.

The console verifies ACTIVE endpoint state, unexpired endpoint and current organization binding at startup and each dispatch, in addition to its existing relay session/write-authority checks. A retired endpoint no longer silently opens as a usable console. Future rotations still require an explicit supported recovery; automatic follow-across-rotation is not implemented here.

## Run and validate

Download `zeo-console-rotation-recovery-v4.sh` to the Mac mini. The script builds from pinned ce13119c in an isolated worktree, verifies source hashes, runs focused Go race tests (including existing Principal authority and console tests), commits locally and builds before applying recovery. `--reconcile` invokes the supported command only after all gates pass. Without that flag it prepares the client and prints a separate reconciliation command. No service restart is performed in either mode.

Open the printed console.sh. `/status` and `/last` must show generation-2 records. An old HELD command may remain HELD even if the provider later answered. Do not resubmit a completed qualification. The script saves original relay authority, coordinator configuration, endpoint state, recovery result, local commit, patch and binary digest. Those snapshots are evidence, not files to restore over live authority.

Validation here: installer Python/shell and Go syntax parsing plus payload checks. Go 1.27 is unavailable in this execution environment; Go compilation, race tests and connected acceptance must pass on the Mac. This is an Operator-directed local recovery, not signed CI qualification or independent review. Submit its emitted patch and exact local commit through normal reviewed delivery.

## Remaining blockers — do not claim these fixed

1. OUTCOME_OCCURRENCE dispatch/prompt exists but ActorReceipt.validateIdentity omits it from allowed results. Merely adding it does not establish a complete authorized execution path.
2. Generic actor control issue does not bind/check a capability lease. The proposed operation strings repository.write, delivery.review-request, ci.qualification and console.install have no matching production enforcement call sites in these snapshots. A lease file alone cannot establish the claimed execution coverage. Coordination messages still carry the installed read-only envelope; this client does not change it.
3. Claude follow-ups are injected after the acknowledgment timer while the original turn can still run. The full original instruction is included again. After the configured follow-ups, HELD prevents ordinary late-result collection. Preserve held history and reconcile late evidence separately; do not declare no effects occurred.
4. The supplied acc67ff3 result arrived at 23:38:06 after Runtime marked HELD at 23:37:44. Late output is not automatically surfaced. No historical command is relabelled here.
5. Rotation ends without automatic work continuation. It must eventually carry a durable, admitted continuation and surface attention when unavailable. This recovery grants no autonomy admission.
6. Console lacks ongoing tool-activity visibility and late-result inspection. Repeated stale timer turns consumed attention without advancing obligations.
7. Supplied ActorReceipt consumed_at values sometimes postdate coordinator ingestion; reported wall-clock times are not reliable execution-time proof. Use authoritative recorded timestamps and consider contract validation in follow-up work.

Outstanding organization obligations: close console documentation/installation through reviewed delivery; SOW43 automatic Runtime PR checks; remaining repository migration and Actions retirement; issue693 local inference; Architect/durable inbox and repository separation. Restore legitimate execution admission through a separate bounded reviewed change, not by weakening this recovery's checks or changing prompt wording.

## V2 fixture correction

The first Mac run stopped in TestPrincipalTransferFreezesOnlyPinnedPredecessor before reconciliation, reporting processidentity.executable_unavailable while inspecting a copied system sleep executable. That result alone does not establish the exact macOS restriction. V2 uses a copy of the running Go test executable as a user-owned helper, waits for an explicit readiness signal, and then applies the same production kernel identity checks and real stop-event assertion. No test is skipped and no production process check is relaxed. A short private /tmp directory also keeps the fixture Unix-socket path within macOS limits. The failed V1 directory is preserved. Go execution still requires the Mac gate.

## V3 stop-event assertion correction

V2 passed fixture identity and promotion but failed its wait-status assertion: raw 4479 is 0x117f, encoding SIGSTOP (17) on Darwin. Go's BSD syscall.WaitStatus.Stopped implementation explicitly excludes SIGSTOP and Continued includes it (https://go.dev/src/syscall/syscall_bsd.go). The fixture requests WUNTRACED, not WCONTINUED. V3 checks the raw stopped encoding and exact SIGSTOP signal alongside the exact child PID and successful wait. It retains actual kernel-event verification and does not accept a signal request alone. Production process logic is unchanged. Both earlier failure directories remain preserved. Mac tests remain mandatory.

## V4 canonical-record test correction

V3 passed the cmd/zeo suite but failed TestConsoleRecoveryRelayCASAndReplay. The test mistakenly treated BootstrapPrincipal's returned instance projection as a canonical authority record: it looked up decider_instance_id and decider_write_authority in a record with instance_id and write_authority instead. It also derived the baseline authority generation from that projection. V4 reads Store.Authority after bootstrap and compares canonical records on both sides. It explicitly requires non-null baseline identity, write authority, provider, and repository fields, with field-specific failure messages. No production source changes from V3. The same focused race tests remain mandatory before reconciliation; all prior failure directories are preserved.
