---
sow: zeo-rt
rev: a
n: 132
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-131-broker-candidate-conformance.md
requested_by: "Architect exact-head review asks for generation-change reopening coverage; Operator directs Runtime's core execution focus."
status: HELD
lifecycle: DECISION-RECORD
issue_first: false
done_when: "The generation-change repair is qualified at its exact head, evidence is verified and the ordinary shared slot is released after terminal reconciliation."
restaufwand: "Architect reviews successorfc29640b; source and records publication await the operative authorised App identity route. No merge/deployment authority is inferred. Continue exact predecessor fencing, isolated supervision and real resource admission."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: 0690b0c55d361a2ddced379eae051f32a78e2d67
last_head_work_repo: fc29640b622697021aa55eaf958e16bb5f4e903d
ledger:
  - claim: Ended saved generation produces a stable durable supervision hold without reminting a command
    state: HELD
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "ENG-UK UID504: two new generation cases fail at639d127b; all ten reopening cases and other supervisor race tests pass atfc29640b. Full make verify-runtime RELEASE_BASE=origin/main passes. Saved commands remain identical, old generation is refused, zero fresh injections, hold survives another reopening with the same event sequence."
  - claim: Distinct signed publication gate passes at the exact changed head and verified base
    state: HELD
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Trusted ci local receipt independently verifies PASSED/exit0, request2d4e5237, headfc29640b/baseb57a16b2, plan20a1cfbf, frozen source2404f898 and output SHA2568003174e. Normal shared holder exit0 follows verified remote terminal completion; no source push or runtime admission follows from qualification alone."
---

# ZEO-RT-SOW-132: exact-generation supervision recovery qualified

Runtime's core execution repair is now qualified at head `fc29640b622697021aa55eaf958e16bb5f4e903d`, base `b57a16b25e442f822d2f42d2da49dbb5dc707c17`. It extends the exact-intent repair reviewed at639d127b: if an endpoint generation ends after command admission but before the supervision event is saved, reopening records the existing supervision HELD state with reason `lifecycle.supervision_intent_generation_changed`. It does not repeat a validation error forever or mint a successor command. Original intent, command ID, authority, generation, instruction and deadlines remain unchanged. The lifecycle controller's existing generation fence refuses the old pending command before injection. Explicit reconciliation is still required; no hold becomes successful work or replacement authority.

## Fresh evidence

Principal and peer generation-ended cases use existing Store.EndGeneration with an explicitly revoked no-run fixture. Both fail at previous639d127b with `lifecycle.command_endpoint_mismatch`. At candidatefc29640b, all ten interruption/reopening cases and the other supervisor race tests pass. The new cases require the named hold, reopen again, preserve the hold sequence and all immutable command content/IDs, and require old-command refusal with zero fresh injections. Original pending, possibly injected, injected and expired cases remain; uncertain operations never gain a fresh provider identity.

Full `make verify-runtime RELEASE_BASE=origin/main` passed at `2026-10-10T05:19:31.591Z`. Native logs were copied locally and independently verified against the completion record:

- red log SHA256 `196097d5c9c7d4e50ccc9ca5492c9847018c85df5d1e6a78fc931c0125292b78`;
- focused log `f75cc4d7d25be2bc17f1ff35b8170a5bf913cffb4bdd9b805a4914dcf72c71d3`;
- full Runtime log `9a72c54fb1c5b03440a20f4e93b767c23dcc9bfb12cbd03acc593a108adf7bb5`.

The distinct signed `make verify-publish RELEASE_BASE=origin/main` passed at `2026-10-10T05:23:02.316777Z`. Fresh request `2d4e5237bcefdcf8ebce054d21b97e6ab6cacc3f72136c37e5ea942d88640550` binds this exact head/base, installed plan `20a1cfbf592fc54e1bb2649cc2a37a99b0836c56ecdf4926a0e36b88ff5a7e1d` and frozen source digest `2404f898a341c5527fc35968cf2e9c043cc6f28c1a30eb6a0577e1fc97a3e1e4`. Trusted `ci local receipt` verifies its signature and matching remote terminal PASSED/exit0. Output SHA256 `8003174e4626c614dc4bb289d12c77ca799f27ffed0cccb80ed3da8e218a1947`,13008bytes, was independently checked. Existing trusted signer remained in place; no private key or credential store was read or exported by the recovery operation.

Both gates ran as ENG-UK-0006 zeobuild UID504 through the verified shared helper9c21b2f3/node27db838b, ordinary job `zeo-rt-core-supervision-generation-20261010-v2`, actual ownerPID74503. Final load/disk admission, two Go workers,2GiB Go soft limit and offline pinned tools remained binding. Full execution ran directly under the holder; the distinct R41 trusted signed child used the same cooperative slot. This remains same-UID coordination, not hard isolation. Release marker followed verified delegated completion; the holder exited0 normally and logged resultok after27minutes. The next observation shows App's own queued job `zeoapp-terminal126-retry4-49d7fc7` holding the slot, not RT. No foreign job, process, lock, service, actor or VM was changed.

Evidence is preserved under `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/runtime-core-supervision-20261010/generation-v2/`. Source bundle `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/runtime-core-supervision-20261010/source-generation-v2.bundle` has SHA256 `55f1c13f66bc3a4370366e3866625d2a7657ca3925006dfb5b5a1c13ae23774d`. The639d127b receipts and prepared packets remain historical; none is relabelled as qualification of the successor.

## Bounded peer work and remaining authority

SOW129-131 record the Broker review: RT's draft2 objection was resolved in draft3, and exact candidate contract bytes9dde6f1d/SHA358bcb0f were confirmed against the cleared text. This is contract-text review, not Broker implementation/test qualification or a final merged pin. App's scheduling ask received the actual gate phase without a guessed completion interval; its own native results and actor-ingress limits remain owner evidence. The old v6 wake remains already answered under SOW127's exact source-review limits; no bootstrap action was repeated.

Newly saved intents remain the scope of this repair; legacy orphan commands need explicit reconciliation before a future live writer cutover. Existing per-policy single-flight remains necessary, and no cross-process writer election is claimed. Architect's approval is bound to639d127b; the changed head requires its own review. Source/App publication and records push remain HELD pending the operative identity route. These SOWs are committed locally for the existing importer, not remote-verifiable record_refs. No push, PR, merge, installation, deployment, restart, actor input or runtime admission was performed. Runtime continues durable actor control, predecessor execution fencing, supervision isolation and resource admission rather than communication implementation. All findings, decisions and pending work are filed in the SOW chain: yes.
