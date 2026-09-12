---
sow: zeoapp-staffing-communication
n: 9
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-11 execute merged PR685
supersedes: 8
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — scoped repairs and compatibility implementation complete locally; integrated qualification and staffing implementation remain open

## Exact corrections and evidence
K1 final head64714cd969101d5c8ab1d8ad9d8bcdc16096b1b4 extends37e4c96. Independent review found that the original endpoint scope refusal happened after capability authorization consumed allowance. The corrected coordinator resolves and validates endpoint org/project before consuming authorization, still requiring fresh authorization before issuance. Author reproduced the prior quota loss and proves mismatched or missing endpoint leaves the lease byte-identical with UsedEffects0; positive dispatch consumes exactly1. Focused race tests, vet and diff pass. These are attributed worker results, not aggregate certification.

K2 head9c4e39845a43fd4b72060f48a1fe1aaa4a9d0cee refuses foreign-org reviewers sharing the same local project ID. Baseline persistence was reproduced; positive controls and lifecycle rotation race checks pass.

K3 final head89ab636ee6b0442c4a24e15cb250a5afe879a863 extends9c4c663ab284086ea2651c4cb496e18cc2edfa54. Initial repair qualifies rotation collision by org in monitor and prepared paths. Review then exposed a reachable legacy edge: Store.PutRotation and RotationPlan/RotationStatus do not enforce current plan org validation when storing or reading historical records. Four baseline cases proved empty/malformed org could be skipped. Both predicates now conservatively hold overlapping active plans when stored org fails safeOpaque, preserving legacy bytes. All28 focused cases and full lifecycle race suite pass; vet and formatting pass. Logs include /tmp/zeoapp-k3-legacy-organization-red-20260911.log and /tmp/zeoapp-k3-legacy-lifecycle-race-20260911.log. Single-controller concurrency is covered; cross-controller check/write serialization remains an explicit common-transaction requirement.

## Actual integration location and qualification limits
The canonical newly allocated integration workspace could not be added to the live Master's immutable ConsoleSpec through a complete current-runtime project transition. No actor was stopped, no guard widened, and no rejected raw Git command was proxied.

Master instead uses its already assigned /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2, branch master/zeoapp-repo2, existing advance grant and full40-character SHA merges. Its own previously authorised app provenance edits were preserved in54f492f, changing OperatorWorkViews.swift and OperatorReviewScenario.swift to distinguish grounded facts from interpretations and label source passages. These files must remain disclosed in final review.

Observed integration at this filing is21ecbedf8537a49be65aa1df9fcf56743673d472, incorporating main2bcc12f, K2 and original K3 through f2d9a59, badf8bb and21ecbed. Master receipt msg_a85e6ba9d79a452b was read and acknowledged. K1 final, K3 followup and vendor candidate integration are requested in msg_b9e94d003b8748f8; independent Sparring receives msg_9edc3228e9474c1a.

Master's per-step Go builds passed with its stated VCS-stamping limitation. Eight lifecycle fixture failures have the same names on its pre-K baseline and post-K heads; its profile refuses Git and daemon-build fixture subprocesses. This is not full-gate PASS. Independent aggregate verification is assigned to vendor_admission against a fixed integrated head in a separate authorised test workspace. No guard disabling or Master identity substitution is allowed.

## W1 compatible reader candidate
Allocated W1 worktree is /Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-staffing-w1-20260911. It adds explicit read-view CLI/MCP projections, preserving strict mutation/authority paths. Six paths: .release/relay-read-view.md, cmd/zeo/bridge_read_view_test.go, src/zero_employee/cli.py, src/zero_employee/mcp_server.py, src/zero_employee/relay_read_view.py, tests/test_relay_read_view.py.

Final author manifest SHA25695a1828133ea8bc46399d4c69a410fb0edc76c40657b1bca8ac9d97df489c3c5 hashes the ordered shasum output. Python gate1371 passed/1 skipped,41 focused compatibility cases pass, actual Go-to-Python authority and receipt boundary race test and vet pass. Independent vendor_recon found no must-fix in its first manifest2e3169df928ecf75ee4fbff82553fdc12ebd71e7bee71f3220f8a8be0edc6274; final content delta review is requested, not presumed.

Full make verify exits2 with baseline bridge fixtures TestBridgeMaterialize_RealSubprocess_RegistersModeUnmanagedWithVerifiedRelayInstance, TestRelayMessageBridge_RealSubprocess_FullLoopClosesReadback, TestRelayMessageBridge_RealSubprocess_EnvHazardStripped and TestRelayAuthorityDirectory_ResolveInstance_RealSubprocess; terminalactivation TestReplaceSeatIdentityAcceptsRealProviderExecButRefusesAnImpostor has two baseline provider-identity subcase failures. Full log /tmp/zeo-w1-make-verify-20260911.log. Existing vendor candidate contains prior fixture remediation0855d88; aggregate integration must prove its effect. W1 is awaiting Master commit clearance with failures recorded, not waived.

No installed-reader upgrade, host route switch, new role writer or allocator activation is claimed. Read-view availability alone does not complete MX13.

## Shared contract and continued execution
Concrete design committed in5ffb0a04 is projects/zero-employee/briefs/ZEO-STAFFING-IDENTITY-AND-ADMISSION-DESIGN-REV-1-2026-09-11.md. It proposes scoped actor/assignment/binding/incarnation separation; verified legacy scope mapping; composite immutable admission commit under shared authority locking; one coordinator journal for shared pools; revision idempotency, exposure accounting and stable downstream outbox identity. Oracle remains Steward, Seraph independent reviewer, one accountable Oracle responsibility per domain and N Keymakers. A helper proposal's two-Oracles/reviewer drift is rejected.

Master must finish the remaining source sections before shared-contract ruling; Sparring reports full919-line source read. Their concrete design review is pending. Runtime Principal coordination request at PR676 comment5637564010 still has no later acknowledgment as observed. No ownership transfer or runtime release is inferred.

Next work is exact-head integration and full verification, shared contract disposition then bounded scoped identity/admission implementation, supported-reader rollout and all remaining source obligations. These repairs do not constitute operational multi-organisation staffing. All69SA+13MX definitions, native actual-effect proof and five actual operating days remain open until their own evidence exists.
