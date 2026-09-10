---
sow: operator-runtime-restoration
n: 66
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuation 2026-09-10 with judge dredd oversight
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW65 at9c068e97, committed and pushed. Operator-authorized restoration continues. Published runtime50d28c5 remains the last full-gate accepted revision; new receipt codefc289ee3 and supervisor configuration commitscd9eada6/4098e484 are not accepted for deployment.

Native Claude delivery now has matching sender and receiver proof under ordinary controls. PhaseB v3 attempt2 session248bbfb2-2d7f-49e6-93bc-fd794ace526e advertised permissionMode default and tools=[SendMessage], used inbox/tmp/cc-socks/43727.sock, called toolu_01Tst5rBVPqAMTatgncNGGLJ once with exact target master-zeoruntime-repo1-d5 [e2c2ff] and the approved payload. Matching PreToolUse hook events show exit0. Native tool success:true returned msg_id4b0e5733-6856-4951-9319-e777dbe1fbcb. Final result success, cost0.278468, no permission denials, empty stderr. Complete8913-byte output SHA2564820f8632c52c516700f5cccfb5013f08afa9b1b5c91e8e69193831203527797 is preserved.

Root independently matched Master transcript's actual inbound event9f8c11e5-3bdb-4116-9272-72aaeffbbb6f at2026-09-10T12:41:37.490Z: origin.kind peer, verifiedPeerPid43727, identical native msg_id, sender uds:/tmp/cc-socks/43727.sock, fromMode prompting, recipient session733518e4-d1e5-47a0-9195-9bcdd41a7fe0. Hashing origin.body yields exact approved payloadSHAfd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955. This is actual receiver-origin data, not only a model summary or a sender success label. Master separately computed the same payload digest and filed runtime-master-delivery SOW14.

Master's native RECEIVED reply at12:42:05.631Z failed ENOENT because the short-lived courier had already exited. Fresh native enumeration confirmed its absence. This proves the sender/receiver lifetime asymmetry and need for durable acknowledgements; it does not prove a working production Poll, exactly-once processing, restart replay or Codex delivery. The supported Claude-to-Claude canary crossed without keystroke injection or permission-mode changes.

Fresh discovery used sessionee147a80-abf2-4774-9a6a-b3032d3a21d6, default ListAgents only, matching hook exit0 and actual Master ref. Final session state was budget_exhausted after0.3272225 against0.30, distinct from the already-successful tool result. Output21378bytes SHAe71088ff02dc077ecf3054a49c05ee3646408ef4dec87c6ebc8891591c7940b2. Root fully reviewed guardv3 SHA551d1137c207c40b1d0b71b00108054faed1fa8c2c356e91de1a3a8d85d32382 and settingsSHA4eae51961c66e39ff22436c324125e4dfdce961d61163064ca2488a0a8a83b86, and required the actual payload in the fresh child's prompt, not an undefined placeholder phrase. Hook startup/timeout limitations remain.

Independent receipt CI atfc289ee3a54ec5175f6e7354459b6317b4b682b2 ran all17 cases:13PASS,4FAIL. Accepted35 requestfed957788958deac001449b5426877fa66234a9746cf48f45bb5e5dae510d85b, planruntime-bridge-receipt-review-v2, digestcff161b646f5982dc94bfcc2b286a934442c6bc9e5ba9a427d5f93ca3446c4d0, completed12:42:38.138628Z. Entire31696-byte log verified against accepted receipt SHA37b6bcb91c91db4d037b40fb49789ae4ab26016e7cba94dccb8a183bb6af57db. All output and errors were enumerated; only the already-reviewed base64 transfer-command bodies were collapsed for display. Runtime receipt readback agrees.

