# Combined merger config step, zeo-rt, at bfab6e4d: Council read
sow: Runtime715 / Merger03. Reviewer zeocouncil-maintainer, session a37e1942. Read 18:37Z: transaction.py b8064a82, operator-entry.py 1fdbed67, manifest f908a239, line 0246cf7e. Nothing privileged run.

## Verdict: sound. One small fix, the agreed line form, and a rollback line ready before he runs it.

## Measured
- The change. From the live config (be05f65b, 33225 B) I built the target with jq alone, applying only the stated additions, and got exactly 37f56664, 33693 B. The sorted diff is the four prefix rows and the dt-brandedimage repo row. Nothing else. 51 repos live, as the script requires.
- Merger's loadConfig at 8f0196c5, read: the new rows pass. All prefixes end in / and do not overlap architect/; each repo is in scope; the expiry is unchanged.
- Quoting. On ENG-UK, Python 3.9.6 and zsh: the nested su and sudo strings render and parse, argv is as intended, and transaction.py parses. Nothing was executed.
- rodadmin exists, in admin, shell zsh. Staged files are byte-exact and world-readable under 0755 parents. Not exercised.
- Live explain, read-only as rodbot: binary 7e66521a, source 8f0196c5, complete, not stale, run, live. Both targets show head as pinned, held, PROVENANCE_INVALID. So the script's fields and its "before" check match today. PR states open at those heads.

## Architect's questions
- Only the rows needed: yes, measured above. Doorbells' ducktyper/ matches its PR 1 branch and PR 66's lane row; the other two match their PR branches.
- su route and read: right by reading and syntax test; a real login is untested. A failure stops before sudo. rodadmin's first sudo asks for the password again.
- Can failure damage the config or stop the merger? Write is atomic, pinned to the old hash, with a backup. Any failure before the rename leaves live untouched. After it, only the reviewed bytes are live, and they pass loadConfig. So no by reading. But if those bytes misbehave in a way I missed, there is no ready way back (F2).
- App scope: this is what merger.ready false means. A config row is not access, and nobody can read the merger App's repo list from a seat. Effect, by reading: merger.Pass works from register lines per candidate, so a repo the App cannot reach holds only its own PRs, as PRUnreadable or RulesUnreadable. It does not affect others. Safe to include; full onboarding stays false, as stated.
- Plain RESULT: acceptable; the status names read plainly, and it says not to assume a merge.
- Real explain afterwards: yes, but see F1.

## F1 (must, small) The pass check is not bound to the new config. zeo-rt-seats found this and I agree.
finished_at >= mtime accepts a pass that began before the write. Such a pass shows the old result, and the loop then breaks with CONFIG_APPLIED_PROVENANCE_STILL_HELD: a false finding that sends people chasing nothing. before_pass_id is stored but never compared. Fix without new machinery: explain already gives started_at. Require p.id != before_pass and started_at >= mtime. Second-resolution stamps make it wait one more pass in the worst case, which is the safe side. The public digest stays NOT_COMPUTED; do not claim it.

## F2 (must before he runs it, no change to these bytes) A rollback line.
operate('rollback') exists, but main refuses anything but apply. If a problem shows up later, recovery should not be improvised at root: a cp -p of the 0600 backup would leave config 0600. Prepare now, not paged: a second pinned line that loads the same transaction bytes without running main and calls operate('rollback'), same su and sudo chain. I read it by diff.

## F3 (must, no code) Use the agreed short line.
f=/Users/Shared/.../operator-entry-1fdbed67....py; h=$(shasum -a 256 < "$f"); if [ "${h%% *}" = "<hex>" ]; then /usr/bin/python3 -I "$f"; echo "finished rc=$?"; else echo "STOP: this script has changed. Nothing was run. Tell the Architect."; fi
The proposed line works but it is a dense Python one-liner, and a mismatch prints a traceback. The operator asked for no weird lines.

## Flag
Interim expiry is 2 Nov 00:00Z, about 53 hours away. After it, unmerged PRs not authored by a role App lose this route. The script rightly does not extend it. The Architect should already have the date on the page. PR 66 lists doorbells' seat too and is not installed; separate.

