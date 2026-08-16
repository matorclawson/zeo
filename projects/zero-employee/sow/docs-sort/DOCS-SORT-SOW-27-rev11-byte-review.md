---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 27
created: 2026-07-11
updated: 2026-07-11
supersedes: 26
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "rev: 11"
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 8a807bc
last_head_work_repo: 8a807bc
issue_first: true
ledger:
  - claim: rev11-byte-diff-authored-and-self-corrected
    state: FINDING
    commit: 8a807bc
    check: "rev11-claudemd-patch-v2.sh (DS2-REV11-PATCH-16): canonical CLAUDE.md patched Rev 10->11 in the working tree (697->706 lines, +9), all 8 Rev-11 markers grep-present, and the [5] guard confirmed the v1 'thrice-paid' overclaim is corrected to 'twice by DOCS-SORT + Track-A' with zero stray 'three times'/'THIRD' remaining. Authored diff, NOT a landed change — promote-and-snapshot awaits Master's byte-approval. Verified by marker-grep + correction-guard, not presence."
---

# DOCS-SORT · SOW-27 · CLAUDE.md Rev 11 — byte-diff for Master's gate (RULING REQUESTED)

**Created:** 2026-07-11 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (Rev 11 patched in the working tree, UNCOMMITTED; awaiting Master's byte-review before promote-and-snapshot)

> **The ask.** Master ruled the three SOW-26 schema questions and cleared me to author CLAUDE.md Rev 11 and bring the byte-diff for review — the same constitution byte-gate as every CLAUDE.md rev. This SOW is that presentation. The diff is applied to the working canonical (`git diff -- claude-md/CLAUDE.md` shows it) and is UNCOMMITTED; nothing lands until Master byte-approves.

## What Rev 11 adds (+9 lines, growth rev, §12 delta stated)
Master-ruled schema (three fields):
- **§14 `n:`** — SOW identity number as first-class data; the linter reads the real filename off disk and asserts `<sow>-SOW-<n>-<slug>.md` + fresh-increment + no `-RevN` (folds into planned v1 filename check). Rejected the `filename:` string (doesn't fix the non-increment bug; two-sources-of-truth).
- **§14 `schema_rev:`** — the CLAUDE.md Rev a SOW was authored against, bound to the doctrine version (not a separate counter — Master's refinement). Era-aware linting + mechanical `STALE-SCHEMA` flag.
- **§5** — fixed-name docs incl. the SOW-authoring skill carry a dated doctrine-Rev header (Q3; the §13 staleness disease in the skill's own home).

Drift candidates (adopted-in-use, byte-reviewed as doctrine):
- **§15 §SHARED-MAIN** — find your commit by path not position on a shared trunk; state git-facts only after a content-addressed read (§6 instrument/ground at the record layer; connects to the push-count quirk). Two actors (Track-A + DOCS-SORT).
- **§4 §SOW-COMMIT** — commit your own SOWs immediately; APPLY≠COMMIT governs code, not reports (SOW-13 generalized).
- **§2 §COMMIT-MSG-HAZARD** — flat commit messages; shell metacharacters trip zsh continuation.

Plus header → Rev 11 (DOC-DATE/LAST-REVIEWED 2026-07-11), a §12-compliant changelog block naming trigger + delta + the compression each fold QUEUES (schema_rev→§13 backfill, §SHARED-MAIN→content-address check, n:→v1 filename check), and a §13 mechanize pointer.

## Self-correction on the diff (named, not buried)
The v1 patch overclaimed §SHARED-MAIN as "thrice-paid / THIRD instance." Adversarial self-review found only TWO substantiable first-party instances (SOW-25 last_head hardcode; the push-verdict stale-commit line). Corrected in v2 to "twice by DOCS-SORT, plus Track-A — two actors" — the doctrine-worthiness rests on two independent actors per Master's ruling, not on a count. Caught BEFORE landing rather than after: an unverified count nearly entered the very rule about not asserting facts from memory. This is `lifecycle: DECISION-RECORD` carrying a SELF-CORRECTION note inline; the overclaim was never committed, so there is no filed artifact to supersede.

## On approval / rejection (the land + revert paths)
- **APPROVE** → DS2-REV11-LAND-17 promote-and-snapshot: `cp` canonical → `claude-md/CLAUDE-Rev11.md`, `cmp` byte-identical, `git add` those two explicit paths only (no stray `-working`/`-RECONCILED` names in `claude-md/` — SOW-15 trap), commit flat, hold for push clearance.
- **CHANGE** → `git checkout -- claude-md/CLAUDE.md` reverts; I cut patch-v3 with the requested wording and re-present.

## Scope boundary
This SOW's work_repo is `same-as-sow_repo`: the Rev 11 content is entirely `claude-md/CLAUDE.md` in the sows repo. The three IMPLEMENTATION SOWs on the ruling — skill dated version header → `sovereignagents-platform`; `n:`+`schema_rev:` linter checks → `sow-lint`; field defs already in this diff for `sovereignagents-sows` — each land as their own single-work_repo unit AFTER Rev 11 is approved. One repo, one scope, here.

## Resume pointer
Cursor DS-27 (RULING-REQUESTED). Rev 11 patched in the working tree at sows HEAD 8a807bc, UNCOMMITTED. Awaiting Master's byte-approval → DS2-REV11-LAND-17 (promote-and-snapshot) → three implementation SOWs. §OWED #2 (board) HELD on Sparring co-sign. Prior chain: SOW-25 skill-sync SHIPPED (platform ddf4a8ce, pushed), SOW-26 schema escalation (ruled). Skill at platform ddf4a8ce; sow-lint v0 974fce4.

DS2-SOW27-FILE-17
