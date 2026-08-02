---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 18
n: 29
predecessor: quackverse-repo-hygiene-SOW-28-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev18.md
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 17
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 77c98eb
last_head_work_repo: bb090595
ledger:
  - claim: github-e501-string-and-fstring-splits-eighteen-rows
    state: SHIPPED
    commit: db9e61bb
    check: "cd work_worktree && .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --output-format json > /tmp/after.json && .venv/bin/python /tmp/rh-setdiff-v1.py /tmp/rh-ruff-head.json /tmp/after.json -> EXACTLY 4 changed (file,rule) pairs, all under integrations/github/ (auth 1->0, config 1->0, service 12->1, api 6->1), grand total 2650->2632 = -18. Every write gated pre-write on ast.unparse(ast.parse(old)) == ast.unparse(ast.parse(new)) per file: a dropped seam space changes the folded constant and REFUSES the run. ruff format: 4 files left unchanged (wraps format-stable)."
  - claim: github-e501-comment-splits-two-rows
    state: SHIPPED
    commit: bb090595
    check: "set-diff same command shape, 2632->2630, EXACTLY 2 changed pairs (service 1->0, api 1->0). AST unparse is VACUOUS on comments, so the real proof is tokenize-based comment-prose equality (1273 and 909 chars reconstructed byte-identical through the split), fire-proofed standalone first: a split must PASS and a one-char typo must FAIL, both verified before it guarded anything. Plus operator eyes on the 4-line diff."
  - claim: classifier-v2-and-v1-carry-a-stale-json-defect-superseded-by-v3
    state: FINDING
    commit: bb090595
    check: "REPRODUCE: .venv/bin/python /tmp/rh-classify-v3.py /tmp/rh-ruff-head.json quack-core/src/quack_core/integrations/github/ -> exit 2, STALE-JSON, names 10 rows whose live length is <=88 (auth.py:91 live=25c, service.py:140 live=29c ...). v3 fires RED on the known-bad input BEFORE its green is trusted. v2 read a hardcoded /tmp/rh-ruff-head.json while AREA was argv-parameterized; pointed at post-edit bytes it emitted a confident CODE 11 / STRING 6 / FSTRING 3 tally that was nonsense, self-falsifying by printing sub-88 lengths for rows it called E501. v1 has the same latent defect; its 50 agreed only because that session's json happened to be fresh."
  - claim: github-code-is-e501-clean-residue-is-four-banner-rows-routed-to-Fa
    state: FINDING
    commit: bb090595
    check: ".venv/bin/python /tmp/rh-classify-v3.py /tmp/rh-ruff-after-comments.json quack-core/src/quack_core/integrations/github/ -> FRESHNESS-OK, 4 rows, tally BANNER-Fa 4 and nothing else. The 4 are '# exports:' banners at :6 in __init__.py, operations/__init__.py, operations/pull_requests.py, operations/repositories.py (149-164c). Config rows, not code rows: they belong to F-a's pyproject.toml per-file-ignores, where Master's queue already put them. Not scope reduction - nothing dropped, 4 rows moved to a named queued item."
