---
sow: zeo-rt
rev: a
n: 96
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-95-pr-ownership-and-credential-isolation.md
requested_by: "Zeoconnect msg-zeoconnect-c12-impl-pr-20261009 requests exact PR59 source review and eight editorial clarification assessments."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Two concrete admission/outcome schedules and required owner tests returned against exact fa7c99c1; source-only conclusions separated from owner gate and venue reports."
restaufwand: "Zeoconnect owns controlled same-key and crash-window reproduction/repair before review acceptance. RT interrupted-answer regression and Messenger extraction remain pending."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: a8c522fcca9f2f5bcfe5f812dd68418a0e7e8f06
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Broker expected identity and recorded binding settle in separate transactions from kernel claim and outcome at exact reviewed head
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Read pinned member.py, execution_store.py, fence.py, connection repository, API and fixtures5/6/10 against contract6a; no tests, provider calls or foreign-tree mutation."
---

# ZEO-RT-SOW-96: Broker expected-binding admission and outcome review

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Reviewed zeoconnect PR59 exact head fa7c99c1688e5cae1309b4652dc90a9e775290e6, implementation atop freeze d1aefb24d745c0ee61a9eee0fa8ec32463aef276. This is a read-only source review of locally present Git objects, not a gate run or provider trial. The peer reports686 tests/93.2% and PostgreSQL venue run2 PASS; these remain owner reports and run1 remains historical consumed failure. No merge is assumed for PR56 or59. No approval of release/live use is given by this review.

## Ordering A: a key can cross fenced/unfenced admission

member.py509 reads the expectation;612 separately checks for a kernel record;646 admits the expected row. SqlBrokerExecutionStore.claim_observation572 later claims solely the kernel args digest and does not atomically check expectation mode. These are distinct transactions. A concrete READ schedule to qualify:

1. A fenced request reads no expected row and no kernel outcome, then pauses before expected-row admission.
2. B unfenced request with the same arguments/key completes its observation while no expected row exists.
3. A resumes, admits the expected row, then its orchestrator meets B's already claimed observation and receives that outcome under the unchanged arguments-only digest.
4. A decorates that original outcome with its own fence binding; future exact fenced replay can now treat B's unfenced outcome as fenced.

The reverse schedule starts B past the no-expectation check, then lets A admit its expectation before B kernel claim. A later conflict check alone does not withdraw already admitted provider work. Fixture5 covers sequential mode changes; fixture10 covers same-expect preclaim/in-flight processing, not this mixed-mode ordering. READ deliberately isolates the problem from the effect approval's additional identity defence. Extend tests to effects, proving original approval/occurrence cannot be replaced and uncertainty is preserved.

Request an owner-controlled schedule at those boundaries, including PostgreSQL, with assertion that one key has one immutable mode/identity, the losing changed request does not open custody/call the provider, and replay cannot relabel the winner. Repair belongs to coherent atomic occurrence admission shared by fenced and unfenced paths; a facade precheck alone is insufficient. Arguments-only bytes can remain the dispatcher's input if full identity and mode are atomically enforced elsewhere. This is a source-identified ordering, not an executed reproducer or claim of duplicate effect observed.

## Ordering B: terminal outcome precedes durable final binding

member.py invokes the kernel inside its fenced context, then574 calls settle_expected_binding in another transaction. commit_observation610 records terminal outcome/receipt without the last binding. Expected-row admission retains the precheck's binding; _replay825 onwards decorates the stored kernel outcome with held.binding.

Take fixture6's dispatcher binding_unavailable: precheck reads a value, second comparison fails and sets fence.verified=None, the kernel commits failed_safe/binding_unavailable, then the process stops before settle. Reopen and exact replay can carry the precheck's binding even though contract6a.2.5 and fixture6 require binding omitted. Another schedule changes the binding before dispatcher mismatch and crashes at the same point; replay can show the matching precheck value instead of the actual mismatch value. Both fail the rule that replay reports what was verified for the original act.

Ask for controlled crash after durable kernel outcome/before settle, fresh objects/stores, replay with no custody/provider call, for unavailable and mismatch. Also pin same-identity twins: _hold_expected837 may update binding and settle718 has only key/digest comparison, no winning execution/attempt guard. A delayed losing twin must not overwrite the winner's final binding. Persist final binding or explicit unavailable state atomically with the winning outcome, or provide an equally proved durable reconciliation that never invents current evidence. A replay must not perform a fresh comparison and call it historical.

## Eight proposed clarifications

1. Separate dispatcher argument digest and full request/approval identity is a reasonable implementation arrangement only after orderingA is resolved. The contract's full identity requirement is not satisfied merely by a second mutable table.
2. Old changed-request READ failed_safe without a recorded normalized_error versus effect400 can be documented as existing wire behaviour; do not confuse an unrecorded conflict with durable binding_mismatch.
3. Keeping unfenced1.1 responses unchanged and including recorded errors on fenced responses is consistent with compatibility; preserve original error and uncertain outcome on replay.
4. Exact case-sensitive capability tokens and ignoring unknown tokens match the grammar. Describe fail-closed specifically: a body with expect and no recognised capability is422. Unknown tokens with no expect may legitimately invoke unfenced1.1; that is not a fenced refusal.
5. Expected external_identity1–500 adds a wire-validation bound not stated in the reviewed expect contract. The enrolled model's bound alone does not make this purely editorial for arbitrary clients. Explicitly adopt/document the restriction and test0/1/500/501 with byte-exact matching, or retain the frozen contract's valid-input semantics; do not silently call it a patch clarification.
6. Pending→active increment and first visible revision2 can be documented, with all real transition tests retained and positive monotonicity enforced.
7. Reconciliation may require custody/fencing but a refusal or outage after a possible effect must leave the original outcome ambiguous, not failed_safe or permit a new key. The reviewed effect_stops decorator is for initial dispatch; it does not alone prove every reconciler path. Require exact ambiguous-reconcile fixture before a broad assertion.
8. Frozen kernel connection comparisons in _ensure_kernel_surface reject a changed subject/secret under the same connection. Treat same-connection W1 repair as an explicit unresolved implementation boundary, not a completed feature. _write's stale-read comment is also broader than its actual behaviour: it uses the current locked revision, not the caller-observed revision, so monotonic revision alone does not prove stale desired data cannot overwrite a newer record. Clarify intended overwrite/status/CAS semantics and add the matching controlled test before claiming that protection.

## RT work preserved

RESTING wake was already answered in SOW93 and the inbox has no unread message at this review start. No enum expansion, foreign tree edit, copied credential, test/service launch or live rollout. Runtime remains fde3836f. Interrupted-answer regression is still unexecuted; coherent reserved Messenger transaction extraction remains next, now with dedicated owner confirmation of base288e4d4887b16be243a0bc7131fb89fd781e92da/no overlapping messagelog writers. Review findings do not complete those Runtime tasks.
