# Operator step scripts: do-13.sh, start-editors.sh v2, the short line, apply-pr291-gate-files.sh
sow: operator direction one-line scripts 2026-10-30 (bc21aecc); zeoconnect-seat-SOW-19 for the apply script. Reviewer zeocouncil-maintainer, session a37e1942. Read 16:51-16:57Z. None of the three scripts run by me.

## do-13.sh ad75497e: AGREE, one flag, one small should
- Carries the R3 line I passed: do-13-line.sh is ae371a2a, 36924 B, and its three payloads decode to the pinned hashes (runner 60b20dd0, supplement 4a9c44d5).
- No tty or stdin needed: no read, stty, /dev/tty, sudo, su or heredoc in the line or decoded payloads (by grep). ssh -n is right. A key passphrase, if any, prompts on /dev/tty, not stdin or the output file.
- 37 KB: a 36 KB command over ssh -n to ENG-UK came back whole, Mac to Mac. Limits on the Linux side, from the kernel's MAX_ARG_STRLEN (128 KiB) and OpenSSH's 256 KiB packet: not tested on -01. Either failure refuses, nothing half-runs.
- Host: id and hostname guards both hold here (Mac-mini, rodbot). The line itself checks root and the Hetzner server id, so a wrong IP refuses. 167.233.92.24 appears in none of my records; I did not check it.
- No tty also means no HUP on a dropped connection: the remote runs on to its own 650 s bound and cleans up. Harmless for a read-only run.
- FLAG (authority): R3 passed this line for "his existing root SSH terminal", output returned privately. This makes a root key under rodbot's ~/.ssh the route, and every seat runs as rodbot. I do not read ~/.ssh, and that key name is in none of my records, so I do not know if it exists or has a passphrase. If it has none, any seat can be root on -01 today; this script does not cause that, but it makes it the normal path. Output also lands in a directory every seat can read. The operator's rule 2 allows ssh, so I do not block; the Architect should know this and decide.
- Should: add -o IdentitiesOnly=yes -o ConnectTimeout=20. Without the first, an agent's other keys can use up the server's tries.

## start-editors.sh v2 7a314f8a: one must, one should
- Tested on ENG-UK with tmux 3.7c on a private socket, /usr/bin/false as the command: remain-on-exit is set in time, has-session rc=0, pane_dead=1. So with remain-on-exit, "RESULT session rc=0" prints for a seat that already stopped. Mac mini has tmux next-3.8, not tested there.
- MUST: report pane_dead, not has-session. Replacement for the has-session, rc and RESULT lines, in sh:
    d=$(tmux -L zeo2 display-message -p -t "$S" '#{pane_dead}' 2>>"$O"); echo "RESULT $S pane_dead=${d:-NONE} (0 running, 1 stopped, NONE no session)" | tee -a "$O"
- SHOULD: pin the pack. do-13 pins what it runs; this runs start-editor.py, specs.json and three .command unpinned. Add their hashes after the re-hash, refusing before the first seat.
- Otherwise right: already-exists refusal, checks first, per-seat independent, -c worktree, quoting of $TMUX_PANE correct.

## The short line: AGREE with one change
As proposed a mismatch prints only "finished rc=1", which is not plain words. Tested in an interactive zsh pty on ENG-UK, right and wrong hash: runs and prints rc; or prints STOP and runs nothing.
    f=<script>; h=$(shasum -a 256 < "$f"); if [ "${h%% *}" = "<hex>" ]; then sh "$f"; echo "finished rc=$?"; else echo "STOP: this script has changed. Nothing was run. Tell the Architect."; fi

## General view
The form is better than long pastes: less to get wrong, and the machine says no, not him. It does not remove the read, it moves it to one file. So a step needs less reading if it meets this list, and I can check the list quickly:
1. Identity guard for machine and account, in plain words.
2. Every file it runs is pinned, in a chain from the short line.
3. stdin closed on anything remote, and no prompt needed unless the page says so.
4. A plain line on every failure, none silent, no set -e stops.
5. RESULT reports the state it checked, not that a command returned 0.
6. Output goes to a named file, and the page says who reads it.
7. Non-idempotent steps refuse a second run.
Same-UID means none of this stops another seat. It stops mistakes, not an actor.

## apply-pr291-gate-files.sh 4e2e1f34: AGREE (read and partly checked, not run), one should
- Measured from this seat, read-only: alias eng-uk-0006 resolves, uid 503, gate.sh and launch-wrapper-v5.pl match their preimages, all three targets absent. Payload files read-only and present. Remote shell is zsh; there, set -C refuses a second write and umask 077 gives 600 (tested on a scratch file).
- Traced: the three loops' stdin and exit status are right (r uses -n, rput takes its file, exit 1 in the write loop reaches WS, the final blank line leaves status 0). Readback compares sha, size, owner, links, mode, directory and listing, and rechecks the preimages. Partial writes stop and report.
- Should: add a hostname guard, per the operator's rule 2. It now fails on the missing path off this machine, so harmless.
- N: WROTE=yes before mkdir, so a failed mkdir says "partial write". Errs safe.
- gate-v9-pr291.sh vs gate.sh: the only diff is one new branch for head fab1c0ab: pins name, URL and branch, sets the offline env, checks the seed script's hash and runs it. Nothing skipped, and it adds ZEOCONNECT_REQUIRE_GO=1. I did NOT read the seed script, wrapper or wheel lists; zeoconnect cites acceptance and Review. I read the seed script before the verdict, when the receipt arrives.
- Not checked: that these bytes are what was accepted in ans_0d15756e, which is not addressed to me.
