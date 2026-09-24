<!-- zeo-roborev-recon-20260919-d27ed6c4 -->
# Adopt proven review orchestration ideas from roborev without weakening runtime authority

Follow-up to #717. This is a research-backed proposal, not authorization to change merge rules, deploy a daemon, activate workers or expand the current CI migration. It should not become a prerequisite for completing #717.

## Evidence and scope

Read-only source inspection, pinned snapshots:
- **R:** roborev `d27ed6c4b01c335c7854853b1bb0a8714b4b6325`, clean local checkout, configured origin rodriveracom/roborev. Inspected implementation, selected tests, configuration and Actions workflows; not just README claims.
- **Z:** zero-employee merged main `b696be62a61561ee78a5d6e13ffbc6478fc7a31d`. Its tree is identical to inspected gate source5929a466 (`git diff --stat` empty). The older primary checkout still points to df65a6c7; it was not mistaken for current main. The separately unmerged worker-v2 branch is excluded from claims about shipped runtime behavior.
- Source inspection only. No roborev daemon, review agent, installation, CI workload or test suite was run. Tests cited below were inspected, not claimed passing. Live roborev deployment/configuration and provider behavior remain UNKNOWN.
- Citations below use R/Z paths and lines, with pinned links in the source index. No private reviews, runtime databases, mailbox content or credentials were inspected for this recon.

## Main conclusion

Adopt roborev's **review attempt bookkeeping, structured findings, asynchronous recovery and operator visibility** as extensions to Zeo's existing lifecycle. Do not import a second organizational authority or treat an AI panel as an independent approval. Zeo already has stronger exact-source receipts, App attribution and uncertain-effect reconciliation; preserve those.

Roborev's CI poller primarily orchestrates AI review panels and publishes comments/statuses (`R internal/daemon/ci_poller.go:501,593,2317`). Its own build CI still uses Actions: `.github/workflows/ci-pr.yml:1-14` dispatches to a reusable workflow at `@main`. Neither is a drop-in Woodpecker build gate. Keep deterministic build/test execution, AI findings, independent approval and merge authorization separate.

## Proposed adoption backlog

### P0 — A1. One durable review attempt per exact input, with explicit supersession

**Bytes:** R `internal/storage/review_attempts.go:12-32,77-98` persists per-repository/PR/head attempts; `ci_panels.go:243-264` reserves panel and attempt transactionally. Poller `697-720` suppresses duplicates, including deferred attempts. Z already freezes exact CI requests and checks receipt/head/base (`internal/localci/store.go:215-245`, `internal/delivery/receipt_candidate.go:18-27`).

**Adopt:** extend existing runtime review work items with a key including repository, PR, head, comparison base, review-policy digest and admitted reviewer role. Record generation, supersedes, execution outcome and publication outcome separately. A new base or review policy can require a new review even if head is unchanged. Preserve old evidence rather than deleting it.

**Accept:** simultaneous triggers produce one claimed attempt; restart resumes observation; changed head/base invalidates eligibility without erasing results. No new duplicate ledger or independent roborev DB as authority.

### P0 — A2. Reconcile completed-but-unpublished work and unknown writes

**Bytes:** R `ci_poller.go:2079-2090,3036-3052` combines posting claim and periodic recovery for missed completion events. `3773-3786` optionally upserts marker comments. Z already locks CI publication (`internal/localci/publication_lock.go:16`), reads App checks back (`internal/delivery/local_ci.go:172-240`), and reconciles uncertain merge submissions (`internal/delivery/effect.go:153-205`).

**Adopt:** reuse these Zeo primitives for review publication: durable intent, stable effect identity, provider observation, independent readback, then acknowledgement. Sweep terminal execution with incomplete publication; do not rerun a model just to repair a lost comment/check. Bind comment markers to authenticated publisher and exact review digest.

**Do not copy:** roborev treats status-write failure after a successful comment as log-only, then marks the panel posted (`2319-2337`); optional upsert is not a universal exactly-once guarantee. An expired posting lease alone also cannot prove a remote POST failed. Zeo must retain UNKNOWN and reconcile.

**Accept:** crash before/after provider acceptance, dropped event and competing posters yield one acknowledged effect or an explicit hold; comment success does not imply required App-check success.

### P0 — A3. Useful error classes and readiness diagnostics

