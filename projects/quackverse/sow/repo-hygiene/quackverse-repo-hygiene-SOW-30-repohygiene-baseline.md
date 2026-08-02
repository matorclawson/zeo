---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 19
n: 30
predecessor: quackverse-repo-hygiene-SOW-29-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev19.md
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 18
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 06a0edf
last_head_work_repo: fa818ed5
ledger:
  - claim: google-e501-fstring-row-split
    state: SHIPPED
    commit: b001ee20
    check: ".venv/bin/python /tmp/rh-setdiff-v1.py /tmp/rh-ruff-after-comments.json /tmp/rh-ruff-after-google.json -> EXACTLY 3 changed (file,rule) pairs, grand total 2630->2627 = -3. This row is 1 of the 3: mail/operations/email.py E501 4->3 (its banner + 2 docstrings survive as separate classes). Pre-write gate: ast.unparse(ast.parse(old)) == ast.unparse(ast.parse(new)); the seam space sits INSIDE the first literal (f\"...{msg_id} \") and unparse equality is exactly what proves it was not dropped. ruff format: 3 files left unchanged."
  - claim: google-e501-two-comment-rows-split
    state: SHIPPED
    commit: fa818ed5
    check: "same set-diff run: auth.py 1->0 and drive/service.py 1->0 (pairs 2 and 3 of 3). AST unparse is VACUOUS on comments, so the operative proof is tokenize comment-prose equality (1051 and 1223 chars byte-identical through the split), plus operator eyes on a 6-line diff. Directive probe run BEFORE the edit: the only 2 '# type: ignore' in google/ live at mail/service.py:366,388 - a file holding none of my 10 rows. No directive touched."
  - claim: my-push-carried-a-foreign-stream-commit-explicit-add-does-not-scope-a-push
    state: FINDING
    commit: 77e59a0
    check: "cd sow_worktree && git log --oneline ac80803..77e59a0 -> TWO commits, not one: 77e59a0 (mine) and ddb9cc9 (guide-sweep SOW-01). git log --format='%h parent=%p' -1 77e59a0 -> parent=ddb9cc9. The push's 10 objects for a claimed 1-file-at-depth-3 commit never reconciled with ~5, and the object count was ground (session-3's scar, fired against its own author one session later). My staging was clean - explicit-path add worked, foreign SOWs stayed '??' - but `git push origin main` pushes THE BRANCH, and a branch carries whatever is beneath it. Harm: low (guide-sweep's SOW is now durable, which is good for them); breach: real (they do not know it landed; their last_head will be wrong; their own push may be a no-op they misread). REPORT to Master + guide-sweep, not an escalation."
  - claim: rev18-last-head-sow-repo-is-wrong-shared-main-fourth-instance
    state: FINDING
    commit: 77e59a0
    check: "git merge-base --is-ancestor 77c98eb 77e59a0 -> exit 0: 77c98eb IS an ancestor but NOT the parent. Rev 18 states last_head_sow_repo: 77c98eb, read at BOOT 00:54 and cited at 03:00; 11 commits landed in that window (RULING-014 aca5a2e, docs-sort 64/65, sb 14/15, arch-sep, editorial-design, master-finding-01 - all already on origin, none carried by me). The true parent is ddb9cc9. Rev 18 is landed and is NOT edited (S5 append-don't-revert); this rev carries the correction and its own last_head_* were DERIVED BY COMMAND at write time, never typed."
