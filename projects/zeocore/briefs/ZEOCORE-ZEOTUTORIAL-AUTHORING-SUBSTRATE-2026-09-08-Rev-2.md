# ZeoTutorial authoring substrate for executable book companions

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** ACTIVE PROPOSAL · **Supersedes:** external v1 at Gist `5f013025d7556f964e84f94082ac250f` (EOF-only correction)

This is the implementation contract for ZeoCore. It is grounded against public
`profrodai/zeocore` at
[`514a60b2b6bf10e9137e174a3290d2e4000c1147`](https://github.com/profrodai/zeocore/tree/514a60b2b6bf10e9137e174a3290d2e4000c1147),
the private QuackTutorial checkout at
`ducktyper-ai/quacktutorial@9c6e07ee510058d90f5ef26a5a0b39b10b621eb9`,
and the Sovereign Agent exercises-companion proposal dated 2026-09-08.

## Decision

Build the generic, receipt-bearing conversion and notebook-execution substrate
in ZeoCore. Revive QuackTutorial separately as **ZeoTutorial**, a thin authoring
application that consumes those supported APIs.

Do not move QuackTutorial's domain model, SEO score, brand emitters or lesson
drafting into ZeoCore. ZeoCore remains the capability framework. ZeoTutorial
owns tutorial orchestration. Sovereign Agent owns the book's canonical exercise
Markdown, fixtures, solutions, checks and educator rubric. `profrod-site` remains
the only website renderer for the book. Students run the committed Markdown or
IPYNB without installing ZeoCore or ZeoTutorial.

The intended boundary is:

```text
Sovereign Agent canonical exercise Markdown
                    |
                    v
ZeoTutorial author/release application
  - objective and assessment map
  - tutorial bundle and brand adapter
  - exercise quality gates
  - release manifest
                    |
                    v
ZeoCore supported capabilities
  - Jupytext conversion receipt and semantic comparison
  - strict required-item batch aggregation
  - fresh-kernel notebook execution receipt
  - Pandoc conversion receipt
                    |
          +---------+---------+
          |                   |
          v                   v
generated IPYNB        optional review DOCX
          |
          v
profrod-site /book and GitHub downloads
```

## Why this work belongs in ZeoCore

ZeoCore already owns the robust integrations that perform the transforms. Its
Jupytext service converts paired Markdown or scripts to notebooks and back, and
its Pandoc service converts Markdown to DOCX and HTML to Markdown. ZeoCore also
has process-scoped integration environments and a uniform structured-result
contract. The missing pieces are generic operational facts: complete receipts,
strict aggregation and truthful notebook execution.

Reimplementing those pieces in Sovereign Agent would weaken its self-contained,
didactic runtime. Reimplementing them in ZeoTutorial would duplicate ZeoCore's
filesystem, configuration, result and integration boundaries. The learner does
not need the authoring factory, so none of this belongs in the installed
Sovereign Agent runtime.

## Current hard-byte ground

### ZeoCore at 0.9.0

- Jupytext and `nbformat` are optional dependencies in
  [`pyproject.toml`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/pyproject.toml#L161).
- Jupytext's low-level operations already return `(path, ConversionDetails)`,
  but [`JupytextConverter._unwrap`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/converter.py#L179)
  discards the details on the public path.
- [`convert_batch`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/converter.py#L80)
  returns `success=True` when some tasks failed. That behavior may be useful for
  exploratory batch work, but it cannot certify a required release set.
- Jupytext conversion checks output structure and size. It does not execute
  notebook cells.
- Pandoc and `pypandoc` are optional; Markdown-to-DOCX includes retries and
  structural validation, while the external Pandoc binary remains a separately
  versioned dependency.
- [`IntegrationEnvironment`](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/environments/launcher.py#L43)
  provides separate state and a filtered child environment. It explicitly does
  not claim operating-system sandboxing.

The existing focused suites passed in the inspected checkout:

- Jupytext: 121 tests passed.
- Pandoc: 217 tests passed with Pandoc 3.11.

A live temporary Git-rooted project converted constrained Jupytext Markdown to
IPYNB, back to Markdown, and to DOCX. Cell order and types, an `exercise` tag, a
`.noeval` explanatory listing and a reflection region survived. The Markdown
round trip was semantically equivalent but not byte-identical because Jupytext
inserted its version. This makes normalized semantic comparison the correct
contract.

### What QuackTutorial proves and what it does not

QuackTutorial's current rebuild is a useful design fossil, not a safe base to
rename and ship unchanged.

Useful contracts to transplant into ZeoTutorial:

- typed `TutorialBrief`, `LearningObjective`, `Evidence`, `Claim`, `CodeAsset`,
  `TutorialBundle`, `RunManifest` and `DoctorReport` models;
- a staged run tree separating source, brief, research, bundle, notebook,
  companion, export, images and reports;
- machine-readable `--json` commands and a human-readable doctor;
- brand descriptors and brand-specific staging emitters;
- refusal when there is no grounded source receipt;
- source fingerprints and a manifest of produced artifacts;
- MyST/Jupytext as a shared authoring representation;
- a separate companion artifact rather than embedding every runtime concern in
  the website.

Unsafe or obsolete behavior to replace:

- `pyproject.toml` pins `zeocore>=0.1.0,<0.2`, and the clean environment actually
  resolved ZeoCore 0.1.0 while current ZeoCore is 0.9.0;
- `quacktutorial/notebook.py:24-32` catches every notebook-execution exception
  and returns the unevaluated notebook, so a kernel failure can masquerade as an
  executed artifact;
- `quacktutorial/companion.py:40-45` generates a `make verify` recipe containing
  `|| true`, then prints success regardless of whether the exercise ran;
- all current pipeline tests set `execute_notebook=False`; none falsifies the
  silent execution fallback;
- the 14-test `make verify` is green, but it proves only the narrow tests above;
- the weighted scorecard measures SEO, structure, richness, media, engagement
  and prose craft. It does not measure objective alignment, student construction,
  grader discrimination or transfer;
- generated objectives come from headings or generic fallback sentences, rather
  than an explicit objective-task-assessment map;
- output directories are keyed by slug and `LATEST` is a mutable pointer; a new
  run can mix with or overwrite a previous run;
- only a shortened source fingerprint is recorded; output hashes, tool versions,
  execution status and semantic parity are absent;
- site export can copy directly to a live target and has no receipt-bearing
  promotion transaction;
- the prior 22,648-line implementation contains marker, metadata, Google Drive
  and renderer machinery that was deleted in the 2026-08-19 rebuild. It remains
  research material and must not be restored wholesale.

The current QuackTutorial gate passed locally on Python 3.14.3: Ruff, strict
Mypy and 14 Pytest tests. This result is retained as evidence of internal
consistency, not evidence that its release claims are safe.

## ZeoCore implementation scope

### 1. Preserve conversion details through a supported receipt API

Add a backward-compatible public result that retains the facts already produced
by the low-level Jupytext and Pandoc operations and adds release provenance.
Keep existing path-returning methods for compatibility.

Suggested public models:

```python
class ArtifactFact(BaseModel):
    path: str
    format: str
    size_bytes: int
    sha256: str

class NotebookCellFact(BaseModel):
    ordinal: int
    cell_type: Literal["markdown", "code", "raw"]
    cell_id: str | None
    tags: tuple[str, ...]
    source_sha256: str
    normalized_metadata: dict[str, JsonValue]

class ConversionReceipt(BaseModel):
    integration_id: str
    integration_version: str
    converter_version: str
    source: ArtifactFact
    output: ArtifactFact
    cells: tuple[NotebookCellFact, ...] | None
    warnings: tuple[str, ...]
    validation_errors: tuple[str, ...]
    status: Literal["SUCCEEDED", "FAILED"]
```

Expose supported methods through the converter, service and protocol surfaces:

```python
convert_file_with_receipt(...) -> IntegrationResult[ConversionReceipt]
script_to_notebook_with_receipt(...) -> IntegrationResult[ConversionReceipt]
notebook_to_script_with_receipt(...) -> IntegrationResult[ConversionReceipt]
markdown_to_docx_with_receipt(...) -> IntegrationResult[ConversionReceipt]
html_to_markdown_with_receipt(...) -> IntegrationResult[ConversionReceipt]
```

The receipt must be JSON serializable and secret-safe. It records complete
SHA-256 values. It may record duration as diagnostic data, but wall-clock time
and duration must not participate in a reproducibility digest. Paths in portable
release receipts are workspace-relative; a caller must opt into absolute paths.
Do not duplicate full cell source or full notebook outputs in the receipt.

### 2. Add normalized notebook-pair comparison

Add a public comparator for the constrained authoring workflow:

```python
compare_notebook_semantics(
    source_path: str,
    derived_path: str,
    *,
    allowed_metadata_drift: Mapping[str, JsonValue] | None = None,
) -> IntegrationResult[NotebookParityReceipt]
```

The comparison covers:

- cell count, order and type;
- stable cell ID where present;
- tags, including `exercise`, `solution`, `hide-input` and `no-execute`;
- normalized cell source hashes;
- declared kernel and language;
- explicit Markdown-region metadata;
- links and relative asset references;
- Unicode content;
- unexplained notebook and cell metadata drift.

Jupytext's own version insertion is a named, tested normalization. Unknown drift
fails. An empty document, a zero-cell notebook and an unsupported cell type fail
with distinct codes. A Markdown-only lesson can pass conversion but must not be
misreported as an executable exercise.

### 3. Add strict required-item batch aggregation

Do not change the legacy partial-success method's behavior. Add a separate
strict API whose name makes the policy visible:

```python
convert_batch_strict(
    tasks: Sequence[RequiredConversionTask],
    output_dir: str | None = None,
) -> IntegrationResult[ConversionBatchReceipt]
```

Each task has a stable `task_id`, a `required` boolean and an explicit output.
The aggregate receipt contains one ordered item receipt per requested task.

Required behavior:

- zero tasks is an error, not a successful release;
- duplicate task IDs, duplicate output paths, source/output aliasing and output
  paths escaping the declared root are refused before conversion;
- any failed required item makes aggregate `success=False`;
- optional failures remain explicit and do not disappear from the receipt;
- the number and order of item receipts always match the request;
- required output is written to a staging directory and promoted only after all
  required conversions and validations pass;
- a failed run leaves a diagnostic staging tree or cleans it according to an
  explicit caller policy, but never promotes a partial release;
- rerunning the same request either produces the same semantic result or refuses
  an unexplained collision. It never merges artifacts from different runs.

### 4. Add a truthful fresh-kernel notebook execution capability

Add an optional notebook-execution integration. `nbclient` is the leading
candidate because it is already proven in QuackTutorial, but it is a new ZeoCore
dependency and must pass the repository's dependency review before being added.

Suggested request and receipt:

```python
class NotebookExecutionRequest(BaseModel):
    source_path: str
    output_path: str
    kernel_name: str
    working_directory: str
    timeout_seconds: int
    cell_timeout_seconds: int
    require_code_cells: bool = True
    allow_errors: bool = False
    environment_allowlist: tuple[str, ...] = ()

class NotebookExecutionReceipt(BaseModel):
    source: ArtifactFact
    executed_output: ArtifactFact | None
    kernel_name: str
    python_version: str | None
    executor_version: str
    code_cells_total: int
    code_cells_executed: int
    failed_cell_id: str | None
    failure_kind: str | None
    sanitized_error: str | None
    status: Literal["SUCCEEDED", "FAILED", "TIMED_OUT", "KERNEL_UNAVAILABLE"]
    process_isolation: Literal["UNAVAILABLE"]
    network_isolation: Literal["UNAVAILABLE"]
```

Required behavior:

- start a new kernel for each request;
- use the declared working directory and an explicit, filtered environment;
- do not inherit provider credentials, proxy variables or unrelated ambient
  secrets unless the caller explicitly allowlists a non-secret variable;
- fail on syntax errors, exceptions, assertions, missing kernels, kernel death,
  per-cell timeout and whole-notebook timeout;
- never return `SUCCEEDED` when no execution occurred;
- never replace a failure with an unevaluated notebook;
- write executed output separately from the clean student notebook;
- terminate the kernel and child processes on every exit path;
- retain output hashes and sanitized error facts without serializing secrets;
- state `UNAVAILABLE` for process and network isolation unless an external
  sandbox actually enforces them.

The capability executes trusted course code in a controlled process boundary.
It is not an OS sandbox. ZeoTutorial must use network-denied CI or a container
when a release requires enforced no-egress execution.

### 5. Add Pandoc receipt parity

Extend Markdown-to-DOCX and HTML-to-Markdown with the same artifact hashes,
format facts, validation results, integration version and external Pandoc
version. Preserve current retries and structural validation.

The receipt must distinguish:

- conversion completed;
- structural validation completed;
- visual review unavailable or completed by a named external process.

ZeoCore must not claim that a structurally valid DOCX looks correct. HTML input
is untrusted data and can only create a review draft; it never overwrites a
canonical Markdown source automatically.

### 6. Provide one reference consumer and authoring profile

Add a self-contained example or fixture application that proves the supported
surface without placing book-specific code in ZeoCore. It performs:

1. canonical constrained Markdown to clean IPYNB;
2. IPYNB back to diagnostic Markdown;
3. normalized semantic comparison;
4. fresh-kernel execution into a separate executed notebook;
5. Markdown to DOCX when Pandoc is available;
6. strict aggregation into a JSON release receipt.

Run it under the existing `IntegrationEnvironment` with separate test and
production roots and explicit Jupytext/Pandoc configuration. Document that the
author profile is a ZeoTutorial policy layered on ZeoCore's existing
test/production environment; do not add an ambiguous third environment mode.

The fixture must include Markdown, executable code, a `.noeval` listing, an
exercise tag, a solution-only tag, a reflection region, Unicode and a relative
asset. Its expected result is checked independently rather than generated by the
same code under test.

## Acceptance tests

The implementation is complete when the full ZeoCore `make verify` gate passes
and the following behavior is covered with real conversions where the external
tool is locally available:

1. Valid constrained Markdown converts, semantically compares and executes in a
   fresh kernel; clean and executed notebook hashes differ when outputs exist.
2. Cell order, type, ID, tag or source changes cause parity failure naming the
   first mismatch.
3. Jupytext's declared version metadata normalization passes; unknown metadata
   drift fails.
4. Empty input, zero cells and `require_code_cells=True` with no code cells fail
   with distinct structured outcomes.
5. A batch with one required failure returns aggregate failure and promotes no
   required output.
6. A batch with one optional failure returns success only when every required
   task succeeded, while the optional failure remains in the item receipts.
7. Empty batches, duplicate IDs, duplicate output paths, traversal, symlink
   escape and source/output aliasing fail before writes.
8. Syntax error, assertion failure, ordinary exception, missing kernel, kernel
   crash, cell timeout and whole-run timeout never yield a success receipt.
9. A second run starts a distinct kernel and cannot observe state from the first.
10. A synthetic secret in the parent environment does not appear in notebook
    output, receipt JSON, logs or error text.
11. Cleanup is behaviorally proved after success, failure and timeout; no kernel
    process remains owned by the test.
12. Pandoc absence is a structured unavailable/failure result. When available,
    the receipt contains the binary version and full input/output hashes.
13. DOCX structural checks do not set a human-visual-approval field to true.
14. Legacy Jupytext and Pandoc public methods retain their current compatible
    return shapes.
15. The reference consumer produces deterministic normalized receipts on two
    runs from the same source, excluding declared diagnostic timing fields.

Positive controls are mandatory: deliberately break each gate and show that the
test fails for the intended reason. A test that creates its expected receipt
with the implementation under test is circular and does not count.

## Delivery sequence

1. **PR A — public conversion receipts and strict batches.** Add models,
   Jupytext/Pandoc methods, protocol/service exposure, compatibility tests,
   normalized comparison and strict aggregation.
2. **PR B — notebook execution.** Complete dependency review, add the optional
   integration, environment filtering, cleanup and adversarial tests.
3. **PR C — reference consumer and documentation.** Add the complete fixture,
   author-profile recipe, release receipt example, migration notes and links from
   the integration index.
4. **ZeoTutorial migration after the ZeoCore release.** Rename or replace the
   former QuackTutorial application, require the released ZeoCore version, port
   only the retained contracts, and delete every silent-success path. This step
   belongs in the ZeoTutorial repository and is not hidden inside the ZeoCore PR.
5. **Sovereign Agent adoption.** Generate versioned Markdown/IPYNB/DOCX artifacts
   and receipts from canonical chapter bundles. Keep the learner path independent
   of ZeoCore and publish only through the existing Prof Rod book routes.

Each PR gets its own full gate and adversarial review. Do not combine all three
ZeoCore deliverables into an unreviewable migration commit.

## ZeoTutorial follow-on contract

Once these APIs ship, ZeoTutorial should offer a narrow CLI such as:

```text
zeotutorial doctor
zeotutorial build <chapter-manifest>
zeotutorial check <run-directory>
zeotutorial export <run-directory> --target profrod
```

Its canonical chapter manifest owns objective IDs, tasks, assessment oracles,
fixtures, solution separation, practical-unit order, expected time, reset policy,
runtime requirements and educator evidence. Its release manifest pins source
commit, ZeoCore version/commit, Jupytext version, notebook executor version,
Pandoc version, artifact hashes and each gate result.

Reuse QuackTutorial's typed bundle, evidence lineage, staged artifacts, brand
adapter, doctor and JSON-output ideas. Replace its heuristic objectives, SEO-led
publish verdict, silent notebook fallback, permissive generated Makefile,
slug-mutable runs and direct live export. Historical marker, Google Drive and
image machinery stays archived until a separately demonstrated need earns it.

## Explicit exclusions

This issue does not implement:

- Sovereign Agent chapter prose, exercises, graders, solutions or educator
  rubrics;
- a second book website or any renderer competing with `profrod-site`;
- SEO scoring, LLM drafting, transcript-to-lesson generation or image creation;
- Google Drive upload, hosted notebooks or classroom account management;
- operating-system sandboxing, network syscall isolation or arbitrary untrusted
  code execution;
- automatic overwrite of canonical Markdown from an IPYNB, HTML or DOCX;
- proof that a student learned from a notebook merely because supplied cells ran;
- a runtime dependency from Sovereign Agent to ZeoCore or ZeoTutorial.

## Definition of done

ZeoCore exposes documented, typed, backward-compatible receipt APIs for
Jupytext and Pandoc; strict batches cannot report incomplete required releases
as success; notebook execution occurs in a fresh kernel and fails visibly on
every named failure path; the reference consumer produces an independently
checked release receipt; `make verify` passes; and the docs state the exact
limits around semantic parity, visual review, secrets, process isolation and
network isolation.

At that point the ZeoTutorial team can implement the consumer without private
imports or another converter. The issue is not done merely because classes or
entry points exist: the complete canonical-Markdown-to-receipt data flow must
run against the checked-in fixture and the adversarial cases above.

## Source record

- [ZeoCore Jupytext converter](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/converter.py)
- [ZeoCore Jupytext models](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/jupytext/models.py)
- [ZeoCore Pandoc integration](https://github.com/profrodai/zeocore/tree/514a60b2b6bf10e9137e174a3290d2e4000c1147/src/zeo_core/integrations/pandoc)
- [ZeoCore integration environments](https://github.com/profrodai/zeocore/blob/514a60b2b6bf10e9137e174a3290d2e4000c1147/docs/integrations/environments.md)
- [Jupytext documentation](https://jupytext.readthedocs.io/)
- [nbclient documentation](https://nbclient.readthedocs.io/)
- [Pandoc manual](https://pandoc.org/MANUAL.html)
