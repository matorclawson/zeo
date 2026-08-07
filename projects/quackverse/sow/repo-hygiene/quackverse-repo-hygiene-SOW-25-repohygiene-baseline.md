---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 14
n: 25
predecessor: quackverse-repo-hygiene-SOW-24-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev14.md
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 13
status: RULING-REQUESTED
resolved_by: "ruling: RULING-111"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 9d8dc46
last_head_work_repo: fbdce125
ledger:
  - claim: ruling2-sites-are-frame-introspecting-not-merely-test-detecting
    state: FINDING
    commit: fbdce125
    check: "make hygiene-check (the gate itself, PKG_SRC=quack-core/src/quack_core) -> exit 1, names 10 offender lines / 3 files. Bytes read at md_to_docx.py:460-490: production does frame.frame.f_locals -> locals_dict['mock_fs'] -> mock_fs.get_file_info.return_value.size == 5 -> returns the hardcoded string 'Conversion ratio (0.05) is less than the minimum threshold (0.10)'. Paired test test_md_to_docx.py:150-175 has its real assertion COMMENTED OUT at :170 ('# # assert not errors # Validation logic on mocks is brittle') and asserts only truthiness at :175. Block RH3-R2-01/02."
  - claim: hygiene-offender-count-is-10-not-6
    state: FINDING
    commit: fbdce125
    check: "make hygiene-check enumerates 10 lines: md_to_docx.py:95,182,293,464,510,554 + operations/utils.py:424 + llms/clients/anthropic.py:67,70,78. Rev 11 recorded '6 sites'. Live gate read supersedes the remembered count."
  - claim: test-detection-is-contained-to-pandoc-plus-anthropic
    state: FINDING
    commit: fbdce125
    check: "grep -rEn 'inspect\\.stack\\(\\)|pytest in sys.modules|_is_test_environment|f_locals' quack-core/src/quack_core/ minus the known sites -> EMPTY. The pattern does not exist elsewhere in PKG_SRC. Scoped, not systemic."
  - claim: ruling2-collides-with-e501-in-pandoc-and-llms
    state: FINDING
    commit: fbdce125
    check: "Classifier RH3-PANDOC-02 (50/50 pandoc E501 rows, AST-grounded) vs gate offender list: md_to_docx.py:506,512 are the comments explaining :510's detection; md_to_docx.py:480 (a STRING E501 row queued for wrapping) IS the hardcoded fake return value. Wrapping lines RULING-2 deletes is churn that corrupts the later diff."
---
# SOW — Repo Hygiene Baseline (Rev 14 — ESCALATION: RULING-2 is not hygiene, it is a hollow test suite; SPLIT RECOMMENDED)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 13

> Authored against CLAUDE.md Rev 13. Pandoc E501 recon completed and classified; execution HELD one block short of the first edit because the bytes said RULING-2 must go first, and RULING-2 turned out to be a bigger animal than "6 hygiene sites".

## Corrections owed (append-don't-revert; Revs 12-13 stay as filed)
- **`schema_rev` on Rev 12 and Rev 13 reads `12`; correct value is `13`.** Canonical CLAUDE.md is Rev 13 (2026-07-14) — it was in my boot context and I misread it, then asserted "canonical is Rev 12" in two filed SOWs. Caught by docs-sort SOW-61 (`50df663`) passing on the shared trunk, which records the skill synced Rev 11->13 and the Rev-13 field set standing. Not edited in place; corrected forward here. Both revs were authored against Rev 13 doctrine in substance.
- **My stale-skill FINDING (Rev 12/13) was already closed** by DOCS-SORT SOW-61 hours earlier; mine was the fourth sighting, not a new find.
- **Rev 11's "hygiene-check FAIL (6 sites)" is superseded: the live gate names 10.** A count carried in prose drifts; the gate is the ground.

## The finding: these are not lenient fallbacks, they are a closed loop

`validate_docx_conversion` (md_to_docx.py:460ff) walks `inspect.stack()`, finds the frame named `test_validate_conversion_md_to_docx`, reads that frame's `f_locals`, pulls the `mock_fs` object out of the test's own namespace, inspects `mock_fs.get_file_info.return_value.size`, and — if it is 5 — returns the literal string the test wants to see. `md_to_docx.py:88` does the same by test NAME plus argument value (`markdown_path == "test.md"`). `:510` skips the output-existence check outright under pytest. `utils.py:424` suppresses a `QuackIntegrationError` under pytest. `anthropic.py:67-78` skips the dependency check when pytest is loaded or the module is a MagicMock.

The paired test is hollow by construction: `test_md_to_docx.py:170` carries its real assertion **commented out** — `# # assert not errors  # Validation logic on mocks is brittle` — and :175 asserts bare truthiness, which the hardcoded string satisfies. **The test does not test the function; it tests that the function can find the test.** This is the circular-test failure (section 6) with production as the accomplice: the system blesses its own output, and the gate is green.

