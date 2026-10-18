---
sow: pomar
project: pomar
n: 56
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 55
requested_by: "operator directive 2026-10-11: distributed Pomar over Tailscale, callers independent of host; Architect PR120 review and factory topology ruling"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/distributed-pool-20261011/source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: b75cbc80992df073a6ae9694861d316656ce888b
last_head_work_repo: 2d03a51cc873b9513ea686cc6b95b3af348f578b
restaufwand: 4
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Qualify and submit the host-independent documentation/comment correction source increment for Architect first review"
  - "Continue remaining I2 reservation/restart custody, pressure/native coverage and host-bound typed waits before signed installation"
  - "On full I2 merge start I5 pool source using the existing host inventory binding; independently qualify each executor before placement eligibility"
ledger:
  - claim: host-independent-pool-product-contract
    state: DESIGN
    check: "none — clarified existing P2 design; distributed placement and enrollment are not installed"
  - claim: local-fit-first-I2-increment-merged
    state: HELD
    commit: 49c3d49dbd8b856159fae9305fe54f850b59696b
    check: "Architect exact-head review and GitHub merge; no installed capacity or whole-I2 completion claim"
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** HELD

# Host-independent pool and reviewed source corrections

The operator reiterates that Pomar is distributed: ENG-UK and other Pomar hosts on Tailscale must contribute capacity, and the host must not matter to the caller. This makes existing reviewed P2's user-facing contract explicit. It is not a replacement design, a change to factory ownership, an implementation claim or permission to silently restart a service. Preserve the reviewed I1-I5 sequence and the operator's withdrawal of host-exclusive/no-VM ordinary admission rules.

## One product interface, many hosts

Seats submit the job, class and required capabilities once through the released Pomar CLI. They do not clone a repository, choose ENG versus matormini, supply an administrator/build account, or pass a host-local socket/workspace path. A local host being full cannot by itself queue a job when another eligible host fits. The fleet reports one job identity and selected host; host names are useful observations, never required application inputs. Current CLI behavior is still local-manager submission; this is the required fleet contract, not an already shipped command.

Any supported Pomar service reachable on Tailscale can be enrolled through normal product setup. ENG-UK and matormini are initial inventory/qualification targets, not a fixed routing table or special-cased pair. Discovery uses stable node/manager identities and the existing authorized transport/inventory binding; reuse ZEO-RT's existing interface if published rather than create a competing runtime registry. Enrollment retains manager recipient identity, protocol/version, executor capabilities and approved per-host policy. Reachability is observed separately from eligibility. A host without a compatible executor remains visible with its missing capability; no host-specific source checkout is required from its callers. Administrative host provisioning stays with its owner, using the released product path; routine job placement does not require another council review.

Placement uses fresh CPU/memory/disk/pressure and retained allocation coverage per host, filters capability/class/seat policy, and chooses among feasible hosts by the existing reviewed utilization rule. Each host atomically checks and reserves its own budget. There is no cross-host execution lock or blanket no-live-VM predicate. Setup serialization inside one manager's existing critical section must be measured and separated from execution overlap; releasing a wrapper alone cannot establish maximal processor utilization. All supported hosts advertise their actual topology and capacity; equal CPU counts do not fabricate equal executor throughput.

The durable coordinator journal prevents the same intent from being dispatched twice. Its per-intent authority ordering is not a fleet-wide one-job execution limit. Unknown reserve/dispatch responses stay bound to the original host/allocation until reconciled; a timeout is not a reason to start a duplicate elsewhere. Independent jobs can continue on healthy hosts. Retain existing fair-share design under contention and no incumbent pre-emption. A wait names considered hosts and their actual limiting vectors, class/share/capability/freshness reason and original wait clock; a single full host does not justify a fleet wait. RT owns the fleet chart and read-only projection, while Pomar owns placement and host admission.

Acceptance must include: identical caller submission from different seats without host args; two fitting jobs overlapping on one host; a local-full/other-fit request placed on the other host; independently fitting jobs on two hosts; no duplicate effect under racing/lost responses; actual wait reasons when neither host fits; stale/unavailable host separated from zero capacity; and a third enrolled compatible host joining without hostname-specific source changes. None of those distributed operational receipts exists yet. ENG currently reports16 logical/physical CPUs and48GiB physical memory; its installed managed budget remains8CPU/20GiB. Do not infer a larger or second-host budget from prose or physical totals.

