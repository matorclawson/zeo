---
created: "2026-09-12"
genre: sow
lifecycle: RECON
"n": 60
project: zero-employee
requested_by: operator
schema_rev: 17
sow: runtime-go-only
sow_repo: rodriveracom/org-zeroemployeeorg
status: FINDING
supersedes: runtime-go-only-SOW-59-record-notarized-runtime-pin-and.md
updated: "2026-09-12"
work_repo: rodriveracom/zero-employee
---

**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Record installed Go MCP witness and read-only launcher plan

This advances SOW59 at `d706950982e6e0c5bf587b861ffc48c3f018892d`. Its 21:30:55Z observation cutoff remains unchanged. This finding closes observations at **2026-09-12T22:09:25Z**. The previously notarized and privately installed Go runtime was actually executed for one finite MCP protocol witness. A separate qualified Go bootstrap invocation generated the canonical launcher plan without applying it. Neither operation reconnected an existing client, switched a launcher or stopped a production consumer. The migration remains incomplete.

The [filing index](../../evidence/runtime-go-only-sow60-20260912-v1/filing-index.json), SHA256 `f84e242a28401ffb57d4f841f54958a039f4f31753b71b07b26bd52d7aac03ad`, binds 54 complete text copies totaling 261,872 bytes. It preserves preparation versions and independent reviews, the first MCP startup failure, corrected invocation, every actual request/response/call stream, launcher preparation and execution, independent postconditions, dormant package-only recovery, the source-grounded prerequisite audit, and fresh provider observations. Executables remain in private custody and are represented by exact identities, not embedded executable bodies. This filing does not run Python or add Python source to the runtime repository.

The installed binary remains source `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`, version `0.13.0`, signed SHA256 `23835ce2be03d726384aa0d56853725888ea7f19f7499cf0e6c466ed0a92afbd`. SOW59 retains the complete exact-source Go qualification, distribution receiving, Application signature, standalone Apple Accepted ticket, native notarization check and product installation proof. Its private pin is `/Users/rodbot/.local/lib/zeo-go-only-20260912-v1/pins/23835ce2be03d726384aa0d56853725888ea7f19f7499cf0e6c466ed0a92afbd`; manifest SHA256 is `18e41ea17689f85a5b2bf81ec99d642b807c56297088d7824ef784a8b75f24f2`. The historical installation result's runtime_executed=false remains true for that earlier operation; the later witness below is a separate execution event.

## Actual MCP protocol witness

Independent source review traced the qualified command dispatch into explicit MCP registration and scanner/handler paths. The selected initialize, tools/list and ping requests do not invoke tool handlers, corpus reads, relay sends, a daemon or subprocess commands. The tool descriptor set is assembled in memory. This review is not an exhaustive operating-system syscall confinement claim. Its source and complete reviewed supervisors are included in the filing.

The first admitted outer Ruby invocation failed in the system Ruby automatic startup before the executor or Go binary loaded: rbconfig.rb runs uname, which was unavailable under an empty PATH. The complete tool failure is retained; it is not fabricated into separately captured stderr. The first explicit post-failure clock was 21:50:33Z, not a claimed exact invocation timestamp. The evidence root and intended captures were absent. One administrative absence probe also had a Ruby syntax error, corrected without a candidate invocation. This failure was diagnosed and explicitly retried, rather than silently discarded.

The corrected outer v3 retains the exact worker-authored Go supervisor v3 and adds the system startup PATH only to the trusted Ruby layers. Ruby, uname and rbconfig file hashes were freshly checked. The actual Go child still receives an empty PATH, private empty HOME/TMPDIR, cleared environment and exact finite input. The inner limit is 20 seconds and 256 KiB per stream; the outer limit is 90 seconds and 64 KiB per stream. The corrected outer permits seven seconds after TERM before KILL, allowing the inner two-second termination and three-second drain. Only the newly created unreaped process group may be signaled. Source review, previous findings and their corrections remain separately recorded.

The actual corrected operation ran **21:58:57–21:58:58Z**, Go PID32262. It invoked only the installed binary with `mcp-server`, exited zero and recorded no error, signal or truncation. Result SHA256 is `7f313a09adabf1e36e1f1af84328ca6f82c4dcc8d65e46d89fe13540501d6bd8`. The exact 289-byte input hashes `51ab9a77648062f1ba9c167fca30c0db6840f14a8ab1994c77c602c5e8107ad6`; the complete 2,323-byte output hashes `fc0efc9178f42aa59209501d0a162e5479069857475f7a68b060e1f5e0565f8b`; stderr is empty. Principal read all three complete responses and independently rehashed the streams.

Initialize returned protocol2024-11-05 and server zeo0.13.0. Tools/list returned exactly ten descriptors: zeo_doctor, zeo_inbox, zeo_orient, zeo_relay_ack, zeo_relay_receive, zeo_relay_resolve, zeo_relay_send, zeo_relay_status, zeo_triage and zeo_verify. Ping returned an empty result. Input was consumed through EOF and private work/home/tmp remained empty. No notifications/initialized or tools/call was requested. This is a direct three-method protocol witness, not full MCP conformance, corpus behavior, social-connect onboarding or actual client reconnection.

