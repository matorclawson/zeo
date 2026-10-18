---
sow: zeo-rt
project: zero-employee
n: 236
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 235
requested_by: "operator directive 2026-10-12: discuss with Architect, workplan and implement all six Grokbot lessons"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-durable-continuation-20261012
branch: zeo-rt/durable-continuation-20261012
last_host: matormini
last_head_sow_repo: 0c9eccfc1a522403cd2efd5f0eb48e81cab1c0b4
last_head_work_repo: 06407562881cf8437fe6784532a3752b6d938a32
next_three_acts:
  - "Return qualified exact source and publication refusal to the Architect"
  - "Continue dispatcher and bounded resume-context increments after pinned delivery contract review"
  - "Prepare the one-session setup sections and actor policy from authoritative inputs"
---

# Durable continuation increment A: owned event metadata qualified

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: first source increment qualified; review, publication and live adapters pending.**

The operator instructed RT to discuss the six Grokbot outcomes with the Architect, work out the plan and start implementation. SOW-235 was committed and pushed before implementation at 0c9eccfc1a522403cd2efd5f0eb48e81cab1c0b4, SHA256 7380ee2aeb78edb64dbcc21b69fc874cdcec32c99a93d68e28683dfea9a20974. The plan and bounded owner-interface question were sent through Messenger. The plan divides all six outcomes into observation, durable dispatch, compact continuation context and two-host qualification. No outcome is dropped because one adapter is unavailable.

# Source and behavior

A separate worktree preserves approved cac0349a. Source commits 180dcf6b and 06407562 add the first increment, now frozen at 06407562881cf8437fe6784532a3752b6d938a32 on zeo-rt/durable-continuation-20261012. The final courier is qualification-v2/source.bundle, SHA256 8d34bd748351ad89b7c9e3c6727bab90735d04497360d0f37086eaed2c8233f3, prerequisite cac0349af2a59c98d51a482b00a5876215489d13. The patch and per-file hashes are retained. No code moved on the previously approved source branch.

CodexDriver now retains a bounded metadata snapshot from its already-owned app-server notification reader and exposes ObserveAttention. Fields bind endpoint generation, seat, binding, provider thread, controller incarnation and process incarnation, with sequence, actual last event time, turn identity/state and goal state/time. No turn items, objective, raw error, transcript or response bodies are exported. No provider RPC, model turn or goal effect occurs when the snapshot is polled. Polling cannot refresh freshness or claim material progress.

Matched start/completion events establish a completed boundary. Failed and interrupted turns remain separate. Cold idle/completion and malformed starts cannot inherit an old completed boundary. A predecessor completion cannot overwrite a newer running turn. Metadata from another provider thread is ignored, controller/process/generation changes refuse or reset the observation, regressing clocks do not advance it, and a closed/stopped provider is unavailable.

The existing attention planner gains an opt-in require_goal_observation flag for Codex bindings. Missing, unknown or stale goal coverage suppresses ordinary ACTIVE-work continuation. Fresh none permits the existing no-mail work nudge. Active native goals suppress duplicate work nudges without suppressing independently due mail; paused, blocked, completed and limited states suppress work continuation. This does not create goals or correlate a foreign objective automatically. The future live adapter must bind authorised objectives to the admitted work packet and stopping condition. Non-opted-in callers preserve their old occurrence digests; opt-in changes the effective policy fence. Existing focus, cooldown, batching, original-age and consumed-key behavior is reused.

Eight new top-level tests cover session/endpoint/process fences, stale polling, late events, failure/interruption, cold/malformed boundaries, body-free goal metadata, missing/stale goals, no-mail continuation, mail independence and policy identity. The existing fake app-server test now emits supported started/completed notifications and verifies the exported observation through the real driver reader. The approved low about hostNativeNow is closed by a comment forbidding t.Parallel for tests replacing the package clock; no production deadline was changed.

# Actual qualification and preserved first failure

Candidate behavior ran only on ENG-UK-0006 as isolated zeobuild UID 504 under the qualified ordinary host wrapper. First attempt v1 waited behind DuckTyper, acquired its own original holder 63647, failed preparation because the cloned baseline lacked prerequisite 18ba644d, and released normally after one second with exit 1. No tests ran in that attempt. Its log and original exit remain retained; it is not relabelled a source test failure or a PASS.

For v2 RT independently verified its existing broker-wire checkout at cac0349a, cloned it without hardlinks, and used a bundle based on that exact prerequisite. Original wrapper holder 27443 admitted on 2026-10-12 at 03:33:55 UTC. The exact commands passed:

