---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 17
n: 28
predecessor: quackverse-repo-hygiene-SOW-27-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev17.md
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: 16
status: HANDOVER
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: a8a2e67
last_head_work_repo: fbdce125
ledger:
  - claim: both-forks-ruled-recorded-here-because-they-were-ruled-in-chat
    state: FINDING
    commit: a8a2e67
    check: "none — record of rulings received in-session via relay, transcribed here because chat is not the durable record (§9 CHANNEL-DISCIPLINE). Fork 1 (deletion shape) ruled B-on-the-code with gate-widening UNBUNDLED and gated on a recon. Fork 2 (mypy scope) ruled A-interim + one D recon + root routed, with Master explicitly authorizing and OWNING the tests/examples coverage narrowing. Full text below. Verification for a resuming Claude: these are recorded, not self-authorized; if Master's ruling is later filed as a RULING-NNN, this rev's account yields to those bytes."
  - claim: rev16-durable-and-master-ruled-from-origin-bytes
    state: FINDING
    commit: a8a2e67
    check: "cd sow_worktree && git log --oneline -1 origin/main -- quackverse/repo-hygiene/SOW-RepoHygiene-baseline-Rev16.md -> a8a2e67; git merge-base --is-ancestor HEAD origin/main -> exit 0 (YES-HEAD-DURABLE); git status --short -> empty. I did not see RH3-SOW16-01's output and refused to assume it landed from the fact that Master had read it; confirmed by content-addressed read instead. Block RH3-SOW16-02."
  - claim: session-3-shipped-zero-lint-fixes-and-that-is-the-honest-line
    state: FINDING
    commit: fbdce125
    check: "git rev-list --count main..HEAD on work_repo -> 9, unchanged from session-2's fbdce125. Zero code commits this session. Delivered instead: 2 pushes restoring durability (RH3-PUSH-01, tripwire-proven), 6 SOWs (Revs 12-17), gate-calibrated E501 recon (137 integrations, sub-area split, 50 pandoc rows AST-classified), a validated junit test-manifest instrument, the RULING-2 finding, and the enumeration that re-scopes pandoc-test-repair. The E501 mass is untouched."
---
# SOW — Repo Hygiene Baseline (Rev 17 — CLOSEOUT/HANDOVER: both forks ruled, ordered queue handed forward)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** HANDOVER · **Lifecycle:** CLOSEOUT-RECORD · **Supersedes:** Rev 16

> Chosen stop at a boundary, ruled by Master and endorsed on its reasoning: the next phase is byte-proven string splits where a dropped space at a seam still compiles, still passes format-check, and is silently wrong — the worst class of work to start at the tail of a long session. Recon complete, instruments validated, chain durable, both forks ruled. A fresh Claude resumes from the queue below with nothing to reconstruct.

## THE RULINGS (recorded here because they were delivered in chat; this is their durable home)

### Fork 1 — RULING-2 deletion shape: **B on the code. Gate-widening UNBUNDLED.**
- **Ruled:** delete ALL the fakery — the 10 gate-visible sites **plus** the ~6 gate-invisible ones (`md_to_docx.py:302-306` value-based `return 2000`, `utils.py:400` mock-duck-typing, `:98,107` `== "test.md"` -> `return 1000`, `:457,458,467`). Master's ground: *"`if output_path == "output.docx": return 2000` is the same lie as `f_locals` introspection — it's just wearing no costume at all."* Option A **rejected**: it would certify Stage 5 green over untouched fakery, a green instrument on a wrong render, in the very file whose gate exists to catch it. Removing a lie is not restructuring; it is squarely green-the-existing-structure. One commit, or one per file if the diff gets big.
- **Gate-widening is NOT bundled** — my refusal to self-authorize it was ratified (*"a doctrine edit wearing a Makefile costume"*). **Authorized: ONE recon block** — does a scoped, reasoned pattern catch the value-based form without false-firing across `PKG_SRC`? If YES -> land as its OWN commit with Track-C discipline: **fire-proof it** (inject `if path == "test.md": return 1000`, prove the gate goes RED naming the line, remove, prove clean) **and** show the **false-positive audit** (zero hits on legitimate code — e.g. a real `== "output.docx"` in a path helper). If NO clean pattern exists -> **do not force one**; file the residual blindness to a gate-hardening charter and record it plainly. *A gate that lies in the other direction is worse than a gate with a known, documented gap.*

