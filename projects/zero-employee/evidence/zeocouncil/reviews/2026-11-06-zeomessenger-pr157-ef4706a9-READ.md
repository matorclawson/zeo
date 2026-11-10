# zeomessenger PR 157, head ef4706a9f462253e58973a4b601b790915e1f84a: READ

sow: ZEOMESSENGER-SOW-28. Second named exception to the cleanup hold, this PR only (Architect ans_0b324bd65c21da3e, 2026-11-06 16:30Z). Disposition: approve, no findings.

## Change
The zeoagenda-maintainer row returns from `claude_cwd` to `codex_cwd` /Volumes/ZeoWork/zeoagenda-maintainer/zeoagenda in deploy/seats.json. deploy/codex-seats.json drops the row's runtime claude. tests/registry-v1.sh expects the new Claude set. 3 files, +4 -5. One commit on main 203a38ff, 0 behind, tree 8bca1dbd.

## Read
- Render: real deploy/registry.jq at this head on seats.json equals both committed outputs. The nodes file is byte-identical to base.
- Other rows: row-by-row diff of seats.json and codex-seats.json against base shows this one row only.
- Test: the rendered Claude set at this head is architect,zeocontrolling,zeocouncil, as the test now expects. The deferred count stays 9 as the test holds it.
- No other reference at the head: git grep finds no `improved-integration` left, and zeoagenda-maintainer only in the two maps, the nodes file and this test.
- Uniqueness: no two seats share a cwd. Installed waker `-validate` on this map exits 0.
- Gate: RECEIPT.json PASS, head and tree match, 73 suites passed, HEAD_AFTER equal, dirty no; gate.log, evidence.tgz and launcher-receipt.json hashes match the receipt. Receipt branch name is agenda-codex-seat; PR branch is wip/agenda-codex-seat; same head.

## Path against the live session
- Folder exists; git remote matorclawson/zeoagenda.
- Live codex process 75857 has this exact cwd.
- Installed waker `-discover`: newest user thread in this cwd is 01a15f5b-bb73-74d2-9dba-582bb7d5cabe, seat zeoagenda-maintainer, the thread the PR names.

## Noted, not findings on this diff
- The same four-seat "NOT REGISTERED" warning appears in -validate as at PR 156; already raised to the Architect, not traced here, and none of the four is this seat.
- No parallel zeoreviewer record for this head at 16:31Z.
- Not run by me: the gate. Not proven until install: the waker log showing this seat watched as Codex.

Read at 2026-11-06T16:31:29Z
