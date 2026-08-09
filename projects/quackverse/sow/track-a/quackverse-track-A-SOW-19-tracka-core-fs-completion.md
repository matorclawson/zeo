---
sow: quackverse-track-A
project: quackverse
corpus: org
rev: 19
n: 19
predecessor: quackverse-track-A-SOW-18-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev19.md
schema_rev: 12
created: 2026-07-09
updated: 2026-07-12
supersedes: 18
status: RULING-REQUESTED
resolved_by: "ruling: RULING-070"   # §2 CLOSED moot-superseded-by-events; merged 33126122, closeout 2646c6c6. Written by GOVERNANCE Master per RULING-020 §7 (Master writes for dormant streams) and RULING-214 §2. 2026-08-07
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: 012eea55
issue_first: true
ledger:
  - claim: typedebt-cleanup-committed-NOT-diff-clean
    state: FINDING
    commit: 012eea55
    check: "Commit landed (10 files, mypy -p quack_core.core.fs == 0). BUT the post-commit DIFF-CLEAN parity FAILED: set-difference (comm -23 committed-vs-base ruff findings, identical 41-file fileset) shows 18 NEW ruff violations introduced by this commit. Net ruff was -13 (removed 31, added 18) — the COUNT hid the 18; the SET-DIFF is the real gate. Master's R-A authorization was conditional on parity holding; it did not. Commit is real work but does NOT meet the DIFF-CLEAN bar it was authorized under. Push HELD."
  - claim: ruff-config-selects-ANN-and-E501
    state: FINDING
    commit: 012eea55
    check: "Root config /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs/pyproject.toml [tool.ruff.lint] select = [E,W,F,I,C,B,UP,N,ANN,S,A], line-length 88. Confirmed via structured tomllib read + ruff --show-settings (authoritative). ANN401 and E501 ARE enforced — the 18 are real gate violations, not phantom. (The quack-core/pyproject.toml has NO [tool.ruff]; ruff walks up to the root config — my earlier 'no config' read looked at the wrong file.)"
  - claim: diff-clean-parity-instrument-corrected
    state: FINDING
    commit: 012eea55
    check: "First parity attempt (18d) gave a false 369-vs-42 by comparing different filesets (git archive extraction scope bug). Corrected (18d2/18d3) via same-fileset A/A: checkout base copies of my 10 files → ruff → restore, comm on --output-format=concise sorted findings. Tree restored clean, HEAD unchanged (012eea55). The set-diff is the trustworthy instrument."
---
# SOW — Track A: core/fs Completion (Rev 19 — ESCALATION: DIFF-CLEAN parity FAILED on the ratified commit; Master ruling requested)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-12 · **Status:** `RULING-REQUESTED` (Master-ratified commit 012eea55 is NOT DIFF-CLEAN; push HELD; recovery is Master's to direct, not mine to self-author — filed per §CHANNEL-DISCIPLINE)

> **Authored against `schema_rev: 12`.** The sow-authoring skill still teaches Rev 11 (its own §13 staleness — routed to DOCS-SORT, not mine).

## A. What happened (plainly, including my miss)
R-A authorized the commit conditional on a post-commit ruff-parity proof. I committed `012eea55` (10 files, core/fs mypy 38→0, the three ratify hinges green — scope, mypy Success, directionality KEPT). Then I ran the parity proof. **It failed.** The commit introduced **18 new ruff violations** (verified by set-difference on an identical fileset, not by count — the count was net −13 and would have masked this). Master's own words: "if that parity holds, the DIFF-CLEAN claim is byte-sealed." It did not hold. So `012eea55` is landed but does **not** meet the DIFF-CLEAN bar it was authorized under.

**My miss, named:** I treated the net-negative ruff count as good enough to proceed toward push, when the gate is *zero NEW*, which only the set-difference proves. I should have run the set-diff before, not after, treating the commit as sealed. (Second instrument-vs-ground lesson this session: a favorable aggregate is not the gate; the specific new-item set is.) I am also correcting a pattern the operator flagged: I have been self-resolving decisions that are Master's. This SOW is me stopping to escalate rather than picking a recovery path solo.

## B. The 18, split by ownership (evidence for the ruling)
Root ruff config selects ANN + E501 (line-length 88) — both enforced.