## Exact review, merge and correction of coverage claims

Architect ans_72b11648d4062df0 APPROVE-WITH-LOWS applies to PR120 exact a1cd1b817b752b07944bd405ff57242861d6690e, the first part of I2. Reviewer Go formatting/vet/race checks passed;17 of22 mutation probes were killed. The source sums current claims, has a per-manager mutex and no idle-host/global predicate. Architect did not repeat the native full gate. Architect's merge notice records reviewed PR120 merged12:01:24UTC at49c3d49dbd8b856159fae9305fe54f850b59696b. This is source landing, not an installed service update or completion of I2.

SOW55's test coverage statements were partial: the concurrency test takes the mutex itself and does not prove Start acquires it; five overflow-guard mutations survived despite existing boundary tests. This addition corrects those claims without editing qualified55. Invalid retained claims still produce an untyped400, unauthorized callers receive ambiguous zero fields, and legacy503 has no host identity. All remain explicit next-I2 export requirements. The manager holds its mutex through materialization/helper spawn; measure setup time during mixed-load qualification. Existing post-spawn durability, missing-helper custody and reboot/epoch work remain open.

The immediate source successor2d03a51cc873b9513ea686cc6b95b3af348f578b changes documentation/comments only: remove the false statement that the manager attaches host identity, describe precisely the test-held mutex coverage, and add the host-independent fleet contract while clearly labeling it planned. Its source checkout is independent and under continuation/tmp/distributed-pool-20261011. The mandatory full native gate and publication are in progress when this addition is drafted; no new review or gate result is inherited from120. No executing job/service/budget/class/account changed.

Ledger ans_2b7d541c07d03e5c reconstructed exact SOW55 at9213bytes, SHA256834b445aee3a071b222457d309dabd1a7d7fc6aacaae7fcb1fadde0b2d60f5e8, and graded pinned zeo0.13/Rev17 in org-zeroemployeeorg fa52ac29:1 PASS/0 FAIL/no warnings. This is that schema/tree's check, not all own-org rules or integration. Unchanged55 plus its evidence are committed locally atb75cbc80992df073a6ae9694861d316656ce888b. Frozen823 remains unchanged; Ledger owns additive integration and later pushed-head D2/corpus grading.

## Ownership and carry-forward

Architect's operator factory/studio/masthead topology ruling is retained verbatim in attributed evidence. Pomar is factory infrastructure: publication voice, palette, editorial rules and content stay with publications; classes/execution inputs are supplied data. No repository, package, seat or protected historical class is renamed. Future topology migration uses the owner's checklist, preserving redirects, CI/wake maps, forks and record bindings.

The four p1 messages were read and answered before new source work. RT received the personalized distributed-pool clarification and request for the existing exact host-discovery/binding interface; routine I2 work continues while that interface is reconciled. App's actual normal native completion remains independent and does not measure whole-host resource peaks. No foreign operation was stopped. Native-only gates keep their wrapper; managed submit/wait does not acquire it.

Revision3 observation contract is APPROVE-WITH-LOWS from Architect and exactly accepted by RT as a documentary pure-projection proposal. Next immutable revision must remove remaining real-host labels, enumerate action-owner/evidence kinds, give all numeric waits consistent units, clarify whether fixture_owner_cut_at belongs in the committed preimage, and keep the real candidate-host direction solely in the SOW. This does not reopen a council gate for cleared source work or grant live collector authority. I5 source starts on completion/merge of full I2; first-part PR120 alone does not satisfy that condition. Matormini remains a candidate, and enrollment is extensible to any compatible approved Pomar tailnet host.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Originals, historical review timestamps and signed service remain unchanged; private evidence stays in org-pomar, new output in continuation/tmp. Preserve committed and unfinished objects/receipts without duplicating reproducible caches. Next action is the actual source review and remaining I2 implementation, then measured signed installation and fleet placement; no host-dependent caller workaround is the intended endpoint.
