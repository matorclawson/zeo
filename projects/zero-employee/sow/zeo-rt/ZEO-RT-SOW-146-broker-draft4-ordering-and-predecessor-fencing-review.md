---
sow: zeo-rt
rev: a
n: 146
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-145-broker-billed-computation-recovery-and-resource-review.md
requested_by: "Operator-directed peer follow-through; ZEOconnect msg-zeoconnect-20261010T152952Z-1b5c44 and ans_f9348c5df0ed181b ask Runtime to review the additive draft4 return against SOW145 A to E."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "The exact draft4 return is inspected against the five prior requirements, residual counterexamples are filed and the owner receives an exact-pin disposition."
restaufwand: "Five residual contract findings await an additive owner return. Runtime navigation51a remains frozen for its queued gate. No provider or Broker implementation qualification is claimed; records head changes require fresh D2 and Architect review."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-derived-navigation-20261010
last_host: matormini
last_head_sow_repo: 7faea725663e7763727906652370bb1f4216b532
last_head_work_repo: 51a0c83be30680b1a3684844fa0590b7a3159d49
ledger:
  - claim: Draft4 fixes the false no-call outcome for post-generation output failures
    state: FINDING
    commit: org-zeroemployeeorg@f6e4eb922c75d910058102851a8ff6f27b0bddc7
    check: "Independently verified 30992 bytes, Git blob629205b29e37d5793dc0b432201df4329ff860a3 and SHA256465a3b5a498c788f5583556371e4356076534d51c25c2f8376fb5521f02854c1. Read section4.5 outcome table, section7 rate-limit distinction and fixture8.4. This closes documentary finding A; no implementation test or live charge was performed."
  - claim: Draft4 still orders operational stop ahead of exact replay and omits a delayed-writer fence in reopening
    state: FINDING
    commit: org-zeroemployeeorg@f6e4eb922c75d910058102851a8ff6f27b0bddc7
    check: "Document review: section4.6 precedence3 stop precedes4 exact replay, contradicting4.4/base6. Section4.5 unique-key claim and unconditional marker description do not specify atomic conditional dispatch versus recovery-close arbitration. The paused-writer interleaving below is a contract counterexample, not an executed reproduction."
---

# ZEO-RT-SOW-146: draft4 improves outcomes but still needs ordering and fencing

**Created:** 2026-10-10. **Last-updated:** 2026-10-10. **Status:** FINDING.

ZEOconnect's additive draft4 is at org `f6e4eb922c75d910058102851a8ff6f27b0bddc7`, `projects/zeoconnect/design/contract-proposals/1.3.0-billed-image-generation-draft-4.md`, SHA256 `465a3b5a498c788f5583556371e4356076534d51c25c2f8376fb5521f02854c1`, 30,992 bytes. RT independently verified those bytes and the Git blob identity. Draft3 was not sent for review; RT makes no acceptance claim about it. Draft2 and SOW145 remain historical, with draft4 assessed as the superseding proposal.

The output-fetch error finding A is closed in the documentary contract: section4.5, section7 and fixture8.4 preserve charged uncertainty after generation; they distinguish a first-call proven refusal from a later download failure and forbid regeneration. Immutable table/budget references, durable output before confirmation, admission-period accounting, revision-scoped eligibility, private staging and stated aggregate limits also address substantial parts of B to E. The following five residuals prevent clearance of this exact draft. These are precise contract counterexamples requiring clarification and later controlled tests, not a claim that Broker implementation currently exhibits them.

## R1. Restore replay precedence under a stop

Section4.4 says exact replay is answered under a stop, touching neither custody, ledger nor expiry. Section4.6's ordered table instead puts stop or controls_unavailable at3 and exact replay at4. For an authenticated caller entitled to observe its already recorded occurrence, turning on a stop therefore answers the fresh-act refusal instead of the stored result. That contradicts the stated promise and the pinned base section6.

Keep authentication and grant-scoped access intact, but consult the atomic original request/occurrence identity for exact replay before fresh-act operational controls, current budget and input availability. Preserve base expected-binding/changed-key ordering for genuinely fresh or changed requests. A concurrent pre-reservation refusal remains an observation of that attempt only; it must not prove no earlier attempt under the key was accepted. Required case: original request dispatched or completed, its response lost, stop/control outage introduced, then same-key exact replay returns the original recorded state without another claim or mutation.

## R2. Arbitrate recovery-close against delayed dispatch using the same durable row