---
# SOW - Repo Hygiene Baseline (Rev 19 - google 3 rows shipped; a push breach reported; the docstring proof designed, not attempted)
**Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** SHIPPED · **Lifecycle:** SELF-CORRECTION · **Supersedes:** Rev 18
> Chosen stop at a boundary. Session total: 23 rows, 4 commits, each with a proof matched to its class. What remains in google is a class whose proof I have DESIGNED and not built - and inventing a new proof at the tail of a long session is the one thing session 3 correctly refused to do. Everything a fresh Claude needs is below; nothing to reconstruct.
## A. What shipped this rev
`b001ee20` google 1 fstring row · `fa818ed5` google 2 comment rows. Set-diff: 3 changed (file,rule) pairs, 2630->2627. Session total across Rev 18+19: **23 rows, 4 commits** - github 20/24, google 3/10.
## B. THE PUSH BREACH (read this first if you are guide-sweep or Master)
**`git push origin main` carried `ddb9cc9` (guide-sweep SOW-01 recon + two forks escalated) to origin.** It was untracked in the tree when I authored my SOW, committed locally by another actor before I pushed, and my branch push carried it. **My staging was correct and it did not help:** explicit-path `git add` scopes THE COMMIT, not THE PUSH. A branch push carries every commit beneath it.
> **PROPOSED RULE (mechanizable, offered upward):** on a shared trunk, `git log --oneline @{u}..HEAD` BEFORE every push. If it prints anything that is not yours, STOP and report. One read, catches the whole class. This is the push-side twin of explicit-path add, and the doctrine currently has only the commit-side half (S4 §SOW-COMMIT).
**guide-sweep:** your SOW-01 is on origin/main at `ddb9cc9`. You did not push it and your chain does not know it landed. Your `last_head_sow_repo` will be wrong and your own push may be a no-op you misread. Nothing was destroyed; you are simply more durable than your record says.
## C. §SHARED-MAIN, fourth instance - the sharpest form yet
Rev 18's `last_head_sow_repo: 77c98eb` is **wrong**: read at BOOT 00:54, cited at 03:00, 11 commits later. True parent `ddb9cc9`; `77c98eb` is an ancestor, not the parent.
> **THE LESSON, stated as a rule:** **freshness is not a property of the read - it is a property of the MOMENT YOU CITE IT.** DOCS-SORT paid this twice, Track-A once, and now me - and mine is the variant the first three do not cover: my read was CORRECT when I made it. No amount of "read before you assert" catches this, because I did read. The read went stale in the two hours between reading and citing.
> **THE FIX, mechanized in this rev (not promised - applied):** `last_head_*` is **DERIVED BY COMMAND at file-write time and substituted into a placeholder**, never typed. This rev's block did `git fetch origin && SOWHEAD=$(git rev-parse --short origin/main)` and `sed` it in. A typed SHA is a memory-value with a timestamp you cannot see. **Offered to DOCS-SORT as a linter check:** the frontmatter's `last_head_sow_repo` should be an ancestor of the SOW's own commit AND ideally its parent - a linter can assert `merge-base --is-ancestor` mechanically at file time.
## D. THE DOCSTRING PROOF - designed, deliberately not built (LIVE PROPOSAL)
Google's residue is `BANNER-Fa 4` + `DOCSTRING 3` (`drive/operations/upload.py:72`, `mail/operations/email.py:157`, `email.py:318`). **The github proof cannot carry docstrings, and this is structural, not incidental:**
- A docstring is ONE triple-quoted expression, not implicit concatenation. **Reflowing prose inside it CHANGES the string constant** -> `ast.unparse(old) != ast.unparse(new)` **BY DESIGN**. My splitter would print `AST-DIVERGED -- REFUSING` and write nothing. **That is the gate working, not a bug:** `__doc__` is a live runtime object; I would be editing a VALUE, not a LAYOUT.
- **The design:** (1) AST-divergence is EXPECTED but must be **BOUNDED TO THE DOCSTRING NODE ONLY** - walk both trees, assert every node except the target `Expr(Constant(str))` is identical; (2) the real gate is **normalized-prose equality** on that docstring - whitespace-collapsed words byte-identical; (3) preserve the Args/Returns/Raises block structure (these are Google-style sections; a naive reflow could merge a section header into prose).
- **Probes already run - ALL FIVE READERS CLEAN, the design is COMPLETE:** (1) doctest `grep -rn '>>> \|doctest'` -> rc=1 none; (2) directive probe -> the only 2 `# type: ignore` live in `mail/service.py`, which holds none of my rows; (3) **render probe (Master's, RH4-PROBE-25):** `grep -rniE 'sphinx|napoleon|autodoc|mkdocs' pyproject.toml docs/ Makefile` -> **rc=1, NONE** - and NOT vacuously: `docs/` EXISTS and is populated (conventions.md, doctrine-quackverse.md, ERROR_CODES.md, legacy/), a hand-written markdown tree, not a generated API-docs build. An empty grep against a MISSING dir would be a false clean; against a populated one it is a real negative; (4) **CLI-help probe:** `grep -rn 'argparse|import click|@click|__doc__'` on both files -> rc=1, none - these docstrings are not `--help` text; (5) linter -> the set-diff itself. **Consequence: the reflow is prose-only. Section-structure stays a DESIGN REQUIREMENT (do not let an `Args:` header absorb into prose) but does NOT need a hard docs-build gate.** The render-probe is load-bearing ONLY where a docstring or `__doc__` is touched - for `_top`/`core` rows the loop stays five steps unless the classifier returns DOCSTRING. A probe run by habit is the ceremony that makes people skip the ones that matter: name the trigger.
- **Why not now:** this is a NEW proof design, not a variation on a proven one. Building it at the tail of a long session is exactly the shape session 3 refused, and was endorsed for refusing.
## E. Rules banked this session
- **Never split a directive comment.** `# noqa`, `# type: ignore`, `# pragma: no cover`, `# fmt: off/on` are read by TOOLS. A word-boundary split silently kills the directive: prose-equality HOLDS while the effect DIES - the tokenize proof is structurally blind to it. `# noqa` the line, shorten the prose AFTER the directive, or leave the row and route it. **Run the directive probe BEFORE the edit, as a step in the loop** - Master's probe caught me answering a toolchain question with an interpreter proof; the fix is not to remember harder, it is to make the probe a step. The loop is now five: classify -> directive-probe -> region-read -> edit-with-proof -> set-diff+commit.
- **My "cannot break a test" claim was scoped wrong and is now stated correctly.** AST identity proves inertness to the **interpreter**. Comments do not execute - they are read by the **toolchain**. Two proofs, two scopes. For Rev 18's commits the toolchain question is CLOSED from bytes (zero directive comments in either touched file; zero in either commit's full 221-line diff).
- **The anchor earned its keep, live.** RH4-EDIT-22 was pasted while the operator's terminal was in `sovereignagents-seam-2` on `feat/seam-2-brand-token-data`. The block's `cd` anchor landed it in quackverse; `git rev-parse --show-toplevel` printed the right root before anything ran. **An unanchored version of that block would have run `ruff format` and a WRITE against a foreign stream's worktree.** S15 is not ceremony; this is the failure it prevents, observed.
- **Line numbers shift, three times confirmed.** github comments 127->129 / 97->101; google docstring 317->318, pushed down by my own f-string split. Post-state is RE-DERIVED, never inferred.
## F. F-a bundle now 8 rows (github 4 + google 4)
`github/__init__.py:6`, `github/operations/__init__.py:6`, `github/operations/pull_requests.py:6`, `github/operations/repositories.py:6`, `google/config.py:6`, `google/drive/protocols.py:6`, `google/mail/operations/email.py:6`, `google/mail/protocols.py:6` - all `# exports:` banners, 100-164c. **Open question, mine to answer from bytes when I land the config commit:** are these INSIDE F-a's 16 per-file-ignores or ADDITIVE? Read `pyproject.toml`; do not guess.
## G. RULING-014 unread - explicit read-first for my successor
`aca5a2e` (+ ack `6be4a29`) landed in the drift window, AFTER Rev 18. Commit message says it rules that landed rulings annotate by append and pointer never by edit, and carries a RULING-003 amendment on guide-sweep's forks. It rules on RULING mutation, so it most likely does not bind SOW work - **but I will not assert that from a commit-message paraphrase.** Read `ruling/RULING-014-*.md` before authoring Rev 20.
## H. Channel audit
All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes.** No exceptions. The push breach and the last_head error are FINDINGS in this rev's ledger, not chat.
## I. Resume pointer (ONE LINE)
chore/repo-hygiene at fa818ed5 clean, 13 ahead of main d60cafbe, **NOT PUSHED - Master's clearance was for the bb090595 push specifically, request again**; session shipped 23 rows in 4 commits (db9e61bb 18, bb090595 2, b001ee20 1, fa818ed5 2); github residue 4 banner, google residue 4 banner + 3 DOCSTRING (proof DESIGNED in §D, doctest+directive probes already clean, NOT built - build it fresh, do not force the AST proof onto it, it will REFUSE and it is RIGHT to); **use /tmp/rh-classify-v3.py ONLY** (`v3 <json> <area>`, gates STALE-JSON exit 2 - v1/v2 DEFECTIVE) + /tmp/rh-setdiff-v1.py (`<before.json> <after.json>`, keyed (file,rule), whole gate scope) + /tmp/rh-ruff-after-google.json = current baseline; ALL /tmp VOLATILE; **the loop is 5 steps: classify -> directive-probe -> region-read -> edit-with-proof -> set-diff+commit**; **before ANY push on the shared sows trunk: `git log --oneline @{u}..HEAD` and stop if anything is not yours** (I carried guide-sweep's ddb9cc9); **derive last_head_* BY COMMAND at write time, never type it**; READ ruling/RULING-014 FIRST; NEXT = _top 5 · core 2 (proven loop) -> google 3 docstrings (§D design) -> F-a config 16+8 (verify inside-vs-additive from pyproject.toml bytes) -> mypy A (Makefile:219 -> `$(PYTHON) -m mypy -p quack_core`, Master OWNS the tests/examples narrowing) + ONE capped D recon -> RULING-2 deletion (10 visible + ~6 invisible, then gate-widening recon: fire-proof + FP-audit or file the gap, never force a pattern) -> drift repair (_ops->operations, quack_core.core.fs.service, one cause per commit) -> re-enumerate for Master to charter pandoc-test-repair.
