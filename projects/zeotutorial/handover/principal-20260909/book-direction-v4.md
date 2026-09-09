# Exercises companion v4: corrected Chapter 3 delivery after elder review

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

This document supersedes `exercises-companion-elders-direction-2026-09-09-v3.md`. It corrects one material numbering error: Chapter 3 in the current sixteen-chapter always-on edition is **Build the model and tool loop**, not the legacy thirteen-chapter actor-identity chapter. All other v3 decisions remain unchanged. The direction follows the two elder findings in [`org-zeroemployeeorg#603`](https://github.com/rodriveracom/org-zeroemployeeorg/issues/603), retains the pedagogical contract from v1, and records the corrected boundary for the separately chartered ZeoCore and ZeoTutorial work.

The immediate goal is to turn the existing exercise companions into teaching units in which a learner predicts behavior, implements a meaningful part of Lucy's agent, connects it to the cumulative system, repairs a realistic failure, and transfers the idea to a hidden case. The first delivery wave is Chapters 1, 3 and 9. Authoring infrastructure must not delay that work.

## Decision

Build the Chapter 1, 3 and 9 successor bundles now in Sovereign Agent with the smallest locked toolchain that can generate and execute their notebooks:

- canonical Jupytext Markdown is the learner source;
- committed `.ipynb` files are generated derivatives;
- Jupytext and nbclient live in a Sovereign Agent authoring/development dependency group, outside the runtime dependency set;
- a small standard-library verifier checks manifest integrity, exact hashes, required files, forbidden solution material, declared execution status and exercise accounting;
- existing repository tests plus independent visible and hidden exercise checks determine behavioral acceptance;
- profrod-site continues to render the canonical Markdown at the existing `/book` location and links the generated notebooks;
- DOCX is generated and gated only for a release that requests it.

Do not add an authoring adapter, ZeoCore client or publication seam to the reader's agent runtime. The runtime remains the cumulative object the learner changes.

ZeoCore and ZeoTutorial remain valuable, separately chartered products. They are not prerequisites for the three successor bundles. Their adoption decision follows classroom use of Chapters 1, 3 and 9 and measurement of the actual manual release cost.

## Ownership boundary

| Owner | Responsibility |
| --- | --- |
| Sovereign Agent | Canonical lessons, learner interfaces, fixtures, solutions, visible checks, hidden holdouts, generated learner notebooks and the student/site release manifest |
| ZeoCore | Generic conversion and execution capabilities plus factual receipts about those operations |
| ZeoTutorial | Authoring orchestration, required-gate policy, release assembly and final atomic promotion |
| profrod-site | Existing book presentation, navigation and downloads |

Sovereign Agent's manifest is the portable statement of what students and the site consume. A future ZeoTutorial run may add an orchestration receipt, but it does not become a second owner of that manifest.

## Critical-path sequence

### Wave 1: three successor bundles

1. Finish Chapter 1 as the format and release proof.
2. Build Chapter 3 to prove that a learner-authored mechanism is wired into the real cumulative checkpoint rather than demonstrated in an isolated toy.
3. Build Chapter 9 to prove durable state, failure injection and hidden transfer cases.
4. Teach each bundle once and record classroom observations separately from mechanical gate output.
5. Measure author minutes for source preparation, notebook generation, execution, verification, site projection and correction.

The result of this wave decides whether the authoring substrate solves a measured problem. ZeoCore PR work that is already underway may continue under its own charter, but it cannot block or redefine this sequence.

### Wave 2: remaining chapters

After the first wave has established the bundle contract, convert the remaining chapters in book order. Repair the nine known grader blind spots as their chapters are converted. Each repaired grader receives a plausible wrong solution and a hidden holdout that proves the wrong solution fails.

### Wave 3: substrate adoption decision

Compare the measured release cost and observed failure modes against the ZeoCore/ZeoTutorial substrate. Adoption requires a concrete reduction in author effort or a demonstrated correctness benefit. If adopted, migrate behind the same Sovereign Agent manifest and learner artifact contract; do not change the learner-facing source merely to fit the tool.

## Normative chapter-bundle contract

The default chapter companion contains two practical units. A chapter may use one coherent unit or add a third only when its learning objective or execution environment demands it.

### Unit A: build and connect

Every Unit A follows these beats:

1. **Predict.** The learner commits to an expected result before running supplied code.
2. **Construct.** The learner implements a named mechanism with progressively reduced scaffolding.
3. **Connect.** The learner wires that implementation into Lucy's cumulative agent and observes a changed real checkpoint.
4. **Challenge.** A visible case defeats a common incomplete implementation.
5. **Explain.** The learner records why the mechanism changed the system and what remains outside its guarantee.

Unit A must save an artifact consumed by Unit B or by a later chapter. A notebook that only calculates a value already present in supplied code is not a construction unit.

### Unit B: break, repair and transfer

Every Unit B follows these beats:

1. Reproduce a realistic failure under a controlled fixture.
2. Inspect evidence before changing code.
3. State a diagnosis that can be falsified.
4. Repair the learner-owned implementation.
5. Run the visible checks.
6. Apply the same idea under a changed constraint.
7. Run a hidden holdout chosen to defeat a plausible lookup, hard-coded branch or visible-case special treatment.
8. State the remaining operational limit without inflating the claim.

The failure must arise from the chapter's design decision. Cosmetic syntax errors, arbitrary missing imports and trivia do not satisfy this contract.

### Progressive hints

Each meaningful construction or repair task has three separate hints:

1. a conceptual direction;
2. the evidence or interface to inspect;
3. a pseudocode or structural outline that still leaves the implementation to the learner.

Solutions remain in separate instructor or solution artifacts. Learner releases contain no solution cells, collapsed answers, encoded answer payloads or imports from solution modules.

### Cumulative behavior

The learner's code must affect the actual chapter checkpoint. Acceptance traces the data flow from the observed output back through the learner-owned function or class. A duplicate demonstration path, unused function, monkey-patched answer or hard-coded expected output fails even when notebook cells execute.

## Assessment contract

Editorial quality and executable correctness are separate gates.

The educator score retains the v1 threshold: at least 90/100 and every dimension at least 3/5. `UNREVIEWED` remains a state. The score covers learning design, clarity, cognitive load, feedback quality, transfer and educator usability. It cannot establish behavior.

The executable gate requires all of the following:

- canonical Markdown parses as the declared Jupytext format;
- generation produces the expected cell sequence and metadata;
- a fresh-kernel run completes within the chapter's declared execution policy;
- the learner-owned implementation is invoked by the real checkpoint;
- visible checks pass;
- at least one hidden holdout passes;
- at least one plausible wrong implementation fails;
- expected-failure exercises assert the exact exception type and relevant evidence;
- no unexpected error or undeclared skipped exercise is accepted;
- student artifacts contain no solution material;
- the saved handoff artifact is present and can be consumed by the next unit;
- the manifest's exact hashes match every distributed byte.

A 90/100 educator score never compensates for a failing executable gate. A green notebook run never compensates for an unreviewed or weak learning design.

## Chapter 1 successor bundle

**Design question:** What turns a model response into a bounded, inspectable agent action?

**Unit A — Build the first grounded brief**

- Predict how an unconstrained prompt will answer Lucy's morning question.
- Inspect a small multi-product shop fixture.
- Implement the boundary between model text, tool request and deterministic stock calculation.
- Connect the learner implementation to the real Chapter 1 checkpoint.
- Compare prompt-only, system-prompt and harness-enforced variants against the same cases.
- Save a structured transcript containing the input fixture, tool request, observation and final answer.

**Unit B — Break the harness, then repair it**

- Reproduce malformed arguments, an invented product and a repeated tool request.
- Diagnose which failures prompt wording can reduce and which require validation or loop bounds.
- Repair the dispatch or validation mechanism.
- Transfer to an unseen product whose name and threshold differ from every visible example.
- Explain why a better prompt does not replace the harness.

**Plausible wrong solutions that must fail:** return canned recommendations for visible products; trust model arithmetic; accept any tool name; treat a successful model response as grounded evidence.

**Hidden holdout:** a new product and a threshold edge arranged so a visible-case lookup and a simplistic `stock < constant` branch both fail.

**Classroom evidence to capture:** completion by stage, time at first successful connection, misconceptions about prompts versus code boundaries, hint use and the exact point at which learners can explain the harness distinction.

## Chapter 3 successor bundle

**Design question:** How does a bounded model–tool–observation loop know when to continue, refuse or stop?

**Unit A — Construct the bounded loop**

- Predict the transcript produced by a multi-step fixture before executing it.
- Implement the learner-owned admission decision for model-call count and estimated cost.
- Connect that decision to the real loop checkpoint so the learner's function governs every next call.
- Preserve tool requests, observations and the final response as distinct transcript entries.
- Save the bounded transcript and stop record for Unit B.

**Unit B — Break, repair and transfer loop termination**

- Reproduce a repeated tool call, a provider failure and a call that would cross the remaining budget.
- Repair the loop so a failed attempt remains counted and lowering the estimate does not erase the attempt.
- Transfer to an unseen sequence whose next call is affordable in money but exceeds the call limit.
- Explain why fluent final prose cannot prove the drafts without the retained tool observations.

**Plausible wrong solutions that must fail:** always call the model; check only money and ignore call count; increment the counter only after a successful response; return `COMPLETED` whenever final prose exists; special-case the visible budget rows.

**Hidden holdout:** a novel call/budget combination plus a fixture where the provider fails after admission; the runner verifies that the attempt and estimated exposure remain recorded and that no extra call begins.

## Chapter 9 successor bundle

**Design question:** How does Lucy avoid repeating a purchase when the supplier outcome is unknown?

**Unit A — Build durable intent and evidence**

- Predict the state after the supplier accepts an order but the response is lost.
- Implement the learner-owned transition that records intent before the external call and receipt after confirmed success.
- Connect it to the simulated supplier and real order checkpoint.
- Save the operation record and evidence used by Unit B.

**Unit B — Survive the ambiguous order**

- Inject response loss after the supplier side effect.
- Inspect local intent and supplier evidence before retrying.
- Repair reconciliation so the system discovers the existing order or escalates uncertainty.
- Transfer to a second supplier whose discovery result has a different shape.
- Explain why a local database transaction does not guarantee exactly-once external effects.

**Plausible wrong solutions that must fail:** retry every timeout; mark every timeout failed; mark every send successful; look up before sending but never reconcile after an ambiguous response; key only on a visible order ID.

**Hidden holdout:** a supplier fixture in which acceptance occurs, the response is lost, and the order becomes discoverable only during reconciliation after the send.

## Minimal authoring and release tooling

The first-wave implementation uses pinned Jupytext and nbclient commands rather than a new service API. The dependencies belong to a named authoring extra or development group, never the base/runtime install. The lockfile is the dependency identity.

The verifier is intentionally small and independent of the notebook's exercises. It reads the release manifest and checks facts that should not depend on the solution under test:

- schema version and chapter/unit identity;
- relative canonical source and generated notebook paths;
- exact SHA-256 for distributed artifacts;
- source commit and environment-lock reference;
- expected cell counts by role;
- execution policy and observed attempted/completed/failed/skipped counts;
- fresh-kernel execution flag;
- solution-leak scan result;
- visible-check and hidden-holdout result references;
- saved-artifact path and hash;
- site projection path where applicable.

The verifier must reject unknown required fields, missing files, hash drift, undeclared skips, any unexpected failure and any release that claims execution without an execution receipt. It must not infer pedagogical quality or bless outputs generated by the system under test.

The manifest separates three kinds of evidence:

1. exact artifact hashes identify the bytes shipped;
2. a versioned semantic digest covers explicitly named stable notebook structure and metadata;
3. each execution receipt records that run's observations and may differ across legitimate runs.

Permitted semantic normalizations are named and versioned. The initial set may ignore only generated Jupytext version metadata and execution counters/outputs when the comparator explicitly excludes those fields. It does not normalize code whitespace, arbitrary output text, cell order, exercise tags or undeclared metadata.

## Release and publication behavior

During the book-first wave, Sovereign Agent owns the staged artifacts and manifest. A PR makes them visible only after repository gates pass. The site consumes a specific merged source revision.

If ZeoTutorial later becomes the publisher, conversion and execution produce immutable staged bundles. Only ZeoTutorial may mark a complete release current after every required gate passes. The publication design uses a versioned directory plus a single atomic current-release reference. It must define and test:

- collision behavior for an existing release identity;
- serialization or compare-and-swap behavior for concurrent publishers;
- recovery from interruption before and during the final reference update;
- failure after conversion and after execution;
- preservation of either the previous complete release or the new complete release, never a mixture.

A successful ZeoCore conversion receipt is a factual observation. It never means the chapter release was accepted.

## Deferred ZeoCore execution-contract amendments

The separately chartered substrate must incorporate the following before its interface is frozen.

### Execution bounds

- bound captured stdout/stderr and rich output by bytes and cells;
- enforce a whole-run deadline covering kernel startup and cell execution;
- allow a separately bounded cleanup interval;
- state the supported process-ownership mechanism;
- report complete descendant cleanup as unsupported when it cannot be proved;
- test output flooding, stalled startup, cell timeout and a descendant surviving kernel exit.

### Kernel identity and environment

- resolve and record kernelspec identity and selected kernelspec path;
- record executable identity and environment-lock reference;
- validate the effective startup environment, including kernelspec-provided variables, before executing course cells;
- separate portable provenance from machine-local absolute paths;
- test two same-name kernels and a kernelspec containing a synthetic secret;
- retain the explicit trusted-code limitation.

### Reproducibility

- retain exact hashes for every produced artifact;
- define a versioned semantic digest over explicitly selected stable content;
- keep execution observations per run and permit legitimate nondeterminism without hiding it;
- name every normalization and reject undeclared metadata drift or code changes.

### Error and skip policy

- distinguish continuing to collect diagnostics from accepting the run;
- record attempted, completed, failed and intentionally skipped cells;
- reject unexpected errors and undeclared skips for course release;
- require an expected-failure exercise to assert its exact exception and evidence;
- measure `network_isolation` as enforced or unavailable according to the actual execution environment.

## Colab and environment claims

Only the Chapter 1 artifacts may carry a Colab-safe claim after a clean hosted run. The companion index states that the full book is not a Colab course. Later chapters require local process, filesystem, container or service behavior that a hosted notebook cannot faithfully provide.

“Fresh kernel” means a newly started kernel for the recorded run. It does not mean a hermetic machine. The release evidence names the environment it actually used and avoids security claims the runner cannot prove.

## Done for the first wave

The first wave is complete only when:

1. Chapter 1, 3 and 9 each have canonical learner Markdown, generated IPYNB, separate instructor/solution material, visible checks, at least one hidden holdout and at least one plausible wrong solution proven to fail.
2. Each learner implementation is traced into the real cumulative chapter checkpoint.
3. Both units in each chapter save and consume the intended handoff artifact.
4. Notebook generation, fresh-kernel execution, repository tests, the independent verifier and the educator rubric pass.
5. The Chapter 1 site projection is rendered and checked in the existing profrod-site book.
6. Each bundle is taught once; classroom observations and author release minutes are recorded without being confused with mechanical evidence.
7. The ZeoCore/ZeoTutorial adoption decision is revisited against those measurements.

## Claims deliberately withheld

This direction does not claim that the three successor bundles exist, that current thin notebooks satisfy the contract, that any classroom outcome is known, that ZeoCore execution provides isolation, that ZeoTutorial atomically publishes releases, or that Manning has accepted the book. Those claims require their own source, execution, render or external evidence.