## Actual launcher plan

Principal independently reviewed the session worker's complete proposal v2, runner v2 and outer v1, and the product PlanLaunchers, VerifyGoArtifact, canonical and outsideCheckout paths. Plan generation reads the installed pin, embedded Go build identity and existing launcher metadata; it does not invoke native signature tools or mutate launchers. The explicit reference points to a preparation document whose barrier state is NOT_ESTABLISHED. A nonempty reference is a label, not proof that consumers are paused.

An initial administrative entry failed to parse because its inline Unicode prose lacked a Ruby UTF-8 source declaration under LC_ALL=C. Its four identical line-12 multibyte errors occurred before evaluation, with no admission, captures or candidate invocation. The explicit retry adds the encoding declaration; immutable runner, proposal, interpreter and outer packet hashes are unchanged.

The single actual qualified bootstrap operation completed **22:07:36Z**, PID62793, exit zero, no error, signal or truncation. It generated the 1,224-byte canonical JSON plan with SHA256 `8b1c3675fb81bacb99b9e33aa5cd49af97a2a441d64d3c79097437fe9d4f55a0`; stderr is empty. Result SHA256 is `28ae87a49ab5a6202a81b731061c0b3d603025a7616b6270da0ec521a95a7d69`, state LAUNCHER_PLAN_GENERATED_BARRIER_NOT_ESTABLISHED. The full plan and exact argv are included inline through the evidence inventory.

The plan binds bin directory identity, source/version, signed pin and manifest digest, and both existing uv launcher targets and device/inode/UID/mode identities. The expected journal remains absent. No apply, recover or consumers-quiesced flag was passed. Principal's independent 22:09:25Z readback rehashed both operations' complete call streams, installed binary and manifest; checked the relative sow-lint alias, empty witness workspace and absent journal; and compared every recorded launcher/configuration preimage. All matched. No process was stopped and no existing client was reconnected.

## Remaining requirements and source movement

The source-grounded prerequisite audit separates the launcher and daemon contracts. Launcher plan/apply/recover does not intrinsically require an Ed25519 approval or a VM. Actual application still needs the exact reviewed pin/preimages and a real consumer pause through the two individually atomic launcher changes or recovery. Existing MCP processes have multiple Codex parents; the transcript census is not a durable kernel identity or permission to terminate unrelated sessions. Available tools did not expose a client reconnect operation. An actual client restart and observed use remain necessary after transition.

Governed daemon approval uses the existing Operator private key and a correctly enrolled fixed public anchor. The anchor `/Library/Application Support/ZEO/cutover-operator.ed25519.pub` was absent in the recorded audit. Independent public-key fingerprint checking belongs to enrollment/provenance, not a fabricated daemon CLI flag. Apple signing is a separate authority. The roughly94-GiB requirement comes from the selected R432 VM template and reserve policy; it is not a runtime CLI minimum. The dedicated native custody qualification still needs its qualifying venue, while the recorded host has roughly22GiB available.

The package-only recovery proposal is dormant. It reuses the verified nine signed commands and payload without resigning, and proposes five bounded package/signature/payload-list operations only after the existing Installer key's measured interaction barrier is resolved. No executable recovery runner or successful package exists. The failed original prefix, separate27 native signature checks, future package result and later decoding must remain a truthful composite; the failed prefix must never be relabeled as the old successful28-call shape. Package notarization and recipient installation remain unreached. No keychain unlock, ACL change, retry or credential probe occurred here.

Fresh GitHub observation found PR115 APPROVED at new head `9cbe1904444e7d3e2f58da9c4d541af0f8a08829`. The complete compare response shows a merge of main07238c into727 with no changed files. Its native checks succeeded, but the earlier ci/zeo/runtime receipt belongs to727 and is not an exact-head receipt for9cbe. The new head therefore needs its own admitted qualification/check publication before merge; no receipt is forged or approval bypassed. Org PR698 remains OPEN/REVIEW_REQUIRED at d706 with both observed checks passing. These provider records do not prospectively certify later evidence commits.

Runtime main's zero-Python source inventory and the private archived Python repository remain established in SOW59. Nine org-hosted active Python callers still await protected mirror admission and qualified Go caller deployment; their replacements already exist. Source completion does not retire selected legacy services. Stable release publication, Installer authorization, daemon authority/custody qualification, real consumer transition, protected review and retained Swift app acceptance obligations remain unfinished. ZeoConnect social sign-in and installation approval remain the proposed product connection; no SSH certificate exchange is introduced as onboarding and no sibling implementation is claimed delivered.

The immediate continuation is to publish the complete updated flat elders record, qualify the new unchanged-content merge identity truthfully, and complete each operational requirement when its concrete prerequisite exists. This resting finding records completed witnesses and exact remaining work rather than claiming overall migration acceptance.