**Group 1 — 12 mechanical, unambiguously mine (E501 + W292):**
- E501 line-too-long (9): my `dict`→`dict[str, Any]`, `PathLike`→`PathLike[str]`, `pattern=None`→`pattern: str | None = None` widened already-near-88 lines past the limit. Sites: `results.py:25,45`, `plugin.py:37,64`, `protocols.py:37`, `service/full_class.py:61`, `service/standalone.py:76`, `service/structured_data.py:46,84`.
- W292 no-newline-at-eof (3): `__init__.py:79`, `protocols.py:37`, `service/full_class.py:100` (files I edited that lack trailing newlines; my edit shifted the last-line coordinate).

**Group 2 — 4 pydantic ANN401, a CORRECT non-`Any` fix exists:**
- `results.py:57,110,144,157` — `_info: Any` on `@field_serializer` methods. The correct type is `pydantic.FieldSerializationInfo` (confirmed importable), which satisfies BOTH mypy and ruff-ANN401. Not a policy call — the right type. But I am NOT applying it unasked; see the ruling request.

**Group 3 — 2 `__getattr__` ANN401, the genuine policy question:**
- `__init__.py:71`, `service/__init__.py:59` — `def __getattr__(name: str) -> Any:`. Module `__getattr__` returning `Any` is idiomatic and correct; ANN401 flags it anyway. Resolution options: scoped `# noqa: ANN401`, or a `per-file-ignores` entry in the root ruff config for these `__init__.py` files. Both are linter-policy touches — Track-C/Master territory, not mine to pick.

> **NOTE (unproven, so NOT claimed):** I tried to establish whether the base code already had a latent mypy-vs-ANN401 conflict (bare `_info` fails mypy; `_info: Any` fails ruff). My base-state grep (`git show fd36bff0:results.py`) returned empty twice — I could not prove it, so I do not assert it. If it matters to the ruling, it needs a clean base read.

## C. ▶ RULINGS REQUESTED (all Master's — I hold on every one)
**R-19a · The mechanical 12 (E501/W292).** These are mine and fixable, but HOW is Master's call: (i) `ruff --fix` + `ruff format` scoped to my 8 files only, or (ii) hand-wrapped via an anchored count-checked script (no formatter). (i) is what the tooling is for but brushes the format-check/Track-C surface; (ii) avoids the formatter but I choose the wraps. **I have applied NEITHER.**

**R-19b · The 4 pydantic ANN401.** Confirm the `FieldSerializationInfo` fix (correct type, clears both gates) — or prefer a different resolution. I have NOT applied it.

**R-19c · The 2 `__getattr__` ANN401.** Scoped `# noqa: ANN401`, or a root-config `per-file-ignores` for the doctrine-enforcement `__init__.py` `__getattr__`s? This is repo-linter policy — your call.

**R-19d · How to land the clean commit.** `012eea55` is Master-ratified. Once fixes land, the clean commit is either `git commit --amend` (rewrites the ratified SHA) or a separate fixup commit on top. Rewriting a SHA you ratified is your decision, not mine.

## D. State right now (nothing mutated pending your ruling)
- `012eea55` committed, unpushed. Working tree CLEAN (all parity checkout-dances restored; `git status --short` empty; HEAD 012eea55).
- Push HELD — not DIFF-CLEAN, so R-A's condition is unmet. I also still hold R-B (the `feat/7-quacktools-descriptions` upstream misconfig) — the explicit `git push -u origin feat/core-fs-completion` you cleared fixes it, but I do not push until DIFF-CLEAN is restored and you say go.
- SERVICE-CONTRACT.md and the R-1 re-declaration are NOT started — they wait behind a clean commit.

## Resume pointer
Boot §1: worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD **012eea55** (committed, unpushed, tree clean). The type-debt commit is mypy-clean but NOT diff-clean (18 new ruff: 12 mechanical + 4 pydantic-ANN401-fixable + 2 __getattr__-ANN401-policy). Do NOT amend, fix, or push until Master rules R-19a–d. Ruff config is at the WORKTREE ROOT pyproject ([tool.ruff.lint], selects ANN+E501, line-length 88), not quack-core's. last_head_sow_repo pending (this SOW's own commit). last_head_work_repo 012eea55. Do NOT run ruff format on the tree (Track-C/baseline territory); any formatter use is scoped-to-my-files and only on R-19a ruling.
