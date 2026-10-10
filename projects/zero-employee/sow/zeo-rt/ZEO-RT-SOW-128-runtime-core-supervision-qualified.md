---
sow: zeo-rt
rev: a
n: 128
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-127-runtime-core-focus-and-supervision-recovery.md
requested_by: "operator directive 2026-10-10: focus on ZeoRT's unique execution responsibilities after messaging separation."
status: HELD
lifecycle: DECISION-RECORD
issue_first: false
done_when: "The interrupted-supervision repair has exact-head red/green, full Runtime and signed publication evidence, and its review packet is preserved without bypassing the current publication identity policy."
restaufwand: "Publish the qualified source and records only through the operative authorised identity route; Architect has been asked to resolve the App cutover versus the still-valid R41 publication grant. Review and integration remain pending. Continue existing predecessor fencing, isolated supervision and resource admission."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: bd6c61f78393b143708411f58b1eab1cb35a98ec
last_head_work_repo: 639d127b417eda4f41317cb3069d8975d9bdbfb5
ledger:
  - claim: Interrupted supervision preserves the exact admitted command for newly persisted intents
    state: HELD
    commit: zero-employee@639d127b417eda4f41317cb3069d8975d9bdbfb5
    check: "ENG-UK UID504: identical regression fails on base in all eight cases; candidate focused race tests, make verify-runtime and separately signed make verify-publish RELEASE_BASE=origin/main pass. Source remains unpublished and unmerged."
  - claim: Existing source gates remain binding at this exact head
    state: HELD
    commit: zero-employee@639d127b417eda4f41317cb3069d8975d9bdbfb5
    check: "Trusted controller ci local receipt verifies PASSED/exit0 for request 974fed80631385684de859d1af4ff3dd612965bc9ec42be125631778f508d909, head639d127b, baseb57a16b2, plan20a1cfbf and logadf449ac. No publication, merge, installation or runtime admission follows from the receipt alone."
---

# ZEO-RT-SOW-128: qualified Runtime core repair

ZeoRT's active product lane is **safe, recoverable actor execution**. The first delivery under Rod's focus instruction repairs interrupted supervision using the existing lifecycle state machine. It persists an immutable command intent before Issue, then reuses that command if the following supervision event was interrupted. Principal probes and peer coordination commands preserve the same ID, generation, authority, instruction and expiry. Recovery can process provably pending work; a possibly injected, injected or expired operation does not become a fresh provider request.

The scope is newly persisted intents. Legacy orphan commands created before the intent file existed still need explicit reconciliation before any future live writer cutover. This is not a migration that guesses which old operation to adopt. Current endpoint and effect admission still run through Controller.Issue. Production's existing per-policy single-flight supervision remains necessary; this patch does not claim a cross-process writer election or adversarial store containment.

## Exact-head results

Head `639d127b417eda4f41317cb3069d8975d9bdbfb5`, based on independently read-back main `b57a16b25e442f822d2f42d2da49dbb5dc707c17`, remains clean in the owned session checkout. The same controlled event-commit interruption regression fails against base in all eight cases: principal and peer phases, each pending, possibly injected, injected or expired. On candidate, reopening the stores and running normal processing preserves complete immutable command equality and original command IDs. Only pending work produces one new injection; all other cases produce none. Focused race tests pass.

Full `make verify-runtime RELEASE_BASE=origin/main` passed on ENG-UK-0006 as zeobuild UID504, completing at `2026-10-10T04:32:18.362Z`. Evidence copied locally and verified against the terminal manifest:

- regression-before.log SHA256 `7bdd51b83dfc8c553eb0deceb3454de9ba419d9af75403319b33ac9213c1bb2a`;
- focused.log SHA256 `375dab86635e06af67e428c722048aea43b9dfbbbdc2b2e94d29051dfb8aa6ca`;
- runtime-gate.log SHA256 `2db94498bd20473cc76440ccfba7e4fce2c20a6b8c7aa6918be418fdeaa0beb0`.

