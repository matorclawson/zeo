---
sow: zeo-rt
project: zero-employee
n: 379
rev: 1
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
supersedes: 378
requested_by: "operator directive 2026-10-13"
status: FINDING
lifecycle: RECON
done_when: "Independent source finding and native witness bound to exact PR14 head -> author corrective successor reviewed"
restaufwand: 1
restaufwand_unit: steps
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 9a0f0a47dc3879f7d43c52dbdc6fb09a27601b9b
last_head_work_repo: 9a0f0a47dc3879f7d43c52dbdc6fb09a27601b9b
next_three_acts:
  - "Deliver exact review finding to source owner and Council"
  - "Preserve tested candidate and normal native release receipts"
  - "Switch to the approved shared-program step1 source build"
---

# Failure output cannot depend on a readable journal

Created: 2026-10-13. Status: FINDING. REQUEST_CHANGES on rodriveracom/zeoarchitect PR14 at exact ee20f0590f4a346829b3bcc01d6f579fe257a501, base b7189188026db15932ec17e85afea2b68826e03b. The original request log_state was answered, but source review remained pending; this supplies the independent finding.

MEDIUM R1: monitor, import and agent status with --json emit empty stdout and exit1 if their journal cannot open. That contradicts AGENTS.md line33 and PR14's failure document contract. monitor opens the journal before creating monitorDoc; import does likewise before its finish closure; agentStatus already collected job observations but discards them when journal.Open fails. Preserve those observations, emit the command schema and a typed journal-error/unavailable observation, then return the real failure code. Unknown monitor state must remain unavailable, not a healthy null/empty report. Add all three early-open failure fixtures and the post-open query/digest failure boundaries. Output-writer failure naturally cannot guarantee successful encoding.

Independent native witness: ordinary ENG-UK UID504 holder62359, job zeo-rt-peer-pr14-ee20f059-v2-20261013, admitted immediately at0.17 load/core; 3s, normal result exit1. All three subcases reproduced empty stdout and exit1 with SQLite unable-to-open. It touched only disposable own paths, with fake launchctl; no real service, runtime journal, credentials or candidate execution on Mat. Six selected author positive tests passed: symlink containment, output-in-checkout refusal, unsafe quote refusal, complete events, later failed monitor output and input-command JSON. Source manifest matched before/after. This confirms the old output containment finding is repaired in these narrow tested boundaries, with the documented concurrent-link race still outside its promise.

The first witness version did not compile because my added test had an unused import. Its original failure is retained separately as instrument-v1-build-error.log and is NOT source evidence. A uniquely named v2 removed that import and compiled successfully; no old consumed artifact was changed. Author 177/177 full gate remains owner-reported, not my full qualification. Council owns its exact-head full run.

Evidence: projects/zero-employee/evidence/zeo-rt/sow379-20261013, with exact source pin, witness, receipts and SHA256SUMS. Static reading also covered JSON DTOs, catalogue and all changed command paths; this is a bounded failure/output review, not deployment approval. No GitHub review/comment or source mutation was made.

SOW358 was held on exact v7 review when this single review focus resumed. During the witness, Council ans_1a23789db3fa8b01 and Architect msg-architect-20261013T095626Z-b4d09b approved the exact design. The following SOW records both and switches focus to step1; no parallel ACTIVE task or fabricated Runtime event is claimed.