**Bytes:** R attempt fields include last error class/excerpt and next eligible time; `internal/review/retry.go:5-52` separates transient wall-time exhaustion from genuine failure counts. Z lifecycle persists a BLOCKED reason and requires explicit retry (`internal/delivery/server_lifecycle.go:107-140`). Z source publisher currently collapses Git subprocess errors (`internal/publish/publish.go:538-569`).

**Adopt:** expose bounded, redacted cause plus exact failed stage: executor unavailable, admission mismatch, receipt invalid, provider auth, insufficient scope, rate limit, stale source, review unavailable, publication unknown. Report the actor entitled to repair it and safe next operation. Preflight executable revision, plan/workspace compatibility, supported receipt format, provider identity and necessary scope before handing an operator a publication script.

**Accept:** fixtures distinguish401/403/429, workflow authorization failure and stale-bundle publisher incompatibility without exposing secrets. Transient observation retries may back off; unknown dispatch/publication, admission denial and credential problems do not auto-replay. Do not copy roborev's fixed retry durations as Zeo policy.

### P1 — A4. Typed findings with provenance and explicit inability to review

**Bytes:** R `internal/structuredreview/document.go:14-85` has pass/fail/unable_to_review, strict finding fields and synthesis source references. `internal/storage/findings.go:17-39` distinguishes missing/invalid/unable output from valid counts. Z `internal/governance/review.go:15-55,73-110` models authoritative provider review evidence, exact head and independence.

**Adopt:** a separate informational finding artifact containing source identity, policy/model/prompt identity, severity, problem, suggested fix, location, evidence and coverage. Synthesis must preserve member references. Keep “no findings” distinct from unavailable, partial or malformed review. Add finding dispositions with evidence of remediation, not just a model's assertion.

**Accept:** malformed output, missing required reviewer and inability-to-review never become green. Findings bind to the reviewed snapshot. This artifact supplements, never replaces, governance.ReviewEvidence or a valid independent approval.

### P1 — A5. Bounded review panels, with synthesis below authority

**Bytes:** R `ci_poller.go:819-987,1071-1134` resolves agent/review-type members; `589-604` can append design review. `internal/review/synthesis.go:28-51,92-111` decodes sourced synthesis and derives verdict. Zeo's review identity checks already reject author/reviewer conflation (`internal/governance/review.go:93-110`).

**Adopt:** optional policy-selected correctness, security and design review tasks under project concurrency/token/time budgets. Capture each member independently and preserve disagreements. Escalate risk-based review deliberately; do not always fan out every model.

**Accept:** partial panel, timeout, disagreeing findings and synthesizer failure remain visible. Required independent review is selected by organizational role and authority, not by model brand or number of agreeing agents. Architect remains a role independent of inference provider.

### P1 — A6. Head-change coalescing and resource-aware scheduling

**Bytes:** R `ci_poller.go:769-798` implements per-PR throttle and quiet hours; per-head dedup is separate. Z `server_lifecycle.go:26-37,340-363` already bounds candidates, requests and stored source.

**Adopt:** coalesce rapid updates before dispatch; supersede obsolete queued work, while tracking already-running attempts to terminal/unknown. Make scheduling budgets project-owned and execution sandboxes attempt-owned. Explain queued/deferred/blocked distinctly.

**Do not copy:** quiet-hours stale-post allowance (`ci_poller.go:2126-2161`) as current-head review approval. A historical review can be retained as historical information only.

**Accept:** a push burst does not exhaust the budget with obsolete reviews; every posted gate remains current-head/current-policy evidence; active attempts are reconciled before capacity is reclaimed.

### P1 — A7. Credential-free review execution and trusted configuration

**Bytes:** R `internal/agent/ci_env.go:37-65` strips forge/Git/SSH environment and supplies isolated config; `forge_env.go:67-88` distinguishes provider credentials. Poller `599-601` binds hook gating to the target branch. Conversely, malformed repo config may fall back to defaults (`681-693`). Z pins provider configuration (`internal/localci/server_policy.go:122-123`) and exchanges restricted App tokens in the controller (`internal/delivery/server_source.go:16-28`).

**Adopt:** add adversarial environment/config tests for review workers, including nested tools and inherited GH configuration. Resolve reviewer instructions and required policy from admitted/trusted bytes, not candidate authority. Keep inference-provider access scoped through the runtime.

**Accept:** malicious candidate config cannot lower review requirements or expose forge credentials. Parse errors in authority-bearing config fail closed. Environment stripping and a worktree are defense layers, not proof of sandbox containment.

