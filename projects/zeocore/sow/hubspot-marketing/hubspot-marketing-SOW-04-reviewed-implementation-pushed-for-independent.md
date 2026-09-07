---
sow: hubspot-marketing
n: 4
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-07 and review follow-up
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD

# Reviewed HubSpot implementation and next acceptance boundary

Supersedes SOW-03's local-only and Keychain-blocked state. Operator unlocked the login keychain and reported two external reviews. Five real Keychain tests then passed unchanged; no skip, hook bypass, protection bypass or auth workaround was used.

## Current durable state

Code PR: https://github.com/profrodai/zeocore/pull/53
Exact local and remote head: d99a2e8974ef5c4ea730836b48a1d88443a2b9c2
Base main remains 0a65423154c0d25384c19f534e88ee3598fef89e.
Local branches and worktrees remain exactly main and principal/zcp3/hubspot-marketing-20260907; both trees are clean. No old code was replayed.

Commits: 5e7e8dfa original implementation; 9366c7b2 review corrections; d99a2e89 pagination completeness correction. The origin session ref equals the final SHA. Code is pushed, not merged or released. Prior governance PR 606 merged; this receipt is on the existing session branch fast-forwarded to org main 6ecbcd13 before filing.

External code-review receipt and full response: https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5575292856
Original ZEOconnect review: issuecomment-5573633217, duplicated as 5573635865.
Original Steward review: issuecomment-5573639771.
The Operator has been asked to summon both reviewers for the remotely reachable code head. No initial review was code approval. Repository rules require independent approval of the last push plus zeo and verify-all. No self-approval or administrative merge.

## Verification

Final full make verify: 3605 passed, 4 skipped, 17 warnings; 90.19% coverage. Format, ruff, strict mypy across 680 source/test files, architecture, hygiene, secrets, plugin boundary and tests all pass. The unchanged pre-push gate ran the complete suite again and passed at the same final head. The focused set originally passed 140 tests; three added pagination regressions also pass in the final full gate, covering 134 HubSpot tests plus nine offline examples. All eleven tool projections work.

Distribution build passes: zeocore-0.9.0.tar.gz and zeocore-0.9.0-py3-none-any.whl. Wheel contents include the new workflow validator and hubspot.marketing integration entry point. The version is the source-tree version only; no publication or release is claimed.

Logs: /tmp/zcp3-review-final-gate.log, /tmp/zcp3-hubspot-final-push.log, /tmp/zcp3-hubspot-reviewed-build.log. Schema comparison script /tmp/zcp3-verify-upstream-v1.py verified every stored field set against Git-blob-hash-validated upstream content. The first comparator rejected parameter order, not a schema difference; order-normalized comparison passed all four families. Provenance is committed in tests/test_integrations/hubspot/api_contract.json.

Hosted zeo has passed on d99a2e89. Hosted verify and its verify-all aggregation are pending at this filing; they must be read again and recorded before integration. Actual job links are on code PR 53.

## Review dispositions

Both independent reviews were read in full. The duplicate ZEOconnect comment carries the same message ID and is one review, not two. Neither initial review inspected code or constitutes code approval.