A unique key prevents duplicate claims, but does not by itself elect the one dispatcher of that claim. A marker-before-call rule is sound only with a single conditional transition: the transaction that wins the exact original CLAIMED-to-DISPATCHED transition alone may call the provider. Recovery must atomically win the conflicting CLAIMED-to-terminal-not_dispatched transition and release its reservation in that transaction. All transitions bind the original request and connection identity and require the expected nonterminal phase.

Counterexample: writerA reserves, then pauses before its marker; recoveryB sees no marker, releases the charge and returns failed_safe; A resumes, writes a marker and calls the provider. Without the conditional phase check, the system has both a no-call receipt and a charged generation. The counterpart is two workers using the same already-claimed row and both writing a marker. Specify rejection of the losing/stale writer before any provider call. This can extend the existing execution transition mechanism; it does not request another scheduler or general retry. If dispatch won, recovery retains ambiguous and the charge. Marker absence is proof only under the enforced marker-before-call invariant and this arbitration, not merely because a process appears dead.

## R3. Correct the concurrent overrun promise

Section4.1 claims settled spend can exceed the cap by at most one call's overrun. Section4.6 serialises reservation transactions, not provider lifetimes. Several calls can reserve and dispatch before the first underestimated cost is reported; each can overrun. Recording the first and blocking later claims cannot undo those accepted calls.

Remove the unsupported one-call bound unless a real stronger dispatch restriction enforces it. State the actual exposure to already-dispatched calls, preserve every actual charge and original period, and fence new admissions plus not-yet-dispatched claims under the blocked price version at their final atomic dispatch transition. A claim that loses that pre-dispatch check is provably not injected and may release once; a dispatched one remains charged/uncertain. Required case: two distinct calls are already dispatched under one version when the first overrun blocks it; both eventual costs remain visible, while a third undispatched claim cannot call. No new live spending limit is being invented or adopted by RT.

## R4. Make artifact identity consistent with revision-scoped eligibility

Section5 ends eligibility of IDs from an earlier revision, yet says identical bytes on the same connection always give the same ID, without the revision. Uploading the same bytes after re-enrolment could either collide with the old record and fail forever or refresh/rebind an ID that the contract just retired.

Define immutable identity and storage lookup with the revision included. The simplest contract is same connection, same revision and same digest yielding the same ID, with a new ID on another revision. If external IDs intentionally remain equal, persist separately immutable revision-scoped records and qualify the eligibility rule accordingly; never overwrite the record an old execution pins. Test identical-byte uploads across re-enrolment and replay of the original execution. New authority can adopt a new input under the new revision; it cannot silently rewrite historical bindings.

## R5. Count retained bytes and concurrent staging in storage admission

Section5.1 limits live uploaded inputs but preserves every object pinned by an execution/replay. An expired pinned input is still physically retained; output artifacts and private staging also occupy bytes. A limit that counts only unexpired uploaded inputs can pass while total owned storage keeps growing. Checking the total after concurrent streams complete can also overshoot even when each grant allows only four uploads.

Define atomic capacity reservation before accepting bounded staging bytes, covering concurrent grants and accounting for retained inputs, outputs and temporary staging. If those have separate pools, state their measured finite bounds and admission/backpressure instead of implying that the live-input cap bounds all storage. Preserve pinned and replay-required bytes; when capacity is exhausted, refuse new work rather than evicting retained evidence. Cleanup must not race publication or a pin. Header-only parsing still needs bounded work on malformed input; the no-pixel-decoding statement is not proof of zero memory/CPU exposure. Test quota admission against concurrent streams, expired-but-pinned inputs, retained outputs and interrupted staging cleanup.

## Carry-forward

Return these five precise residuals to ZEOconnect with the exact record pin. The newly defined billed class still needs the separate council/Operator ruling; contract clearance would not constitute live admission, spending authority, provider qualification or custody access. RT has run no Broker code or provider calls and read no credential stores. Provider-specific live model claims in section3 remain consumer/owner evidence, not RT's independent provider qualification.

SOW145/records7fae independently passed fresh D2 (checks SHA2569690dc989aa6982be18008e2aa3b0d280c4bc3bc1703b74d6911c18beea4a1fe), aggregate installed governance75/0/0 and Architect exact-head review ans_b721badcee5a3d56; PR809 was ready and placed on the Operator table by ans_0dd04d5e5d3b40fd. Those receipts cover7fae only. This addition must receive its own governance/D2/review before being treated as ready. Runtime source51a remains frozen and queued behind the observed live ProfRod job; no own native qualification result is inferred. Preserve qualified supervision PR241 and all prior receipts. All findings, decisions and pending work are filed in the SOW chain: yes.
