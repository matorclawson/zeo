---
sow: quackverse-track-A
project: quackverse
corpus: org
rev: 20
n: 20
predecessor: quackverse-track-A-SOW-19-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev20.md
schema_rev: 12
created: 2026-07-09
updated: 2026-07-12
supersedes: 19
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: 348872f2
issue_first: true
ledger:
  - claim: typedebt-cleanup-DIFF-CLEAN-sealed
    state: SHIPPED
    commit: 348872f2
    gate: "make verify (scoped: mypy -p quack_core.core.fs)"
    check: "cold mypy --strict --no-incremental -p quack_core.core.fs → Success (38→0). DIFF-CLEAN sealed on the (file,rule) set-diff (line-shift-immune): zero (file,rule) pairs increased vs base fd36bff0; 31 findings removed net. Amended 012eea55→348872f2 per Master R-19d. All R-19 fixes: FieldSerializationInfo on 4 serializers (R-19b), scoped noqa ANN401 on 2 module __getattr__ (R-19c), hand-wrapped 9 E501 + 3 W292 newlines (R-19a, no formatter)."
  - claim: R19-fixes-durable-on-origin
    state: SHIPPED
    commit: 348872f2
    check: "git push -u origin feat/core-fs-completion → [new branch]; upstream corrected feat/7-quacktools-descriptions→origin/feat/core-fs-completion (R-B fixed); durability tripwire git merge-base --is-ancestor 348872f2 origin/feat/core-fs-completion → rc=0. Work durable on origin."
  - claim: setdiff-instrument-must-key-on-file-rule-not-line
    state: FINDING
    commit: 348872f2
    check: "The DIFF-CLEAN set-diff keyed on path:line:col is INVALID for a line-SHIFTING change (wraps): a pre-existing violation carried to a new line reads as removed+new, giving a false 57-new. Corrected instrument keys on (file, rule-code) MULTISET counts — a new violation is any (file,rule) whose count increased vs base. Line-shift-immune. The cleanup commit didn't shift lines so path:line worked; this fix wraps, exposing the flaw. Banked as F16-adjacent to DOCS-SORT."
---
# SOW — Track A: core/fs Completion (Rev 20 — R-19 fixes shipped, commit amended + pushed durable, DIFF-CLEAN sealed)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-12 · **Status:** `PROGRESS` (cleanup fully sealed and durable on origin; remaining DoD = SERVICE-CONTRACT.md + R-1 re-declaration + subsystem-green report)

> **Authored against `schema_rev: 12`.** Skill still teaches Rev 11 (routed to DOCS-SORT, not mine).

## A. What shipped this rev (Master R-19a/b/c/d executed)
Master ruled the four R-19 requests; I executed each as ruled, verified, and sealed:
- **R-19a** (mechanical 12): hand-wrapped 9 E501 + added 3 W292 trailing newlines. NO `ruff format` (would reflow baseline lines → DIFF-CLEAN violation). Applied via `fix-lint-v4.py` — anchored, count-checked, idempotent; self-tested against a mock that caught 4 real bugs across v1→v4 before touching the live tree (FieldSerializationInfo-makes-lines-long, noqa-too-long, loose-marker false-skip, serializer-marker-collision).
- **R-19b** (4 pydantic ANN401): `_info: Any` → `_info: FieldSerializationInfo` — correct type, clears both mypy and ANN401. (Master's calibration noted: this was execution, not a ruling.)
- **R-19c** (2 __getattr__ ANN401): scoped `# noqa: ANN401  # dynamic attr type` — suppressing a genuine false-positive (module __getattr__ returns arbitrary types). The per-file-ignore config alternative (root pyproject, Track-C surface) routes to the linter charter; I did not touch root config.
- **R-19d**: `git commit --amend` 012eea55→**348872f2** (authorized; 012eea55 was local/unpushed, so no shared-history rewrite). One DIFF-CLEAN commit, not a red-intermediate+patch.

## B. The seal (on the CORRECTED gate)
mypy `-p quack_core.core.fs` = Success (38→0). DIFF-CLEAN = **zero (file,rule) pairs increased vs base fd36bff0; 31 findings removed net.** Master's ruling stands: DIFF-CLEAN is a set-difference, never a count — and this rev sharpens it one level: the set-diff must key on **(file, rule)**, NOT (file, line, rule), or a line-shifting change (wraps) produces false new-findings from pure coordinate drift. My first re-seal attempt gave a false 57-new from exactly this; the (file,rule)-multiset instrument is the robust form.

## C. Discipline ledger (instruments caught it, pre-push)
- The mock self-test caught 4 real script bugs before the live tree (v1→v4). Anchored-editor discipline working.
- The line-shift false-positive (57 phantom new) caught by suspecting the instrument (§6) when a surgical fix reported impossible new-violation counts. Fixed the instrument, not the (correct) fix.
- Both instrument lessons (count-vs-setdiff from Rev 19, setdiff-line-vs-filerule from Rev 20) are the same family: a comparison is only as valid as its key.

## D. Remaining DoD (what's left)
1. **SERVICE-CONTRACT.md** — write `core/fs/SERVICE-CONTRACT.md` (public FileSystemService contract; must contain "never raises").
2. **Re-declare R-1 SHIPPED** against the F13 whole-tree gate: `grep -rn '\.success\b' src/quack_core/core/fs/` core/fs-INTERNAL readers → 0 (NOT product-wide; the 52-read sweep is Master's migrate-fs-result-consumers-to-ok charter).
3. **Report whole-subsystem-green to Master** → his trigger for the A→B→C merge sequence + C's success/.data linter reactivation.

## Resume pointer
Boot §1: worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD **348872f2** (DIFF-CLEAN, DURABLE on origin — verify origin/feat/core-fs-completion contains it, rc=0). Upstream now correct (origin/feat/core-fs-completion). The type-debt cleanup is SHIPPED+sealed+pushed. Remaining: SERVICE-CONTRACT.md, R-1 re-declaration (F13 whole-tree core/fs-internal gate), subsystem-green report to Master. Do NOT push further without Master (merge is his, A→B→C). SOWs: commit yourself, Track-A path, supersede this rev's `^status: PROGRESS$`. last_head_work_repo 348872f2. Ruff config is at WORKTREE-ROOT pyproject ([tool.ruff.lint], ANN+E501, line-length 88).
