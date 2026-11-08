---
sow: zeo-rt
project: zero-employee
n: 649
rev: 5
supersedes: 648
schema_rev: 17
created: 2026-10-15
updated: 2026-10-15
requested_by: "Council exact647 SOURCE APPROVE e8a29610; P3 M09 surviving post-write cancellation mutant"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/ZeoWork/zeo-rt/worktrees/capture-eof649-20261015
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: eff7c93e5dfc152ae3b87132d2ed0c73edaf3509
last_head_work_repo: 8d5dca5ab8855051026f08ec25d5e93daaa5bfce
status: CLOSEOUT
lifecycle: RECON
done_when: "Qualify EOF-with-data writer-cancellation regression and kill the exact surviving M09 mutant"
restaufwand: 0
restaufwand_unit: bounded_native_regression_mutation_and_review
next_three_acts:
  - "Freeze the requested EOF-with-data writer-cancel regression on exact647 base"
  - "After original648 releases qualify normally on ENG and kill exact post-write cancellation mutant"
  - "Request exact source review and return to648 root packet review disposition"
---

# Close the final-write cancellation coverage gap

Created: 2026-10-15 · Last-updated: 2026-10-15 · Status: CLOSEOUT of bounded qualification and exact SOURCE review.

Council e8a29610 approved exact647 source but M09 removing the context check after Write survived. Add a regression where one Read returns all final bytes with io.EOF, one Write accepts bytes and cancels, and the result must be context.Canceled with partial count3 and exactly one Read/Write. Existing loop-top cancellation can no longer mask the removed guard. Implementation stays byte-identical; docs and no-user-change fragment explain the tested boundary. Native mutation must compile/vet and fail this specific assertion, then original source must restore cleanly.

Base8d5dca5ab8855051026f08ec25d5e93daaa5bfce. Branch zero-employee/zeo-rt-capture-eof-cancel-20261015. Source authoring only while648 original v2 waits normally behind App; no second native waiter will be launched. Production, collector, auth, admission, signing, publication and studio untouched.641/643 holds remain. All decisions filed: yes.

Original649 v1 native holder95133 normal exit2 after2m: source3826d2a0154f73a1416e1dc3fed4abde3197ce54, parent8d5dca5a, lifecycle full changed-package race PASS132.556s. Required verify-publish refused my malformed release fragment (type frontmatter instead of required kind: no-user-change). This is a real gate refusal, not a full PASS. Mutant NOT_RUN after early exit. Preserve source bundle and original logs. Correct fragment only, prepare separate original v2 at same approved8d base, and repeat exact-head gates without bypass. Implementation remains unchanged.

Corrected original v2 admitted as98118 after12m normal queue. Normally committed sourcebd307e00ead562ed2f2aaeb3f7a9aeabe01aea7f, parent8d5dca5ab8855051026f08ec25d5e93daaa5bfce, tree268e8fcd206cbe6be331a3760c3c11b72a98b6cc. Three paths only: test, migration note, valid no-user-change fragment. Scoped bundle64b0bcf46a63c2baf93a57a5cfc40af12077b9dfc3e40763e4cf87ca5d372cef received and matched; required base8d. Source-only review can proceed, but native full changed-package race, verify-publish and exact M09 semantic mutant are still pending. No full/signed receiving, publication, live collector or root effect inferred.

DELIVERY649: exactbd307e00ead562ed2f2aaeb3f7a9aeabe01aea7f, original v2 holder98118 all0 and normal5m release. Changed lifecycle race132.350s0; required verify-publishGREEN with exact8d predecessor and changedpkg131.500s0. The exact M09 removal compiles/vets0 and fails1 at the intended final-data/EOF writer-cancel assertion (count3, one read/write, errnil); KILLED, not a timeout/build failure. Original implementation restored, all3074 tracked file hashes identical and native checkout clean.5 original manifest hashes and22 complete final output hashes independently match after transfer. Only one source hash list is returned; relative final/returned manifests are additive, original absolute-path manifest retained.

Normally committed source imported into own clean author checkout after raw authored bytes preserved in pushed archive and own stash. Three paths only, implementation unchanged. Exact source review requested msg-zeo-rt-rt649-exact-eof-source-review, still pending at delivery. This closes bounded implementation/qualification and the M09 regression gap; full make verify, signed receiving, source publication, install and collector/root effects NOT_RUN.641 publication HOLD unchanged. Next ACTIVE651 closes the root rehearsal finalizer guard with exact Council SOURCE APPROVE9f06587f, own unprivileged witness normally waiting behind Duck97997; no duplicate waiter.650 handoff sent to both requesters/Architect. Studio untouched.

Exact review is now complete: Council ans_ef3982e5e26be04e SOURCE APPROVE bd307e00ead562ed2f2aaeb3f7a9aeabe01aea7f, independent two-umask race/vet/lifecycle+7importer gates0, all28 stream tests/subtests pass and M09 independently KILLED. Full/signed receiving, publication, install and collector wiring are excluded; publisher HOLD unchanged. Earlier pending statements describe prior stages only.652 repacks the current source tar with COPYFILE_DISABLE=1 and --no-xattrs; all3 source members equal the original archive, new SHA204d238512d93860125d5ca5ad73fffd64a8449f7f1d7064aae0a7ef98f44394. Original gate input archive SHA288ed34b0c3518dbf4a24ac31e2c4734f267a9c727ede1e1f07622951896e2cd remains bound to the original job, whose exact input manifest is retained in original-v2/INPUT-SHA256SUMS. No gate was rerun or reassigned to the new packaging.
