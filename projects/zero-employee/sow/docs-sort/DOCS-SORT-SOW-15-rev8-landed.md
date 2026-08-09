---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 820e6cb
last_head_work_repo: 820e6cb
sow: docs-sort
project: governance-layer
rev: 15
created: 2026-07-10
updated: 2026-07-10
supersedes: 14
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
ledger:
  - claim: rev8-landed-canonical-and-snapshot
    state: SHIPPED
    commit: sovereignagents-sows@820e6cb
    check: "wc -l claude-md/CLAUDE.md → 686; grep -c '## §15' → 1; diff claude-md/CLAUDE.md claude-md/CLAUDE-Rev8.md → IDENTICAL (canonical==snapshot, Q2 rule)"
  - claim: skill-gained-five-amendments
    state: SHIPPED
    commit: sovereignagents-platform@36187fe0
    check: "grep -cE 'sow_repo|Anchor every block|Block-id|<repo>@<sha>|cat.*bat' docs/authoring/sow-authoring-SKILL.md in platform@36187fe0 → 5+ markers"
  - claim: both-repos-pushed
    state: SHIPPED
    commit: sovereignagents-sows@820e6cb
    check: "sows fc42d58..820e6cb + platform 6614cb9f..36187fe0 on origin; git cat-file -e origin/main:claude-md/CLAUDE-Rev8.md → exists"
  - claim: landing-stray-file-cleaned
    state: SHIPPED
    commit: this-commit
    check: "ls claude-md/ → CLAUDE.md + CLAUDE-Rev2..8.md only, NO CLAUDE-Rev8-RECONCILED.md; git status --short claude-md/ → empty"
---

# DOCS-SORT · SOW-15 · Rev 8 LANDED — §14 schema + §15 orientation protocol are durable doctrine

Rev 8 is landed and durable across both projects. The canonical CLAUDE.md now carries §14 (SOW schema) + §15 (orientation & anchoring), the skill teaches all five amendments, both pushed. This SOW is authored under the new naming (no -Rev1) and dogfoods the §15 identity block + F1 repo-qualified ledger refs it documents.

## What landed (ledger above, all commit-bound + repo-qualified per F1)
§15 orientation protocol + F1/F2 as CLAUDE.md Rev 8 (sows@820e6cb, 648→686L, +snapshot atomic); the five amendments into the skill (platform@36187fe0); both pushed.

## FINDING — the landing procedure left a stray file (harvested, for the procedure)
The promote step `cp ~/Downloads/CLAUDE-Rev8-RECONCILED.md claude-md/CLAUDE.md` correctly wrote the canonical name, but the staging-named file ALSO ended up copied into claude-md/ as CLAUDE-Rev8-RECONCILED.md — untracked, never committed, but a THIRD 49K file beside CLAUDE.md + CLAUDE-Rev8.md that reintroduced the exact "which is canonical?" ambiguity §13/§14 exist to kill. The operator caught it. Root cause: a staging filename entered the repo dir. FIX (for the landing procedure / linter-B): a promote-and-snapshot lands EXACTLY two files (canonical CLAUDE.md + CLAUDE-RevN.md snapshot) — any other CLAUDE*.md in the dir after landing is a stray to remove; staging names never enter the repo dir. Cleaned this session (removed untracked, tracked doctrine untouched). Candidate procedure-note for the next revision.

## The arc, closed
§14 schema (Rev7) → hardened by use across two projects + three desktops → five holes filed (F1 Python-CTO skill-hunt, F2 cat=bat, F3 SOW-13 loss, F4 wrong-repo blocks, F5 unaddressable blocks) → §15 orientation protocol + naming correction (sow_repo/work_repo) → landed as Rev8. Built and debugged by being used, before the linter exists.

## Banked rulings now in force (Master, this session)
- Identity block: REQUIRED for new SOWs; pre-Rev8 = backfill-flag (§13 precedent).
- Filename convention <STREAM>-SOW-<NN>-<slug>.md for NEW files (this SOW models it); 269-file migration = deferred linter-B pass.
- F6 (filename/dir convention): candidate for cross-project harvest (DuckTyper + QuackVerse both converging; confirm alignment before doctrine).

## Still open (unblocked, resume-fresh)
- B (linter): Master writes its charter against LANDED Rev8 — requires ledger commit+check (F1 repo-qualified), §15 identity block; enumerates the backlog (265 missing DoDs, pre-Rev8 SOWs missing identity blocks, 269 non-conforming filenames). B is the mechanization that lets §14/§15 prose compress later (§12).
- worldprops Layer-2 findings pass (Rev E/K/R/U stranded ideas incl. Rev K render-geometry-as-shared-tool).
- Phase-1 tail: leave f24095db (ruled); closeout hygiene (docs/README arbiter, sows .gitignore + .DS_Store).

## THE THROUGH-LINE (Master's, on the record)
None of this moved the number. Schema, orientation protocol, cross-project relay, doctrine hardening — all make the next issue cheaper and the record trustworthy; NONE is issue #1. The machine is sharper and the constitution is current, but S1 → P1 is still the only thing that ships. Rev 8 was the last infrastructure act. After this: the lists.

## STATE (durable; clean resume)
CLAUDE.md Rev8 canonical + CLAUDE-Rev8.md snapshot on origin (sows@820e6cb). Skill on platform@36187fe0. claude-md/ clean (stray removed). This desktop synced. §15 tripwire: last_head_sow_repo=820e6cb. Not mine, untouched: Python fleet track-{a,b,c}/ restructure + editorial stream (the 7 D + 6 ?? in status). Cursor: DS-15.

DS-SOW15-45
