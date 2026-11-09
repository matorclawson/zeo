# zeomessenger PR 156, head c241b5d6c800847d0c4d18d9f1e2c1e0a65dd959: READ

sow: ZEOMESSENGER-SOW-28. Exception to the cleanup hold, Architect p1 of 2026-11-06 08:12Z. Disposition: approve, no findings.

## Change
Five `codex_cwd` values in deploy/seats.json and the same five `cwd` values in deploy/codex-seats.json. 10 lines in each file; nothing else. One commit on main 069fafa7, 0 behind, tree 0402dcf8.

## Read
- Render: real deploy/registry.jq at this head on seats.json equals both committed outputs (codex map and proposed nodes).
- Uniqueness: no two seats share a cwd. Installed waker `-validate` on this map exits 0.
- Old paths: all five recovery folders are gone from disk.
- Gate: RECEIPT.json PASS, head and tree match, 73 suites passed, HEAD_AFTER equal, dirty no, gate.log, evidence.tgz and launcher-receipt.json hashes match the receipt. hermetic-v1 skipped on ENG (no live mailbox there). Receipt branch name is seatmap-moved-folders; PR branch is wip/seatmap-registry; same head.

## Five paths against live sessions
The waker matches `cwd` by exact string against Codex's thread rows, so each path was read three ways: the folder and its git remote, the live codex process cwd (lsof), and the installed waker's read-only `-discover` (newest user thread in that cwd, seat from its own commands).

| Seat | Path | Process | Thread, seat |
|---|---|---|---|
| zeo-rt | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoruntime/worktrees/rt-codex-recovery | 64275 | 01a0ffc3, zeo-rt |
| zeoapp | /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp | 78594 | 01a101c3, zeoapp |
| profrod | /Volumes/AIPEMedia1/code/profrodai/profrod-site/worktrees/profrod--author-public-gate-20261104 | 57403 | 01a101cd, profrod |
| rasa | /Volumes/AIPEMedia1/code/rasahq/rasa-community | 27694 | 01a1023d, rasa |
| ducktyper | /Volumes/AIPEMedia1/code/ducktyper-ai/org-ducktyper-ai/main | 52774 | 01a101c7, ducktyper |

All five exact, and each session already names its own seat, so the waker's identity check has what it needs.

## Noted, not findings on this diff
- ORG-CODE-LAYOUT-PLAN-2026-11-06.md item 1 moves rasa-community and zeoapp again at the next Codex restart. The map must change first, or these seats go unserved again.
- The validate run warns that four mapped seats are not registered: dt-brandedimage-maintainer, dt-comic-slides-editor, dt-animated-comics-editor, dt-hud-editor. None is in this diff. Not traced: the run gave no -zeo, so this may be how -validate reads registration.
- No parallel zeoreviewer record for this head was found at 08:13Z.
- Not run by me: the gate. Not proven until install: the waker log showing the five served.

Read at 2026-11-06T08:15:11Z