### Fork 2 — mypy scope: **A ratified as interim + ONE D recon + root routed.**
- **A:** `Makefile:219` -> `$(PYTHON) -m mypy -p quack_core`. **Master explicitly authorized and OWNS the scope reduction**: `quack-core/tests` and `examples/` lose mypy coverage; the narrowing is ruled, not silently absorbed, and the gap is filed. My refusal to apply it unilaterally (SCOPE-REDUCTION-PROHIBITION) was correct; the decision is his.
- **D:** ONE recon block, capped — does `[[tool.mypy.overrides]]` / namespace + `explicit_package_bases` resolve path-way past the hyphen dir? If it works, D replaces A and tests+examples keep coverage. If not, A stands. **Do not spend more than one block either way.**
- **Root routed to `repo-restructure`:** a hyphen-named `quack-core/` dir can never be a path-way mypy target. That fix is a rename — structural, not hygiene. Filed, not attempted.
- **B and C stay eliminated. Do not re-litigate.** (B failed Chesterton: packaging depends on the src tree, the banner regenerates across 585 files, and `-p quack_core` already resolves with the file present — it was never the blocker. C aborts identically on the hyphen.)
- Once mypy runs, the **335** become ordinary Stage-3 batched work.

### Re-scope: the rename-drift repair is MINE; `pandoc-test-repair` shrinks
- **Ruled:** the two rename drifts (`_ops`->`operations`, `quack_core.core.fs.service`) are **Stage-4 fix-failing-tests-by-cause** — mechanical, textbook hygiene, mine. Repoint imports and patch targets; anchored edits; **one cause per commit**; gated on the collect/pass delta.
- **`pandoc-test-repair` = the post-repair residue only** — tests that still fail, or pass while asserting nothing (`test_md_to_docx.py:170`'s commented-out assertion is the type specimen). **My deliverable: re-enumerate after the drift repair.** Master writes that charter from the list. *"It may be five tests. Much better than chartering a stream to author an unknown fraction of a suite."*

## THE QUEUE (ordered by Master — next session starts at 1)
1. **github E501 (24)** — classifier rerun against `integrations/github/`, proven loop, one commit. Puts fixes on the board. Then google 10 · _top 5 · core 2. F-a banner config (16 per-file-ignores, `pyproject.toml`, separate from code) whenever clean.
2. **mypy A** (`Makefile:219`) **+ one D recon** — unblocks Stage 3's 335.
3. **RULING-2 deletion** (all fakery, 10+6) -> **gate-widening recon** (fire-proof + FP-audit, or file the gap) -> pandoc/llms E501 unblocks behind it.
4. **Rename-drift repair** (Stage 4, one cause per commit) -> **re-enumerate the residue** -> Master charters `pandoc-test-repair` from it.

## What this session produced (honest accounting)
**Zero lint fixes.** Nine branch commits, unchanged from session 2. What was delivered instead:
- **Durability restored.** Two tripwire-proven pushes (`main` ff `cc0485df..d60cafbe`; `chore/repo-hygiene` first push, 541 objects). The branch's 9 commits and the feat/7 merge existed on one disk. **Corrected in Rev 13:** my "40 commits nowhere else" overclaimed — Tracks A/B/C were reachable via `origin/feat/7-quacktools-descriptions` and the push's own object count (4 objects, 843 bytes) falsified the claim within seconds. Lesson banked: **reachability is per-ref, not per-branch.**
- **The RULING-2 finding.** Production walks `inspect.stack()`, finds the test frame by name, reads its `f_locals`, pulls the test's own `mock_fs`, and returns the string the test asserts on — while that test's real assertion sits commented out. And the gate could not see two whole forms of the same lie. Caught one block before wrapping the hardcoded lie at `md_to_docx.py:480` into tidier bytes.
- **The enumeration.** 340 tests, 12 error / 38 failed / 290 passed, byte-identical twice; ~45 of 50 non-passing = two rename drifts. This re-scoped a charter before it was written.
- **Instruments validated, and one of mine corrected.** Gate-calibrated ruff (exact `SRC`/`TESTS`/`PYTHON` expansion); AST-grounded E501 classifier (50/50 pandoc rows, no PARSE-FAIL); junit manifest + transition-diff (`/tmp/rh-junit.py`, totals matching pytest's own summary = A/A agreement) **replacing my first grep manifest**, which miscounted errors 14-vs-12 (swallowed captured log lines as test ids) and omitted all 290 passes.

## Findings for other charters (routed, not acted on)
- **DOCS-SORT — a real hole in a binding rule:** §5's mandated SELF-LINT-BEFORE-YOU-FILE is **unreachable from the sows repo** (no Makefile, no lint script, `9529b0f` unknown here; the linter exists only as SOWs about it — DOCS-SORT 17/18/44). Manual checklist was the fallback. **Seed offered:** `/tmp/rh-fm-check.py`, ~30 lines, parses frontmatter and mechanically checks the keystone (required fields, status/lifecycle enums, every SHIPPED/FINDING carries a commit + non-empty check). It runs where the mandated gate does not. Building it out is DOCS-SORT's charter, not mine.
- **repo-restructure:** the hyphen-named `quack-core/` dir (mypy path-way root cause).
- **Tooling/stamper (F-c):** QV-LLM banner should emit <=88 or own its noqa.
- **Gate-hardening (conditional):** residual `hygiene-check` blindness, IF the widening recon finds no clean pattern.
- **Unowned, recorded:** `test-pandoc-integration-full.py` is hyphen-named and never collected (dead file that looks like coverage) · `test_llms.py`/`test_service.py` appear to be duplicate suites of the same class · `[tool.black]` at `pyproject.toml:105` in a ruff-formatted repo (agree at 88 today; two sources of truth) · Stage-8 blocker: `QuackToolLifecycleMixin` name absent from a module that resolves and reads (not path-drift, not package-export drift) · this chain's filenames are legacy-schema (`-RevN` suffix), Master rules whether/when to rename.

## Lessons banked this session (for the next Claude, and the doctrine)
- **Reachability is per-ref, not per-branch.** Before claiming work is undurable, ask what ANY remote ref reaches. When a push's object count contradicts the commit count, the object count is the ground.
- **Paraphrase is an instrument; the filed bytes are ground.** The session-2 handoff carried one stale claim (Master "blocked" on a fork that was already on origin — corrected Rev 13) and dropped detail from Rev 9 (that A is a specific `Makefile:219` edit; that the structural root was routed and never ruled — recovered Rev 16 by reading the file).
- **§SHARED-MAIN binds Master too.** Both forks were parked "pending a push" that had already happened; `--is-ancestor` settled it in one read. Read before you assert — especially when the assertion justifies not acting.
- **Ancestor-probe direction trap:** `merge-base --is-ancestor OLD NEW` failing does NOT mean diverged; it can mean the arguments are reversed and origin is behind. An EMPTY range log beside a failed probe is the real signal.
- **The chain path is `quackverse/repo-hygiene/` at the sows repo ROOT** — no `sow/` prefix. This repo runs two conventions (`sow/<stream>/` for sovereignagents streams; `<project>/<stream>/` for QuackVerse). Derive by `find`, never by convention.
- **The sows trunk is NOT one-stream.** Rulings 002-004, docs-sort SOW-61, and a guide-sweep worktree all moved while I worked; the operator hand-rescued my untracked Rev 12 at `5a823f0`. One-stream-until-green governs the WORK repo only.
- **"collect inert" is weaker than its name.** `/tmp/rh-collect-before.txt` is the captured `QuackToolLifecycleMixin` ImportError, not a test manifest — it proves the blocker's error text is unchanged, nothing more. Cite it honestly.

## Channel audit (mandatory on closeout)
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** Revs 12 `b9195bc` · 13 `9d8dc46` · 14 `4542bd1` · 15 `11ce0cb` · 16 `a8a2e67` · 17 (this). **One exception now closed:** both rulings were delivered in chat and existed nowhere durable until this rev — hence the transcription above. *Note for Master, not a re-escalation:* per RULING-004 the ANSWER to a ruling-request lands as a `ruling/RULING-NNN`, and a stream's next rev CITES it. These two rulings have no NNN; this rev records them as received. If they are filed as rulings later, this account yields to those bytes.

## Env traps (carried)
`cat`=`bat` (use `sed -n` / `/bin/cat`) · no complex `python -c`/`awk` in a paste (script-to-disk via quoted heredoc; heredocs strip blank lines but preserve indentation — always `py_compile` before trusting a pasted script) · Makefile tab-sensitive · rc-through-a-pipe is the pipe's rc · flat commit messages, no metacharacters · `git add` explicit path, never `.` (shared trunk) · SOWs via pasted heredoc (the file-creation tool writes to a separate container, not the operator's disk) · interpreter ALWAYS absolute `.venv/bin/python`.

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125 clean, PUSHED and tripwire-durable; main d60cafbe PUSHED; BOTH FORKS RULED — deletion = B on the code (all fakery, the 10 gate-visible + ~6 invisible: md_to_docx 98/107/302-306/457/458/467, utils 400) with gate-widening UNBUNDLED and authorized as ONE recon (scoped pattern -> fire-proof + FP-audit -> own commit, or file the gap; never force a pattern), mypy = A ratified interim (Makefile:219 -> mypy -p quack_core, Master OWNS the tests/examples coverage narrowing) + ONE capped D recon + hyphen-dir root routed to repo-restructure, B and C stay eliminated; rename-drift repair (_ops->operations, core.fs.service) is MINE as Stage-4 by-cause, one cause per commit, then RE-ENUMERATE the residue for Master to charter pandoc-test-repair; QUEUE = (1) github E501 24 via classifier rerun on integrations/github/ then google 10/_top 5/core 2 + F-a config 16, (2) mypy A + D recon, (3) RULING-2 deletion -> gate recon -> pandoc/llms E501 unblocks, (4) drift repair -> re-enumerate; banked instruments /tmp/rh-junit.py (junit transition-diff, A/A-validated), /tmp/rh-classify-v1.py (AST E501 classifier), /tmp/rh-fm-check.py (frontmatter keystone gate, offered to DOCS-SORT), /tmp/rh-r2-before.xml (340-test baseline: 12 error/38 failed/290 passed, byte-identical twice) — ALL IN /tmp, VOLATILE, re-derive if gone; re-run classifier AND gate-shaped ruff after any deletion (line numbers shift); last_head_work_repo fbdce125 last_head_sow_repo a8a2e67.