---
# SOW - Repo Hygiene Baseline (Rev 18 - github E501 shipped, 20 of 24; three instruments falsified)
**Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** SHIPPED · **Lifecycle:** SELF-CORRECTION · **Supersedes:** Rev 17
> Queue item 1's github half is done and on the board. Session 3's honest line was zero lint fixes; that line is retired. 20 rows fixed in two commits, each with a proof matched to its class; 4 banner rows routed to F-a. The rev's other half is the correction: three instruments I authored this session were wrong, and every one was caught by something mechanical printing bytes beside my claim - never by my confidence.
## A. What shipped
`db9e61bb` - 18 rows (auth 1, config 1, service 11, api 5) via paren-wrap where the string fits at indent+4 (ZERO seams, pure reformat) and string-split only where paren-wrap still overflowed. Fewer seams by design, not by taste.
`bb090595` - 2 comment rows, split at word boundaries.
**github's CODE is E501-clean.** `CODE 0` was the classifier's finding before any edit: the entire github mass was banner/string/fstring/comment. Every fix was a text-payload split - the class where a dropped space still compiles, still passes format-check, and is silently wrong. That is why the proof, not the care, is what this rev rests on.
## B. Proof design (the part worth inheriting)
- **AST unparse equality, pre-write, per file, all-or-nothing.** Python folds implicitly-concatenated literals at parse time, so a dropped seam space changes the folded constant and diverges the unparse. A mangled heredoc paste therefore fails closed as a NO-OP (anchors stop matching -> REFUSED -- NO FILES WRITTEN), never as a corrupted file.
- **Comments needed a different proof.** `ast.unparse` cannot see comments; an unparse check there passes VACUOUSLY - green while proving nothing, the §14-Rev-9 banned shape. So: tokenize-based comment-prose equality, fire-proofed standalone before use.
- **Duplicate anchors: count-checked replace-all, count asserted.** `api.py:79-81` and `:123-125` are byte-identical blocks; §4's "exactly once" would block the work, but its PURPOSE is know-and-prove your site count. `expected_count: 2` asserted; a 3rd site would have REFUSED. Deviation named, not silently satisfied.
- **Indent is load-bearing and naive matching gets it wrong.** `service.py:139` (indent 32) and `:175` (indent 36) hold the same text; a 32-space substring matches the 36-space line. Every anchor newline-prefixed to make them distinct.
- **Set-diff keyed on (file,rule) across the WHOLE gate scope, never counts, never scoped to my area** - that is what proves zero perturbation in files I never opened.
## C. Instruments falsified this session (three, all mine)
1. **v2's stale-json defect** (above). Parameterized `AREA`, left the json path hardcoded: **a parameterized instrument with an unparameterized dependency is still a rigged instrument.** Session 3's scar said re-run the classifier after any deletion; I did, and it still read stale bytes. The scar was one layer shallower than the bug. **v3 turns it into a gate** (§12 mechanize): a row claiming E501 whose live length is <=88 means the json does not match the disk -> exit 2, refuse to classify. **Do not re-run v2 or v1.**
2. **`${PIPESTATUS[0]}` is void in zsh** - it is `$pipestatus`, 1-indexed. `stale-run-rc=` printed BLANK. I claimed a check and shipped a blank; the textual STALE-JSON evidence carried it instead. Use `$pipestatus[1]`, or do not pipe.
3. **Two wrong wc -l predictions** (service 459 vs 462, api 222 vs 220; then a mis-tabulated 12->0/6->2 when the true split was 12->1/6->1 - the two comment rows are one per file). Both times the arithmetic was mine and the mechanical proof was what actually held. Recorded because a prediction I get wrong is a prediction that could have hidden a real problem.
> **Standing lesson, offered upward:** every defect this session was authored by me and caught by an instrument that printed bytes next to my claim. The design works. It also means I do not get to skip the mechanical step when the arithmetic obviously holds - "obviously" is exactly where all three lived.
## D. RULING-013 closes Rev 17's channel-audit hedge
Rev 17 recorded both forks as ruled-in-chat, NNN-less, and hedged: *if they are filed as rulings later, this account yields to those bytes.* **RULING-013** (`9e70521`, ACTIVE, authority sparring, binds all-streams+master) rules that a RULING-NNN is earned iff a decision **binds beyond the deciding chain** or settles a class; a decision consumed entirely by one stream's own work **lives in that stream's ledger/SOW** - both homes durable, the difference jurisdiction not dignity, **forward-only, no retroactive churn**. My two forks bind only repo-hygiene. They are **correctly ledger-recorded and correctly NNN-less**; Rev 17's transcription IS their durable home; there is nothing to yield to. **The promotion trigger is CITATION**: if repo-restructure or gate-hardening later reaches for the deletion ruling or the mypy narrowing as precedent, that citation lifts it mechanically, no re-litigation. The mypy narrowing is the likeliest candidate - it hands a filed coverage gap to another chain.
## E. Findings routed (not acted on - circle of control)
- **F-a, open question:** are these 4 banner rows INSIDE F-a's 16 per-file-ignores, or ADDITIVE to it? Verified against `pyproject.toml` by F-a's owner; not guessed from here.
- **Duplicate blocks, real smell, not my stream:** `service.py` 139/140 == 175/176 and 146/147 == 182/183; `api.py` 80 == 124 and 87 == 131 - verbatim duplicated `error=`/`message=` payloads.
- **Schema observation for Master:** the `lifecycle` enum has **no genre for a plain progress rev**. A mid-stream rev that only records shipped work must reach for a genre that does not fit. This rev is `SELF-CORRECTION` honestly (§C is its distinguishing content), but the gap is real. *Self-caught: I announced `lifecycle: PROGRESS` for this rev from memory - a work-state, which §14 explicitly bans from `lifecycle`. Reading the schema's bytes fixed it before filing. Instrument-vs-ground at the record layer.*
- **Carried from Rev 17, untouched:** `test-pandoc-integration-full.py` hyphen-named and never collected; `test_llms.py`/`test_service.py` apparent duplicate suites; `[tool.black]` at `pyproject.toml:105` in a ruff-formatted repo; Stage-8 `QuackToolLifecycleMixin`; this chain's legacy `-RevN` filenames (**this file included** - following the chain rather than unilaterally renaming; Master owns whether/when).
## F. Why no test run
AST identity means every runtime string is byte-identical, so this commit **cannot** break a test - the proof is stronger than the run and cheaper. `/tmp/rh-junit.py` + `/tmp/rh-r2-before.xml` are live if Master wants the 340-test baseline re-run anyway; I would call that belt-and-braces, not a gap.
## G. Channel audit
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** No exceptions. Both commits are code; both rulings executed were Rev 17's filed bytes, not new decisions.
## H. Resume pointer (ONE LINE)
chore/repo-hygiene at bb090595 clean, 11 ahead of main d60cafbe, **NOT PUSHED** (never without Master); github E501 DONE (20/24 fixed: db9e61bb 18 rows + bb090595 2 comments, residue = 4 BANNER-Fa rows routed to F-a config); **use /tmp/rh-classify-v3.py ONLY** (`v3.py <json> <area>`, gates STALE-JSON, exit 2 - v1 and v2 are DEFECTIVE, do not re-run) with /tmp/rh-setdiff-v1.py (`<before.json> <after.json>`, keyed on (file,rule), whole gate scope) and /tmp/rh-ruff-after-comments.json as the current baseline; ALL /tmp instruments VOLATILE, re-derive if gone; NEXT = queue item 1 remainder (google 10 · _top 5 · core 2, same proven loop) then F-a config 16, then item 2 (mypy A = Makefile:219 -> `$(PYTHON) -m mypy -p quack_core`, Master OWNS the tests/examples narrowing, + ONE capped D recon), then item 3 (RULING-2 deletion, 10 gate-visible + ~6 invisible -> gate-widening recon: fire-proof + FP-audit or file the gap, never force a pattern), then item 4 (drift repair `_ops`->`operations` and `quack_core.core.fs.service`, one cause per commit, then RE-ENUMERATE for Master to charter pandoc-test-repair); last_head_work_repo bb090595, last_head_sow_repo 77c98eb.