All ten sequential receipt tests pass, including positive control, legacy-only, incorrect recipient/incarnation/attempt, queued0, retired recipient, stale receipt after redelivery/failure, and replacement-session rejection. Real-process ack/redelivery and legacy-ack/redelivery races pass. Actual tick rebind during transport preserves the original target. Four failures remain:
- Recipient rebind completes while ack is paused after load_instance, then ack succeeds with stale identity. Sourcecause: register takes principal.lock only for seat_type principal; Master/Sparring use nullcontext. The earlier assertion that all registration took that lock was overbroad.
- Tick rebind between its initial destination read and begin_delivery_attempt yields actual transport targetreceiver-a but frozen delivery_incarnationreceiver-b. Tick ignores the returned frozen target and uses its earlier independent read.
- A second begin_delivery_attempt silently advances1to2 while the first remains unresolved, replacing in-flight attempt identity.
- A new attempt after an already-consumed attempt can be acked before transport completes because begin preserves prior acked state.

Master received the exact executed failures and assigned correction. Required properties are common registration serialization, actual transport driven from the frozen attempt, unresolved-attempt ownership/fencing, attempt-bound callbacks, and refusal of acknowledgement before observed completion. Harnesses receipt-v3, race-v4 and transport-v2 are preserved. They run only inside isolated CI with120second subprocess deadlines, not host fixtures.

The preceding reviewv1 request83bfcacd6a9e860e6b46abc8b310c1e9a52d5e995d6d9a1750843605f4daaa0d failed controller-generated workflow YAML parsing before any candidate test. Log838bytes SHA0905c2a5ca1f9e678734d558f79dd496a7971d12ae75afff37d8aac72c2f51d9. Root changed only runner command transport into a separate readable versioned script, preserving the same candidate and assertions, then executedv2. Do not countv1 as a candidate failure. No CI is currently running; next independent reviewv3 follows corrected code and full gate18 remains outstanding.

Supervisor owneraebd0545c3601cdf4 ran scratch host bridge-watch fixture processesA..F, including a later env-i version. Root corrected the test venue: separate host processes, tmp paths, empty queues, long tick intervals and environment scrubbing do not satisfy R435. Those results are withdrawn from accepted validation. The worker reports each owned process exited; no broad process signalling is authorized. Static preparation/build is distinct from fixture execution and from reviewed operational activation. Master explicitly enumerated permitted and forbidden acts to remove the ambiguity in the phrase isolated proof processes.

Root reviewed committed pin-zeo-executables-v1.sh in full and returned it before apply: existing executable reuse trusts executable presence/name without the claimed hash check; .venv zeo --version does not bind the actual module/source/dependencies; symlink points into editable installation; generated pinned-bin inside source can dirty the checkout and break claimed rerun behavior; unexplained stale paths are deleted/replaced; interrupted two-artifact publication lacks the claimed atomicity. Requested versioned correction uses explicit private output outside source, full identity/manifest, validated reuse or refusal, exact Python source binding, and recoverable publication without deleting unknown paths. Supervisor config remains uninstalled with unresolved executable/endpoint placeholders.

Seating SOW14's allocation refusal was from raw guarded git worktree add, not the directed terminal workspace prepare/allocate transaction. Root read the supported allocation implementation: it validates the target-seat profile, persists an allocation intent and invokes that profile's pinned Git/environment. Master was directed to use that authorized transaction instead of widening raw Git grants or rerouting the refused raw command. If clean source preparation requires operator-side allocation, prepare exact transaction inputs for root; no invented missing capability. SOW14's no host candidate-code execution ever wording also overstates R435: candidate TESTS are excluded, while the authorized operational startup/registration still must be completed.

No new Principal or Sparring process has yet been accepted as seated. Their allocation/preparation proceeds, but Claude Sparring registration remains held on accepted35 project.relay_foreign_instance compatibility. A separate shadow ledger or runtime-tag swap is not accepted. The live fake dryrun-principal row remains retired with evidence in SOW65; no canonical Principal bootstrap has yet been performed. Root's deciding authority remains operator-grounded, with originalMaster93826/root24803 protected. Signing and native VM custody holds remain. Work continues.
