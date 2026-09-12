**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — installed cutover prerequisites distinguished from autonomous qualification

# Installed Go cutover readiness, bounded follow-up

This is a read-only finding under the Principal's current Go-only commissioning. It supersedes no source or execution admission. No candidate binary, tests, signing operation, service mutation, credential value, private key or broad environment listing was executed/read. Recorded at 2026-09-12T16:51Z; metadata observations occurred earlier in this audit, not atomically at this timestamp.

## Input identity and evidence boundary

Initial clean org worktree: `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeoruntime-go-only-20260911`, branch `principal/zeoruntime-go-only-20260911`, commit `ceb858046d4f4a35eabd6c1b2e5a156d7c956e79`. Initial clean runtime worktree: `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-go-only-20260911`, branch `master/runtime-org-support-public-20260912`, commit `b105bbc9475cd302e8f2c1da06dc147641269d4b`. Principal concurrently advanced them; final source descent reoriented to clean org `6a302edde5f8998b846e6d42a5ad873039f50d6b` and runtime `117e8972a1cd5270ac757191d34d3ba8a81e9b83`. No worker changes were made.

Primary decision input read in full: org `projects/zero-employee/sow/runtime-go-only/runtime-go-only-SOW-52-record-archive-acceptance-and-native.md`. SOW52 binds filing index SHA256 `0e1ad69e17c4a2b5cc01e8106ec93ade44728b21d188f47ec70c3fe1254b3b19`. Earlier SOW38/39 preview and SOW50 signing/admission passages were read selectively. Runtime `docs/migration/go-only-installed-consumer-preimages-20260912-v1.md` was read in full; selected passages of `go-only-cutover-readiness-20260912-v1.md` and actual bootstrap/native custody/admission implementation were descended. Earlier readiness prose is not promoted over SOW52 or current observations.

SOW52 records full v21 at `9801dd4d5ba17e9632d1b5ad9eb33c41b3d417c1`, request `e0b34937e748acd19b90aac2568b3d6d3ed4e3f9d60d17cf574bec2142ac9d2a`, PASS including actual registry 6/6, watchdog 35/35 and the non-dry-run refusal. It also records full v22 at `e31ce9e380d54bf4bc90d24b0f27013cd4b752f4`, request `6f333971508b265219b685269965049c8c48d448918edcb129b11d5624c2bb7a`, PASS. These are record-based qualification facts, not tests newly executed by this audit.

## Exact bounded metadata observation

`ROOT` means `/Users/rodbot/.local/share/zeo/go-only-migration-20260911`. Explicit named paths only were checked using lstat; no recursive key search or key contents:

| Path | Observed metadata |
| --- | --- |
| `/Library/Application Support/ZEO/cutover-operator.ed25519.pub` | absent |
| `/Library/Application Support/ZEO/ci-policy-admission.json` | absent |
| `/Users/rodbot/.local/lib/zeo-go-only-20260912-v1` | absent |
| `ROOT/launcher-adoption-20260912-v1` | absent |
| `ROOT/launcher-plan-20260912-v1.json` | absent |
| `ROOT/bootstrap-preview-receiving-v1/preview-admission-v1.json` | regular, mode 0600, uid 501, gid 20, 1,353 bytes |
| `ROOT/bootstrap-preview-receiving-v1/preview.json` | regular, mode 0600, uid 501, gid 20, 742 bytes |
| `/Users/rodbot/.local/bin/zeo` | symlink, mode 0755, uid 501, gid 20, target `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo` |
| `/Users/rodbot/.local/bin/sow-lint` | symlink, mode 0755, uid 501, gid 20, target `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint` |

The preview admission's recorded SHA256 is `563f0aebc37a5f92cadb667fee915940b869cca8ba57a5fee34fd36bf1651951`; that is the SOW38 binding, not a hash remeasurement in the metadata-only act. SOW39 already records successful read-only preview and unchanged aliases. Repeating that preview is not the next missing installation step.

## Watchdog source callflow and parity finding

