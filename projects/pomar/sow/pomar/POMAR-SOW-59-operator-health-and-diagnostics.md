---
sow: pomar
project: pomar
n: 59
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 58
requested_by: "operator 2026-10-12: offer tools and diagnostics to understand the status and health of the Pomar apple tree"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-health-20261012/source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: 897301a2ab09eceb5be14a623a1eef85af951ace
last_head_work_repo: 6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25
restaufwand: 6
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Implement and qualify a bounded read-only health CLI with human and versioned JSON reports from existing authorized APIs"
  - "Publish the source from the seat fork for Architect first review; retain the original signed diagnostic rollout as the deployment-critical dependency"
  - "Integrate health, progress, typed waits, fleet and storage views through the retained I2/I5 and shared release plan, without a parallel service"
ledger:
  - claim: coherent-operator-health-and-diagnostics
    state: HELD
    check: "Operator requirements and bounded first increment filed; implementation and qualification pending when authored"
  - claim: original-profrod-install-corrective-action
    state: HELD
    check: "PR123 merge candidate verified on signing host; attended Runtime signing and CC controlled install still pending"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** HELD

# Operator health and diagnostics

The operator directs Pomar to think about the tools and diagnostics anyone running the product needs to understand its apple tree. Treat this as a coherent product surface: one concise overview for humans, the same bounded typed evidence for coding seats, and specific drill-downs. A Unix socket being connectable is not proof that the installed service, guest execution, dependency install or artifact publication is healthy. Missing evidence is not success and silence is not a diagnosed stall.

The first bounded increment is pomar health with a human summary and -json versioned pomar.health/v1. It selects the explicit approved socket (or explicit owner root), uses only existing authorized GET capacity/signing-key, has a shared request deadline and response size bound, and rejects redirect/unexpected or malformed responses. It reports manager response status, caller-visible admission/drain state, budget and disk figures, current per-class fits/typed deficits when supplied, result public-key binding against an independently retained optional expected ID, source observation time and evidence coverage. Legacy fits_idle is never current room. Unknown external claims, physical load/pressure, installed service source/signature/helper health and end-to-end execution remain explicitly unknown. The returned key is not trusted on first use; matching public bytes alone is not endpoint possession or successful signed execution. No new daemon route, grant, polling service, capacity change or job admission is needed.

The full operator surface connects five questions: which enrolled host/release/owner is answering; what can run now; what each job is doing; why and where a job waits; what needs attention and which owner can act. Keep doctor for installed client/tool checks, health for observation coverage and current manager response, status/capacity for numerical admission, jobs/progress for lifecycle and workload evidence, final logs/results for verified execution, and existing controlled venue/cache diagnostics for storage. Fleet waits and automatic remediation are not implemented by the first command. Host-independent discovery/placement, fair sharing and typed host-specific waits remain the reviewed P1-P4/I2/I5 plan, without a global lock or another coordinator.

The roadmap must add live log follow with provisional/final distinction; explicit preparation, boot, dependencies, validation, packaging and publication stages; age of meaningful output/network activity; retained environment/custody/reconcile health; installed release/signature and manager incarnation readbacks; owner-scoped storage attribution and controlled reclaim; a support bundle containing allowlisted public diagnostics with bounded logs only when explicitly requested; and host-independent pool views with concrete waiting reasons. These need named evidence contracts and owner authorization, not raw privileged log reads or automatic reset/retry. Freshness and coverage must accompany every field. A target deployment stays its consumer's responsibility; signed build success does not claim website health.

Production diagnostics PR123 remains an independent exact approved merge/signing input. A new health client will not alter its frozen bytes, defer the signing step, restart permanent services or impersonate the fixed65020 caller. Respond first to the original ProfRod install incident and its signing owners between implementation steps. All source PRs go first to Architect from matorclawson fork; private records stay in org-pomar and through Ledger. The source tree and backup outside this new temp checkout remain unchanged. Later qualification, review and install claims are additions-only receipts; this exact SOW is not rewritten after freezing.
