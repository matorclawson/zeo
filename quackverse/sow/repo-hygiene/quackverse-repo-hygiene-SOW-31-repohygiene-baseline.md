---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 20
n: 31
predecessor: quackverse-repo-hygiene-SOW-30-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev20.md
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 19
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: dd74a1d
last_head_work_repo: ceaab1a4
ledger:
  - claim: integrations-top-level-e501-four-rows
    state: SHIPPED
    commit: ceaab1a4
    check: ".venv/bin/python /tmp/rh-setdiff-v1.py /tmp/rh-ruff-after-google.json /tmp/rh-ruff-after-top.json -> EXACTLY 2 changed (file,rule) pairs: config.py 2->0, loader.py 3->1 (the DOCSTRING row survives as a deferred class). Grand total 2627->2623 = -4. Pre-write gate ast.unparse equality per file; both seam forms (f-then-plain and plain-then-f) fold to identical JoinedStr and unparse equality is what proves the seam space survived. Directive probe clean (rc=1) across all four _top/core files BEFORE the edit. ruff format: 2 files left unchanged."
  - claim: session-total-twenty-seven-rows-five-commits-reconciled-three-ways
    state: FINDING
    commit: ceaab1a4
    check: ".venv/bin/python /tmp/rh-subarea-v1.py /tmp/rh-ruff-after-top.json -> integrations total 110. Session-3 enumerated 137. 137-110 = 27 = exactly the rows shipped (db9e61bb 18, bb090595 2, b001ee20 1, fa818ed5 2, ceaab1a4 4). Independently: grand totals 2650->2623 = -27. Independently: per-commit set-diffs sum to 27. THREE instruments, built for different purposes, agree."
  - claim: item-3-is-the-unlock-for-eighty-seven-percent-of-what-remains
    state: FINDING
    commit: ceaab1a4
    check: "rh-subarea-v1.py on the live baseline -> pandoc 50 + llms 46 = 96 of 110 remaining integrations rows, BOTH blocked behind the RULING-2 deletion (queue item 3). Unblocked today: F-a 10 banner rows + 4 DOCSTRING rows = 14. Sequencing fact for Master: item 3 unlocks 87% of the remaining mass; items 1's tail is 14 rows."
