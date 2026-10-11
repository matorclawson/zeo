---
sow: zeo-rt
rev: a
n: 111
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-110-bounded-first-answer-lookup-owner-review.md
requested_by: "operator directive to implement peer feedback; Messenger supplemental owner review ans_ec291b14009469bd at exact0c020412 identifies premature index admission."
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: false
done_when: "Empty/partial index regressions reproduce premature admission against old source; repaired exact head passes fresh shared-lock focused/full race, vet and isolated CLI fixtures."
restaufwand: "4 Runtime/Messenger integration units remain; production completeness evidence and index backfill belong to the secure IO adapter unit."
abweichung: DISCOVERED-WORK
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger-worktrees/zeo-rt-separation-20261009
branch: records/zeo-rt
work_branch: codex/rt-communication-core-20261009
last_host: matormini
last_head_sow_repo: e8770232f41d848543a0e31e9394b62c0c09de31
last_head_work_repo: 883a12724490b614490b641037e6d8a69e08071c
ledger:
  - claim: Indexed first-answer recovery explicitly checks completeness after predecessor fencing and falls back only for declared incompleteness
    state: FINDING
    commit: zeomessenger@883a12724490b614490b641037e6d8a69e08071c
    check: "Fresh ENG shared-lock focused race: empty incomplete index recovers the original answer/time/ack generation, partial index cannot hide a contradictory durable answer, unrelated exchanges progress, readiness IO errors refuse without fallback and older unattested stores use the scan."
  - claim: Repaired exact head passes fresh module and CLI qualification with failed receipts preserved
    state: FINDING
    commit: zeomessenger@883a12724490b614490b641037e6d8a69e08071c
    check: "ENG-UK-0006 shared-lock job zeo-rt-answer-completeness-green-20261009-v2: fsck, go vet ./..., focused race, all-package race (66 top-level tests), isolated inbox-order15/wake11/council26 assertions all pass; source clean, normal child exits and lock release. RED00d3d3e reproduces duplicate admission; failed9ddf5dd test-helper run retained."
---

# ZEO-RT-SOW-111: Explicit answer-index completeness admission

Messenger's supplemental owner review ans_ec291b14009469bd covers exact0c0204124b80285da4d661badfb78e49a68eaf53, independently of the earlier97b port review. It accepts immutable IDs and the optional lookup tradeoff, index-before-post ordering, strict indexed scope/contradiction refusal and error handling, but finds one real omission: implementing AnswerPostIDs alone enabled the index, even if backfill was incomplete. An empty index with a durable orphan answer allowed a second operation to write a second answer. SOW110 correctly stated completeness as a requirement but did not enforce an explicit readiness decision in the engine. This filing corrects that omission; no earlier record or receipt is rewritten.

## Change and retained boundary

The optional AnswerPostLookup now includes AnswerIndexComplete() (bool, error). After current-actor fencing, while holding principal and original-post locks, recovery checks that explicit attestation before candidate lookup. Complete=true with nil error enables indexed recovery. False with nil error means incomplete/uninitialised and uses the legacy full scan, discarding partial candidate shortcuts. Any readiness IO/validation error refuses before candidate lookup, scanning or mutation; an error is not treated as ordinary incompleteness. A store implementing only the old candidate method no longer satisfies the optional interface and safely retains the scan. Core TransactionStore, CurrentAuthority and Participant interfaces stay unchanged.

The adapter must attest verified completeness for the actual store and current writer custody, based on durable backfill/verification evidence. The engine cannot prove a dishonest or corrupt adapter's assertion simply from a boolean, nor does this change provide that production evidence. The explicit default-false decision prevents method presence alone from declaring absence. Backfill under exclusive writer custody, secure IO checks, old-writer fencing and candidate-before-post durability remain required. The interface grants no migration, provider or lifecycle authority. Existing answer IDs, operation identity, original reply/body/time and acknowledgement generation are preserved. Index candidate IO errors still refuse; only an explicitly missing post after durable candidate publication is skipped.

