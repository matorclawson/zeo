---
sow: integration-environments
n: 3
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator complete integration onboarding and mode implementation
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD

# Final account-check correction and review handover

Advances integration-environments-SOW-02-implemented-account-tracks-and-isolated.md. Supersedes its candidate/artifact/test-count claims with Zeocore ca1d5e4a4ab91c38022a7d52647aaab2bee86d0f and the v2 artifact below. Its environment design, account setup, workspace preservation and live-qualification limits remain applicable. All implementation required by the current charter is committed and pushed; independent protected integration and real-account qualification remain external.

Final onboarding scrutiny found an existing Google Drive defect on the exact path the new guide tells a user to run. Hypothesis: service.list_files and operations.list_files send page_size to the real discovery SDK, which rejects it before network dispatch. Direct evidence: both source paths plus the Protocol and permissive mocks used that spelling; an actual static-discovery request builder returned unexpected keyword argument page_size. Falsifier: the SDK would accept it and execute one bounded GET. Four new tests on e7a20a9f all fail, covering both paths and empty/populated responses. Blind spot: the controlled HTTP boundary does not qualify live OAuth or account grants.

Both paths now use Google's documented pageSize keyword. The Protocol and mocks match the real SDK, while the public list_files service signature remains unchanged. New test_sdk_listing_contract.py exercises the actual discovery builder, one GET, pageSize100, folder query and result transformation. All216Drive tests pass. The guide explicitly notes its100-item initial listing bound. No validation is relaxed and no unrelated Drive feature is added.

Full make verify and unchanged normal pre-push pass on the final candidate: 3,909tests,4skips,17warnings,90.46percentcoverage. make build passes again. The59environment/documentation checks and real local tool examples retain their prior evidence; the4SDKcounterexamples add red/green proof. Both code commits are on origin, PR56 has the final scope/title/body, and hosted checks are tracked separately on ca1d5e4a rather than inferred from e7a20a9f. New-scope diff from a483d1e1 now covers44files. The two elder endorsements still bind only a483d1e1/S1.

Final flat file: projects/zeocore/reviews/integration-environments-code-review-ca1d5e4a-v2-20260908.md; 797records, 8636086bytes, SHA256 01ff92969f1b0ab4e4b91e0133c0437049d55facdbfb0454872199c4ee400052. Contains all current Python source/tests, affected docs/tools/config, full/new-scope diffs, complete review comments, source/build/pre-push/local-example logs, bothSDKred/green logs and SOW01/02. Every record and every changed path is mechanically verified. Retain v1 as historical and publish only v2 as the current review target. This SOW03 is filed after generation and is the external handover pointer. Verify the uploaded Git blob bytes before linking its commit-pinned raw Markdown download in issues621 and608. No ZIP.

Org PR636 carries this durable state and review file. Wait for exact-head hosted checks, then publish their receipt in the issues. Do not self-approve or bypass protected trunk. Cloud test credentials and a designated marketing recipient remain absent; setup guides now give the exact acquisition/provisioning steps. No release or live delivery is claimed. The separate ducktyper-images worktree and its uncommitted Gemini work are preserved; a future registered integration must extend the catalog and add both account tracks. All decisions this session are filed in this SOW chain: yes.