### P1 — A8. SSH-friendly lifecycle projection and read-only agent tools

**Bytes:** R `internal/mcpserver/tools.go:148-183` exposes status, repositories, jobs, review and output reads; daemon/UI projection code separates presentation from work. Z has delivery queue service handlers (`internal/service/delivery_queue.go:12,64`) and receipt/status CLI operations (`cmd/zeo/ci_local.go:89-94`).

**Adopt:** one runtime projection for source admitted → queued → running → receipt verified → review pending → findings/disposition → check publication → independent approval → merge observed → resource release. Each state shows its exact SHA, evidence, freshness, blocker and next permitted actor/action. CLI, Architect UI and optional read-only MCP should consume it rather than deriving separate truths.

**Accept:** a remote operator can identify what is blocked and why without host GUI, raw logs or repeated scripts. Transport completion, workload completion, containment, publication and activation remain separate facts. Read-only tools grant no mutation authority.

### P1 — A9. Retention and capacity admission integrated with attempts

**Bytes:** R `internal/daemon/ci_worktree.go:18-55,129-164` tags/group worktrees and distinguishes linked worktrees from similarly named parent directories. Z already has receipt-bound retirement intent, helper identity and bounded cleanup (`internal/localci/retirement.go:24-107,137-151`) with concurrent-use refusal tests (`retirement_binding_test.go:78`).

**Adopt:** index attempt-owned workspace purpose and retention obligations, calculate admission headroom including extraction/build/concurrency, and schedule eligible retirement through the existing runtime mechanism. Keep identity/receipt/log/retirement manifest evidence durably; avoid retaining disposable build trees merely to consume another disk.

**Accept:** active, held, unknown or recovery-dependent work is never retired by age/name alone. Interrupted archive/removal reconciles by identity before replay. Do not replace existing protections with roborev-style stale-directory cleanup.

### P2 — A10. Cost reconciliation without invented certainty

**Bytes:** R `internal/storage/token_cost.go:10-58` persists job/session identity, excludes unreleased canceled attempts and checks session reuse before late attribution. Z already has inference token budgeting (`internal/inferenceadapter/token_budget.go:18`) and lifecycle resource bounds.

**Adopt:** attach estimated/reserved/observed/reconciled usage to review attempts and project budgets, retaining missing/ambiguous attribution. Include panel, synthesis and retry cost rather than just the final answer.

**Accept:** duplicate/resumed session telemetry is not double-charged; unavailable cost is not zero; late settlement does not rewrite historical admission decisions. Defaults need measured budget evidence, not copied constants.

### P2 — A11. Optional bounded fix-and-review loops

**Bytes:** R `cmd/roborev/refine.go:50-66,144,642,807` implements a finite review/fix loop using isolated worktree execution. Zeo already separates independent review, exact-source publication and merge effects.

**Adopt later:** review findings may propose a new bounded authoring attempt and patch artifact. Require scope/resource admission, explicit attempt lineage, fresh gate and independent review on the resulting head.

**Accept:** exhaustion produces an honest incomplete result. No self-approval, automatic merge, arbitrary tool authority or inference that a successful fix agent proves the finding resolved. Do not embed an unbounded loop inside the CI controller.

### P2 — A12. One controller, explicit repository admission

**Bytes:** R `internal/daemon/ci_repo_resolver.go:17-75` caches wildcard discovery and distinguishes degraded results. Z already has installed lifecycle IDs and authority digest checks (`internal/delivery/server_lifecycle.go:43-65,144`).

**Adopt:** cached organization inventory as discovery input for the single runtime controller. Repository onboarding remains an explicit policy binding with executor/platform capability, budgets and credential scope. Extend the #717/SOW-02 direction rather than deploying a second daemon per repository.

**Accept:** discovery of a new repository never authorizes work automatically; stale inventory cannot revoke obligations or expand execution; each repo exposes independently diagnosable readiness.

## Preserve and do not transplant

- Preserve Zeo's signed source/log receipts, trusted executed-config pin, exact-head App check readback, independent reviewer identity and uncertain merge-effect handling. These are existing strengths, not new roborev features to implement again.
- Do not import Actions runner topology, `@main` as an immutable trust pin, PAT-based comment/status publishing as the merge authority, direct forge credentials in agents, configuration fallback for admission, or stale review approval.
- A model “pass” is neither build success nor native containment qualification. Linux arm64, Linux x86-64 and macOS evidence remain separate.
- Local PR publication is not merge; merge is not activation. Review orchestration must expose these distinctions.
- Prefer reimplementing the small behavior in Zeo's existing packages over importing roborev's daemon/storage/UI stack. Roborev's LICENSE is MIT; retain its notice if substantial source is copied. No source copied by this recon.