At the org source above, `tools/seat-watchdog/cli.py:73` ensure constructs a false/default or file-supplied SystemObservation at lines 82–87, calls service_doctor.ensure and prints its receipt. Status/doctor at lines 96–116 similarly consume injected observations; doctor explicitly refuses absent fixture input. `service_doctor.py:56` derives fields from the supplied observation; repair branches at lines 87/91 append modeled repair descriptions, not launchctl commands. Ensure at line 137 only returns the Doctor-derived enrollment receipt. Retire at line 177 returns a dictionary; it does not stop a process. CLI sweep at line 129 refuses missing dry-run at 135 before parsing typed state and calling pure sweep_tick. Plist at 172 likewise refuses live mode at 174 and only renders/writes supplied output data.

Original `inbox_scan.py:60` retains a real gh read helper, but it is not wired into that CLI or a scheduler. Go retains that helper in `internal/orgwatchdog/support.go:74`; the bounded source search found its declaration, not a production caller. This is retained dormant capability, not a live schedule acceptance claim.

Actual Go `cmd/zeo/org_tools.go:39` invokes orgwatchdog.Run. `internal/orgwatchdog/command.go:205` refuses non-dry sweep/plist; lines 215–240 use typed fixture observations and Doctor/Ensure/Retire, and 242–260 parse typed sweep state and invoke SweepTick. `internal/orgwatchdog/doctor.go:27`, `:76`, and `:87` retain observation-derived reports and modeled receipt semantics. The original watchdog had no live supervision implementation to migrate. Inventing one is additional functionality, not a missing Go parity correction. This is a bounded dataflow finding, not a claim to have re-audited every runtime subsystem.

## Concrete next actions and authority boundaries

1. Principal may continue final-source release qualification/receiving, exact artifact-bound installation planning and consumer quiescence coordination autonomously. Existing launcher implementation already supports reviewed preimages, pinned install, durable recovery and explicit quiescence. The paired links are not jointly atomic. Current MCP processes require separate owned restart/reconnection evidence; changing the aliases only changes new process selection.
2. Final Darwin installation must use the final artifact after signing, with its new digest. `internal/bootstraptools/install.go:134` returns preview before signature verification; apply enters verifySignature, checking codesign, exact TeamIdentifier and Gatekeeper. Recorded Developer ID public identity/team does not establish accessible private signing material. Request a credential action only if the approved signing route actually requires it; do not infer unavailable private keys from absent installation files.
3. The fixed Ed25519 anchor and signed admission are absent. SOW50:56 still lacks an established approved signing-key identity/path and separately approved fingerprint. Identify the existing approved signer, prepare the concrete envelope, obtain its signature and provision the corresponding public anchor through the bounded procedure. Missing installed anchor alone is not proof of missing private key. Do not manufacture replacement authority. `internal/runtimecutover/ci_policy_admission.go:53` loads the fixed admission without caller path/environment override and verifies its trusted anchor.
4. Principal supplied a fresh observation of zero org mirror environments and zero secrets; this audit did not repeat provider queries or inspect values. The protected environment and separate source-reader/proof credentials are the remaining provider setup, not generic administrator OAuth. Offline admission authoring already exists; a second implementation is unnecessary.
5. Preserve native custody, both-relays-unavailable recovery, signed installer receiving and Operator visual acceptance. Hosted kernel success does not substitute for them. SOW52:33–41 records a real same-volume AliasRecord rename failure in both ambient and owned APFS venues. That mandatory current gate is stronger than the archived installer gate; it is an actual commissioned implementation/acceptance gap, not an invented missing Python guarantee.
6. Archive appendix acceptance and the earlier bootstrap preview are closed. SOW52:45 records the independently received, private, archived remote and unchanged historical subset. Do not present them as outstanding work again.

Later Principal-supplied update, received after this audit's underlying reads: bounded recovery removed 35 guest directories, and the org Makefile g2 candidate actually ran all tests/controls successfully except one historical ruling446 snapshot collision; Principal/authoring are correcting it. This advances SOW52's ENOSPC/pre-execution observation. It is explicitly a supplied later fact, not independently received log evidence here. Accordingly the next action is the bounded collision correction and qualification, not repeating storage diagnosis or assuming org activation has passed.

The next Linux receiving scope starts only after Principal signals publication of exact `117e8972a1cd5270ac757191d34d3ba8a81e9b83` following v23. No workflow polling, run dispatch or download was performed for that future attempt. Prior receiving v5 success and v6 producer failure are method references only; neither supplies new artifact identities or a preselected 42-file count.
