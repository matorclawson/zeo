Operator here. I need a current-state report for the external council so it can steer this work and coordinate dependencies. Establish what actually exists, what has been agreed, and what you are doing now.

Store the report as Markdown in the organization’s established GitHub records repository, commit and push it, and share its browser URL with me. Discover the correct repository and reporting location from existing conventions; do not invent a new organization structure.

Suggested filename: `SOVEREIGN-AGENT-RESEARCH-CHECKPOINT-2026-10-24.md`.

## 1. Identity, mandate, and current activity

State:
- Your seat identity, repositories, branches, and current commit SHAs.
- Your mandate and active assignments, with links to their authoritative records.
- What you are executing now, what you completed this session, and what remains blocked.
- Any pending local changes, running jobs, open PRs, and review requests.
- The latest operator instructions you received, including any conflicting or superseded instructions.

Distinguish implemented, tested, merged, deployed, and verified in use. Documentation or coordination does not count as delivered functionality.

## 2. Sovereign Agent as it exists today

Explain the actual architecture and capabilities, with source links:
- The relationship between the didactic project/book and the runnable agent.
- The Python supervisor, persistence, scheduling, recovery, tools, and model-provider interfaces.
- Its use of zeocore and any current dependency on ZeoConnect or other ZEO services.
- What runs independently on one machine and what requires the wider organization.
- How a user starts it and what useful end-to-end task it can complete today.
- Known failures, operational limitations, and relevant executed tests.

Identify which claims you checked directly and which come from older reports. Do not run expensive campaigns merely to prepare this report.

## 3. Strategic context to reconcile

The operator and external council have been exploring the following direction. Treat this as context to assess, not blanket implementation or publication authorization:

- A small AI/ML research lab operating within modest compute budgets, initially using our Apple equipment and potentially small GPUs.
- Sovereign Agent as a possible research application on top of the general-purpose ZEO infrastructure.
- Interest in Bayesian optimization, active learning, bandits, and choosing valuable experiments or verification actions under limited resources.
- The latest concrete application idea: assessing public research papers from arXiv and publicly accessible OpenReview submissions.
- Potential assessments include originality relative to identified prior work, writing clarity, presentation of ideas, evidential support, and reproducibility readiness.
- ProfRod.ai could present dimensional scores, explanations, source evidence, and selected bounded reproduction results.
- Actual reproduction status must remain separate from judgments based on reading a paper.
- Public rankings and conference-acceptance recommendations remain exploratory. We have not established scoring validity or authority to act for any conference.

Which parts have you already received or acted on? Which have explicit approval? What differs from your current mandate?

Do not silently convert council suggestions into operator decisions.

## 4. Existing assets and missing capabilities

Inventory relevant code and data already available:
- Paper ingestion, PDF/LaTeX parsing, bibliography handling, literature retrieval, and source attribution.
- Any existing arXiv/OpenReview datasets, including the reported collection of more than 40,000 ICLR author records. Confirm location, coverage, and whether these are unique people or repeated appearances; do not assume.
- Assessment rubrics, evaluation datasets, scoring implementations, and reviewer workflows.
- Experiment execution, resource limits, provenance, chart generation, and report generation.
- Existing ProfRod publication interfaces and applicable JSON contracts.

For each, state: usable now, partial, proposed, or absent. Link evidence. Identify reusable components before proposing new services.

## 5. Smallest useful research-assessment pilot

Propose one bounded pilot that fits existing infrastructure. Specify:
- The reader or researcher it serves.
- Topic scope and paper-selection criteria.
- Inputs and exact outputs.
- Which checks are automated and which need human judgment.
- The score definitions, abstention conditions, and supporting evidence required.
- Paper-version identity, duplicate handling, and reassessment after revisions.
- Estimated runtime, memory, model/API costs, and any GPU requirement. Label estimates.
- Acceptance criteria and the first concrete artifact the operator can inspect.

Explain how you would evaluate the assessor itself: unsupported criticisms, missed issues, score instability, author/prestige bias, literature-retrieval gaps, and dependence on existing reviews or acceptance decisions.

Include handling for untrusted instructions embedded in papers or repositories, and isolation before executing third-party research code.

Start with a privately reviewed pilot. Do not publish assessments, contact authors, or post to OpenReview under this checkpoint request.

## 6. Architecture and coordination

Recommend the minimum application boundary:
- What belongs in Sovereign Agent.
- What remains in zeocore or ZeoConnect.
- What uses existing Go infrastructure.
- What ProfRod consumes.
- What a university group would need to run the pilot independently.

For every dependency, give the owning seat, exact requested capability or contract, current status, and whether it truly blocks the pilot. Separate acknowledged agreements from unanswered requests.

Preserve the didactic project’s usefulness. Flag any proposal that would turn it into a substantially different product.

## 7. Execution recommendation

Finish with:
- The next three concrete deliverables, in dependency order.
- What can proceed under existing authorization.
- What requires an operator decision.
- Work you recommend deferring.
- The single most important uncertainty to resolve before expanding scope.

Do not respond with a new platform roadmap or an inventory of hypothetical features. Give the council enough evidence to choose and supervise the next useful result.

## Delivery

Include an evidence cutoff timestamp and source links throughout. Keep the main report concise; place detailed inventories in an appendix if necessary.

Commit and push the Markdown report without overwriting unrelated work. Return:
1. The GitHub browser URL and commit SHA.
2. A five-bullet summary of current state, delivered capability, principal gap, recommended next step, and decision needed.

If pushing is blocked, preserve the local report and state the exact blocker. Do not claim publication until the GitHub URL is verified.
