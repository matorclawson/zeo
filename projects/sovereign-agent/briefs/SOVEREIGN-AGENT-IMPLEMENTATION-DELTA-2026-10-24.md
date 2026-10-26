# Sovereign Agent implementation delta and finite execution decision

**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** finite amendment routed; vertical implementation not yet authorized by an equivalent issued record.

sow: sovereign-agent-SOW-01

**Evidence cutoff:** 2026-10-24T20:11:30Z. Seat: sovereign-agent-maintainer. The Council-accepted [always-on research baseline](https://github.com/rodriveracom/org-zeroemployeeorg/blob/b03b8ee9d02e53d15ca5f8779c84e905c3601808/projects/sovereign-agent/briefs/SOVEREIGN-AGENT-ALWAYS-ON-RESEARCH-ARCHITECTURE-GAPS-2026-10-24.md) is retained. This is an execution delta and concrete decision request, not another architectural survey.

## Working behavior, code and evidence

- **Usable now:** the existing Python agent's durable queue, CLI, schedules, shop-condition initiative and restart/reconciliation mechanisms. The prior checkpoint's **35 existing lifecycle checks passed** in 14.78s, including real agent-process interruption after a simulated external commit. That is shop/runtime fixture evidence, **not milestone A for a research investigation**.
- **Since that checkpoint:** no runtime functionality added. Source remains [`8c1d77bd9543ae6515e612392cbec87fec336af9`](https://github.com/profrodai/sovereign-agent/tree/8c1d77bd9543ae6515e612392cbec87fec336af9); the sole source change is the historical staged `docs/area-chair-design-v1.md` (SHA256 `9ac8cd8a9d73ea419bcdce44a6fc95bb0a168361001714541fa15c9281a9ecaa`). No implementation commit or source PR, service installation, inference or ingestion occurred.
- **New executed checks:** read-only installed-model metadata succeeded; source-budget check exited 0: core **48/55 modules, 10,189/11,000 nonblank lines**; installed distribution **66/80 modules, 13,421/14,000 lines**. Remaining installed-line headroom is **579**. No gate/cap was changed. [Body-free checkpoint evidence](../evidence/SOVEREIGN-AGENT-IMPLEMENTATION-DELTA-2026-10-24-evidence.json).
- **Milestones:** A (research lifecycle) **NOT RUN**; B (real-model research) **NOT RUN**. Model availability is not model acceptance. Runtime measures and scientific usefulness remain to be demonstrated.

## Authoritative state path — chosen for this slice

**One research project root, one canonical SQLite database: `<root>/agent.sqlite`, using the existing `Database`.** Research is an internal profile of the existing `agent` CLI/serve lifecycle, selected before Lucy-specific seeding/context/tools. Initialization refuses a mixed or ambiguous existing root; it does not silently migrate a teaching shop.

| Existing component | Connection and single authority |
| --- | --- |
| Objectives | Reuse the core `outcomes` row in this database as the current objective head. Add immutable objective-revision snapshots and a head digest/revision reference; update them together in one checked transaction. History is not a competing mutable objective. Operational outcome state does not certify scientific truth. |
| Assistant queue | `assistant_work` remains the sole work/lease/generation authority. An immutable association binds each work item to investigation, objective revision and reasoning/control kind. Use a distinct `investigation` role; preserve the existing catering role named `research`. Do not create a second core SOW/assignment executor. |
| Memory and context | Store only the slice's observations, interpretation events and objective revisions. Assemble context from the current head, cited evidence and pending operations, plus scoped operator preferences. Retain superseded beliefs as history; never promote past work summaries to established knowledge. No general knowledge graph. |
| Workspaces | Reuse `safe_join` and persistent workspace policy under `<root>/.sovereign/runs/<work_id>`. Artifact bytes have explicit digests and version links; file presence/status does not authorize work. |
| Receipts and experiments | One durable operation record binds executor identity, intent, submitting work/revision, attempts and validated receipt/result digest. Queue completion means the control task finished, not that the experiment succeeded. Preserve the original executor receipt and immutable observations; do not fabricate a core Assignment/Actor receipt for assistant work. |

The research path must **not call `Organization(root)` and thereby open `<root>/.sovereign/organization.db`**. Existing core teaching commands and shop defaults remain intact in their own projects. Canonical state is not copied between two databases. The profile's investigation pause stops new reasoning/scientific admission while allowing authorized cancellation, receipt collection and reconciliation; full restore/authority fences retain their existing meaning.

## Smallest requested implementation amendment

Existing issuer: **zeo-rt-ledger**, same sovereign-agent SOW chain and seat. One public work repository, `profrodai/sovereign-agent`, contribution fork `matorclawson/sovereign-agent`. No new ordinal, actor, service, plugin framework or manuscript stack.

| Finite source coverage | Change |
| --- | --- |
| `src/sovereign_agent/assistant_cli.py` | Internal research profile and existing CLI lifecycle dispatch; inspect current question/belief/reasons, running/waiting work, next wake, budget and history; pause/redirect/resume. Planned interface only, not an available command today. |
| `src/sovereign_agent/assistant_work.py` | Investigation role and role-aware wake admission; retain existing shop/catering defaults, intake identity, claims, generations and budgets. |
| `src/sovereign_agent/assistant_context.py` | Research context seam using current revision/evidence/pending work. Preserve shop behavior and operator-preference semantics. |
| `src/sovereign_agent/database.py`; new `research_schema.py` | One forward migration: profile binding, revision history/work associations and the minimum operation/observation records. No independent persistence engine. |
| New `src/sovereign_agent/research.py` | Checked research transitions, bounded model proposal parsing/admission, context, wait/stop/escalation, revision-aware cancellation and readable history. |
| New `src/sovereign_agent/research_executor.py` | One local synthetic asynchronous adapter with stable identity, status/receipt lookup and bounded result validation. No third-party code or network service. |
| `tests/test_research_continuity.py`, `tests/test_research_behavior.py`, exact CLI/schema compatibility regressions | Milestones A/B below, failure controls and preserved teaching behavior. Live model execution stays out of default CI. |
| `README.md`, `docs/architecture.md`; finite `Makefile` test-root hunk and matching onboarding check if required | Document actual commands/state path after implementation; keep full gate coverage and put generated test/demo state in the seat's unique Stage1 temporary directory. |

Reuse the existing loop, dispatcher, HTTP model adapter, workspace helpers and event/transaction machinery. **Dependencies:** standard library and existing locked Pydantic; existing locked pytest/Ruff/mypy/build tools. No dependency change or new root public export is requested. Preserve module/line gates; only 579 installed lines remain. If the coherent candidate cannot fit, return its measured source delta for an exact budget ruling—do not silently raise caps or compress code at the expense of teaching clarity.

### A — engineering continuity

Persist an investigation and objective revisions; let a deterministic proposer select permitted actions and start a delayed synthetic operation. Restart before acknowledgement; recover the same intent and collect the same operation's result without duplicate fixture execution. Exercise duplicate completion, lost submission acknowledgement, stale owner, malformed result and operator redirection. Preserve already-launched late results with **relevance pending/reconsidered**, while obsolete plans cannot authorize any new scientific work.

Cancellation, reconciliation and collection remain permitted control operations after redirection; they do not call a model. New evidence can enqueue a **separately budgeted** reasoning turn against the current objective revision. Pausing prevents new scientific admission, not required bookkeeping. Exactly-once claims apply only to the fixture's idempotent identity/lookup contract; an incapable or uncertain executor holds rather than resubmits blindly.

Acceptance: one accepted fixture operation across restart/lost acknowledgement, no stale/new effect after redirect, immutable evidence/history, correct remaining budgets and next-wake reasons, and CLI pause/redirect/resume inspection. Bounds: one worker, ≤12 cheap evaluations, ≤5 CPU-seconds per fixture job and ≤120s scenario wall time. Measure controller/worker RSS, CPU, wall time, wake/model counts and cleanup; provisional memory targets do not create an optimization project.

### B — bounded real-model research behavior

Use **the same profile, state, dispatcher and asynchronous adapter** on one synthetic optimization investigation with a fixed control. The model chooses among new sampling, replication/verification, interpretation, waiting, stopping and escalation from current state; do not script its scientific action sequence. Feed actual fixture measurements back, require reasons for retaining/revising its interpretation, and apply an operator redirection. A sensible negative conclusion is acceptable. Record model/input/configuration, every call and reservation, response failure, human intervention, task/measurement and interpretation revision. This is neither general scientific competence nor calibrated reviewing.

**Existing access inspected, proposed use not exercised:** loopback Ollama lists `qwen2.5:1.5b`, digest `65ec06548149b04c096a120e4a6da9d4017ea809c91734ea5631e89f96ddc57b`, 986,061,892 stored bytes. Reuse existing `HTTPModel` at `localhost:11434/v1`; verify the pin before the run. Request **12 inference calls, 24 tool calls, 12,000 total output tokens, 32,768 context bytes per wake, 12 objective evaluations, 10 minutes wall time, one sequential model request, $0 external/API spending**. No download/server setup/key copying or paid fallback. Metadata proves presence only; Runtime was asked to confirm the existing endpoint's permitted use/capacity. Record local resource consumption and failures rather than assuming usefulness.

## Source checks and owner disposition

Require staged full `make verify` before source commit, then the full gate on exact clean HEAD before any new PR; retain host, HEAD, DIRTY, EXIT and raw-log SHA256. Keep Python 3.12 and locked tools, migration/CLI/shop regressions, separate A and B receipts and independent review. The old 35-case result is not a substitute for the new slice's gate.

Architect `ans_5087956bdb40f2f5` (19:38Z) dispositioned **PR #135**: finish `ae05ad13` through its gate, reviewer, Architect signature and zeomerger; **no duplicate patch**. Runtime identified the fixed `/tmp/sovereign-agent-demo` gate root; a narrow unique-Stage1-root repair is requested, not a gate skip or CI redesign. Both remain on their existing owner routes. Stage1 directory existence is no longer an admission blocker.

## Specific outstanding decision

The full issued **SOW-01 rev2** (`msg-zeo-rt-ledger-rtl-current-sovereign-agent-SOW-01-r2-full-issued-20261024`, 8,349 bytes, SHA256 `760b0367cdb70c48a0122f6743e90b1ce8be7c338cbfd67f68a7ccfd0601b7b2`) still says **“implement no assessor/service/provider/ingestion or new dependency under this design task”**; its added coverage resolves CI ownership/order, not this vertical. Architect's 19:55 message requests an implementation amendment focused on OpenReview; the latest direct operator/Council instruction instead prioritizes this runtime continuity slice. Neither is treated as already-issued equivalent coverage for A/B.

**Decision returned to the operator:** authorize this finite component set and canonical state path, both A/B milestones, the narrow Stage1 test-root repair, and the pinned existing-model allowance above with **$0 external spending and no ingestion**. The existing issuer records that decision; an explicit approval is sufficient to proceed without another start/permission round. The amendment was routed as `msg-sovereign-agent-maintainer-research-vertical-finite-amendment-20261024`; model/test-lane clarification went to Runtime as `msg-sovereign-agent-maintainer-research-vertical-model-lane-20261024`. Delivery is not approval. No further broad architecture report is proposed.
