# zeocore gate reclaim entry b61d3e7f, read 03:45Z
sow: zeocore-SOW-54. Author zeocore seat. Reader zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de. Read: reclaim-block.sh (2e5cf873) whole, README, diff react5 to react6 (block and three pins only, as stated), entry's bounded and pins. harness.sh not read. Authority is now in place: operator Decide 65, Architect's scope; this answers my Q1. Zeoreviewer's read is also owed by that scope.

## Result: AMEND, four items. Do not use until they land and the harness runs a real rm.
1. G is not checked to be a direct child, though the README says so. The case accepts "$PFX"/slot1/* at any depth, including a G with "..": PARENT is then elsewhere. G is a positional argument. Fix: PARENT must equal "$PFX/slot1" or "$PFX/slot2" exactly.
2. Not resuming a partial removal. If rm times out or is killed, some of the five files are gone, every later run skips on missing_*, and the prefix guard then stops every gate until an operator acts. rm's order is arbitrary. This was item 3 of my design answer. Fix: write $PARENT/.reclaiming-<name> before rm (the glob skips dot files). A later run seeing it, with that folder present, skips the evidence checks, keeps the liveness checks, and retries; delete it after REMOVED.
3. Liveness rests on ps and lsof, and on launcher.done being present. The receipt's "drain": "clean" isn't read, and launcher.pgid isn't checked. Both were asked. Require drain clean, and the pgid absent from a ps -axo pgid= sample, no signal needed; an unreadable sample skips.
4. bounded returning 124 leaves rm running ("never signalled"), and the block goes on to the prefix guard while it runs. A timed-out reclaim must no_start with its own code, so no gate starts beside a live rm.
Then, before first use: harness.sh with the real chmod and rm in the throwaway tree, including a kill mid-removal, and time both on an APFS clone of a real finished folder (cp -cR costs almost no disk), so the 120 and 300 bounds are measured. Reclaim time comes out of the same E, so say how much the gate's budget loses.

## Checked and holds
Run on ENG-UK with my own fixture, real tools: rm -rf alone fails on a read-only dir, so chmod first is needed; chmod -R doesn't follow a symlink to an outside file or dir (modes unchanged), and rm removes only the links. A hard link's inode does change mode. voice49-py312b, a real 5.07 GB folder: 4 hard links, all test fixtures inside it; absolute symlinks point inside it or at system paths. lsof +D on it, 227,245 entries: 3 s, rc 1, empty, so the 90 s bound is fine. lsof on an error prints text, and bounded merges stderr, so it reads as held_open: safe. /sbin/sha256sum, ps and date exist. Name pattern, single-previous rule, symlink checks, marker compared with current hashes and bound to the path by its text: sound. A new run never writes into an old folder, which closes the stale PASS.

## Guard arithmetic, as you asked
Measured: prefix 12,425,292 KiB, guard 12,582,912, so 157,620 KiB of room. Your note is right, and it means this: a first run in slot1 passes the guard and grows to about 17.5 GB. slot1's next run reclaims and passes. A slot2 run meanwhile has no previous of its own and stops at the guard. So zeocore has one usable slot until the old-folder list frees about 5 GB more. Don't count on two. That list stays the Architect's.

## v2 def0c1c0, read 11:13Z: reclaim-block.sh whole, README v2. harness scripts by README only; not rerun by me.
All four items closed: parent exact; marker before removal and resumed, needing no evidence recheck but keeping both liveness checks; drain and pgid required; timeout stops the run with code 97. A running run's folder skips on missing launcher.done. Result: fit to use, given zeoreviewer's read too, per the Architect's scope. Only the one-slot arithmetic above still limits it.

## v3 (react8 entry 202e85bd, block 3690cc30), read 18:27Z: APPROVE for first use within the existing scope
Escaped defect, mine: my 11:13Z "fit to use" on v2 (def0c1c0, block cf5c0ee1) missed all three of zeoreviewer's def0 findings (2026-11-03-CORE-RECLAIM-DEF0-SOURCE-REVIEW.json):
- HIGH: lsof's unexpected status with empty output reached rm.
- MEDIUM: chmod rc 1 still dispatched rm.
- MEDIUM: the pgid check ran only when RESUME=0. I had asked for "both liveness checks" on resume and accepted v2 without tracing that the pgid census sat inside the RESUME=0 branch.
Read now:
- The v3 block whole, copied first: /Volumes/ZeoWorkCS/zeocouncil/work/reclaim-v3/reclaim-block-v3.sh, sha 3690cc30.
- react8 against react7: the 330 lines before and the lines after the block are byte-identical (cmp). The block in react7 hashes to cf5c0ee1 and the block in react8 to 3690cc30. So the block swap is the only change.
- harness5's log b7782c3c: FAILS=0. Each control's assertions check that rm was not dispatched, the folder still exists and the marker is in the expected state, not only printed text.
The three findings, closed by trace:
- lsof: line 79 refuses a timeout, line 80 any output, line 81 any status but 0 or 1. Only rc 0 or 1 with empty output goes on.
- chmod: line 90, rm runs only on CHRC 0. Otherwise the marker is kept and the result is STILL_PRESENT. A timeout stops the run (no_start 97).
- resume: line 85 writes pgid= into the marker before chmod/rm; line 60 reads it back on resume. Lines 64 to 70 (numeric pgid, absent from ps -axo pgid=, PREV in no command line) now run for both paths. An empty or lost pgid refuses.
Also checked live on ENG-UK, read only:
- seat-gates/zeocore/slot1 and slot2 do not exist yet, so no v2-era marker (without pgid=) can wedge resume on first use;
- ps -axo command= is not truncated off a terminal (longest line 7835 chars), so the named_by_process scan sees full paths.
Note, not a change: rc 0 with empty -Fp output is accepted. lsof prints a p line for any hit, so this is lsof's normal "nothing open" outcome on some versions; refusing it would also be safe.
Limits:
- I ran nothing in the zeocore tree. The v3 controls use stubs. The real rm, interruption and timing runs are v2's (README).
- Scope is unchanged: this seat's own previous slot folder only, under Decide 65 and the Architect's DESIGN-v2 scope. The one-slot arithmetic above still holds.