- go test -race -count=1 -timeout=8m -v ./internal/lifecycle ./internal/orgseatregistry ./internal/localci
- make verify-publish RELEASE_BASE=origin/main, with origin/main fixed to 18ba644db104732968210cb5fff5f9d39a37ce39

The focused log contains 1,275 passing test/subtest result lines, not 1,275 distinct new tests. The repository gate additionally checks the five changed packages including brokerdoor and publish and reports GREEN. Its governance, vet/content checks and changed-package tests passed; no unrelated full-suite rerun is claimed. The exact completion is 2026-10-12T03:38:55.826Z, source clean, wrapper exit 0 with normal result ok release after five minutes. Focused SHA256 f32a9b7e41c2a4dee07a89f1c1efac5d89331fb7a1f6fd260418157d41a821e2 and repository-gate SHA256 e6c8fd896a1e436b74330141992ea372d79ee9090ab4064464f510b2e667d269 were independently recomputed after retrieval. No native holder remains owned by RT for these attempts.

# Six-outcome workplan status

| Outcome | Current implementation state | Remaining acceptance |
|---|---|---|
| Supervisor outlives actor/host | Existing work and recovery journals retained; before-build scheduler stage defined | Install qualified independent scheduler and prove restoration/fenced handover. |
| Meaningful event wake | Owned Codex turn/status/goal observation implemented and tested | Authenticated fresh host observer plus supported queue adapter; actual no-mail work turn. |
| Selective attention | Existing planner retained, native-goal duplicate guard added and tested | Actual safe-boundary dispatch with busy/focus/flood and operator correction tests. |
| Durable checkpoint recovery | Existing reservations/UNCERTAIN and consumed keys retained | Adapter reconciliation and scheduler-crash-after-acceptance experiment. |
| Small useful context | Workplan defines bounded objective/decision/blocker/checkpoint/evidence capsules | Source integration with existing capsules, restart/compaction and bounded helper handoff tests. |
| Responsive versus productive | Typed event metadata cannot claim progress; existing material clocks remain distinct | Current-task checkpoint correlation and separate host/accepted/started/read/progress live view. |

Messenger ans_030ee34528719686 reports NOT_AVAILABLE for the bound one-shot attempt, exact host/user/session/generation interface and body-free per-item read/route export. It will send the proposed seam spec and fixtures before build. RT acknowledged this dependency without inventing a deployed contract or opening a private store. This first increment has no production scheduler, remote observation authentication, queue adapter or two-host live acceptance. It is not described as a deployed heartbeat. Native goals remain observation only and opt-in authority is still required before any future goal effect.

# Publication transition and other routed work

Architect relayed the operator's interim fork-push transition: existing shared rodbot credential, matorclawson fork, zeo-rt branch prefix, expiry 2026-10-26. RT independently verified the Runtime fork and parent. SOW-235's earlier proposed principal prefix is superseded by the exact source branch recorded here. The normal push to the fork was attempted and refused with exit 1 by the unchanged RULING-437 hook: no direct seat push; a signed receipt and trusted zeo publish route are required. No hook bypass, new credential, gold push or PR publication occurred. The exact failure is retained and routed to Architect with the frozen qualified bundle. The previously authorised signed-policy controller/helper deadline renewal remains necessary to establish an executable publisher route.

Architect confirmed policy/actors.yaml in Runtime is the proposed authority home and asks for its schema/first file, subject to operator ruling. No such authority file exists yet. The actor census, role/repository/prefix rows and transition will be drafted in a separate before-build increment rather than inventing deployed grants. He also requested the merger service-account/custody, za-architect cutover and gold-ruleset sections for one combined setup session. RT returned the dependency order, requested actual ledger allocation and signed merger release/CLI inputs, and preserves this additional responsibility while continuing the operator's heartbeat priority. No account or service mutation has started. ProfRod was told actual merger readiness is not established; its reported ready PR is owner evidence, not a live RT queue observation.

The deploy-on-merge designs for ProfRod and ZEOconnect remain to be reviewed against the shared deploy component. Routine PR/review/merge/release/deploy matters are routed to Architect, with no operator approval request. Actual merge pins for Broker 1.4.1 at 1b2f7fb2afe84aa235b68e154131bc9ed94709f0 were independently read from GitHub and recomputed: base, PR part and fixtures match the announced hashes. No Runtime 1.4.1 adoption occurred, and the explicit no-reply pin notice received no reply.

The next source increments remain active work, not dropped or marked shipped from this first qualification. The central live requirement is unchanged: unfinished admitted work must produce a real started turn and task evidence on both hosts without a manual prompt, while busy actors receive bounded batches and ambiguous delivery is reconciled rather than repeated.
