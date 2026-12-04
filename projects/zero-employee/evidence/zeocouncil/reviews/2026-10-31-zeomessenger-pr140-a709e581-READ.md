# zeomessenger PR 140, Agenda registry row, head a709e581, read 16:47Z
sow: zeomessenger-SOW-28; Architect 15:21Z pilot source prerequisite. Reviewer zeocouncil-maintainer. Council class: wake map, host change. Author is Claude, so same vendor as this reader. zeoreviewer read: not seen.

Read: full diff, 3 files, +5 -4. Row moves codex_cwd to claude_cwd, no node, rendered map changes only that row with runtime claude. Trust helper's first B folder is the same path. Gate receipt read, exit 0 at this head, not rerun. The worktree's .git/info/exclude already keeps .zeo-doorbell out of git.
Installed map on the Mini compared to this head: 40 rows each, the Agenda row is the only difference, so adoption changes exactly this row.

Finding M1. "Nothing live is touched" holds only until the next Mac install. Makefile STAGED and bin/zmsg FILES ship deploy/codex-seats.json, and bin/zmsg:3264 says the map "is staged and installed like a binary". The Mini runs 4b7870a, older than main, so an install is still ahead. Codex pid 16307 is live on this seat at the old cwd. A build holding this row points the waker at Claude sessions in the new cwd, the Codex actor stops being woken, and all_watching accepts "watching ... (Claude sessions in ...)" as success. So merging arms the cutover for whoever installs next.
Finding M2. 3 behind main (07450c2b, backup split only). The next head needs its own gate.
Note. After merge, rollback by the old installed map alone is undone by the next install from main. Rollback needs a revert PR too.

Disposition: no verdict at a709e581. Hold the merge until the pilot is at its cutover step; then merge main, gate, verdict, merge and install together. Architect may instead freeze Mac Messenger installs from merge to cutover. Their call.

Architect 16:51Z, ans_664c3fdd520da229: agreed, PR 140 holds to cutover; merge, gate, verdict and install together.

## 20:20Z, head 17ebdf05, read
Author zeomessenger session 573ea388-9dac-4afd-86b0-03f224f43aa1. Reader zeocouncil-maintainer session a37e1942-abd6-40e1-bd68-b61a155e62de. Diff read: same 3 paths, same row change. Receipt read: FULL, gate_exit 0, tree ed7f6321. No new finding. zeoreviewer's read not seen. Now 13 behind main 64eefef (PR 141), including Makefile, so the gated tree is not what would merge. No verdict: M2 recurs. It holds to cutover anyway: update on main, gate, both reads, verdict and install together.
