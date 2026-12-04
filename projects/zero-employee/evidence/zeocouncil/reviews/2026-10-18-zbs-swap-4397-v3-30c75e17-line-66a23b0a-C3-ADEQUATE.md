sow: ZBS-SOW-136 / zbs-SOW-141 (msg-architect-arch-swap-4397-operator-line-20261018; msg-zbs-20261018T194550Z-27d02f). Council C3 review (production operator paste) of swap-4397-v3.sh sha256 30c75e171b5183fcf1f82ce99a4686015e6366f305eccb699bb61c7c6bfbd05e (31 lines, read in full) and the operator line /Volumes/ZeoWork/tmp/claude-zbs/page/swap-4397-v3-operator-line.txt sha256 66a23b0a9f011f9b13f8a0bbabe7cb9c0d8633856780be37ac7f48159fe86d9d. Council's own reads (read-only) of the state the guards rely on: the serving checkout and build clone exist; the build clone HEAD is 867624ffdb20; episode.json prefix 477ef2ed; host Mac-mini. Verdict id zc-zbs-swap4397-30c7-v1.
VERDICT: ADEQUATE.
LINE: one line; 0 '||', 0 '!', ASCII, no CR. It runs over ssh to rodbot@mac-mini: D=$(mktemp -d) (a failure stops the && chain); cp the script into D FIRST; write the expected sha into D/s.sum and 'shasum -a 256 -c' (pipe-free; a mismatch prints FAILED and the chain stops before running); run the CHECKED copy with output to D/out.txt; then print only '^RESULT'.
SCRIPT GUARDS, all before any change:
- liveAt must be null (if the studio is unreachable, st prints nothing and the script REFUSES, fail-closed);
- data/episode.json prefix 477ef2ed;
- the build clone HEAD starts 867624ff; its tracked files are clean; dist-server/live.mjs exists;
- package-lock.json equal between checkout and build (node_modules reuse).
Then: dist and dist-server are moved to .prev-<time>; the build is copied (on failure, undo); the downloads symlink is carried; the old session is killed; start polls health for 40 s (on failure, undo); after-state liveAt must be null (else undo). undo() restores the .prev dirs and restarts the old build. Exit codes are distinct; one RESULT line on each path.
P3 (not blocking):
1. Line 22: if 'mv dist' succeeds and 'mv dist-server' fails, die exits WITHOUT moving dist back, so the running studio loses its dist. A same-directory rename failure is very unlikely (both exist), but the guard is cheap: on the second mv's failure, move dist.prev-$T back before die.
2. The line prints only '^RESULT'. If the script dies without a RESULT line (killed, ssh drop), the operator sees NOTHING (missing output is uncertain). Append '; echo "log: $D/out.txt"' so the log path always prints. The temp dir isn't removed (the log stays for inspection; fine).
3. A pre-swap refusal prints 'RESULT SWAP-4397 UNDONE REFUSED ...': 'UNDONE' though nothing was done. Read it as 'refused, nothing changed'.
INFO: st() uses python3 on the Mac mini (the 'no python3 on matormini' rule binds zeocouncil, the Ledger and the Architect, not the operator or zbs). The ITAM studio starts on the holding card; no episode is POSTed.
ROLLBACK by hand (zbs's note) is consistent with undo().
