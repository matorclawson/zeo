---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 15
n: 26
predecessor: quackverse-repo-hygiene-SOW-25-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev15.md
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 14
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 4542bd1
last_head_work_repo: fbdce125
ledger:
  - claim: hygiene-gate-is-narrower-than-the-disease
    state: FINDING
    commit: fbdce125
    check: "The gate greps 3 mechanisms (inspect.stack() | 'pytest' in sys.modules | _is_test_environment) = 10 lines. Two production sites fake test behavior with NO gate-visible mechanism: md_to_docx.py:302-306 ('# For test cases with output.docx, always return 2000 bytes'; if output_path == 'output.docx': return conversion_time, 2000) and utils.py:400 (hasattr(file_info, '_mock_name') or type(file_info).__name__ == 'MagicMock'). Deleting the gate's 10 turns Stage 5 GREEN while both survive. Blocks RH3-R2-07/08."
  - claim: the-50-non-passing-tests-are-two-rename-drifts
    state: FINDING
    commit: fbdce125
    check: "Cause-grouped from junit xml (340 tests, 12 error / 38 failed / 290 passed, reproduced byte-identically twice): 28 failures + 2 ImportErrors = AttributeError module 'quack_core.integrations.pandoc' has no attribute '_ops' (rename drift _ops->operations); 12 errors + 3 failures = AttributeError on module 'quack_core.core.fs.service' (second drift, llms fixture); remainder 2 pydantic PandocConfig validation + 3 assorted. ~45 of 50 are TWO renames, not 50 broken tests."
  - claim: the-detection-does-not-even-work
    state: FINDING
    commit: fbdce125
    check: "test_validate_conversion_md_to_docx — the test the frame-introspection at md_to_docx.py:464 hunts by name — is ALREADY FAILING at baseline. junit xml: <failure message=\"AttributeError: module 'quack_core.integrations.pandoc' has no attribute '_ops'\">. The test dies at patch time (test_md_to_docx.py:165 patches ...pandoc._ops.utils.validate_docx_structure, a path that does not exist) and never builds the mock production reaches for. Dead machinery beside an already-red test."
  - claim: junit-manifest-instrument-validated
    state: FINDING
    commit: fbdce125
    check: "/tmp/rh-junit.py parses junit xml to per-id verdicts; totals (340 / 12 error / 38 failed / 290 passed) match pytest's own summary line exactly = A/A agreement on two independent readings. Supersedes my earlier grep manifest which miscounted errors 14-vs-12 (swallowed captured ERROR-level log lines) and omitted all 290 passes (-q never prints PASSED). Transition-diff mode ready for the post-deletion run."
---
# SOW — Repo Hygiene Baseline (Rev 15 — ESCALATION: the gate is narrower than the disease; what does RULING-2 mean?)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 14

> Master ruled the SPLIT and the sequencing (RULING-2 deletions first, no test authoring, enumerate what breaks). Executing that ruling's FIRST step — baseline before deletion — produced three facts that change what the deletion means. Filing before the first edit, per recon-before-build.

## THE FORK (one sentence): does RULING-2 mean "make the grep green" or "remove test-fakery from production"?

The gate greps three mechanisms and finds 10 lines. The disease is **production branching on test-shaped inputs**, and it has forms the gate cannot see:

| form | sites | gate sees |
|---|---|---|
| `inspect.stack()` walks | md_to_docx 95, 182, 293, 464, 554 | YES |
| `"pytest" in sys.modules` | md_to_docx 510, utils 424 | YES |
| `_is_test_environment` | anthropic 67, 70, 78 | YES |
| **value-based** (`== "test.md"` -> `return 1000`; `== "output.docx"` -> `return 2000`) | md_to_docx 98, 107, **303**, 457, 458, 467 | **:303 NO** |
| **mock duck-typing** (`hasattr(file_info, "_mock_name")`, `type().__name__ == "MagicMock"`) | **utils 400** | **NO** |

`md_to_docx.py:302-306` is the clearest instance — it carries its own confession as a comment (*"For test cases with output.docx, always return 2000 bytes"*) and uses no detection mechanism at all. `utils.py:400` duck-types the MagicMock object directly.

**If I delete only the gate's 10, Stage 5 reports GREEN while both survive.** That is a green instrument over a wrong render — the failure the gate's own error message names ("green instrument, wrong render"). I will not ship that silently; nor will I widen the gate's patterns on my own authority (a gate change is Master's).

