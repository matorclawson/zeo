---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 16
n: 27
predecessor: quackverse-repo-hygiene-SOW-26-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev16.md
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 15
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
last_head_sow_repo: 11ce0cb
last_head_work_repo: fbdce125
ledger:
  - claim: both-forks-are-already-on-origin-nothing-is-pending-a-push
    state: FINDING
    commit: 11ce0cb
    check: "cd sow_worktree && git merge-base --is-ancestor 98cb904 origin/main -> exit 0 (Rev 9, the mypy fork, YES-REV9-ON-ORIGIN); git merge-base --is-ancestor 11ce0cb origin/main -> exit 0 (Rev 15, the deletion fork, YES-REV15-ON-ORIGIN). Both readable at origin NOW. Master parked both forks pending a push that had already happened (Rev 15 pushed at RH3-SOW15-02, 6614627..11ce0cb, tripwire YES; Rev 9 pushed before this session). Block RH3-FORK-01."
  - claim: fork-brief-authored-from-rev9-bytes-not-from-handoff-paraphrase
    state: FINDING
    commit: 98cb904
    check: "sed -n '1,40p' + grep -A30 on quackverse/repo-hygiene/SOW-RepoHygiene-baseline-Rev9.md (78 lines) read at RH3-FORK-01. Recovered detail the session-2 handoff paraphrase omitted: A is a specific Makefile:219 edit, not a posture; D is specifically whether explicit_package_bases/namespace config can resolve path-way past the illegal hyphen dir name; the structural root (a hyphen-named dir can never be a path-way mypy target) was routed to repo-restructure and never ruled. Same handoff already carried one stale claim corrected in Rev 13 — paraphrase is an instrument, the filed bytes are ground."
---
# SOW — Repo Hygiene Baseline (Rev 16 — ESCALATION: fork brief, both open forks stated inline for a single ruling pass)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 15

> Filed at the operator's instruction. Master declined to rule two forks he could not read and asked for the sows trunk to be pushed. **The push already happened** — both forks have been at origin the whole time (proof in the ledger). Rather than restate that fact and wait another round-trip, this rev hands up the DECISION SURFACE: both forks' options stated inline, with their commits, so one read rules both. The requests themselves stay where they were filed (Rev 9 `98cb904`, Rev 15 `11ce0cb`) — this brief does not replace them, it makes them rulable in one pass. Nothing here is new evidence; every option below is quoted or condensed from filed bytes.
>
> Genre note: this is an ESCALATION, not a DECISION-RECORD. Nothing has been decided; recording a decision that does not exist would be the error this chain keeps catching.

## FORK 1 — RULING-2 deletion shape (A vs B) · from Rev 15 `11ce0cb`

**The situation.** `make hygiene-check` greps three mechanisms (`inspect.stack()` | `"pytest" in sys.modules` | `_is_test_environment`) and finds **10 lines / 3 files**. The disease is *production branching on test-shaped inputs*, and two forms are invisible to that grep:
- `md_to_docx.py:302-306` — comment reads *"For test cases with output.docx, always return 2000 bytes"*; code is `if output_path == "output.docx": ... return conversion_time, 2000`. **No detection mechanism at all** — pure value-based fakery.
- `utils.py:400` — `hasattr(file_info, "_mock_name") or str(type(file_info).__name__) == "MagicMock"`. **Production duck-typing the mock object itself.**
- Same class, gate-invisible: `md_to_docx.py:98,107` (`markdown_path == "test.md"` -> `return 1000`), `:457,458,467` (`output_path == "output.docx" and input_path == "input.md"`).

**Option A — literal.** Delete the 10 gate-visible sites. Stage 5 goes GREEN. `:303` and `utils:400` survive untouched. File the invisible class as a finding for a later charter.
- *For:* smallest diff; strictly inside "green the existing structure"; no gate edit.
- *Against:* Stage 5 then certifies a file that still returns a hardcoded 2000 for `output.docx`. The gate reports clean over uncleaned code — a green instrument on a wrong render, which is the failure the gate's own error message names. The next stream that writes `if path == "test.md"` gets a green gate.

**Option B — behavioral (MY LEAN).** Delete all test-fakery in the 3 affected files (the 10 + the ~6 value-based/mock-duck-typing sites) **AND** widen `hygiene-check`'s patterns (Makefile:224) so the gate can see the forms it just cleaned.
- *For:* Stage 5 then means what it claims. The gate stops being structurally blind to the pattern it exists to catch.
- *Against:* larger diff; **edits a gate**, which is Master's, not mine; pattern-widening risks false positives (a legitimate `== "output.docx"` in a path helper) — needs a scoped, reasoned pattern, not a blunt one.

**Why I did not just pick B:** widening a gate changes every stream's definition of done. That is a doctrine edit wearing a Makefile costume.

**Risk update that should inform the choice (Rev 15, `11ce0cb`):** the deletion is SAFER than the SPLIT assumed — **the detection does not even work.** `test_validate_conversion_md_to_docx`, the test the `f_locals` introspection at `:464` hunts by name, is ALREADY FAILING at baseline (`AttributeError: module 'quack_core.integrations.pandoc' has no attribute '_ops'`). It dies at patch time and never builds the `mock_fs` production reaches for. Deleting the props may produce **zero new reds**.

## FORK 2 — mypy scope (A vs D) · from Rev 9 `98cb904`, B and C eliminated by recon