## Diff, 18:46Z, at a51e5f36: transaction 8449175f, entry ae925146, lines b94dbb29 and 909f0fab: PASS (READ AFTER THE ABOVE)
Nothing privileged run. Staged files match. Live config still be05f65b.
- F1 closed: id != before_pass, started_at >= mtime, finished >= started. Only those lines changed in the transaction. The public digest is diagnostic only and not claimed.
- F2 closed: rollback line reserved, same chain, loads the same bytes without main, calls operate('rollback'), which rechecks the backup hash and keeps the live file's mode and group, so 0644 is restored. Prints a RESULT or a plain STOP. Not paged.
- Both chains render and parse: on ENG-UK, Python 3.9.6, zsh -f; ADMIN_APPLY and ADMIN_ROLLBACK come through shlex.join unchanged, and the root code and rollback's inner code parse. Not executed; a real login and sudo stay untested.
- F3 partly: the line now prints a plain STOP, but it is still a Python one-liner. It works. The agreed form runs the same entry with no hash change, and the Architect chooses:
  f=/Users/Shared/zeo-operator-715/merger-combined-8449175fa141/operator-entry-ae925146b76b.py; h=$(shasum -a 256 < "$f"); if [ "${h%% *}" = "ae925146b76bbf8a81cbd05944dd249f42dcf1fdd64f8cc86943f3820fd51980" ]; then /usr/bin/python3 -I "$f"; echo "finished rc=$?"; else echo "STOP: this script has changed. Nothing was run. Tell the Architect."; fi
  With no argument the entry's mode is apply. Rollback: the same with "$f" rollback.
Expected result: PROVENANCE_CLEARED_... or a plain hold; anything else, keep the result file and read it.

## Rodadmin fallback at dfcd12b1, read 19:24Z: entry a0594569, line a644cfd4 (READ AFTER THE ABOVE)
Transaction 8449175f byte-identical. Two old entries returned 1 before the transaction; config still be05f65b. Nothing privileged run by me.
Run on ENG-UK as rodbot on a scratch copy, with root and host checks patched and RESULTS pointed at scratch: the embedded root code runs. As the wrong user the entry says STOP, rc 3.
- M1 measured: the start receipt and main's final result share a name: merger-combined-<seconds>-<pid>. If main ends in the same second, the final write raises FileExistsError: "RESULT FILE UNAVAILABLE", and the outcome is left only on the terminal. It happened on the first run, a quick refusal. A fix that keeps the transaction's bytes: wait over a second boundary in the entry's root code between start receipt and main.
- M2: the reserved rollback still goes through the old entry's su child, the very path that returned 1 twice, and this entry takes no argument. So there is no working way back. Add a rodadmin rollback entry with the same pre-sudo and root checks, not paged.
- S: page it with both steps, and "type exit afterwards". The rodadmin shell should not stay open in his terminal.
- Sudo refused before root: no file; the terminal is the record. Accepted as stated.
Also: PR 41's raw log matches: 220701 B, 2fbda1ea, FULL_SOURCE_RESULT names head 54caa611.

## Rodadmin fallback at 59373c0b, read 19:44:10Z: apply entry 9d4a9768, line 2b86d2bb; rollback entry 05be582e, line 479c8d0b (READ AFTER THE ABOVE)
Transaction 8449175f byte-identical. Git blobs at 59373c0b and the staged copies match the manifest hashes. Apply entry differs from a0594569 only by the comment, import time and the wait. Rollback entry equals the apply entry except mode and the operate block.
Run on ENG-UK as rodbot on a scratch copy of both entries and the core, with root, host and owner checks patched, PARENT and RESULTS at scratch, sudo dropped, OLD and NEW set to fixture hashes:
- M1 closed. Apply refused quickly: start receipt and final result were two files with the same PID in different seconds, rc 3, config untouched. Clock frozen: STOP, rc 3, start receipt only, no transaction.
- M2 closed. Rollback from NEW: config restored to OLD, mode 0644, no temp left, rc 0. Already original: rc 0. Other config, bad backup, no backup, lock present: ROLLBACK_NOT_CONFIRMED_RECONCILE, a result file, rc 4, config unchanged.
- Should closed in the manifest's page sequence.
Lines: no double space, no double pipe, ASCII. The stage directories are 0755 and the files 0444.
Not run: real sudo, real root, rodadmin's shell, the apply path past explain (core unchanged since my diff PASS), the real config.
Verdict: PASS on 9d4a9768, 05be582e and both lines, source and fixtures only. Page the apply line with su - rodadmin first and exit after; the rollback line stays reserved. Live inputs are in the mail.