## Delivery order and acceptance plan

1. **A3 + A8:** diagnostic/read-only projection slice; highest immediate operator benefit, no authority changes.
2. **A1 + A2:** persistent review attempts and publication reconciliation using existing stores/effect patterns.
3. **A4 + A7:** typed informational review artifacts and execution-boundary tests.
4. **A6 + A9:** budget-aware queueing and existing retirement integration.
5. **A5 + A10:** optional panels and cost accounting; **A11** only after the above. **A12** belongs with controller consolidation already planned in #717.

Require fixture-based concurrency/crash tests, provider lost-response tests, stale-head/base tests, malformed-policy tests and no-forge-access tests. Useful inspected roborev examples: `internal/storage/review_attempts_test.go:309` (exclusive claim), `internal/daemon/panel_reconcile_test.go:28,77` (dropped event/stale claim), `panel_posting_test.go:64,483,503,528` (lookup failure/closed PR/stale head/repo mismatch). Reuse test scenarios, not claims that their current suite has passed here.

Definition of done for follow-on implementation: a bounded admitted review progresses through observable states; restart never silently duplicates execution or external effects; missing evidence never becomes approval; operator can see exact cause/next step; one runtime-owned App publishes the intended context; independent review and activation controls remain unchanged.

## Source index

- R [internal/storage/review_attempts.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/storage/review_attempts.go)
- R [internal/storage/ci_panels.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/storage/ci_panels.go)
- R [internal/daemon/ci_poller.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/daemon/ci_poller.go)
- R [internal/review/retry.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/review/retry.go)
- R [internal/structuredreview/document.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/structuredreview/document.go)
- R [internal/storage/findings.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/storage/findings.go)
- R [internal/review/synthesis.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/review/synthesis.go)
- R [internal/agent/ci_env.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/agent/ci_env.go)
- R [internal/agent/forge_env.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/agent/forge_env.go)
- R [internal/mcpserver/tools.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/mcpserver/tools.go)
- R [internal/daemon/ci_worktree.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/daemon/ci_worktree.go)
- R [internal/storage/token_cost.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/storage/token_cost.go)
- R [cmd/roborev/refine.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/cmd/roborev/refine.go)
- R [internal/daemon/ci_repo_resolver.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/daemon/ci_repo_resolver.go)
- R [.github/workflows/ci-pr.yml](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/.github/workflows/ci-pr.yml)
- R [internal/storage/review_attempts_test.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/storage/review_attempts_test.go)
- R [internal/daemon/panel_reconcile_test.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/daemon/panel_reconcile_test.go)
- R [internal/daemon/panel_posting_test.go](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/internal/daemon/panel_posting_test.go)
- R [LICENSE](https://github.com/rodriveracom/roborev/blob/d27ed6c4b01c335c7854853b1bb0a8714b4b6325/LICENSE)
- Z [internal/localci/store.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/localci/store.go)
- Z [internal/delivery/receipt_candidate.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/delivery/receipt_candidate.go)
- Z [internal/localci/publication_lock.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/localci/publication_lock.go)
- Z [internal/delivery/local_ci.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/delivery/local_ci.go)
- Z [internal/delivery/effect.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/delivery/effect.go)
- Z [internal/delivery/server_lifecycle.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/delivery/server_lifecycle.go)
- Z [internal/publish/publish.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/publish/publish.go)
- Z [internal/governance/review.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/governance/review.go)
- Z [internal/localci/server_policy.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/localci/server_policy.go)
- Z [internal/delivery/server_source.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/delivery/server_source.go)
- Z [internal/service/delivery_queue.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/service/delivery_queue.go)
- Z [cmd/zeo/ci_local.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/cmd/zeo/ci_local.go)
- Z [internal/localci/retirement.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/localci/retirement.go)
- Z [internal/localci/retirement_binding_test.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/localci/retirement_binding_test.go)
- Z [internal/inferenceadapter/token_budget.go](https://github.com/rodriveracom/zero-employee/blob/b696be62a61561ee78a5d6e13ffbc6478fc7a31d/internal/inferenceadapter/token_budget.go)

