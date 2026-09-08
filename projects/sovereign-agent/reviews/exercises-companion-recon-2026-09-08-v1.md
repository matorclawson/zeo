# Exercises companion: evidence and proposed production contract

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING — recon complete; proposed companion standard, not implemented or classroom-validated

The operator asks for a practical companion to every chapter, readable as Markdown on GitHub and profrod-site and executable as Jupyter notebooks, with repeatable authoring and assessment standards. This report answers that request from repository bytes and primary online sources. The book continues to publish through profrod-site's existing `/book`; Sovereign Agent remains self-contained. No zeocore service is needed for an exercise.

## Recommendation

Use **one companion bundle per chapter, normally containing two core practical units**:

1. **Build and understand:** predict a small example, construct the chapter's mechanism with progressively less help, and connect the student's implementation to Lucy's running agent.
2. **Investigate and transfer:** reproduce a meaningful failure, diagnose and repair the implementation, then change a constraint and defend the result.

Each unit has the same student text and executable code in `.md` and `.ipynb`. Instructor guidance and worked solutions are separate artifacts. An optional third unit is justified by a different environment or substantial extension, such as a live messaging channel, container enforcement or Linux service operation. Two is a planning default, not a mandatory file-count score. A coherent short chapter can use one unit; a long operational chapter can use more, with an explicit rationale.

The implementation should start with the two Chapter 1 lessons prepared for class, followed by Chapters 3 and 9 to test whether the format supports construction, cumulative state and real failure investigation. Then apply the proven authoring contract across all sixteen chapters. This is a production sequence, not a reduction of the requested coverage.

The quality system must report four distinct results: **artifact validity, educator quality, student performance and classroom evidence**. A high editorial score cannot compensate for code that fails; executing all supplied cells cannot establish student understanding.

## 1. Ground inspected

These are session branch commits, not assertions that protected PRs have merged:

| Repository | Inspected revision | Relevant scope |
| --- | --- | --- |
| `profrodai/sovereign-agent` | `61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c` | Sixteen chapters/checkpoints, seventeen current v2 notebooks, seventeen instructor guides, runtime experiment catalog, runner, tests and publication manifest |
| Executable v2 classroom cohort | `43c3624d656f129ca5d01bbc4f722ea3530da73c` | Complete educator checkout; the later source commit records its publication pin |
| `rodriveracom/profrod-site` | `f8553a6786be42777623690c5cc469b60d80e3e7` | Chapter scorecard, content-lint skill, exact-commit derivation, book resource rendering and browser contract |
| Private governance | `b7c7e7a7` before this report | SOW chain through 33 and bounded cold-start survey 03 |

The cold-start instrument refuses target-owned execution without its approved containment provider. Its `CANNOT-COMPLETE` entries are limits of that survey, not evidence that the already authorized repository gates failed. Separate source/site gate logs and browser observations are available. No new notebook package was installed for this recon; converter compatibility remains a required implementation experiment.

### What exists and what is missing

