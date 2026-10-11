---
sow: zeo-rt
project: zero-employee
n: 187
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 186
requested_by: "Ledger ans_d8d40f6e79a12b69 D2 lane refusal of records input846"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-sow179-184-20261011
last_host: matormini
last_head_sow_repo: d7dad82634d990807daad2eea00a25fffe7efe2b
last_head_work_repo: d7dad82634d990807daad2eea00a25fffe7efe2b
next_three_acts:
  - "Normally publish this lane correction and request fresh D2 on the resulting exact PR846 head"
  - "Retain frozen PR833 and request Architect review only on the corrected records input"
  - "Continue the queued generic editor/Service increment and actual heartbeat delivery interface work without a deployment claim"
ledger:
  - claim: correct-evidence-lane-without-changing-integrated-records
    state: PROGRESS
    check: "git diff origin/main shows only added RT SOW/evidence files; four evidence content SHA256 values retained; manifest checks the actual evidence paths; no frozen cf603e28 branch movement"
  - claim: predecessor-d2-refusal-is-lane-only
    state: PROGRESS
    commit: d7dad82634d990807daad2eea00a25fffe7efe2b
    check: "Ledger ans_d8d40f6e79a12b69 reports D2 REFUSE for five recon paths, with candidate schema9PASS/0FAIL, corpus/brief/doctrine PASS, all22files added, original SOW183 hash retained"
---

# Correct the unmerged evidence paths

Ledger's independent D2 refused org PR846 at d7dad826 against main fa52ac29 for its lane only. Five files were placed under projects/zero-employee/recon/zeo-rt/, outside RT's admitted lane. The previous local governance gate did not detect that narrower ownership rule. Candidate schema9PASS/zero failures, corpus, brief, doctrine, SOW177 sums and content checks passed according to Ledger; this does not turn the lane refusal into acceptance.

Ledger explicitly permits a new normal commit moving our own unmerged additions to projects/zero-employee/evidence/zeo-rt/<dir>/ and removing their old recon paths, since none exists on main. RT used git mv to projects/zero-employee/evidence/zeo-rt/20261011-smart-attention-closeout/. No integrated file, foreign seat lane, protected material or frozen branch is changed. The four evidence contents are byte-identical: Architect PR4 review bd7ab532ca34900bc7e037393f940f8ae381401c94c7129c4693db1839c10f66; verified public blobs30a030f35707c874d2494cfaad3b5de1e3d5045e17a53d8a02d8c712c4ed4441; Architect PR5 review0ab6821e0a35ea43369ef26b5a855278fa7951e1fd57b5a2cd02d35dda771180; Pomar boundary0c927b298ab78bfaa8cbd11b8bf25a623c584c57f2b70677887ccccc7933ce7c.

The successor manifest enumerates all four evidence files at their new paths, including the later PR5 review. SHA2562b56ea4e8181efde3bdae0c82b5db0e53383cd91f15caf4e520a2d07615dbda8 supersedes predecessor manifest b9424b050af64dd08e150a9aa93b93f0fd982c7fc20f35b5814c13874d664587, which is retained locally in smart-nudge-20261011/followthrough-v1/records-lane-repair-v1/predecessor-manifest.json and in Git history. It also records observed Runtime source merge18ba644d instead of the predecessor's READY snapshot; no deployment is inferred. Historical recon path references in SOW184/186 now resolve through this additive path correction. Their committed bytes are not overwritten.

SOW179–183 retain their original hashes; SOW183 remains38240f146b84be1d00293bbcb7f3502e8fccc15b43a8e156dca0f56845db09f4. records/zeo-rt/PR833 remain frozen cf603e28. The corrected PR846 is still a draft super-PR integration input; fresh independent D2 and exact-head Architect review are required after normal publication. All decisions/ruling-requests this session are filed in the SOW chain: yes. Source PR245 integration and remaining authenticated collector, queue receipts and actual two-host idle wake/read requirements remain as SOW185 records.
