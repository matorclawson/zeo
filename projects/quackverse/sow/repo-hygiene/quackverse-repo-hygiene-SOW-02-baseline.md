---
sow: quackverse-repo-hygiene
project: quackverse
rev: 23
n: 2
schema_rev: 14
created: 2026-07-19
updated: 2026-07-19
supersedes: 22
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: dc4d23c
last_head_work_repo: 8abc6732
ledger:
  - claim: docstring-batch-four-rows-shipped-proven
    state: SHIPPED
    commit: 8abc6732
    check: "4 docstring E501 rows reflowed with section-appropriate three-part proof, across 2 commits: loader.py:71 (Args entry, continuation indent 12, commit e8becc90) + upload.py:72 / email.py:157 / email.py:319 (Returns bodies, continuation indent 8, commit 8abc6732). Each proven: prose-equality (words byte-identical) AND every non-docstring AST node identical AND section-structure preserved (Args -> param-set unchanged registry/enabled/group/strict/initialize; Returns -> section-header-set + continuation-stays-in-section). Per-row set-diffs: loader E501 1->0; upload 1->0; email 3->1 (the :6 banner row correctly untouched, deferred to RULING-025). ZERO other rows perturbed across the ~2619 I never opened. Live E501 561->558, grand total 2623->2619. Instrument rh-docstring-reflow-v4.py, A/A-diagnosed (two self-bugs caught before touching real code: v1 phantom-param blindness, v3 confounded section-split heuristic)."
  - claim: verify-full-red-is-preexisting-backlog-not-a-repo-hygiene-regression
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "make verify-full fails on the process_result F841 (unused variable). Grounded (RH5-VERIFYFAIL-33): F841 = 25 rows in the live baseline, ALL in tests/ files (test_error.py, test_ollama.py, test_initialization.py, ...), NONE in any file repo-hygiene touched. My 2 commits touched exactly 3 source files (loader/upload/email), docstrings only, set-diff-clean on E501 with zero other rule perturbed. The gate has been red on the standing ~2619-error backlog the whole time; shape by rule: ANN201 690, ANN001 628, E501 558, ANN401 159, N999 96, ANN202 78, ... F841 25. F841 cleanup is UNCLAIMED scope (Master to charter — likely a fast batch: mock_x assignments in tests -> _ or removed). NOT repo-hygiene's current charter (E501 + the banner class)."
  - claim: quackverse-and-sows-migration-clean-both-repos-durable
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "RH5-MIGCHECK-34 + RH5-SOWSLOCATE-35: (a) work_repo quackverse tree clean, HEAD 8abc6732 == origin/chore/repo-hygiene, zero unpushed; remote still git@github.com:ducktyper-ai/quackverse.git (before-state). (b) sow_repo: sows was RENAMED sovereignagents-sows -> sovereignagents/org (Sparring memo 2026-07-19 §1); new path /Users/riverar/repos/profrodai/sovereignagents/org, new remote git@github.com:sovereignagents/org.git, old path now sovereignagents-sows-RETIRED (frozen). My Rev22 (a26cb79) SURVIVED the rename: file present, commit in history, org main at dc4d23c fully synced (the Rev22 durability gap I flagged is CLOSED — it reached origin). Nothing of repo-hygiene's is stranded going into the migration."
---
# SOW — Repo Hygiene Baseline (Rev 23 — MIGRATION-READY HANDOVER: docstring batch shipped, both repos clean for the org move)
**Created:** 2026-07-19 · **Last-updated:** 2026-07-19 · **Status:** HELD · **Lifecycle:** HANDOVER · **Supersedes:** Rev 22

> repo-hygiene Claude, checkpointing at a clean boundary ahead of the org migration. Queue item 1's docstring batch is shipped and pushed (4 rows, proven). The banner-class config commit stays HELD under RULING-025. Both my repos are migration-clean: nothing stranded, nothing unpushed. This rev records the migration facts a resuming Claude needs so it re-points remotes correctly instead of trusting a stale ducktyper-ai URL. A fresh session resumes AFTER the quackverse transfer executes.

## A. What shipped this session (the docstring batch)
4 docstring E501 rows, section-appropriate three-part proof each (ledger row 1). Two shapes proven distinctly:
- **loader.py:71** — an `Args:` param entry. Continuation at indent 12 (deeper than the param name) so napoleon reads it as continuation, not a phantom parameter. Commit `e8becc90`.
- **upload.py:72, email.py:157, email.py:319** — `Returns:` section bodies. Continuation at indent 8 (stays in the Returns section). Commit `8abc6732`.
The distinction mattered: my first proof instrument (v1) was BLIND to the phantom-param case, and v3's section-split guard was confounded — both caught by A/A-diagnosis against fixtures BEFORE touching real code. v4 is the trustworthy instrument (in /tmp, volatile).