**Eliminated, do not re-litigate:**
- **B (drop stray `quack-core/src/__init__.py`) — FAILED its Chesterton gate.** Content is a 174-byte QV-LLM banner, but: packaging depends on the src tree (`pyproject.toml:121 packages=["src/quack_core"]`, `:118` hatch version path); the banner is on **585 files** so the stray `__init__` is tooling-generated and regenerates; and **`-p quack_core` already resolves WITH the file present (335 errors)** — it was never the blocker. Neither proven-inert nor necessary.
- **C (split invocation) — DEAD.** `mypy quack-core/tests examples/` -> `quack-core is not a valid Python package name`, the identical walk-up abort. `examples/` is not a package (no `__init__`); the tests dir is hyphen-pathed. Unreachable by `-p`, and path-way aborts.

**The root (structural, routed to repo-restructure, never ruled):** ANY path-way mypy target under `quack-core/` walks up to the hyphenated dir name `quack-core`, an illegal Python package name. `explicit_package_bases` fixes this ONLY for `-p` package-mode — which is exactly why `-p quack_core` works.

**Option A — `-p quack_core`, src-only.** `Makefile:219` becomes `$(PYTHON) -m mypy -p quack_core`. mypy runs; 335 real errors become Stage-3 work.
- *For:* the only non-structural option; unblocks Stage 3 now; touches no packaging.
- *Against:* **gate scope NARROWS** — `quack-core/tests` and `examples/` lose mypy coverage entirely. That is a real DoD reduction, which is why Rev 9 refused to apply it unilaterally (SCOPE-REDUCTION-PROHIBITION).

**Option D — mypy config override, full scope, no deletion. UNVERIFIED.** Whether `[[tool.mypy.overrides]]` / namespace + `explicit_package_bases` with an explicit base for the tests dir lets path-way resolve past the hyphen. **Nobody has proven such a config exists.**
- *For:* if it works, D beats A outright — full scope, config-only, no restructure.
- *Against:* may not exist. Costs one recon block to find out.

**Rev 9's recommendation, unchanged and still mine:** (1) **ratify A as the interim** so Stage 3 is unblocked; (2) **authorize ONE recon block for D** — cheap; if it works, adopt D and keep tests+examples covered; if not, A stands and the gap is filed to repo-restructure; (3) **route the structural root** (the hyphen dir name) to repo-restructure either way. 335 mypy fixes stay HELD until ruled — fixing under an unresolved scope is wasted work.

## What is NOT blocked on either fork (next session's first move)
**github E501 = 24 findings, zero collision** with RULING-2's sites (no gate offenders in any `integrations/github/` file), plus google 10 · _top 5 · core 2 = **41 clean findings**. The F-a banner config commit (16 per-file-ignores) is a `pyproject.toml` change touching no deletion target. Master endorsed this as next session's opener via a classifier rerun against `integrations/github/` — same AST-grounded instrument, no new machinery.

## Carried, unchanged
- **Enumeration (RULING-2's deliverable, already delivered in Rev 15):** 340 tests, 12 error / 38 failed / 290 passed, byte-identical twice. **~45 of 50 non-passing = TWO rename drifts** (`_ops`->`operations`; `quack_core.core.fs.service`). `pandoc-test-repair` is mostly drift-repair, not from-scratch authoring — recommend re-scoping.
- **Finding for DOCS-SORT (Master-directed):** `/tmp/rh-fm-check.py` — a ~30-line frontmatter parse-gate that mechanically checks the keystone (required fields, status/lifecycle enums, every SHIPPED/FINDING carries a commit + non-empty check). Written because §5's mandated self-lint gate is **unreachable from the sows repo** (no Makefile, no linter, `9529b0f` unknown here). It caught nothing on Rev 15 but proved the escaped-quote YAML parses. Offered as a seed for the real linter; building it out is DOCS-SORT's charter, not mine.
- `test-pandoc-integration-full.py` hyphen-named, never collected (dead file that looks like coverage) · `[tool.black]` at `pyproject.toml:105` in a ruff-formatted repo · Stage-8 blocker: `QuackToolLifecycleMixin` name absent from a module that resolves · chain filename is legacy-schema (`-RevN`) · sow-authoring skill staleness closed by DOCS-SORT SOW-61.

## Channel audit
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** Revs 12 (`b9195bc`), 13 (`9d8dc46`), 14 (`4542bd1`), 15 (`11ce0cb`), 16 (this). No exceptions. The two push clearances were granted by the operator in-session and are recorded in Rev 13's ledger rather than left in chat.

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125 clean+pushed, main d60cafbe pushed; BOTH forks are ON ORIGIN and rulable now (Rev 9 `98cb904` mypy A-vs-D, Rev 15 `11ce0cb` deletion A-vs-B) — nothing is pending a push, this rev states both option-sets inline for one ruling pass; my leans: deletion **B** (delete all fakery + widen hygiene-check patterns, gate edit is Master's) and mypy **ratify A interim + authorize one D recon + route the hyphen-dir root to repo-restructure**; 335 mypy HELD, pandoc/llms E501 HELD behind RULING-2 sequencing; NOT blocked and next session's opener = github E501 24 (classifier rerun against integrations/github/, then google 10 + _top 5 + core 2 = 41 clean); enumeration delivered (340 tests, ~45 of 50 non-passing = two rename drifts, pandoc-test-repair is drift-repair); STOP ruled by Master at this boundary — recon complete, instrument validated, chain durable; last_head_work_repo fbdce125 last_head_sow_repo 11ce0cb.
