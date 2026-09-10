---
sow: operator-runtime-restoration
n: 60
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 7
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator renewed continued recovery 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW 59, committed and pushed at 165fd669. Principal continues execution under the operator's standing instruction.

The independent isolated Go gate PASSED at f381cb9866d73b8e783c10af30ce7530cdd99aa9. Request c4abd3b7629b5469e96a71a7373b635edd14654c5a2384e9915b9dd5dc1eb309 completed 2026-09-10T10:42:58.349123Z. Whole 5178-byte log read, SHA256 5c6ab16088c6aaf195a6da2e96dc27bed15b69ec22f16565f6cbe8e76a1ffdc6 verified against accepted35 receipt. Format, vet and race tests passed in all 31 Go packages, including the corrected terminalactivation actual-exec regression and bridge subprocess suites. Full gate v15 remains RED on Python; this partial PASS does not authorize publication or imply production bridge wiring.

Root authored an independent container-only process harness against public relay APIs. No live corpus is read or written. Three simultaneous OS processes attempted first bootstrap: exactly one succeeded. Two simultaneous OS processes attempted promotion from the same explicit prior owner: exactly one succeeded. Public load/list/resolve agreed on one winner after both races. A third scenario exposed a real regression: heartbeat loads an active Principal, pauses at its save boundary, a separate retirement process returns successfully, heartbeat then saves the stale row, and final load reports active. The completed retirement was undone. This required neither crash nor adversary. The fixture also permits correctly serialized retirement to wait for heartbeat; it requires the final terminal state, not lock-free retirement.

Process-review v1 FAILED at f381cb9, request b8efea17157a89142f830d9fafa9edf64e0dd9380ab0318a9ff8a60bf2759ece completed 10:48:58.982257Z. Whole 12672-byte log read and verified, SHA256 5e89df003505a199909848e98c015872eb086ff7e9a81f7d41a7e6865899ddab. Exact readable harness principal-process-review-v2.py, worker plan, receipt and complete log are in recon/runtime-principal-process-review-20260910-v1. Version 1 was prepared but never executed; version 2 avoids requiring a correct lock implementation to run retirement without waiting. Root sent the failure to Master; the existing Python owner is restoring shared serialization and terminal-state preservation. The canonical authority record did not eliminate the need to serialize status, a decision input.

Root reviewed the in-progress bootstrap recovery and required deterministic reconstruction of the approved identity. Merely changing the false claim that missing rows are rebuilt into a message asking the operator to repair them leaves a recurring manual cost and permits a newly supplied runtime/thread to inherit existing authority. Master endorsed retaining immutable reviewed binding in the canonical record, which makes a missing projection reconstructable and a redirected registration rejectable. Owner is implementing it; no acceptance claimed. Watcher lock path must derive from the same durable queue root; leaving it a free input permits two watchers to take different locks over the same queue.

Bridge commit b43b2bfae3990b5424dd7e1255e8bfd1d939d953 now appends immutable per-attempt fences with endpoint generation and derives RunWatcher's lock from Controller.Store.Root. It also reconciles durable attempt records against local Injection evidence. This establishes dispatch evidence only; receiver consumption still needs the real acknowledgement path. Isolated Go review v2 is running at this exact head, request 1869adf0f6bb1b84730c7f0f1bca309b8dd5948a1a4c63aa08bf9f3d2ba97b6c, runtime root validation-go-review-v2. Python remains under serial ownership; no bridge production caller or live canary is accepted.

The live fleet baseline now ties all 31 tmux panes to their latest PROVIDER_STARTED event and recorded provider/server kernel identities. Accepted35 terminal console-status returned VERIFIED_RUNNING for all 31. Full event file hashes and complete pane set were unchanged across readback. All 31 launch-verification credential windows are STALE, separate from process liveness; no credential refresh was attempted. Baseline in recon/runtime-live-fleet-baseline-20260910-v1 captures exact observations and readbacks. It is a baseline before any cutover, not evidence that a live cutover occurred or survived.

Root read bridge SOW 2's already-filed concrete CLI proposal at lines 224–240, cmd/zeo/bridge_watcher.go, and asked Master to disposition ownership immediately. Waiting for a proposal already present was unnecessary. Root recommended one concrete configured command path with real queue, registered resolver, acknowledgement and watcher behavior; incomplete configurations must refuse rather than use fixtures.

Primary-source correction: https://code.claude.com/docs/en/cross-session-messaging documents inbox sockets for scripts and hooks. Contrary to bridge SOW 2's stronger claim, macOS/Linux authentication lines are optional; messages without verified child status undergo ordinary inbound controls. This does not establish the external message schema, installed-version behavior or a successful unattended route. Root forbids extracting another process's tokens or asserting a false sender permission class. The already-bound terminal adapter may serve Claude and Codex subject to actual provider-map wiring; native transport research should not block that implementation. Exact messages are in recon/runtime-principal-review-20260910-v6.

Claude bridge work continues in the documented fresh-context recovery with unchanged model and permissions; no new policy refusal observed. Signing still awaits explicit operator approval after Claude's separate automatic tool rejection; native VM custody remains held. No live Principal or Sparring was seated, no authority was handed off, no daemon was replaced, and no candidate tests ran on the host.