| Observation | Hard-byte basis | Implication |
| --- | --- | --- |
| Seventeen v2 student notebooks: two for Chapter 1, one each for Chapters 2–16 | Inventory of `book/always_on/educator/*class-v2.ipynb`; full inventory in the evidence appendix | Existing coverage provides material to reuse, not a reason to freeze the current packaging |
| No paired student Markdown files for those seventeen notebooks | File inventory; current `*-instructor-guide-v2.md` files address teachers | Teacher guides and download indexes do not satisfy the requested web/GitHub student edition |
| Later notebooks combine a short classifier exercise, real copied-source failure/repair, transfer, optional checkpoint and worked answers | [Chapter 9 notebook, lines 76, 202, 240, 260 and 332](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/book/always_on/educator/ch09-ambiguous-order-class-v2.ipynb#L76) | Good investigation material; a one-line repair and a classifier alone do not teach construction of the whole mechanism |
| The current runner compiles and executes code-cell strings in a Python dictionary | [run_lesson_v2.py:34](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/book/always_on/educator/run_lesson_v2.py#L34) | Useful fallback and regression evidence; it does not test an actual IPython kernel or notebook frontend |
| Source experiments copy real files, reject fingerprint drift, run visible probes, retain results and preserve the checkout | [runtime_labs_v1.py:22](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/book/always_on/educator/runtime_labs_v1.py#L22) | Retain this bridge to real behavior; its temporary directory is not an OS security sandbox |
| New v2 tests exercise fifteen real faults/repairs, invalid submissions, plausible wrong solutions, redirects and response roles | [test_educator_v2_runtime.py:39](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/tests/test_educator_v2_runtime.py#L39), [test_educator_v2_safety.py:41](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/tests/test_educator_v2_safety.py#L41) | Assessment regressions already have useful seeds; no dedicated companion authoring rubric or Markdown/notebook parity gate exists yet |
| Source requires Python 3.14 and has one direct runtime dependency, pydantic; its dev group has no notebook execution stack | [pyproject.toml:7](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/pyproject.toml#L7) | Keep author/CI notebook tooling outside runtime dependencies; qualify the learner's actual Python/kernel setup explicitly |
| Chapter resources already derive into existing `/book/<slug>` routes | [derive-book-v2.mjs:121](https://github.com/rodriveracom/profrod-site/blob/f8553a6786be42777623690c5cc469b60d80e3e7/scripts/derive-book-v2.mjs#L121) | Extend this manifest/projection and navigation; another book renderer is unnecessary |
| The pilot record explicitly has no measured student outcomes | [classroom-pilot-record-v1.md](https://github.com/profrodai/sovereign-agent/blob/61dabb13d737c63e0e254c0fcf6cdc5c1fdc9e4c/book/always_on/educator/classroom-pilot-record-v1.md) | Thirty minutes assigned in class is not a measured completion distribution |

### A falsification experiment on the existing scorecard

The site's [book-score.mjs:47](https://github.com/rodriveracom/profrod-site/blob/f8553a6786be42777623690c5cc469b60d80e3e7/scripts/content-lint/book-score.mjs#L47) scores heading patterns, word bands, code-fence counts, figures, links and prose craft. Its pedagogy and practice dimensions do not execute code or inspect a learner's reasoning. `config.mjs:40` sets the ordinary book lint floor to zero, while `config.mjs:50` declares the separate book target of 90. Do not conflate these paths.

I read the derived Chapter 1 Markdown and changed this condition **in memory only**, without editing the manuscript:

```python
# Original
if message.get("role") != "assistant":
    raise ValueError("assistant completion role required")

# Counterexample: same structure and word count, wrong behavior
if message.get("role") == "assistant":
    raise ValueError("assistant completion role required")
```

Both versions scored **100/100**, with identical dimensions and metrics: 5,425 measured words, 26 code examples and two exercise headings. This demonstrates a boundary of the content score, not a false green in the full runtime test suite. It is direct evidence that reusing the chapter scalar as the exercise-quality verdict would be inadequate. Keep the content-lint skill's useful distinction between blocking findings and improvement suggestions, and its prohibition on padding to game a metric.

## 2. What the external evidence supports

The following are observed practices or documented capabilities. The proposed two-unit default is our editorial inference; none of these sources proves an optimal notebook count for this audience.

| Primary source inspected | Observation | Application here |
| --- | --- | --- |
| [Raschka companion, pinned commit](https://github.com/rasbt/LLMs-from-scratch/tree/ef9fbc2f52bf9bbb6769f43e6d726bbba4aed03e) | The README separates main chapter code, summary implementations, exercise solutions and optional extras. At this revision Chapter 3's main notebook has 143 cells/38 code cells; its exercise-solutions notebook has 20/7. | Separate walkthrough, student work and answers by purpose. Do not copy its cell count or assume a full chapter walkthrough is one classroom exercise. |
| [Dive into Deep Learning, pinned linear-regression section](https://github.com/d2l-ai/d2l-en/blob/23d7a5aecceee57d1292c56e90cce307f183bb0a/chapter_linear-regression/linear-regression-scratch.md) | The 580-line Markdown source combines construction, summary and exercises that vary assumptions, data or algorithms. It includes publishing-specific code/tab syntax. | Practice should change a meaningful constraint. Borrow the integrated text/code approach, not its multi-framework publishing syntax. |
| [Carpentries episode structure](https://carpentries.github.io/sandpaper-docs/instructor/episodes.html) | Episodes declare focused questions/objectives/key points, separate teaching and exercise time, and support challenges, solutions and instructor notes. | Make the runnable unit a teachable objective with explicit preparation and evidence. Timings remain estimates until observed. |
| [Teaching Tech Together: faded examples](https://teachtogether.tech/en/index.html#faded-examples) | Worked examples progressively remove scaffolding until learners solve a complete problem. | Teach a strategy, then reduce help. Avoid both an unexplained blank editor and a worksheet where all meaningful code is already supplied. |
| [Teaching and Learning with Jupyter: pedagogical patterns](https://jupyter4edu.github.io/jupyter-edu-book/catalogue.html) | Its target-practice, counterexample and changed-data/process patterns distinguish focused implementation from copying completed code; it also discusses implementation overhead. | Supply setup infrastructure, expose the chapter's mechanism, and ask for a new constraint after repair. |
| [Raspberry Pi Foundation PRIMM guide](https://static.raspberrypi.org/files/curriculum/quickreads/11-Pedagogy_Summary_PRIMM_US_PRIMM.pdf) | Predict–Run–Investigate–Modify–Make structures programming practice. Its stated teaching context includes schools. | Adapt the sequence for Python-capable adult builders; do not claim its evidence directly validates this book or exact timing. |
| [Jupytext Markdown format](https://jupytext.org/formats/markdown/) | Plain Markdown supports ordinary Python fences, cell metadata and explicit nonexecuting snippets, with GitHub rendering in scope. MyST and Quarto have different syntax/conversion requirements. | Prefer plain Jupytext Markdown as the candidate source format; prove our renderer and metadata behavior in a small conversion experiment. |
| [nbclient execution](https://nbclient.readthedocs.io/en/latest/client.html) | Executes a notebook using a specified kernel, working directory and timeouts, and retains output cells. | Add real fresh-kernel execution in author/CI tooling; keep the existing plain-Python runner as a separately labelled fallback. |
| [nbgrader assignment workflow](https://nbgrader.readthedocs.io/en/stable/user_guide/creating_and_grading_assignments.html) | Student releases can omit solutions/hidden tests; automated grading and manual assessment are distinct steps. | Borrow release/solution separation and grading distinctions. A self-study book does not require its entire course-server/gradebook system. |

### One large notebook versus multiple notebooks

| Arrangement | Strength | Cost or failure mode | Decision |
| --- | --- | --- | --- |
| One large notebook containing the entire chapter, all exercises and answers | Single download and uninterrupted narrative | Long-lived hidden state, answer leakage, difficult resumption, optional environment setup mixed into the core | Suitable as an optional combined walkthrough/export; not the default classroom unit |
| Two core notebooks with explicit inputs and outputs | Separates construction from diagnosis; usable for class and independent practice | Requires an index and a tested handoff/reset contract | Default candidate |
| One notebook for every small question | Precise task links and independent starts | Repeated setup, fragmented narrative and too many files | Use only for independently assignable extensions |

Split a unit when it introduces a distinct objective, needs different credentials/host capabilities, has a natural saved-artifact boundary, or repeatedly exceeds its scheduled activity during pilots. Do not split merely because it crosses a cell-count threshold. A 70-line supplied grader and a 20-line student algorithm have very different teaching costs.

Initial planning ranges are 30–45 minutes for core construction and 40–60 for investigation/transfer, excluding installation. These are hypotheses for the pilot, not promised completion times or hard linter thresholds. The instructor index can offer a 30-minute class selection without presenting it as completion of the full chapter companion.

## 3. Student experience and content contract

Every unit should start with Lucy's concrete need, the prerequisite knowledge, the artifact the student will produce, the allowed environment/cost and a way to recover from a failed attempt. Then use this sequence where it serves the objective:

1. **Predict:** commit to an output/state prediction and a reason before execution. Show the input; do not reveal the exact mutation repair in the question.
2. **Observe:** run one small worked example and inspect the relevant values. Explain why that observation matters to Lucy.
3. **Construct:** complete an increasingly independent implementation of the mechanism. Label supplied fixtures and harness infrastructure; do not count importing the complete target implementation as building it.
4. **Connect:** prove the student's function/class is invoked by the actual tool, loop or record transition. Change the submission and observe the corresponding behavior change.
5. **Challenge:** reproduce an authentic failure with independently specified expected outcomes. An expected failure should be distinguishable from an unrelated setup error.
6. **Repair and transfer:** fix it, then handle a new input or constraint with less scaffolding. Ask for an explanation of the surviving limitation.
7. **Retain:** save the attempted implementation, prediction, observations, repair, transfer result and a short explanation. Save before reset/cleanup removes temporary state.

Not every unit needs seven headings. The chapter bundle must cover meaningful construction, investigation and transfer. Short recall, trace tables, comparison questions and occasional rearrange-the-steps exercises can support those activities; they cannot replace all construction with multiple choice.

Solutions explain the causal chain, not just the final code. Give progressive hints linked by exercise ID: conceptual cue, location/representation cue, then worked reasoning and code. Learners choose when to reveal them. Keep student starter downloads free of later answer cells that `Run All` will silently execute. Worked examples that are intentionally part of instruction remain visible and labelled.

An instructor guide contains prerequisites, preparation rehearsal, estimated segments, likely misconceptions, observable cues, graded examples, hints, a worked solution, alternative valid approaches and remediation. A self-study reader can access the solution guide; separation is pedagogical, not a claim that public answers are secret or cheating-proof.

## 4. Proposed practice map for all sixteen chapters

This is new authoring scope grounded in the existing chapter/checkpoint topics. It does not assert these construction exercises already exist. Unit A feeds the cumulative build; Unit B can start from either the student's saved artifact or a clearly labelled reference artifact with the same interface.

| Chapter | Unit A: construct and connect | Unit B: failure, repair and transfer | Retained evidence / optional extension |
| --- | --- | --- | --- |
| 1. First model call | Assemble shop context and a direct request; parse a valid response and separate facts from prose | Compare user/system instructions and prompt variants; forced misleading output tests what the Python harness actually checks | Request, prediction and factual-check report; live model comparison is optional and records model/settings/trials |
| 2. Tools | Write stock lookup, integer-pence order calculation, schema validation and dispatch | Invalid quantities, bool-versus-int, unknown SKU and a new supplier rule | Student tool invoked by dispatcher; novel boundary cases and calculation trace |
| 3. Agent loop | Implement model–tool–observation iteration with a replay model and explicit stopping conditions | Repeated calls, failures and intersecting budgets; supply a new model/limit configuration | Actual tool messages, calls and termination reason; student loop exported as Python |
| 4. Memory | Persist a preference with provenance and assemble bounded context after reopening storage | Correct/forget a value; distinguish authoritative stock from remembered text; vary context budget | Before/after context and database evidence; no claim that retrieval makes documents authoritative |
| 5. Skills | Load a readable local procedure, metadata and declared tool requirements | Ineligible skill, changed version and hostile instruction attempting new authority | Selected skill/context and refused operation; build a different opening procedure |
| 6. Messaging | Validate operator identity, persist intake and route to a stable session through a local adapter | Duplicate/update replay, reconnect and uncertain outbound delivery | Intake IDs, work count and delivery state; optional Telegram session uses the same seam |
| 7. Scheduling | Write a bounded due-job pass and persist emitted work | Missed runs, repeat ticks and clock-boundary cases; implement the declared catch-up policy | Due-time/work ledger and zero idle model calls; explicit host exercise verifies unattended operation |
| 8. Approval | Bind a proposal digest, approval and cumulative reservation to the write path | Changed proposal, expiry, revocation and concurrent spending pressure | Exact rejected/accepted proposal and budget evidence; alter Lucy's policy without bypassing it |
| 9. Ambiguous order | Write intent/send/receipt state transitions and same-operation lookup against a supplied local supplier | Lose the response; contrast same-ID retransmission with new-ID duplication; handle unavailable discovery | Independent supplier rows and local state, with no blind success inference |
| 10. Recovery | Implement claim/lease/generation checks and recover an abandoned assignment | Stale worker attempts a write; isolate one fence while other checks remain valid | Ownership and refused write trace; local multi-process exercise explicitly declares process termination |
| 11. Isolation | Build mediated tool registration and a bounded MCP request/result path | Hostile content requests unauthorized tools or malformed messages | Tool exposure/invocation proof; separate container lab verifies OS controls on a supported host |
| 12. Evaluation | Author business invariants and a small scenario evaluator, then compare a script baseline | Fluent wrong output, swapped quantities and misleading aggregates | Per-case evidence, cost/latency denominators and report integrity; optional live repeated evaluation |
| 13. Improvement | Propose/version a memory or skill change and activate only against current evaluation evidence | Stale evaluation, a regressing old case and rollback after activation | Version lineage and active configuration after reopen; new regression case authored by student |
| 14. Delegation | Implement a bounded assignment/handoff and compare it with an ordinary function | Duplicate results, cancellation and a replacement trying to reset its allowance | Quality/time/cost comparison and a defended retain-or-delegate decision |
| 15. Operation | Implement backup manifest/restore verification and reconciliation after stale local state | Missing/corrupt files and changed external supplier state | Restore evidence and honest uncertainty; separate Linux recipe executes service restart/upgrade/rollback |
| 16. Acceptance | Assemble earlier student components into one accelerated business-day scenario | Choose failure schedules and reconcile independent outcomes rather than trusting final prose | Daily report, independent order/spend/work checks, limitations and operational runbook |

The online reference comparisons belong after students understand the decision, as short version-pinned investigations. Reading a project's README is not a substitute for a practical task. The live-model extension compares observed behavior; a model that resists a hostile instruction does not remove the need for a deterministic forced-compromise boundary experiment.

Core conceptual practice should run without API keys or real purchases. Host/container/live exercises remain separately executable and explicitly marked. A fixture-only pass does not complete an OS containment or actual always-on deployment claim; those completion tracks require observed runs on their declared environment.

## 5. One source, two student formats, existing website

### Authoring choice

Prefer **plain Jupytext Markdown** as the candidate canonical student source. It is closer to GitHub-flavored Markdown than MyST directives and avoids requiring Quarto or a second book site. Use a deterministic one-way release process: source Markdown to student Markdown/IPYNB, then exact-source site projection. Do not make whichever paired file was edited last the publishing authority.

The first implementation experiment must prove preservation of ordered cell content, cell IDs/metadata, nonexecuting examples, Unicode, relative assets, links, code fences and explicit Markdown cell boundaries. Jupytext's advertised support is not proof that our Astro path handles every case. In particular, the current derivation extracts a title and adds its own frontmatter: a Jupytext YAML header needs explicit handling so kernel metadata does not become visible student prose or disrupt title extraction. Its existing listing/link transformations also need parity tests.

Do not write a general Markdown parser ourselves. If the constrained Jupytext format fails the compatibility experiment, document the exact failing case before choosing a different converter or intermediate representation. Tool names and versions are dependencies to verify and lock, not assumptions already validated by this recon.

### Proposed layout and manifest

```text
book/always_on/exercises/
  manifest.json
  ch01/
    README.md                 chapter companion index
    01-first-brief.md          canonical student unit
    02-prompts-and-harness.md  canonical student unit
    instructor.md             timing, diagnosis, hints and rubric
    solutions.md              worked explanations keyed by exercise ID
    fixtures/                 small deterministic input data
    checks/                   independently authored behavior checks
  releases/<edition>/         generated student and answer artifacts
```

The names above describe future files; no such generator is being claimed as shipped. Keep existing v1/v2 cohort artifacts immutable and create a successor release. A release index chooses current material and retains historical links.

Each unit manifest entry declares stable chapter/unit/exercise IDs, objectives, prerequisites, student source, generated outputs, Python/kernel requirement, dependency lock, source checkpoint, input/output artifact schemas, working-directory/reset rules, run modes, cost/time/process limits, assessment cases, solution mapping and review status. The chapter index is the single starting link on the site and GitHub; it shows order, required versus extension work, preparation and downloads.

Export student functions/classes into the cumulative Python project at chapter boundaries. Notebooks are a teaching interface, not the production scheduler. No unit depends on variables left in another notebook's kernel. On a fresh start, validate a saved artifact or load an explicitly labelled reference fixture. Never silently replace a student's implementation with the reference to make an integration check pass.

Use `PUBLICATION.json` resource entries to publish the student Markdown through existing `/book` routes, with chapter companion links and notebook downloads. Add exercise-specific classification/navigation where needed so student pages do not inherit unrelated chapter word/SEO targets. No JupyterBook, Quarto or separate application renderer is required. Rich execution outputs are retained artifacts; student text includes short, independently explained expected observations. Sanitize any published outputs and identify fixture versus live provenance.

Candidate author/CI tools are Jupytext, nbformat, nbclient and ipykernel in a dedicated optional dependency group. They must be verified and locked during implementation, outside the one-dependency installed runtime. Test a real Python 3.14 kernel before promising notebook support for later chapters; preserve the existing Chapter 1 standalone path. Do not advertise Colab compatibility for the complete book without testing its available interpreter and process capabilities.

## 6. Exercise gates and educator scorecard

### A. Blocking mechanical gates

These are proposed gates, not green results for an unbuilt standard. Each yields PASS, FAIL or a specific NOT_RUN/UNAVAILABLE status. A required unrun check cannot become PASS by being omitted from a denominator.

| Gate | Required evidence |
| --- | --- |
| Manifest and objective coverage | Stable unique IDs; every required chapter objective mapped to actual construction/practice and assessment; existing paths, fixtures, hints and answer mappings |
| Student format parity | Ordered student prose/code and exercise identities agree between Markdown and IPYNB; generation is deterministic; website changes only declared presentation/link metadata |
| Fresh-kernel execution | Clean checkout, declared kernel/lock, no hidden prior state; retained executed notebook and stderr; cell and whole-unit limits |
| Starter versus solution | Untouched starter records NOT_SUBMITTED/partial work honestly; answer artifact meets the independent contract; expected failures are explicit rather than broadly ignored |
| Student implementation is connected | A changed student submission changes the actual integration result; no fallback to supplied reference implementation or edited expected answer |
| Assessment discriminates | Named plausible wrong implementations fail the relevant case; empty/duplicate/boundary inputs are addressed; oracles are not generated by the solver |
| Failure experiment is causal | Baseline, intended fault and repair produce the declared distinct states; unrelated defense masking the mutation is reported and investigated |
| Reset and handoff | Repeated runs have declared behavior; fresh-session resume works; artifacts validate; cleanup preserves saved attempts and removes owned processes/state |
| Bounded execution | No credentials/live purchasing by default; bounded model/process/network operations; secrets absent from artifacts; copied code is not called a sandbox |
| Student/answer release | Student starter excludes solution-only cells and outputs; separately linked answers match IDs and interfaces; known hidden tests are not represented as secure secrets in public source |
| Publication | Exact source/cohort hashes and dependency lock, anonymous download checks, GitHub and existing-site Markdown inspection, usable mobile code/links/navigation |

Test the gates themselves with deliberately bad companion fixtures: stale Markdown, a solution pasted into the starter, an always-PASS grader, an unused student callback, a same-ID retry incorrectly labelled a duplicate purchase, an expected answer computed by the implementation under test, a notebook requiring an earlier kernel variable, and an unavailable container test incorrectly marked passed. These are semantic counterexamples to instrument quality, not more heading checks.

### B. Educator review, 100 points

Use evidence-linked judgments, not keyword occurrence. Each dimension receives 0–4: **0 absent/contradictory; 1 present but ineffective; 2 usable with substantial instructor rescue; 3 independently usable for the stated learner; 4 strong evidence of clarity, diagnostic value and transfer within the inspected artifact.** Level 4 is still an artifact judgment unless classroom evidence is explicitly cited.

| Dimension | Weight | Evidence needed for a strong judgment |
| --- | --- | --- |
| Purpose and alignment | 15 | Observable objective, Lucy consequence, and task/assessment alignment rather than topic labels |
| Scaffolding and explanation | 20 | Explained example, fading support, named subgoals and enough preparation without concealing the target mechanism |
| Meaningful construction and integration | 25 | Student authors substantial reasoning/mechanism; their code causes real behavior; supplied infrastructure is distinguished |
| Feedback and diagnosis | 15 | Failures expose the misconception; hints and worked reasoning support repair without merely supplying the answer |
| Transfer and judgment | 15 | Changed constraint tests understanding; accepts alternative correct solutions; requires explanation of limits/trade-offs |
| Clarity, accessibility and usability | 10 | Readable prose/code, explicit environment/reset, navigable formats, alternatives to color-only or visual-only cues |

Compute `sum(weight * rating / 4)`. Initial release target: at least 90/100, every dimension at least 3, no blocking gate failure. This is a proposed editorial bar to calibrate against reviewed samples; it is not a scientifically validated learning metric or a Manning acceptance guarantee. Missing reviews yield UNREVIEWED, not an invented numeric score. LLM-assisted review may propose ratings and cite cells; it must not be the sole authority that declares student learning or validates its own generated tests.

Provide concrete evidence anchors and a remediation action for every rating below 4. Do not award points for extra pages, more code cells, vocabulary lists, gratuitous images or a larger number of exercises. Keep a separate per-student rubric for implementation, diagnosis and transfer: the author's 94/100 is not a student's grade.

### C. Classroom evidence

Use the existing pilot instrument as the starting point. Record artifact hash/environment, attempted/completed/incomplete counts, setup errors, first attempts, help given, time distribution and novel transfer explanations. Distinguish successful independent work from completion after showing the solution. Record missing observations as missing.

Pilot Chapter 1 first, then Chapter 3 and Chapter 9 because they stress different contracts. Timing and abandonment should inform unit boundaries. Compare first-attempt explanations with subsequent transfer evidence; a small uncontrolled class cannot establish that our format causes better learning than another. Keep the manuscript status, exercise artifact status, reviewer status and classroom-observation status distinct.

## 7. Authoring skill, review loop and rollout

Create a repository-owned exercise authoring contract and schemas, with an authoring skill and review skill that read them rather than embedding divergent copies. The authoring skill should require objective → student action → independent observation → misconception → hint → solution → transfer mapping before drafting. The review skill should require reading the student unit before its answer, attempting it from a clean kernel, testing a plausible wrong solution and scoring with evidence.

The reproducible production loop is: draft the objective/task map; write the canonical Markdown and independent checks; generate releases; run artifact gates; inspect GitHub/site/notebook presentation; perform evidence-linked educator review; revise; publish the pinned bundle; collect classroom observations; version the next correction. An author can execute the full loop without a mandatory external-review wait, but the record must state whether review was self, external or student-observed. Elders can examine a single flat Markdown packet containing student units, solutions, tests, rubric and evidence.

| Stage | Work and completion evidence |
| --- | --- |
| 1. Format proof | Convert both Chapter 1 lessons to successor canonical Markdown, preserving meaning and executable behavior; prove IDs, nonexecuting snippets, frontmatter, links, solutions and actual-kernel parity through the existing site |
| 2. Gate and rubric proof | Implement manifest/parity/execution/assessment gates and deliberately bad fixtures; apply the rubric to the two lessons without retroactively inflating scores |
| 3. Construction and state proof | Author Chapter 3 build/export/resume and Chapter 9 intent/reconciliation units; retain actual student-code integration, baseline/fault/repair and transfer evidence |
| 4. Complete the companion | Apply the contract to every chapter using the practice map; reuse current failure probes/guides where valid; publish current and historical cohort indexes |
| 5. Classroom calibration | Collect actual attempts/times/feedback as teaching occurs and revise versioned units; do not hold independent engineering work waiting for observations that only a class can provide |

Implementation belongs in Sovereign Agent for exercises/fixtures/checks and profrod-site for projection/navigation/render checks. Private governance records the decisions and reviews. zeocore comparisons are optional graduation material; no learner completion depends on that repository or service. The existing v2 correction work remains useful and is preserved; it does not already implement this new companion contract.

## 8. Evidence appendix

### Current notebook inventory

Measured from JSON code/Markdown cells at the inspected source commit. Code lines include supplied infrastructure; they do not measure student construction or lesson quality. Prose words are an inventory estimate, not a teaching target.

| Notebook v2 | Cells | Code cells | Prose words | Code lines | Largest code cell |
| --- | ---: | ---: | ---: | ---: | ---: |
| ch01-first-model-call | 22 | 10 | 1178 | 266 | 71 |
| ch01-prompts-and-harness | 25 | 10 | 1866 | 392 | 101 |
| ch02-shop-tools | 18 | 10 | 996 | 219 | 69 |
| ch03-agent-loop | 20 | 11 | 1034 | 257 | 69 |
| ch04-memory | 18 | 10 | 944 | 345 | 137 |
| ch05-skills | 18 | 10 | 917 | 243 | 69 |
| ch06-messaging | 18 | 10 | 982 | 334 | 125 |
| ch07-scheduling | 18 | 10 | 993 | 214 | 69 |
| ch08-approval | 18 | 10 | 976 | 212 | 69 |
| ch09-ambiguous-order | 18 | 10 | 1033 | 228 | 69 |
| ch10-worker-recovery | 18 | 10 | 988 | 375 | 165 |
| ch11-isolation | 18 | 10 | 978 | 242 | 69 |
| ch12-evaluation | 18 | 10 | 983 | 272 | 71 |
| ch13-improvement | 18 | 10 | 968 | 213 | 69 |
| ch14-delegation | 18 | 10 | 996 | 221 | 69 |
| ch15-operation | 18 | 10 | 994 | 231 | 69 |
| ch16-acceptance | 18 | 10 | 1036 | 256 | 69 |

### Reference-byte receipts

Retrieved 2026-09-08. Counts were calculated locally; the external notebooks were inspected as data, not executed.

| Pinned file | Bytes | SHA-256 |
| --- | ---: | --- |
| Raschka `ch03/01_main-chapter-code/ch03.ipynb` at `ef9fbc2f52bf9bbb6769f43e6d726bbba4aed03e` | 72134 | `e53505008418d148659ed563756bc9d61f3282554f709d2fa69914acc0610e95` |
| Same revision `exercise-solutions.ipynb` | 9435 | `0207f5439486e6095dd21520a9427f1d5f0d775f00b7a5f619b99242bebdb471` |
| D2L `chapter_linear-regression/linear-regression-scratch.md` at `23d7a5aecceee57d1292c56e90cce307f183bb0a` | 21393 | `2a96d341e42068e121c0e6bdc0eed0e09e2606b3aa7d568b70cb25a0d0448157` |

### Reproduce the scorecard counterexample

From the inspected profrod-site checkout with its locked dependencies already installed, run the following. It changes no repository file.

```javascript
import { readFileSync } from "node:fs";
import { parseContentFile } from "./scripts/content-lint/parse.mjs";
import { scoreBook } from "./scripts/content-lint/book-score.mjs";
const raw = readFileSync("content/book/ch01-first-model-call/README.md", "utf8");
const anchor = 'if message.get("role") != "assistant":';
if (raw.split(anchor).length !== 2) throw Error("unexpected source revision");
const mutant = raw.replace(anchor, 'if message.get("role") == "assistant":');
for (const [name, content] of [["original", raw], ["inverted", mutant]]) {
  const parsed = parseContentFile(content);
  const result = scoreBook({ data: parsed.data, parsed });
  console.log(name, result.score, result.dimensions, result.metrics);
}
```

Expected at this pin: original 100 and inverted 100, with identical dimensions/metrics. This experiment concerns the scorecard only. Its lesson is to test behavioral correctness separately, not to remove the useful content checks.

### What remains unverified

The new Markdown/IPYNB conversion pipeline, actual-kernel execution under the proposed dependency group, exercise authoring skill, new gates/rubric and new construction units have not been implemented in this recon. Notebook counts and existing automated tests do not establish learning effectiveness. Actual classroom timing, independent educator calibration and publisher acceptance remain unobserved. The next implementation deliverable is the Chapter 1 format/gate proof, with the other fifteen chapters retained in the full scope.