The distinct signed publication gate passed at the same head/base, completing `2026-10-10T04:36:09.152926Z`. The existing adopted R41 controller and signer were used in place; no key was read or exported by the recovery operation. Request `974fed80631385684de859d1af4ff3dd612965bc9ec42be125631778f508d909`, installed plan digest `20a1cfbf592fc54e1bb2649cc2a37a99b0836c56ecdf4926a0e36b88ff5a7e1d`, frozen source digest `2cdb9af152e9ade46f9f65b58b308ae50a49a5e1a9e466529619ed7819fc9f95`, and verified output log SHA256 `adf449ac0a888302697682cf7d5931c9a88d9c7116ba7fbe045803ddccbf3e4f` (13008 bytes). Trusted `ci local receipt` independently verified the signed record, with PASSED/exit0 and matching remote terminal outcome.

Both executions used the currently verified shared host-lock helper, final 0.67/core load and disk admission, the pinned native tools, two Go workers and the 2GiB Go soft limit. The first publication queue timed out after fifteen minutes without acquiring a slot or starting a candidate; its exit3 and log remain preserved. After the full gate's normal release, a new ordinary acquisition succeeded, with actual holder PID21590 and child21615 recorded. Release followed verified terminal completion, and the holder exited normally. R41 remains cooperative same-UID coordination, not hard process isolation. No foreign lock, process, service, actor or VM was altered.

Local evidence and the prepared review description are under `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/runtime-core-supervision-20261010/`; native-v1 and qualification-v1 preserve separate exact-head results. Earlier receipts remain historical. The source bundle is available for Architect review at SHA256 `2e32006b9a83a4166ef6d765a02a2f89f50f660a46ff09a2a80adcfd7b7bd7d4`.

## Publication and narrow peer returns

Source publication is HELD on the operative identity route: Rod's App-only direction and Architect's onboarding plan supersede the intended shared-account end state, while the prior bounded R41 publication grant remains time-valid. RT asked Architect for the actual current route rather than assuming that shared-account pushing or actor-created PRs remain permissible. No new source PR or remote source push is claimed. These records can remain committed locally for the existing importer if no authorised records push route is available; Ledger's current records notice explicitly permits that. No invented document transfer route is used.

ZeoConnect's requested Broker1.2.1 pin was independently recomputed from local Git object `707bb91b0f846fae5ddc64fd4cdbc80fb2c503a3`, path `contract/broker-contract-v1.md`: SHA256 `dc2e951fa128b01fb3756ad6b8b3a774d5549145ac4dbc9be21da5906626e874` matches. This is a byte-pin acknowledgement, not a provider-operation or runtime grant. Messenger's return accepts the narrow Runtime authority/fencing adapter and keeps its communication schema, store and transaction implementation; its design thread is closed, without asking RT to rebuild messaging.

## Next core criteria

1. **Predecessor fencing and reseating:** inspect and exercise the existing exact run/session/generation boundary. A timed-out lease, disconnected channel or silent actor can trigger suspicion but cannot prove that the predecessor stopped. Late predecessor effects must be refused; unavailable execution evidence holds replacement. Account provisioner prerequisites remain separate and unchanged.
2. **Supervision isolation:** preserve the current single-flight slot until actual worker return, and prove an unresolved provider/project lane does not prevent unrelated actor heartbeats and commands from progressing. Keep liveness observations separate from successful work receipts.
3. **Resource admission:** bind host/provider allocation to its real owner, incarnation and capacity epoch, with bounded work and reproducible admission evidence. Missing observations mean unavailable capacity, not an inferred seat or an optimistic budget. Same-UID cooperative CI evidence is not a hard resource-isolation claim.

No merge, deployment, signing of a Runtime installation artifact, restart, actor seating or runtime admission was performed. All findings, decisions, exact-head evidence and pending work are filed in the SOW chain: yes.