## Regression evidence and correction caught by verification

New reopened-store tests deliberately expose an empty or partial index over pre-existing durable answer posts. An empty incomplete index must recover the original answer and refuse a changed operation. A partial incomplete index showing only one of two durable replies must use the full scan and refuse the contradiction without completing fan-out or changing the original. Both cases fence a stale actor before readiness/lookup/scanning and allow unrelated commands to progress. Additional tests refuse readiness IO errors for both reported-ready values and retain the legacy scan for stores exposing only the old candidate method.

Test-only RED00d3d3e316b6961ef182c65be17acabd3d803f1b, tree d63c6a02fe310afe344703cd61e6b2f69560cd16, bundle SHA256658003cdf2ccbb95ed4050d9c8b5464c201986cba1590633a6c26520faace7d1 compiled against the old engine and failed as intended. The empty-index case returned nil instead of message.already_answered, demonstrating admission of the changed answer; the partial case failed the expected contradiction verdict. Log SHA25690276186b1f1ae4c87740830441d004282cad271de980c69141dcb78259c656e. Shared helper job released normally after1s.

First repaired candidate9ddf5dd4b489824879aada77fe8544f3a0f0ce67 passed vet and the readiness/error/index checks but failed the unrelated-exchange section of the reopening regression: its helper posted from bound alice at generation1 after the fixture advanced to generation2. This was a test error, exposed by actor.generation_stale, not a green gate or evidence to weaken fencing. The helper now explicitly posts and acknowledges at generation2. The failed run stopped before full race/CLI, child exit1 and normal lock release after4s. Focused log SHA2566507327b85c3692d6de03ec95dc32c3c0678e0b55d48e5fabbafd37a97df1fbd is retained.

Final GREEN head883a12724490b614490b641037e6d8a69e08071c, tree ae2cea21526e8b37fc39de92ca1a59638f95f979, bundle SHA2563aaae2b49c6b9e0d65ebf19a2a2d7ee8a96b92d09ee768494feb8c79cbc1f2f3: verified ENG-UK-0006/zeobuild UID504, pinned helper9c21b2f3 and node27db838b, two workers and offline modules. Job zeo-rt-answer-completeness-green-20261009-v2 acquired the shared lock, ran22:48:12Z through22:48:58Z,46s, and released normally. Data volume62% with344GiB free. Fresh fsck, all-package vet, focused race, all-package race (66 top-level tests over four packages) and isolated CLI inbox-order15/wake11/council26 assertions pass. Focused hash09db70087ec80dff83dc848d3f47df9474141b4209137acc5825887b6f53b92a; full race hash4c7c62b64fd16e5d2635445d4c36feff8f3873a800e58d7b2934df41a0edddc7. Downloaded logs match the exact manifests and source stayed clean.

All three runs, reproducible scripts and SHA256SUMS are preserved under projects/zero-employee/evidence/zeo-rt/answer-completeness-20261009/. Source and records publish normally; fresh exact head replaces PR13's current qualification. SOW106/110 results remain historical and do not cover this changed head.

## Disposition and carry-forward

Return the completeness seam and exact source/results to Messenger's owner for final supplemental review. Architect receives a concise informational follow-through with this record, keeping earlier and changed-head reviews distinct. No new merge/account/controller assignment is inferred from any acknowledgement.

This is a qualified communication algorithm/fixture change, not an installed production index, historical backfill, secure Runtime adapter, arbitrary power-loss proof, signed Runtime gate or authenticated Check Run. Live mailbox scan cost remains unchanged until one owner-controlled adapter/index adoption is separately qualified and deployed. Continue secure IO/current-authority adapter work, authorised restart/carry projection, exact published dependency adoption and fresh Runtime integration verification. Keep the issuer/builder gaps and301-patch inventory in their filed states. Existing backups/original worktrees and prior receipts remain preserved. No merge, install, restart, credential read, uncertain provider retry or runtime admission occurred. All findings and decisions this round are filed in the SOW chain: yes.

