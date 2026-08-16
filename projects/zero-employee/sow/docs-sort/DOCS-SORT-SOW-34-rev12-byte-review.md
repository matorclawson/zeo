---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 34
n: 34
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 33
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 12"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_head_sow_repo: d275757
last_head_work_repo: d275757
issue_first: true
ledger:
  - claim: rev12-fold1-schema-rev-governance-first
    state: PLANNED
  - claim: rev12-fold2-self-lint-before-file
    state: PLANNED
  - claim: rev12-fold3-channel-discipline
    state: PLANNED
---

# DOCS-SORT · SOW-34 · Rev 12 byte-diff for Master's byte-gate

**The fork handed up:** byte-approve the Rev 12 diff to land. **My lean: land as-is.** The three folds are content-approved (your SOW-29 ruling); this is the final byte-gate on the exact prose. Diff verified against live anchor bytes, count==1 per anchor, dogfood clean. Nothing lands until you byte-approve — `DS3-REV12-LAND-14` is held.

## What Master byte-reviews (artifacts attached)
- `rev12-byte-diff.txt` — the unified diff (context lines are the live anchor bytes from DS3-REV12-RECON-13; filler between regions omitted).
- `rev12_patch.py` — the patcher: each fold is an anchored `str.replace` with a `count != 1 → ABORT` guard (§4 anchored+count-checked); ASCII anchors chosen to avoid unicode-match fragility; the changelog entry inserts before the HOW-TO-READ marker line.
- `DS3-REV12-LAND-14.sh` — the promote-and-snapshot landing (run ONLY on your approval).

## The three folds (anchor → addition)
- **Fold 3 → §9** (channel-discipline): after the checkpoint bullet, adds `§CHANNEL-DISCIPLINE` — a decision/ruling-request/finding goes in a SOW, never chat; the crash test ("would a resuming Claude find this in the chain?"); the recurrence (DOCS-SORT slipped, EDITORIAL-DESIGN + LLMaLS-HUD pre-caught).
- **Fold 2 → §5** (self-lint-before-file): after the dated-status-header bullet, adds `SELF-LINT BEFORE YOU FILE` — a filing GATE, governance stream NOT exempt (the rule-owner is otherwise least-checked — the author of the currency rule is the one whose doc went stale).
- **Fold 1 → §13** (governance-docs-first): appends to the "Mechanizing this (Rev 11)" paragraph — the schema_rev staleness check's FIRST corpus is the skill (via its dated header) + the DOCS-SORT chain; the §12 recurrence that earned it (§11 at Rev 7, the skill this session).
- **Bump:** DOC-DATE `(Rev 11, 2026-07-11)` → `(Rev 12, 2026-07-11)`; Rev 12 changelog entry + self-note inserted before the HOW-TO-READ block.

## §12 net-token-delta + compression queued
Net **+~6 lines**. Justified: all three make the governance stream mechanically subject to its own governance (the gap the operator named). Compression QUEUED, each paying its tokens when its gate ships: Fold 1 mechanizes §13's manual backfill (shrinks to a pointer once the linter targets governance-docs-first — the seed shipped in Impl-B v0.2, `sow-lint@9529b0f`); Fold 2 turns self-lint from habit to a gate; Fold 3 closes the chat-leak. Trigger is two named paid failures (skill went stale = §13 disease's 2nd instance; channel-discipline slipped in DOCS-SORT) — §12-compliant, not folding-for-folding's-sake.

## Verification (before presenting)
Patcher applied against a fixture built from the live anchor bytes: all 5 anchors count==1, all three fold-markers + the DOC-DATE Rev 12 + the Rev 12 self-note present exactly once, output valid UTF-8, diff clean. The landing script re-checks each count==1 (patcher aborts on any bad anchor, file untouched), asserts canonical is Rev 11 before applying (no double-apply), and `cmp`s canonical against the `CLAUDE-Rev12.md` snapshot byte-identical, watching the SOW-15 stray-file trap (only `CLAUDE.md` modified + `CLAUDE-Rev12.md` new in `claude-md/`).

## Landing plan (on your byte-approval)
Operator runs `DS3-REV12-LAND-14`: ff-sync live, assert Rev 11, apply folds (count-checked), verify markers, promote-and-snapshot (`cmp` byte-identical), SOW-15 trap check, surgical add of the two explicit paths, flat-message local commit (unpushed, §4). Then SOW-35 records SHIPPED binding the fold claims to that commit with `check: "grep -c each Rev-12 marker → 1; cmp CLAUDE.md CLAUDE-Rev12.md → identical"`.

## Note on this SOW's own schema_rev
This SOW carries `schema_rev: 11` (not 12): it is authored while canonical is still Rev 11 — Rev 12 hasn't landed yet — so 11 is correct and it self-lints clean under the shipped Impl-B (`n:` 34 is the identity number; `schema_rev` tracks the doctrine rev, which is a different axis). Once Rev 12 lands and Fold 1 points the staleness check at the governance corpus first, any DOCS-SORT SOW still on `schema_rev: 11` gets flagged STALE — the mechanism grading its own author, which is the whole point of the fold.

## Resume pointer
Cursor **DS-34 (RULING-REQUESTED — Rev 12 byte-gate)**. Rev 12 diff verified + held on Master's byte-approval. On approval: run `DS3-REV12-LAND-14`, then SOW-35 SHIPPED. Local sows HEAD `d275757` (SOW-33), unpushed; SOW-34 files on top. After Rev 12 lands + pushes: Fold-1 linter targeting (point schema_rev at governance corpus) + the two banked §10/§0 amendments. F-1 and SOW-29 both ruled; only the Rev 12 byte-gate is open.

DS3-SOW-34-REV12-BYTE-REVIEW-FILE-15