**RULING REQUESTED — pick one:**
- **(A) Literal:** delete the 10 gate-visible sites; Stage 5 green; file the invisible class as a separate finding for a later charter. Fast, honest about what it does NOT fix, but leaves a gate that certifies a lie.
- **(B) Behavioral (my lean):** delete all test-fakery in the 3 affected files (the 10 + value-based + mock duck-typing, ~6 more sites), AND widen `hygiene-check`'s patterns so the gate can see what it just cleaned. Stage 5 then means what it says. Larger, and the gate edit needs your sign-off.

My lean is **B**, because A leaves `hygiene-check` structurally unable to catch the pattern it exists to catch — and the next stream that adds `if path == "test.md"` gets a green gate. But B edits a gate, so it is yours.

## The deletion is SAFER than the ruling assumed — the detection does not even work

`test_validate_conversion_md_to_docx` — the test the `f_locals` introspection at :464 hunts by name — **is already failing at baseline.** The junit xml gives the reason: `AttributeError: module 'quack_core.integrations.pandoc' has no attribute '_ops'`. `test_md_to_docx.py:165` patches `...pandoc._ops.utils.validate_docx_structure`, a path that no longer exists; the test dies at patch time and never constructs the `mock_fs` that production reaches into. The lie stopped working when someone renamed `_ops` -> `operations`, and nobody removed the lie.

So the props are propping up nothing. Deleting them may produce **zero new reds**. That is a materially different risk profile from "pull the props and watch it fall," and it should inform how you scope `pandoc-test-repair`.

## The enumeration, delivered early (the ruling's deliverable, from the baseline alone)
340 tests (pandoc 112 + llms 228), reproduced byte-identically twice: **12 error / 38 failed / 290 passed.** Cause-grouped:
- **30** (28 failures + 2 ImportErrors): `_ops` rename drift. Whole files: `test_html_to_md` 12/12 named, `test_md_to_docx` 8, `test_converter` 4.
- **15** (12 errors + 3 failures): `quack_core.core.fs.service` attribute drift — the llms fixture patching `quack_core.core.fs.service.get_file_info`. Hits `TestLLMService` identically in **two duplicate files** (`test_llms.py` and `test_service.py`).
- **2**: pydantic `PandocConfig` output-dir validation. **3**: assorted assertions.

**~45 of 50 non-passing tests are TWO rename-drifts.** `pandoc-test-repair` is mostly a drift repair, not the from-scratch authoring the SPLIT anticipated. Recommend re-scoping it accordingly — and note `test_llms.py`/`test_service.py` appear to be duplicate suites of the same class, which is its own finding.

## Instrument correction (mine, caught by A/A)
My first manifest (`grep '^FAILED\|^ERROR'`) reported **14** errors against pytest's **12** — it swallowed captured ERROR-level *log lines* (`quack_core.integrations.pandoc.service`) as if they were test ids — and, because `-q` never prints `PASSED`, it contained **none of the 290 passes**, so a pass->fail transition would have been invisible to it. Replaced with a junit-xml parser (`/tmp/rh-junit.py`) whose totals match pytest's summary exactly. The post-deletion claim will be a **per-id transition diff**, not a count.

## Also recorded
- `test-pandoc-integration-full.py` is hyphen-named; `python_files = ["test_*.py"]` never collects it. Dead file that looks like coverage.
- `[tool.black]` at pyproject.toml:105 in a ruff-formatted repo.
- Stage-8 blocker: `QuackToolLifecycleMixin` name absent from `tools/mixins/lifecycle.py` (module resolves, name does not).
- Pandoc E501 (50 rows classified) stays HELD behind RULING-2 per Master's sequencing; re-run classifier AND gate-shaped ruff after deletion (line numbers shift).

## OPEN (do not re-escalate)
- mypy scope fork (Rev 9): A vs unverified D; 335 HELD. Master unblocked, Rev 9 on origin at `98cb904`.
- F-c: QV-LLM stamper.

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125 clean+pushed; RULING-2 execution HELD one block before first edit on a NEW fork — A (delete the gate's 10, Stage 5 green, invisible fakery survives) vs B (delete all fakery incl. md_to_docx:303 value-based + utils:400 mock-duck-typing, AND widen hygiene-check patterns — my lean, needs Master's gate sign-off); baseline captured and instrument-validated (junit xml, 340 tests, 12 error/38 failed/290 passed, byte-identical twice, /tmp/rh-r2-before.xml + /tmp/rh-junit.py transition-diff ready); enumeration DELIVERED EARLY = ~45 of 50 non-passing are two rename drifts (_ops->operations, core.fs.service), so pandoc-test-repair is mostly drift-repair; the detection does not even work (its target test already fails at patch time on _ops); pandoc E501 50 rows classified and HELD; mypy fork OPEN; last_head_work_repo fbdce125 last_head_sow_repo 4542bd1.
