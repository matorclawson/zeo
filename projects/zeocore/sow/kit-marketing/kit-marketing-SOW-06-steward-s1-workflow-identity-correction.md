---
sow: kit-marketing
n: 6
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
requested_by: operator elders issue feedback 2026-09-08
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD

# Steward S1 corrected and prior review closed

Advances kit-marketing-SOW-05-elder-response-identity-findings-corrected.md. Operator directs autonomous completion of the latest issue feedback. New comments are in issue608: ZEOconnect Principal https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5589607925 and Steward https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5589611478.

Both independently confirm the two prior identity repairs at d6e7bf2bcf443e48d950196e41517126380e2919. ZEOconnect Principal verified the v2 dossier and independently reran all 319 marketing tests on final CPython3.14.6, including simulated draft57 to send58. Steward byte-reviewed the code and hosted gate; their local rerun remained unavailable. Their verdicts are independent post-merge review: Operator approved PR55 at 10:17:34Z; independent issue comments arrived at 18:03Z after integration. We fetched and verified PR55 merge e2b55aa6b1751afb95614e7b5cbab9f339f5f9e6 has the identical c7642e8eeebbf05633bce34fd62d3ec4f390119a tree. Do not relabel those endorsements as premerge or approval of this new candidate. Org PR629 is also merged. Zeocore main and principal session were cleanly fast-forwarded; exactly those two worktrees and branches remain. No old branch code was resurrected.

## S1 diagnosis and implementation

Hypothesis: full workflow get_sequence lacks response-ID binding and lets callers review another workflow before acting on the requested one. Direct evidence: src/zeo_core/integrations/hubspot/client.py had only GET then graph validation, while minimal get_workflow_identity already checked equality. Falsifier: malformed or wrong IDs would already yield a RESPONSE error after exactly one GET for each caller. All 56 new counterexamples fail against merged e2b55aa6, confirming S1. Blind spot: controlled HTTP responses establish dispatch behavior, not live account acceptance.

get_sequence now validates the requested ID, fetches it, requires the returned ID to be a string equal to the request, then validates the graph. Missing, wrong or malformed identity gives the fixed RESPONSE error with outcome_unknown false. Updates, activation, enrollment, metrics and archive stop before graph/revision/email review or any follow-up request. Registered read and enrollment capabilities return errors with no data and no provider-value leak. No retry, fallback, API expansion or dependency change. Minimal metadata removal retains graph-drift tolerance.

The 56-case new test_full_workflow_identity.py matrix covers seven identities across six client callers and two registered capability callers, requiring exactly one GET. Existing workflow GET fixtures now include documented matching IDs so graph/revision/mapping checks remain exercised rather than being shadowed. Existing valid operations and all Kit tests remain green. The changelog and HubSpot guide describe the behavior.

## Candidate and proof

PR56 https://github.com/profrodai/zeocore/pull/56 at a483d1e1135ce2a0341e5e06b59ea6fa9a375999 is pushed on the same principal session branch, based on e2b55aa6. All 375 marketing cases pass. Full make verify and unchanged normal pre-push pass with 3,847 tests, four skips, 17 warnings and 90.38 percent coverage. make build produces the 0.9.0 source archive and wheel. No release is claimed. Hosted CI is tracked separately at the same head in the PR and issue.

Append-only flat Markdown v3: projects/zeocore/reviews/marketing-code-review-a483d1e1-v3-20260908.md. It contains 229 records, 5,487,434 bytes, 115,682 lines; SHA256 527e17392f1df2f3cc909f9badb91e074c7569ddeca6954bbd306a854090eb32. Complete current source/tests/local imports/config, full combined and bounded S1 diffs, original HubSpot source, both latest review threads, pinned provider schemas and red/green/gate/build/pre-push evidence are inline. Every record byte-compares to its source and every changed path is included. Earlier v1/v2 are retained. Publish the commit-pinned download in issues621 and608 after comparing the remote Git blob via base64 with local bytes.

## External gates and next acts

All concrete code findings from both review rounds are implemented. PR56 currently reports REVIEW_REQUIRED and BLOCKED; repository allow_auto_merge is false. No self-approval or administrative bypass is used. Prior-head approval is not transferred to new code. Review and integration remain subject to the repository controls; the complete flat artifact is the concrete reviewable handoff.

Live qualification remains open: Kit K1 private POST send/schedule semantics, K2 immediate timestamp, K3 partial PUT acceptance, then HubSpot F2 MANUAL-beta workflow and mapping acceptance, account entitlements, rendered email and designated-recipient delivery. Environment presence check confirms KIT_API_KEY, KIT_ACCESS_TOKEN and HUBSPOT_ACCESS_TOKEN are absent; no designated test recipient is supplied. Credentials must be configured in the execution environment, never pasted into an issue or report. K4's100-email review bound remains explicit and fail-closed. K5 source monitoring remains owned by Principal Zeocore, due2026-10-07 and before release. Host admission, consent evidence, durable attempt ledger and Sovereign Agent external receipt acceptance retain their documented separate responsibilities.

Next acts: verify hosted checks and publish exact-head evidence in issues621/608; after independent review and normal integration, fast-forward both Zeocore worktrees without adding branches; with test-account credentials and designated recipient, execute the stated live checks and file evidence without claiming API acceptance equals delivery.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Resting state: S1 implemented, tested and pushed; held on repository review/integration and credential-bound live qualification.
