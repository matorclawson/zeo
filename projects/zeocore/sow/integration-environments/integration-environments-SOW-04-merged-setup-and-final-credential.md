---
sow: integration-environments
n: 4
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
requested_by: operator complete account onboarding and test production tracks
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD

# Merged account setup and final credential isolation follow-up

Advances integration-environments-SOW-03-final-sdk-account-check-and.md. Supersedes the candidate, publication and PR-state claims in SOW02/03. All environment/account implementation is complete. Operator approved ca1d5e4a at 19:38:11 UTC and merged PR56 at 19:38:18 UTC, producing 514a60b2b6bf10e9137e174a3290d2e4000c1147. This delivered the sixteen-entry-point setup catalog, hosted setup, all guides, process modes and Drive SDK correction. The earlier elder approvals still bind only S1/a483d1e1; Operator approval of the broader code is not independent elder review of that broader scope.

## Final credential defect and proof

Hypothesis: requests can override an explicit bearer token from HOME/.netrc even when ambient environment keys are removed. Direct evidence: requests.Session.prepare_request under the managed child environment replaced the selected test token with synthetic ambient netrc credentials. Falsifier: the explicit token would survive the existing launcher unchanged. The new child-process counterexample fails on ca1d5e4a, confirming the defect. Blind spot: this proves requests credential selection without qualifying a live provider account.

The launcher now sets NETRC to os.devnull, preserving HOME while disabling home-file and parent-NETRC fallback. The real child-process test proves the explicit token survives in both modes. Documentation and changelog describe this boundary. No provider API, credential format or dependency changed.

Final code candidate fb6f3a24dd11a55df7c615062f484d010d136b10 is in PR57 https://github.com/profrodai/zeocore/pull/57. It is a four-file follow-up on the PR56 merge. Rebase onto origin/main preserved the exact tested tree a9040520fb256d44318fca266295f38822fe1917 from d4190e05; force-with-lease was bound to the exact old session head, without touching main. The normal pre-push gate reran on the rebased candidate. Local main was cleanly fast-forwarded to514a60b2. A concurrent GitHub update-branch merge ab09800e brought org main into the org session; our local SOW03/artifact commit was rebased on that remote update, preserving it rather than overwriting another actor's work.

make verify and normal pre-push pass: 3,910 tests, four skips, 17 warnings, 90.46 percent coverage. The 60 environment/documentation checks pass, all 216 Drive tests pass, and source/wheel build succeeds. Final packaged environment and Drive module bytes match source. Earlier real local converter runs in both modes and explicit marketing fixtures remain applicable. No live cloud credential or designated recipient was supplied.

## Final review publication

Current single flat Markdown artifact: projects/zeocore/reviews/integration-environments-code-review-fb6f3a24-v4-20260908.md; 801 records, 9190735 bytes, SHA256 d6a33ab9973e4a3130e90588950bbba18138236da97eb87f6f500f8b172af544. It includes complete source/tests/docs/config/tools, combined history and four-file PR57 diff, full review comments, all relevant gate/build/pre-push logs, Drive and netrc counterexamples and prior SOWs. Every record and changed path is verified. v1-v3 are retained as historical artifacts; v3 was generated during Operator's merge and its PR56 candidate-state claim is superseded here and by v4. Publish ONLY v4 as the current review target, after comparing its uploaded Git blob via base64 with local bytes. No ZIP. SOW04 is filed after generation and is the handover pointer rather than an embedded record.

Update Org PR636 and issues621/608 with the exact download, current PR57, already-merged PR56, and exact-head hosted receipts. Review PR57 before protected integration and request independent audit of the now-merged broader environment/account scope. Do not self-approve or bypass trunk protection. The final code and org gates must be checked against their actual new heads, not earlier receipts.

The newly active ducktyper-images worktree and its uncommitted Gemini work are preserved. Its future integration must extend the catalog and provide both setup tracks. Cloud account/delivery qualification remains external; the new guides provide exact acquisition instructions. No release is claimed. All decisions this session are filed in this SOW chain: yes.