| Finding | Disposition and evidence |
|---|---|
| ZEOconnect 1, dynamic audience | Implemented explicit fixed_contacts default versus dynamic_segments with a host-resolved policy reference. Included and excluded segment IDs require dynamic authorization. This permits provider evaluation at execution with no enforceable recipient cap; exact snapshot/capped policies cannot use it. An adversarial test changes membership while retaining the segment ID. Fixed designated contacts remain the first live fixture. |
| ZEOconnect 2, external commitments | Tutorial separates denying new local operations, cancel/pause plus provider reconciliation, and credential revocation. A lost cancellation response remains outcome_unknown after local closure. Host must persist unresolved work; emergency revocation must not wait indefinitely. No claim that local closure cancels provider work. |
| ZEOconnect 3, retrieved workflow | New validator checks the retrieved definition, complete bounded linear graph, action types and version, fields, manual enrollment, no re-enrollment or extra triggers, suppression and settings. Unexpected behavior is refused before any mutation. Supported description/UUID are preserved on PUT. Enrollment binds reviewed workflow revision and exact referenced-email version map; activation checks the new approved email map. Host still binds connection/account identity. Adversarial tests exercise activation, enrollment and pause. |
| ZEOconnect 4, send approval | Required send-specification digest and render evidence reference, both host-bound before execution. Compare the full provider record except operational timestamp/statistics/send fields, with requested schedule and audience mode hashed separately. Re-read after configuration and verify send settings. Tests catch metadata/content edits and separately demonstrate the unresolved edit after final GET. Controlled-editor test portal only; no atomicity or exact-render-delivery claim. |
| ZEOconnect 5, consent | Subscribe/re-subscribe now requires independent consent_evidence_ref, not just explanation prose; the host resolves and separately admits it. Never sent to provider. Send failures never invoke preferences mutation. Documentation preserves global/brand/subscription suppression distinctions and disclaims consent/legal determination by the connector. |
| ZEOconnect 6, conflicting sources | Every stored path/method/response/query/schema field set verified independently against authenticated Git blobs at exact pinned commit. Fixture records source path, blob SHA-1 and content SHA-256. Tutorial records schema JSON pointers, competing guide examples, chosen contract and pending live validation. |
| ZEOconnect 7, pagination and PII | Explicit complete flag, cursor-only continuation, refusal of malformed/link-only continuation and oversized pages/cursors. Incomplete lists cannot establish absence for unknown-outcome reconciliation. Standard httpx/httpcore request logs are suppressed only within this client's context; host instrumentation needs independent redaction. No retries. |
| Steward F1 HIGH | Corrected to MARKETING_EMAIL / AUTOMATION_PLATFORM_FLOW / OBJECT_LIST; rejected EMAIL / WORKFLOW / SEQUENCE. Current guide explicitly identifies EMAIL as sales email. Wire tests cover all accepted and rejected types. |
| Steward F2 | MANUAL remains the implemented beta contract, supported by the pinned schema. Live validation is pending and first in the workflow test plan. No automatic LIST_BASED fallback or CRM/list-management scope expansion. |
| Steward F3 | Principal Zeocore owns 2026-03 sunset/schema watch before each release and monthly; next due 2026-10-07. New 2026-09 rollouts do not silently change the pin. Version migration requires comparison, tests and live-portal evidence. |
| Steward F4 | Recipient IDs remain strings in strict request models and JSON. Pinned PublicEmailRecipients include/exclude item types recorded as string; existing wire tests assert string arrays. |
| Steward F5 | Schedule/send configuration, empty-audience refusal and 204 bodyless handling have behavioral mock tests. Actual entitlement, rendering, schedule execution and delivery remain unverified without a live portal. |
| Steward F6 | Public agent IDs use hubspot.marketing.workflow.save and workflow.enrollment; read operations use workflow/workflows/workflow_metrics. Editorial Python EmailSequence naming remains, explicitly not the Sales Sequences API. |
| Steward F7 | This receipt includes the full envelope, exact pushed code head, PR and hosted-check status. No SHIPPED assertion before normal independent review and integration. |
| Steward F8 | Under the Operator's explicit delegated implementation/integration authority, promote tools/builtin as the Zeocore-owned explicit capability-composition home. Integrations remain leaves; canonical contracts and registry invocation remain shared. No parallel registry or implicit plugin loading. This is a scoped package decision, not an org-wide ruling or an unreviewed cross-project migration. |

The proposed change to live-Keychain test gating is not adopted in this stream. Operator unlock restored the existing tests; the unchanged full gate and pre-push hook pass. No environment flag, skipped test or hook bypass was introduced.

## Retained acceptance boundaries

The implementation retains the full requested marketing scope. No general CRM, sales Sequence, transactional-send fallback or automatic subscription repair is introduced. Kit parity is not asserted without its implementation. ZeoCreator's provider-neutral proposal contract and Sovereign Agent's still-missing generic receipt-import boundary remain explicit; these callable capabilities do not silently grant hosted admission or assignment acceptance.

A real HubSpot test portal/token and designated recipient have not been provided. Live provider proof remains pending: one draft and reviewed render, one designated-recipient send, provider reconciliation, then scheduled cancellation, manual workflow creation/PUT/ID mapping and enrollment, and separately authorized subscription operations. Do not infer live proof from mocks or schema snapshots.

## Exact next acts

1. Observe final-head hosted CI and address any failures without weakening gates.
2. Receive actual code review through issue 608 / PR 53; test and commit necessary corrections, then obtain independent last-push approval. Do not treat the original prose-only design reviews as code approval.
3. Merge normally only when protected-branch requirements and exact-head review are met. Fetch main, verify containment, retain only main plus the principal session tree, and file integration receipt.
4. Continue live marketing acceptance once the Operator provides a configured test portal and designated recipient. Keep rendering, API acceptance, scheduling, workflow activation and delivery as separate proofs. No requested marketing scope has been abandoned.

The resting state is pushed-and-locally-verified, hosted-verification-pending, independent-code-review-pending, live-provider-unverified. This SOW carries the finding dispositions, scoped package decision and version-watch ownership; chat is not the sole record.