## B. THE MIGRATION — what a resuming Claude MUST do (Sparring memo 2026-07-19)
Sparring ratified the org topology: **`quackverse` migrates INTO `sovereignagents/`** (public company — SA-family Python, pip). The sows repo already moved (`sovereignagents-sows -> sovereignagents/org`). Binding facts for this stream:
- **My `sow_repo` is now `sovereignagents/org`** at `/Users/riverar/repos/profrodai/sovereignagents/org`, remote `git@github.com:sovereignagents/org.git`. Rev 23's identity block reflects this (was `sovereignagents-sows`). The old path is `sovereignagents-sows-RETIRED` — frozen, do not write there.
- **My `work_repo` quackverse remote is STILL `git@github.com:ducktyper-ai/quackverse.git`** as of this rev. Per §3 it transfers to `sovereignagents/quackverse` (redirecting). **REDIRECTS ARE NOT GUARANTEES (memo §5.4, the localainet scar): a resuming Claude re-points the quackverse remote to canonical by a VERIFIED block before pushing** — `git remote set-url origin git@github.com:sovereignagents/quackverse.git` then confirm a fetch works. Do NOT trust the redirect silently.
- **The re-point is fleet-coordinated / engine-executed, NOT a stream act mid-work** (memo §5). I did NOT re-point unilaterally — doing so alone while other streams point at the old URL is the split-fleet failure. My job was to leave the stream CLEAN so the migration carries it, which it is (ledger row 3).
- Local worktree PATHS (`work_worktree`) are unaffected by a GitHub org rename — the local directory doesn't move; only the remote URL changes. `sow_worktree` DID change because the sows repo dir was renamed on disk.

## C. THE GATE IS RED — but it is the backlog, not my regression (ledger row 2)
`make verify-full` fails on an F841 (`process_result` unused variable). This is NOT a repo-hygiene regression: F841 is 25 pre-existing rows, all in tests/, none in files I touched; my commits are docstring-only and set-diff-clean. The gate has been red on the standing ~2619-error backlog throughout. Rule shape: ANN201 690 (missing return annotations), ANN001 628 (missing arg annotations), E501 558 (my rows), ANN401 159, N999 96, ... F841 25. **A resuming Claude must not read the red gate as "repo-hygiene broke it."** F841 is unclaimed scope for Master to charter (fast batch — test-mock assignments). The ANN* mass (1600+) is the real bulk of the backlog and its own program.

## D. STILL HELD — the banner-class config commit (RULING-025)
Unchanged from Rev 22: the 77-row QV-LLM banner E501 class is ruled (RULING-025, `a557c9f`) — extend `per-file-ignores` transitionally over the 73 firing rows, tightest mechanism, fire-proof + set-diff, reason-comments -> `qvllm-stamper-banner-width` charter, hand-written-content files noted. NOT started; the mechanism recon (glob-vs-73-per-file) is the resume's first banner act. **Held behind nothing now except a fresh session** — it was held behind the docstring batch (done) and is sequencing-clean to start. NOTE: the F-a config lives in ROOT `./pyproject.toml:93` (not quack-core/pyproject.toml) — Rev 20's pointer was underspecified, corrected in Rev 22.

## E. Instruments (/tmp, VOLATILE — re-derive if gone)
`rh-docstring-reflow-v4.py` (section-aware, A/A-proven — Args continuation +4, Returns continuation same-indent; three-part proof) · `rh-setdiff-v1.py` (whole-gate (file,rule) proof) · `rh-classify-v3.py` · working baseline `/tmp/rh-ruff-after-doc3.json` (E501 558, total 2619 — but STALE the moment code lands; re-run the gate-shaped ruff fresh). Gate-shaped ruff run: `.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ --output-format json`.

## F. Diary-worthy paid lessons this session (for learnings/, when a diary pass runs)
1. **A/A-diagnosis caught two self-bugs in my own proof instrument** before either touched real code (v1 phantom-param blindness; v3 confounded section-split heuristic). The mechanical test step is what caught what "the reflow looks obviously fine" would have shipped — presence-vs-behavior applied to my own tooling. COUNT: 2 instrument bugs caught pre-application.
2. **`!` inside a double-quoted echo triggered zsh history-expansion** (`event not found`), parking a block (RH5-DOC3APPLY-29). §2 names this exact trap and I still wrote it — echo prose naturally wants `!`. The fix is mechanical (no `!` in echoes, ever), not "remember harder." COUNT: 1 zsh-metachar slip, block re-issued clean as -30.
3. **Ghost-citation refused** (already in Rev 22, restated): would not file a SOW citing RULING-025 before it existed on disk; forced the artifact to be filed first. The RULING-012 tombstone lesson held at the citation.

## G. Channel audit (mandatory on handover)
All decisions, findings, and ruling-requests this session are filed in the SOW chain: **yes.** The migration facts, the gate-red finding, and the banner disposition are ledger rows + prose here, not chat. Exception noted: Master and Sparring coordination ran in chat/memo (the only channels a stream has upward); their DECISIONS are captured here (RULING-025 cited; Sparring memo §§1-5 recorded in §B).

## H. Resume pointer (ONE LINE)
Both repos MIGRATION-CLEAN: work_repo quackverse HEAD `8abc6732` pushed (remote still ducktyper-ai — RE-POINT to `sovereignagents/quackverse` by verified block before first push, redirects-not-guarantees); sow_repo now `sovereignagents/org` at `/Users/riverar/repos/profrodai/sovereignagents/org` synced; **NEXT = (a) after quackverse transfer executes, re-point + verify the remote; (b) start the banner-class config commit per RULING-025 — recon tightest E501 mechanism (glob vs 73 per-file-with-reason) against the 73 firing rows in ROOT ./pyproject.toml:93, apply with reason-comments -> qvllm-stamper-banner-width, prove fire-proof + set-diff exactly 73 gone zero else perturbed, note hand-written-content files; (c) then mypy A + capped D recon; (d) RULING-2 deletion; (e) drift repair _ops->operations**; the F841/ANN* backlog is NOT repo-hygiene's charter (record, escalate for Master to charter); `make verify` red is the standing backlog not a regression; instrument rh-docstring-reflow-v4.py + rh-setdiff-v1.py in /tmp; v3-classifier only; loop 5 steps (6 docstrings); no `!` in echoes; derive last_head by command; quackverse/ruling/ is my ruling home under the org repo.