Contained, at least: the pattern appears NOWHERE else in `PKG_SRC` (probe [3] above). Ten lines, three files.

## Why this is a SPLIT, not my scope to absorb

My DoD is "`make verify` green from a fresh checkout — greening the EXISTING structure, not restructuring." Deleting the 10 sites is ~30 minutes and makes Stage 5 green. But the props are load-bearing for the tests above them: pull them and pandoc's tests likely go red, because there is no real assertion underneath to catch anything. **Repairing that means WRITING the tests that were never written** — real assertions against real behavior, for an unknown fraction of pandoc's suite. That is authoring, not greening, and the scope-reduction prohibition (section 7) says I neither quietly ship the half-measure (delete detection, let tests red, call Stage 5 green) nor silently expand into test-authoring. Master rules.

**SPLIT RECOMMENDED — proposed cut-line:**
- **RH-scope (mine, now):** delete the 10 detection sites; run the suite; enumerate EXACTLY which tests fail and why; file that enumeration. No test rewriting. Deliverable: Stage 5 green + a byte-grounded list of the hollow tests exposed.
- **New-scope (chartered separately):** repair/author the exposed tests. Needs someone who owns pandoc's intended behavior — the assertions have to encode what conversion validation SHOULD do, which is a design question, not a hygiene one.

**Sequencing request:** RULING-2's deletions BEFORE pandoc/llms E501, because they collide (below). Reverse order wastes work and dirties the diff.

## The collision (why E501 is HELD one block short of its first edit)
Pandoc E501 recon is COMPLETE: 50/50 rows classified AST-grounded — **FSTRING 32 · DOCSTRING 6 · COMMENT 6 · BANNER-Fa 4 · STRING 2**. Ready to execute. But:
- `md_to_docx.py:506,512` (COMMENT rows) are the comments *explaining* :510's detection — RULING-2 deletes that region.
- `md_to_docx.py:480` (STRING row) **is the hardcoded fake return value itself.** I came one block from line-wrapping a lie into tidier bytes.
- `html_to_md.py:404,407` describe test-environment assumptions; no gate offender in that file (prose about a pattern living elsewhere) — lower risk, same theme.
- `anthropic.py` sits in the llms batch (46 rows), so the collision spans two of my four planned commits.

Holding 4 lines and shipping 46 was my fallback; the better move is RULING-2 first. Master's call.

## Also recorded, not acted on (circle of control)
- **`test-pandoc-integration-full.py` is hyphen-named** — `pytest.ini`'s `python_files = ["test_*.py"]` will never collect it. A dead file that looks like coverage.
- **`test_md_to_docx.py:165` patches `...pandoc._ops.utils.validate_docx_structure`** — an `_ops` path, while the live tree has `operations/`. If that target does not exist, the patch is a no-op and `mock_validate_docx` is furniture. Unverified; recon when RULING-2 lands.
- `[tool.black]` at pyproject.toml:105 in a ruff-formatted repo (two formatters, agree at 88 today).
- Stage-8 blocker root: `ImportError: cannot import name 'QuackToolLifecycleMixin'` — module resolves, file reads, the NAME is absent. Symbol missing/renamed inside lifecycle.py.
- Chain filename is legacy-schema (`-RevN` suffix); Master rules whether/when to rename.
- Self-lint gate unreachable from the sows repo (no Makefile/linter here; `9529b0f` unknown). Manual checklist run instead.

## OPEN (do not re-escalate)
- **mypy scope fork (Rev 9).** A (src-only) vs unverified D. 335 errors HELD. Master unblocked — Rev 9 is on origin at `98cb904`.
- **F-c:** QV-LLM stamper should emit <=88 or own its noqa.

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125 clean and PUSHED (origin/chore/repo-hygiene); RULING-REQUESTED on RULING-2 = SPLIT RECOMMENDED (delete 10 detection sites + enumerate exposed hollow tests = mine; repair/author those tests = new charter) AND sequencing RULING-2 before pandoc/llms E501 (they collide: md_to_docx 480/506/512, anthropic in llms batch); pandoc E501 recon COMPLETE and banked (50 rows: FSTRING 32 DOCSTRING 6 COMMENT 6 BANNER-Fa 4 STRING 2), instrument gate-calibrated, executes the moment sequencing is ruled; hygiene offenders are 10 not 6; test-detection contained to pandoc+anthropic, nowhere else in PKG_SRC; mypy fork OPEN; schema_rev on Revs 12-13 reads 12 should be 13, corrected forward; last_head_work_repo fbdce125 last_head_sow_repo 9d8dc46.