---
# SOW - Repo Hygiene Baseline (Rev 20 - HANDOVER: queue item 1's code complete, 27 rows, 5 commits)
**Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** SHIPPED · **Lifecycle:** HANDOVER · **Supersedes:** Rev 19
> Chosen stop at a boundary, second time this stream has chosen it and for the same reason. Everything left in item 1 is either a DEFERRED CLASS whose proof is designed but unbuilt, or a config commit needing a `pyproject.toml` read. Items 2-4 are substantial. A fresh Claude resumes with nothing to reconstruct.
## A. What shipped (session 4 total)
| commit | rows | proof |
|---|---|---|
| `db9e61bb` | 18 | AST unparse equality (github string/fstring) |
| `bb090595` | 2 | tokenize comment-prose equality (github comments) |
| `b001ee20` | 1 | AST unparse equality (google fstring) |
| `fa818ed5` | 2 | tokenize comment-prose equality (google comments) |
| `ceaab1a4` | 4 | AST unparse equality (_top string/fstring) |
**27 rows. 137 -> 110.** Session 3 shipped zero lint fixes and said so honestly; that line is retired by shipping, not by reframing.
## B. QUEUE ITEM 1 TAIL - 14 rows, two kinds
**F-a config bundle, now 10 banner rows** (all `# exports:` at `:6`, 100-188c): github `__init__`, `operations/__init__`, `operations/pull_requests`, `operations/repositories`; google `config.py`, `drive/protocols.py`, `mail/operations/email.py`, `mail/protocols.py`; core `__init__.py`, `protocols.py`. **Open question, MINE to answer from bytes, not to guess:** are these INSIDE F-a's 16 per-file-ignores or ADDITIVE? Read `pyproject.toml`. Config commit, separate from code.
**DOCSTRING batch, now 4 rows:** `drive/operations/upload.py:72`, `mail/operations/email.py:157`, `mail/operations/email.py:318`, `loader.py:71`.
## C. THE DOCSTRING PROOF - designed, five readers probed CLEAN, deliberately unbuilt
**Do not force the github proof onto these. It will REFUSE, and it is RIGHT to.** A docstring is ONE triple-quoted expression, not implicit concatenation: reflowing prose CHANGES the constant, so `ast.unparse(old) != ast.unparse(new)` **by design**. `__doc__` is a live runtime object - you would be editing a VALUE, not a LAYOUT.
**The design:** (1) AST-divergence EXPECTED but **bounded to the target `Expr(Constant(str))` node only** - walk both trees, assert every other node identical; (2) real gate = **normalized-prose equality** on that docstring, whitespace-collapsed words byte-identical; (3) **preserve Google-style section structure.**
**All five readers probed, all clean:** doctest (`>>>`/doctest, rc=1 none) · directive (`# type: ignore` x2 live in `mail/service.py`, holds none of my rows) · **render** (`sphinx|napoleon|autodoc|mkdocs` on `pyproject.toml`/`docs/`/`Makefile` -> rc=1 NONE, and NOT vacuously: `docs/` EXISTS and is populated - hand-written markdown, not a generated API build) · **CLI-help** (`argparse|click|__doc__` -> rc=1 none) · linter (the set-diff itself). **Consequence: the reflow is prose-only.** Section-structure stays a DESIGN REQUIREMENT, not a hard docs-build gate.
> **THE SPECIMEN, captured for the design (RH4-REGION-29):** `loader.py:71` is an `Args:` entry - `strict: If True, fails if a requested integration is missing OR fails initialization.` at indent 8, siblings above and below at the same indent. **A reflow MUST continue at indent 12** (deeper than the param name) or a Google-style parser reads the continuation as a NEW PARAMETER. Cosmetic today (render probe clean); this is exactly the case the section-structure requirement exists for. Test the design against this row first.
## D. Rules and lessons carried (full set for a fresh Claude)
- **The loop is FIVE steps:** classify (v3) -> **directive-probe** -> region-read -> edit-with-proof -> set-diff+commit. **SIX only when the classifier returns DOCSTRING** (insert render-probe). Name the trigger: a probe run by habit is the ceremony that makes people skip the ones that matter.
- **Never split a directive comment.** `# noqa`/`# type: ignore`/`# pragma: no cover`/`# fmt: off` are read by TOOLS; prose-equality HOLDS while the effect DIES. `# noqa` it, shorten prose AFTER the directive, or route the row.
- **Two proofs, two scopes.** AST identity proves inertness to the INTERPRETER. Comments/docstrings are read by the TOOLCHAIN. Do not answer a toolchain question with an interpreter proof.
- **Before ANY push on a shared trunk: `git log --oneline @{u}..HEAD`.** Anything not yours -> STOP and report. (Master ruled this fleet-binding this session, from my breach: I carried guide-sweep's `ddb9cc9` because explicit-path `git add` scopes THE COMMIT, not THE PUSH.) **Run it where you EXPECT it clean too** - a rule applied only where you expect trouble is not a gate.
- **Derive `last_head_*` BY COMMAND at write time, never type it.** Freshness is a property of the MOMENT YOU CITE a read, not of the read. This rev's own SHAs were `git fetch` + `rev-parse` + `sed`-substituted. It caught real drift twice: the trunk moved 77e59a0->06a0edf between my Rev-19 write and push, and fe319d1->55f664d by the push after.
- **The object count is ground.** 10 objects for a 1-file-at-depth-3 commit convicted the foreign commit; 5 objects for the same shape acquitted the next push. The tell works both directions.
- **Line numbers shift - re-derive, never infer.** Confirmed 4x (github 127->129, 97->101; google 317->318 by my own split; the `_top` residue re-tally).
- **Anchor every block.** RH4-EDIT-22 was pasted from `sovereignagents-seam-2` on `feat/seam-2-brand-token-data`; the `cd` anchor landed it in quackverse. Unanchored, it would have run `ruff format` and a WRITE against a foreign stream's worktree.
- **My arithmetic is the weakest instrument I carry.** 3 wrong `wc -l` predictions this session (service 459/462, api 222/220, loader 157/154), 0 wrong set-diffs. The mechanical proof held every time my mental math did not. **"Obviously" is where all of them lived.**
## E. Instruments (ALL /tmp, VOLATILE, re-derive if gone)
`rh-classify-v3.py <json> <area>` - **ONLY v3.** v1/v2 are DEFECTIVE (hardcoded json path; a parameterized instrument with an unparameterized dependency is still a rigged instrument). v3 gates STALE-JSON -> exit 2.
`rh-setdiff-v1.py <before.json> <after.json>` - (file,rule) keyed, WHOLE gate scope. This is what proves zero perturbation in files you never opened.
`rh-subarea-v1.py <json>` - E501 by sub-area under `integrations/`, derives `_top`/`core` from paths.
`rh-fm-check.py <sow.md>` - frontmatter keystone gate; §5's mandated self-lint is unreachable from the sows repo, this is the fallback. Seed offered to DOCS-SORT.
`rh-junit.py` + `rh-r2-before.xml` - 340-test baseline (12 error/38 failed/290 passed).
**Current ruff baseline: `/tmp/rh-ruff-after-top.json`.** Gate-shaped run: `.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --output-format json`.
## F. RULING-014 - UNREAD, explicit read-first
`aca5a2e` (+ack `6be4a29`) landed in my drift window after Rev 18. Commit message says landed rulings annotate by append and pointer never by edit, plus a RULING-003 amendment on guide-sweep's forks. Rules on RULING mutation; most likely does not bind SOW work - **but a commit message is a paraphrase and paraphrase is an instrument.** Read `ruling/RULING-014-*.md` before authoring Rev 21.
## G. Channel audit
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** No exceptions. Revs 18 `77e59a0` · 19 `55f664d` · 20 (this).
## H. Resume pointer (ONE LINE)
chore/repo-hygiene at ceaab1a4 clean, 14 ahead of main d60cafbe, **NOT PUSHED - Master's clearance named fa818ed5 specifically and a clearance is for a SHA not a vibe; request clearance for ceaab1a4**; session shipped 27 rows in 5 commits (137->110 integrations, reconciled 3 ways); **NEXT = (a) F-a config 10 banner rows - read `pyproject.toml` for inside-vs-additive, do not guess; (b) 4 DOCSTRING rows - build the §C design fresh, test against the `loader.py:71` Args-entry specimen first, do NOT force the AST proof; (c) item 2 mypy A = `Makefile:219` -> `$(PYTHON) -m mypy -p quack_core`, Master OWNS the tests/examples narrowing, + ONE capped D recon; (d) item 3 RULING-2 deletion (10 gate-visible + ~6 invisible: md_to_docx 98/107/302-306/457/458/467, utils 400) -> gate-widening recon (fire-proof + FP-audit, or file the gap; NEVER force a pattern) - THIS UNLOCKS pandoc 50 + llms 46 = 87% of the remaining mass; (e) item 4 drift repair `_ops`->`operations` + `quack_core.core.fs.service`, one cause per commit, then RE-ENUMERATE for Master to charter pandoc-test-repair**; the loop is 5 steps (6 for docstrings); v3 ONLY; `git log --oneline @{u}..HEAD` before every push; derive last_head by command; READ ruling/RULING-014 FIRST.
