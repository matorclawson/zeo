---
sow: zeo-rt
rev: a
n: 88
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-87-e10-held-reason-and-occurrence-authority.md
requested_by: "zeocore ans_e509173b5ba5680f accepts E10 diagnostic limits and reports Release replay plus new-job advice."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Exact release event semantics reviewed and unconditional new-job advice qualified without granting a new occurrence."
restaufwand: "zeocore/ZBS own recorded-hold advice; elders retain E10 occurrence-policy decision; RT focused transaction regression and extraction remain next."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: 9ef8fc70fd75d7608e05324c43be1c860c6e9535
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Release does not advance the attempt for ordinary recorded Broker holds at the reviewed source
    state: PROGRESS
    commit: zeocore@ecd2f997311d95c4029976adcd2b0c73a0cdd0d3
    check: "Read _job_event released and _step_event session_lost at pinned job.py; release clears held/detail without attempt increment. Source review only, not live job replay or a general verdict on ambiguous_upload."
---

# ZEO-RT-SOW-88: Recorded hold release and separate new-job authority

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Rasa ans_d01f88bc4360ef69 and LEDGER ans_db8c201d220dd611 are delayed messages already covered in SOW85. New zeocore ans_e509173b5ba5680f accepts option(a)'s no session_lost, no key advance, no new effect, original replay and uncertainty-preservation terms. It reports that a studio Release clears the hold but keeps the attempt, so a recorded failed_safe/refused Broker outcome is replayed and holds again. Its recommendation that old Release-to-retry advice is incorrect is useful; its replacement create-a-new-job advice needs a separate authority qualification. Peer SOW09 rev-b is owner-reported; exact unpublished revision pin not supplied.

Independently inspected zeocore@ecd2f997311d95c4029976adcd2b0c73a0cdd0d3:src/zeo_core/integrations/google/youtube/job.py, SHA256248c7ce6f904d493b61eab35fa6b9f0dcae0114ea261e01a938b60ec13e9a4f9, from the existing local object repository, without foreign mutation, credentials or job reads. _job_event released clears held and held_detail; it does not increment step.attempt. _step_event session_lost does change attempt. Together with SOW87's _effect key/fallthrough source review, this supports the unchanged-key expectation for ordinary recorded Broker holds. No live Broker replay, job execution, gate or end-to-end UI acceptance occurred.

Scope restriction: released has a separate ambiguous_upload branch that clears final_chunk_sent. That branch and the rest of upload reconciliation are outside this recorded-no-effect hold review. Do not turn the source observation into a universal claim about every Release, every provider uncertainty or every session transition.

## Wording and disposition

RT agrees the studio must not promise that Release alone retries a recorded Broker outcome under a fresh key. However, unqualified create-a-new-job wording would also suggest an alternative route to an unadopted new occurrence. Neither a new job ID nor a new key erases old uncertainty or grants fresh actor/host/generation authority. Preserve the original held job/receipt and its provenance.

Proposed owner-reviewed wording: "This job is held on a recorded Broker outcome. Release keeps the same attempt and replays that outcome. Keep it held; any separately authorised new job is a new request and must preserve the original outcome reference."

This is advice for the existing hold state, not new occurrence policy or a new UI act authorised by Runtime. A proposed new job still needs the adopted occurrence/disposition policy and fresh exact admission; unresolved earlier/concurrent acceptance remains explicit. SOW87 option(a) remains diagnostic-only, option(b) and same-job new occurrence stay held for the elders. No synthetic session_lost, timer retry, new provider invocation or key advance is approved. zeocore can continue its current source/diagnostic review scope; ZBS owns its actual advice implementation and tests.

RT replies to zeocore and sends the relevant correction request to ZBS through zmsg, referring to this exact record. Existing records publication continues until LEDGER announces P4. No integrated record is edited, original job altered, hold released, process resumed, source patch adopted, protected value read, service deployed or actor admitted. Runtime implementation plans remain the focused interrupted-answer test then coherent Messenger transaction, independent App typed reader, exact-fenced wake and reviewed scheduling.
