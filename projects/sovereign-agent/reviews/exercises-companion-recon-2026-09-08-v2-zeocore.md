# Exercises companion proposal v2: dogfood ZeoCore

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING — supersedes `exercises-companion-recon-2026-09-08-v1.md`

This is the self-contained proposal for elder review. It incorporates the first repository and pedagogy recon, then grounds the authoring pipeline against the actual Jupytext and Pandoc integrations in public [`profrodai/zeocore`](https://github.com/profrodai/zeocore). It does not claim that the revised pipeline, exercise scorecard or new chapter units are implemented.

## Decision

Use **ZeoCore as the production authoring and release engine** for the exercises companion:

- ZeoCore Jupytext converts the canonical student Markdown into `.ipynb` and performs the reverse conversion used by the parity audit.
- ZeoCore Pandoc exports the same canonical Markdown to DOCX for publisher and educator review, and can normalize imported HTML into a review draft.
- Sovereign Agent owns the canonical exercise Markdown, fixtures, independent checks, generated learner notebooks, release manifest and verification receipts.
- profrod-site renders the canonical student Markdown through its existing `/book` publication path.
- Learners use the committed Markdown or notebook. They do not need ZeoCore or Pandoc to complete the book.

This preserves the boundary established for the book: Sovereign Agent remains a small, readable and self-contained teaching implementation; ZeoCore is the robust operational system used to produce and maintain it. Authoring infrastructure can dogfood ZeoCore without turning ZeoCore into a reader prerequisite or adding Jupytext/Pandoc to the Sovereign Agent runtime dependency set.

The practical packaging decision is unchanged: **one companion bundle per chapter, normally containing two core practical units**.

1. **Build and understand:** predict, construct the chapter mechanism with progressively less scaffolding, connect the student's code to Lucy's agent, and retain an inspectable artifact.
2. **Investigate, repair and transfer:** reproduce a meaningful failure, diagnose and repair it, change one constraint, and explain the remaining limit.

A coherent short chapter can use one unit. A third unit is justified by a distinct execution environment or substantial extension, such as live Telegram, container enforcement or Linux service operation. Notebook count and cell count are inventory metrics, not quality scores.

## 1. Hard-byte findings in ZeoCore

Inspected revision: [`profrodai/zeocore@514a60b2b6bf10e9137e174a3290d2e4000c1147`](https://github.com/profrodai/zeocore/tree/514a60b2b6bf10e9137e174a3290d2e4000c1147). The checkout was clean and remained unmodified. The repository is public.

### Jupytext integration

| Observed behavior | Evidence | Consequence for the companion |
| --- | --- | --- |
| Jupytext and `nbformat` are an optional extra, not base dependencies | [`pyproject.toml:161`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/pyproject.toml#L161) | Pin the author environment; do not add these packages to Sovereign Agent's installed runtime |
| Integration is registered through ZeoCore's public entry-point surface | [`pyproject.toml:232`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/pyproject.toml#L232) | The exercise builder can load the same supported service as other ZeoCore consumers |
| Public service accepts paired script/Markdown input and produces IPYNB; the inverse accepts an explicit `md` format | [`service.py:336`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/service.py#L336), [`service.py:376`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/service.py#L376) | It covers the requested Markdown/IPYNB release pair directly |
| Conversion parses and serializes through Jupytext, supplies a default kernel, rejects zero cells and enforces a minimum size | [`to_notebook.py:84`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/operations/to_notebook.py#L84), [`to_notebook.py:111`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/operations/to_notebook.py#L111), [`to_notebook.py:172`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/operations/to_notebook.py#L172) | These are useful release checks, but cell presence and file size do not prove semantic parity or teaching quality |
| Low-level operations create `ConversionDetails`, but the public converter unwraps them to a path | [`models.py:26`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/models.py#L26), [`converter.py:179`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/converter.py#L179) | Add a supported receipt-producing surface instead of importing private operations or reconstructing a second converter in Sovereign Agent |
| Batch conversion can return success with failed items under “Partially successful” | [`converter.py:80`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/converter.py#L80) | The book release gate must reject any failed required unit; it cannot treat batch `success=True` as complete delivery |
| Conversion is a local transform; it does not execute notebook cells | [local-tools documentation](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/docs/integrations/local-tools.md#L91) | Keep fresh-kernel execution as a distinct required gate; Jupytext success is not notebook correctness |

Focused integration tests passed locally: **121 passed** in 0.39 seconds using the locked ZeoCore environment and `jupytext` extra.

### Pandoc integration

| Observed behavior | Evidence | Consequence for the companion |
| --- | --- | --- |
| Pandoc uses an optional Python extra and a separately installed executable | [`pyproject.toml:151`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/pyproject.toml#L151), [local-tools documentation](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/docs/integrations/local-tools.md#L15) | Record both Python lock and Pandoc binary version in release evidence |
| Supported public operations are HTML→Markdown and Markdown→DOCX | [`service.py:314`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc/service.py#L314), [`service.py:352`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc/service.py#L352) | Use Pandoc for publisher/educator export and bounded import, not notebook generation or the website renderer |
| Markdown→DOCX executes Pandoc with prepared arguments, retries and structural/size validation | [`md_to_docx.py:130`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc/operations/md_to_docx.py#L130), [`md_to_docx.py:243`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc/operations/md_to_docx.py#L243) | These checks support release integrity; a person still judges the generated document's layout |
| HTML→Markdown post-processes converted text and validates output | [`html_to_md.py:165`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc/operations/html_to_md.py#L165), [`html_to_md.py:265`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc/operations/html_to_md.py#L265) | Imported HTML is review input, never an automatic replacement for canonical exercise source |

Focused Pandoc integration tests passed locally: **217 passed** in 7.07 seconds with Pandoc 3.11 available.

## 2. Live dogfood experiment

I created a temporary Git-rooted project outside all three work repositories. Its canonical Jupytext Markdown contained:

- notebook metadata and Python 3 kernel declaration;
- one exercise code cell tagged `exercise`;
- one `python .noeval` explanatory listing that must not execute;
- one explicit Markdown reflection region with a title.

The public services performed Markdown→IPYNB→Markdown and Markdown→DOCX. The successful run observed:

| Observation | Result |
| --- | --- |
| ZeoCore revision | `514a60b2b6bf10e9137e174a3290d2e4000c1147` |
| Jupytext version | `1.19.5` |
| Pandoc version | `3.11` |
| Notebook cells | four: Markdown, code, Markdown, Markdown |
| Exercise tag | preserved on the code cell |
| `.noeval` listing | remained Markdown; it was not converted into a code cell |
| Reflection region | remained Markdown with `title: Reflection` metadata |
| DOCX structural inspection | archive contained Lucy's heading and the exercise code text |
| Markdown round-trip | semantically preserved, not byte-identical |

The source and output hashes were:

| Artifact | SHA-256 |
| --- | --- |
| Canonical `exercise.md` | `a1b5a495a289d77534c5097c363c9fe68063e49528b2372abe04aab23abaac84` |
| Generated `exercise-v2.ipynb` | `f42c27ac6ccb08519cb4f27f6aaf28d1ad9f73883c249d90708536db4a0a21` |
| Round-trip `exercise-roundtrip-v2.md` | `37d38d0855d7ba8dde10a2ec2c2acc719b02f6a8782f4345dbb815a5000fa154` |
| Pandoc `exercise-v2.docx` | `11ac765f50286a5e210116c6839036763b73622c6d6cf4edc8f75542827f86df` |

Jupytext added `jupytext_version: 1.19.5` to the returned Markdown header. Therefore a byte-for-byte source/round-trip comparison is the wrong parity contract. Compare a normalized cell model and require all unexplained metadata drift to fail. The canonical source remains authoritative; the round trip is diagnostic output.

The DOCX was structurally inspected inside its archive. It was not visually reviewed in Word or LibreOffice. A DOCX release therefore remains pending human render judgment even when conversion and structural checks pass.

### Narrowing probes for the supported operating shape

Earlier probes exposed three integration details before the clean successful run:

1. `JupytextIntegration(output_dir="/tmp")` initialized from the ZeoCore checkout was rejected by path validation.
2. Calling the service from `/tmp` without a discoverable project root emitted four path-resolution failures and fell back to the original relative paths. Conversion still wrote both files, but the public result contains a path string rather than the low-level details my first probe expected. A Git-rooted temporary project produced the clean supported run.
3. `PandocIntegration` in the temporary project refused a missing configuration file. Supplying an explicit `zeo_config.yaml` with `pandoc.output_dir` succeeded. Jupytext, by contrast, falls back to defaults when no config is present.

These results do not establish that arbitrary absolute paths should be supported. They establish the production recipe: run releases in an explicit repo-rooted authoring workspace, use ZeoCore's environment separation, and check in a pinned author configuration. The discrepancy between the two integrations' missing-config behavior should be documented in the exercise builder rather than left as an implicit author surprise.

## 3. Revised architecture

```text
Sovereign Agent repository
  canonical student Markdown + manifest + fixtures + independent checks
                   |
                   v
ZeoCore author profile
  Jupytext conversion ---------> generated student IPYNB
  normalized pair receipt -----> source/output hashes + cell semantics
  Pandoc conversion -----------> optional reviewer/publisher DOCX
                   |
                   v
Independent execution and review
  fresh Jupyter kernel + behavioral checks + educator rubric
                   |
          +--------+--------+
          |                 |
          v                 v
profrod-site /book     GitHub release/downloads
student Markdown      Markdown + IPYNB + receipts
```

### Ownership boundary

| Concern | Owner | Required without ZeoCore? |
| --- | --- | --- |
| Exercise meaning, student code, IDs, objectives, fixtures, solutions and assessment oracle | Sovereign Agent | Yes |
| Robust conversion, batch release, environment separation and publisher export | ZeoCore | Author/release only |
| Executable student notebook and student Markdown | Sovereign Agent release artifacts | Yes |
| Simple release verification of committed hashes/manifest and ordinary lesson execution | Sovereign Agent | Yes |
| Website rendering, navigation, accessibility and mobile checks | profrod-site | Reader uses the site |
| Live classroom observations and educator judgment | Evidence records in Sovereign Agent/private review | Cannot be automated |

The source book may include a small didactic adapter showing the conversion seam and how a stronger external capability plugs in. It must not reimplement Jupytext or Pandoc. A reader who changes an exercise can still read/edit Markdown and run the committed notebook; producing an official paired release uses the documented ZeoCore author profile.

## 4. Changes required before this becomes the production path

### ZeoCore changes

1. Add a supported **conversion receipt** API. The receipt records integration ID/version, Jupytext/Pandoc version, input/output format, source/output SHA-256, normalized cells or document facts, warnings and validation results. Do not make the exercise builder import `_ops` to recover discarded `ConversionDetails`.
2. Add a **strict batch mode** or make the exercise builder inspect every task result. Any failed required unit fails the release even when other files convert.
3. Add a named **exercise-authoring environment profile** with distinct test/production roots and explicit Jupytext/Pandoc configuration. Pin the public ZeoCore commit/package and external Pandoc version.
4. Add semantic round-trip tests for the constrained exercise dialect: cell order/type/ID, tags, `.noeval`, explicit Markdown regions, Unicode, links, relative assets, empty cells, solution-only tags and site frontmatter handling.
5. Decide where fresh-kernel execution lives. Jupytext does not execute notebooks. The initial implementation can call locked `nbclient` from the release gate; the durable ZeoCore option is a bounded notebook-execution capability with kernel, working-directory, environment, timeout and output receipt.

These are small, concrete extensions to the robust integration. They do not belong in Sovereign Agent's runtime core.

### Sovereign Agent changes

1. Add `book/always_on/exercises/manifest.json` and versioned chapter bundles containing canonical student Markdown, instructor guide, solution guide, fixtures and independent checks.
2. Commit generated `.ipynb` and release receipts. Retain the already distributed v1/v2 notebooks and links; publish successors rather than silently replacing them.
3. Add a small standard-library verifier for manifest completeness, hashes, required artifacts, release provenance and unsupported status values. It verifies a released bundle without importing ZeoCore.
4. Add behavioral gates that prove the student's code is invoked, plausible wrong implementations fail, starters do not accidentally pass, expected faults differ from unrelated setup failures, and repeat/reset behavior is declared.
5. Keep runtime dependencies unchanged. ZeoCore/Jupytext/Pandoc/nbclient belong to an authoring environment or repository tooling group, not the installed agent.

### profrod-site changes

1. Extend the existing exact-commit book projection to exercise resources. Parse and remove authoring-only Jupytext frontmatter before adding site frontmatter.
2. Add chapter→companion navigation, required/extension labels, notebook downloads and solution links through the existing `/book` routes.
3. Give exercises their own content classification and quality contract. Do not apply a chapter word-count/SEO score as the exercise verdict.
4. Add browser checks for student Markdown/code parity, readable code at mobile widths, downloads, navigation and solution separation.

## 5. Authoring and release workflow

1. Write the objective/task/assessment map for one practical unit.
2. Author canonical plain Jupytext Markdown in Sovereign Agent with stable exercise and cell IDs.
3. Run the ZeoCore author profile in a clean, repo-rooted scratch workspace.
4. Convert Markdown→IPYNB and generate a normalized receipt. Reverse-convert the notebook only for semantic parity inspection.
5. Execute the generated notebook in a fresh declared kernel. Save outputs separately from the clean student release.
6. Run independent behavioral checks, deliberately wrong solution checks, reset/handoff checks and safety limits.
7. Convert the canonical Markdown to DOCX when a publisher/educator artifact is requested. Inspect the actual render before declaring it ready.
8. Derive the Markdown into profrod-site, run content and browser gates, and anonymously verify all downloads.
9. Apply the evidence-linked educator rubric. Record self-review, elder review and classroom observation as different evidence types.
10. Publish a versioned bundle with source commit, ZeoCore pin, tool versions, hashes, gate results and known unavailable checks.

HTML imported through Pandoc is fenced external input. It can seed a review draft but never overwrites canonical source automatically. DOCX is a derived review artifact. IPYNB is a generated executable artifact. Markdown in Sovereign Agent is the source of truth.

## 6. Practical content for all sixteen chapters

The existing seventeen v2 notebooks provide useful failure probes and instructor material, but they do not yet have paired student Markdown and often center on one small classifier plus a copied-source repair. The successor companion must add meaningful construction.

| Chapter | Build and understand | Investigate, repair and transfer |
| --- | --- | --- |
| 1. First model call | Assemble Lucy's shop context/request; parse and fact-check a response | Compare prompts/system roles; force misleading output and identify what the Python harness proves |
| 2. Tools | Implement stock/supplier tools, integer-pence calculation, schema validation and dispatch | Exercise bool/int, unknown SKU, invalid quantities and a changed supplier rule |
| 3. Agent loop | Implement model–tool–observation iteration with replay responses and explicit limits | Diagnose repeated calls, provider failure and intersecting budgets; retain actual tool messages |
| 4. Memory | Persist a preference with provenance and assemble bounded context after restart | Correct/forget stale values; keep authoritative stock outside recollected prose |
| 5. Skills | Load a local procedure with version and declared tool requirements | Reject ineligible/hostile skills; revise an opening procedure without gaining authority |
| 6. Messaging | Authenticate, persist intake and route a stable session through a local adapter | Reproduce duplicates/reconnect/uncertain delivery; optional Telegram uses the same seam |
| 7. Scheduling | Build a persistent due-job pass and emit explicit work | Test missed runs, repeated ticks and catch-up policy without idle model calls |
| 8. Approval | Bind exact proposal digest, approval and cumulative reservation to a write | Change/expire/revoke proposals and apply concurrent spending pressure |
| 9. Ambiguous order | Implement intent/send/receipt transitions and same-operation lookup | Lose the response; contrast same-ID idempotency with new-ID duplication and unavailable discovery |
| 10. Recovery | Implement claims, leases and ownership generations; resume abandoned work | Attempt a stale write and isolate each fence from independent defenses |
| 11. Isolation | Build mediated tool exposure and a bounded MCP request/result path | Feed hostile content and malformed results; separate host/container enforcement from model instructions |
| 12. Evaluation | Author business invariants and compare an agent with a scripted baseline | Detect fluent wrong prose, swapped quantities and misleading aggregates |
| 13. Improvement | Propose/version/evaluate a memory or skill change and activate current evidence | Reject stale evaluation, expose regression and roll back the activated version |
| 14. Delegation | Implement bounded assignment/handoff and compare it with a function | Handle duplicate results, cancellation and replacement budget reset attempts |
| 15. Operation | Build backup manifest, restore verification and external reconciliation | Detect missing/corrupt files and stale supplier state; separate Linux service rehearsal |
| 16. Acceptance | Assemble the cumulative system into an accelerated business day | Inject selected failures and reconcile independent orders/spend/work rather than trusting final prose |

## 7. Quality contract

Quality has four independent states:

1. **Artifact validity:** conversion, semantic parity, fresh-kernel execution, behavioral checks, release integrity and publication.
2. **Educator quality:** evidence-linked review of purpose, scaffolding, meaningful construction, diagnosis, transfer and usability.
3. **Student performance:** the learner's implementation, diagnosis, transfer and explanation.
4. **Classroom evidence:** actual attempts, timings, help, setup failures, incomplete work and transfer observations.

No aggregate score can turn a blocking artifact failure into a release. No automated result claims that students learned.

### Blocking gates

- Unique manifest/unit/exercise IDs and complete objective→practice→assessment mapping.
- Canonical-source hash and pinned ZeoCore/Jupytext/Pandoc/kernel environment.
- Normalized Markdown/IPYNB parity for ordered prose, code, IDs, cell types, tags, assets and links; known tool-added metadata explicitly allowed.
- Clean student release without solution-only cells or executed-answer outputs.
- Fresh-kernel execution with declared working directory, timeout, process cleanup and retained stderr.
- Student implementation changes actual integration behavior; no hidden fallback to the reference solution.
- Untouched starter reports incomplete work honestly; independent answer passes.
- Plausible wrong solutions and named boundary cases fail the relevant check.
- Baseline, intended fault and repair produce their distinct declared observations.
- No credentials, live purchases, unbounded model/network/process use or counterfeit sandbox claim by default.
- Exact site derivation, GitHub/site render checks and anonymously verified downloads.
- Strict release aggregation: every required unit passes; optional unavailable environments remain visible and cannot disappear from the denominator.

The gate suite must test itself against deliberately hollow companions: stale Markdown, an unused learner callback, answers embedded in the starter, an always-PASS grader, oracle output generated by the implementation under test, hidden kernel state, a masked mutation and an unavailable container check labelled PASS.

### Educator rubric, 100 points

Rate each dimension 0–4 with cell/section evidence: 0 absent or contradictory; 1 present but ineffective; 2 usable with substantial instructor rescue; 3 independently usable by the stated reader; 4 unusually clear, diagnostic and transferable within the inspected artifact.

| Dimension | Weight |
| --- | ---: |
| Purpose and alignment with Lucy's outcome | 15 |
| Scaffolding, explanation and fading | 20 |
| Meaningful construction and connection to the real system | 25 |
| Feedback, misconception diagnosis and repair support | 15 |
| Transfer, alternatives and judgment about limits | 15 |
| Clarity, accessibility, setup and navigation | 10 |

Initial release target: 90/100, every dimension at least 3, and no blocking gate failure. This is an internal editorial bar to calibrate through review; it is not a validated learning metric or Manning acquisition guarantee. Missing review is `UNREVIEWED`, not zero or an invented score. Word count, cell count and heading presence are diagnostic inventory only.

### Why the existing chapter score cannot serve as this verdict

The current profrod-site score counts structural features. In the first recon, reversing Chapter 1's assistant-role validation in an in-memory copy left its score at **100/100** with identical dimensions and metrics. This is a deliberate scorecard counterexample, not a failure of the separate runtime tests. Exercise correctness, student-code integration and semantic parity need their own behavior gates.

## 8. Implementation order and completion evidence

| Stage | Deliverable | Exit evidence |
| --- | --- | --- |
| 1. ZeoCore receipt/profile | Supported receipt, strict batch behavior, pinned exercise-authoring profile and constrained-dialect tests | Focused unit tests plus one real repo-rooted Markdown→IPYNB→Markdown/DOCX run |
| 2. Chapter 1 format proof | Convert both Chapter 1 lessons to successor canonical Markdown and generated notebooks | Normalized parity, fresh-kernel runs, site/browser checks, clean student/solution releases and educator scores |
| 3. Construction/state proof | Chapter 3 and Chapter 9 successor bundles | Student code changes actual loop/order behavior; save/resume, fault/repair and transfer evidence |
| 4. Full companion | Successor bundles for all sixteen chapters | Every practice-map row implemented; strict all-required-unit gate; current/historical release index |
| 5. Classroom calibration | Versioned observations as lessons are taught | Attempt/completion/incomplete counts, setup errors, first work, help and novel transfer; no causal overclaim |

Stage 1 changes robust authoring capability in ZeoCore. Stages 2–4 change teaching artifacts in Sovereign Agent and their existing profrod-site projection. This is the authorized full scope split into verifiable delivery stages; no chapter is removed.

## 9. External evidence retained from v1

The packaging and pedagogy decisions remain grounded in these primary sources:

- [Raschka's companion repository at pinned commit `ef9fbc2`](https://github.com/rasbt/LLMs-from-scratch/tree/ef9fbc2f52bf9bbb6769f43e6d726bbba4aed03e) separates main chapter notebooks, summary implementations, exercise solutions and optional extensions. The inspected Chapter 3 walkthrough has 143 cells/38 code cells; its exercise-solutions notebook has 20/7. This supports separation by purpose, not an optimal cell count.
- [Dive into Deep Learning's pinned from-scratch linear regression section](https://github.com/d2l-ai/d2l-en/blob/23d7a5aecceee57d1292c56e90cce307f183bb0a/chapter_linear-regression/linear-regression-scratch.md) combines construction with exercises that vary assumptions, data and algorithms.
- [The Carpentries episode contract](https://carpentries.github.io/sandpaper-docs/instructor/episodes.html) uses focused questions/objectives/key points, challenges, solutions, instructor notes and activity estimates.
- [Teaching Tech Together's faded examples](https://teachtogether.tech/en/index.html#faded-examples) progressively remove support around a problem-solving strategy.
- [Teaching and Learning with Jupyter](https://jupyter4edu.github.io/jupyter-edu-book/catalogue.html) describes target practice, counterexample exploration and changed-data/process exercises while warning about irrelevant implementation overhead.
- [Jupytext's Markdown specification](https://jupytext.org/formats/markdown/) documents ordinary code fences, metadata, explicit Markdown cells and nonexecuting snippets. ZeoCore's real run above qualifies how that specification behaves in our integration.
- [nbclient's execution interface](https://nbclient.readthedocs.io/en/latest/client.html) runs notebooks under a declared kernel, path and timeout. It remains required because conversion does not execute cells.
- [nbgrader's assignment workflow](https://nbgrader.readthedocs.io/en/stable/user_guide/creating_and_grading_assignments.html) distinguishes student releases, automated checks and manual assessment. We borrow that separation without requiring its course server/gradebook.

## 10. Claims and limits

The ZeoCore integrations are real and their focused tests and local synthetic conversion passed. The current v2 educator cohort and its preceding safety corrections remain separate, already versioned work. This proposal does not claim:

- the conversion-receipt or strict exercise release API exists;
- notebook cells have been executed by ZeoCore;
- the existing seventeen notebooks have canonical paired student Markdown;
- every chapter's new construction unit exists;
- the synthetic DOCX passed human visual review;
- classroom outcomes, comparative learning gains or Manning acceptance have been observed.

The next concrete build is Stage 1 plus the two Chapter 1 format proofs. It should preserve every distributed v1/v2 byte and URL, create successor artifacts, and publish only through profrod-site's existing book location.
