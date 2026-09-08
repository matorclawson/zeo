---
sow: hubspot-marketing
n: 3
schema_rev: 17
project: zeocore
status: BLOCKED
lifecycle: HANDOVER
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** BLOCKED

# HubSpot candidate and exact resume checkpoint

## Outcome
Workspace cleanup is complete. All twelve old zeocore branches were already ancestors of fresh origin/main; there was no unmerged code to replay. Only main and principal/zcp3/hubspot-marketing-20260907 remain, each in a worktree, both clean. Current main is 0a65423154c0d25384c19f534e88ee3598fef89e.

Implementation is committed locally at 5e7e8dfa7fcc500ea5ea3bd7b24c3669a725dc36. It is NOT pushed, merged or released. The attempted push failed because the existing zeocore/.git/hooks/pre-push unconditionally runs make verify. SOW-02's proposed hosted-gate path cannot be reached until this real local prerequisite is cleared. No bypass was used. The attempted code PR creation failed because the branch was not yet on GitHub; no code PR exists.

## Completed and checked
First-class HubSpot marketing integration, eleven typed capabilities, source-derived API contract fixture, newsletter draft and reviewed publish/schedule support, campaign operations, preferences, marketing email workflow compiler and mapped enrollment. Agent projections and installed integration entry point verified. A source package and wheel build also passed. No new dependency was introduced.

Focused HubSpot tests: 73 passed. Docs/example tests passed. Final local full gate: 3541 passed, 4 skipped, 3 failed, 90.17% coverage. All earlier gate stages passed. The three failures are the exact unchanged live macOS Keychain tests; unchanged main reproduces the same three failures with security exit 36 and User interaction is not allowed. All full gate executions and the actual push failure retained this fact. The tests and hooks remain intact.

## Immediate blocker
Operator must unlock the login keychain in macOS Keychain Access, then tell the runtime it is unlocked. This is the doctrine's credentials/auth checkpoint, not a requested build or manual implementation act. Passwords must not be pasted into chat. After the signal, run the three failing real-keychain tests once to verify authentication, then push normally; the hook runs the full gate itself. Do not blind-retry authentication or disable hooks.

## Review
Self-contained external review issue: https://github.com/rodriveracom/org-zeroemployeeorg/issues/608
Governance PR: https://github.com/rodriveracom/org-zeroemployeeorg/pull/606
The issue explicitly states code is local only and cannot yet receive exact-head code approval. It carries scope, wire contracts, primary sources, file map, verification evidence, design questions and proof limits. After pushing, append the real code PR, exact remote SHA and hosted checks. Main rules require zeo, verify-all, one approving independent review, and last-push approval. Never self-approve or use an administrative bypass.

## Recovery
Local implementation tree: /Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-hubspot-20260907
Local clean main: /Users/rodbot/code/zeroemployeeorg/zeocore
Verified incremental bundle: /Users/rodbot/code/zeroemployeeorg/recovery/zeocore-cleanup-20260907/hubspot-candidate-5e7e8dfa.bundle
The bundle requires base 0a65423154c0d25384c19f534e88ee3598fef89e and preserves local candidate 5e7e8dfa7fcc500ea5ea3bd7b24c3669a725dc36. Original branch/worktree inventory is beside it as local-refs.json.

Logs: /tmp/zcp3-hubspot-verify-final.log, /tmp/zcp3-keychain-main-baseline.log, /tmp/zcp3-hubspot-build.log. The failing push's hook output is also in the tool transcript.

## Remaining product proof
No HUBSPOT_ACCESS_TOKEN was configured; test portal, tier and designated recipient were requested. Live API access, rendering and delivery are unverified. No live send is authorized solely by this implementation task. Kit implementation location was not found and was requested; no unsupported parity claim is made. ZeoCreator remains provider-neutral and the controlling application's proposal/approval/idempotency bindings remain its responsibility; this change supplies real callable HubSpot operations, not an invented Sovereign Agent generic receipt-acceptance mechanism.

## Next acts
1. After Operator keychain-unlocked signal, verify real-keychain tests and push branch normally. Do not rerun failed authentication blindly.
2. Create the prepared code PR using /tmp/zcp3-hubspot-pr.md, obtain hosted checks and independent review through issue 608, address findings, then merge normally only at the approved head.
3. Fetch main, verify containment and package state, retain exactly main plus the session worktree, and perform separately authorized test-portal validation when credentials/recipient are provisioned.

All decisions/ruling-requests this session are filed in the SOW chain: yes. The resting state is implementation-local, push-auth-blocked, external-review-packet-filed, live-provider-unverified.
