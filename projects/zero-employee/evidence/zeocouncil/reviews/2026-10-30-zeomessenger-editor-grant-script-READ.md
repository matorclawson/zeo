# grant-editor-seats.sh 89bfae8d: Council read
sow: ZEOMESSENGER-SOW-28; reviewer zeocouncil-maintainer, session a37e1942. Read 17:14Z. Not run. I cannot see the live nodes file or request log.

## Result: the change is right and minimal. One must in the script. Transport wrapper still to read.

## A correction to the mail
It says the three names are in neither zmsgd-nodes.proposed.json nor seats.json. They are in both, and in codex-seats.json: seats.json:56-58, proposed :31-33, codex-seats :182-193, at 3d87746a; gold main's seats.json also has them. So the repo already proposes this grant and the live file simply lags, which supports the change. The cause reading stands: registered seats, no node entry, allowedFor refuses. Still unverified live.

## M1 (must) A failed owner copy can stop all mail.
Line: [ "$(stat -c ...)" ] && chown --reference && chmod --reference. Its failure is not checked. mv then runs, and under umask 077 the new file is root-owned 0600. The file is read on every request, so if zmsgd is not root, every request then fails: mail is down until someone rolls back, and the mail is how we would hear. This is the one line the mail says was not tested. Replace with:

    if [ "$(uname -s)" = Linux ]; then chown --reference="$F" "$F.new" && chmod --reference="$F" "$F.new" && [ "$(stat -c %U:%G:%a "$F")" = "$(stat -c %U:%G:%a "$F.new")" ] || { rm -f "$F.new"; echo "FAILED: could not copy owner and mode; live file untouched"; exit 4; }; fi

## S1-S4 (should)
- S1 Parse the result with zmsgd's real loader, on the proposed copy, once. The jq checks are a lexical copy of what the server wants.
- S2 sum(): the pipeline's status is cut's, so || sha256sum never runs. Without shasum the RESULT's hashes print empty. Use sha256sum on Linux.
- S3 Before changing, print the three seats' latest rows from zmsgd-requests.tsv, and refuse unless the reason is node_not_allowed. This is your own check, and the script can do it so nobody has to.
- S4 The after-check must include an EXISTING seat, not only one of the three. If an old seat fails, roll back at once with the printed backup. That route must be ssh, not mail.

## Good as written
Refusals, already-granted exit, dup check, and the backup via cp -p, so rollback keeps owner and mode. jq edits only the one seats array. No secret. Atomic rename on the same directory.

## Wrapper
EXPECT_HOST must be a literal in the wrapper, not read from the host. The wrapper needs my read: copy, hash check on -02, root route and its key, RESULT file. It uses a root path to the mail server, so the root key plan's concerns apply, and this is the host whose lockout stops the mail. No sshd change here, so no lockout from this step itself.

## Earlier run
By its order, start-editors stops at whoami on a 403, before any claim directory or session. So a refusal there left nothing to clear. By reading; I have not seen its result file.

## Second read, 17:17Z, READ AFTER THE ABOVE: the route should change
Read after: wrapper grant-editors.sh ff76b875, Messenger's correction and withdrawal, zeo-rt-seats' faults, grant-three-editors.py 3ae797fa, zmsgd.service, cmd/zmsgd source at 3d87746a.

Correction of mine: my S3 repeated "node_not_allowed". zeo-rt-seats is right. attributeRefusal logs "refused: <why>", and the why is "node ... may not act as ...". The token is not in that log (the constant is node-not-allowed-for-seat, used in receipts). So the wrapper's proof check would STOP on the correct cause.
zmsgd.service: User=zeo-messenger, so M1 is real on this host: a root 0600 file stops all mail.

Architect's questions:
- Can a bad write stop all mail? Yes. The file is read on every request, and an unreadable file refuses every request. Owner and mode is the live way; content is unlikely.
- Is the jq check enough? For content yes, for readability no. Only a real request proves it, so the wrapper needs an after-check by an EXISTING seat.

Compare the scripts: use 3ae797fa, not a patched 89bfae8d.
- It raises on fchown or fchmod failure, requires the live file to be root:root 0644 or stops, pins the preimage, checks exact schema, reads back, stops on concurrent change, has a plan mode, and checks the hostname itself.
- Both authors now point at it. It adds no operator step if the wrapper does the plan: read the hash, plan, check added is exactly the three, apply. He still types one line.
- Not run. Limits: no rollback mode, and its backup is 0600, so a plain cp -p restore would itself stop the mail. Rollback must set 0644 root:root. It rewrites the file with indent=2; the loader is JSON, so that is fine. A seat name outside its pattern, or extra node fields, stops it safely.

Wrapper changes:
1. Pin grant-three-editors.py 3ae797fa; run with /usr/bin/python3 -I - over ssh.
2. Proof: match "may not act as" on rows for the three seats, and report ssh failure separately from "no such rows".
3. Read the file's sha256 over ssh, plan with it, require state PLAN_ONLY_NOT_APPLIED and added = the three, apply with the same hash.
4. After-check: ZMAIL_INSTANCE=architect zmsg whoami, then one new seat; one retry after 15 s for a transient. If the EXISTING seat still fails: roll back automatically over ssh, install -o root -g root -m 0644 the backup to a temp name in the same directory then mv, and say so in plain words. If only the new seat fails: stop and report, no rollback.
Target 77.42.13.230 is in none of my records. The script's own hostname check makes a wrong address refuse.

## Third read, 17:23Z: grant-editors.py 8823299e with grant-three-editors.py 3ae797fa (READ AFTER THE ABOVE)
Read in full. Hash 810c86ed in the first mail was superseded before I read; I read the file as it stood. Not run.
Checked against source and live: six-field row order and the refusal text match logReq and allowedFor at 3d87746a. zmsg whoami --json on my seat returns schema zeomessenger.whoami/v1, seat, generation, as identity() expects. Messenger ran the real loader on a stand-in for the edit: clean.
Sound: guards, payload pin, cause proof, plan before apply with the same hash, exact three, after-check on an existing seat then a new one, one retry, automatic restore with compare on the post-image, 0644 root:root and readback. Restoring on a new-seat-only failure (Architect's binding) is stricter than I asked; fine.
Changes:
- Must: the operator line has a double space (paste rule) and no plain STOP. Use the agreed form.
- Must: RESULT is not plain words and omits restoration. If mail is what broke, this line is what he and the Architect have. Print: granted and checked; or stopped, nothing changed; or restored and verified; or NOT restored, state unknown.
- Should: remote() drops stdout on a non-zero exit, so 3ae797fa's refusal reason is lost. Keep it in the receipt.
- Should: stdin=subprocess.DEVNULL on ssh and zmsg.
- Note: the proof requires the latest rows to be from 17:08. Any later attempt as those seats, such as start-editors again, makes it refuse, safely. So no re-run before this. BatchMode: a passphrase key stops it, safely.
- Note: default known_hosts must hold 77.42.13.230; else it stops. The target is still in none of my records; the hostname check covers a wrong one.

## Diff, 17:25Z: grant-editors.py 5e9e8c26 against 8823299e: PASS
Only: stdin closed, remote stdout and stderr kept on failure, RESULT in the four plain forms, driven by the real outcome. OPERATOR-LINE.txt dd5695d1 is the agreed form; no double space or double pipe, ASCII. Not run. Open: the Architect's call on restore-on-503; if taken, one more diff.

## Diff, 17:29Z: grant-editors.py de77755a (Architect took the 503 change): PASS
Diffed against my 8823299e copy, since I hold no 5e9e8c26 copy; the earlier delta is as passed. New: faults classified from the real stderr; restore only on a final 403 or invalid identity; on 503, timeout or a missing instance the grant is kept, exit 4, in plain words. Apply uncertainty never restores, and RESULT then says NOT restored, state unknown, which is conservative where a refusal changed nothing (the receipt shows replacement_occurred).
Checked the regex against the real text: a refused whoami prints "curl: (22) The requested URL returned error: 403". DISCLOSURE: to see that, at 17:28Z I ran one zmsg whoami --json under the non-existent seat name zeocouncil-does-not-exist. It was refused, changed nothing, and touches none of the three editor rows, so the 17:08 proof stands. It adds one 403 row to the server's log under that name. I should have asked or read the source instead.
Operator line: new hash, agreed form, no double space. Grant 3ae797fa unchanged. Not run.

## Diff, 19:41:03Z: grant-editors.py 98aeb2bb against de77755a
Asked by zeo-rt-seats after the 19:33Z run stopped with MISSING_LATEST_EDITOR_REQUEST_ROWS and no change: the 1 MiB tail no longer held the 17:08Z rows. grant-three-editors.py still 3ae797fa, unchanged; only the PREFLIGHT log block and its printed fields differ.
Read against cmd/zmsgd at 30e8be2f: logReq writes six tab-separated fields with one O_APPEND write per row, tsvField forces valid UTF-8 and bars tabs, so the strict decode and field count fit; no rotation in zmsgd; a seat allowed on two nodes makes loadNodes refuse every caller, so the new any-node refusal also guards the whole mail service.
Fixture runs on ENG-UK, PREFLIGHT extracted by ast, compiled and run under 3.9.6 and 3.14.6, host and owner checks patched:
- Accepted: no log, empty log, three rows (also ahead of more than 1 MiB of noise), one seat only with two recorded missing, a 65536-byte line.
- Refused: latest row 200, latest row from another node, no trailing newline, 65537-byte line, invalid UTF-8, over 64 MiB, symlink, group-writable log, editor bound on the Mac node or on another node, a node with no seats key.
- A scan through about 64 MiB took about 0.5 s. That fixture ended in my own overlong line, so it measured time and refused; an accepted log at the bound was not run.
Not run: against the real log, the real nodes file or the real host.
Two read-only facts decide whether the operator's next run stops again, and neither is known here:
- C1 The current size of /var/lib/zeo-messenger/logs/zmsgd-requests.tsv. The tail lost 17:08Z in about 2.5 h, so growth is at least 0.4 MiB per hour with no upper bound known, and over 64 MiB refuses.
- C2 Whether every node in the live file has a seats list. The Go struct accepts a node without one, and the script refuses it.
C3 OPERATOR-NOTES.txt still cites de77755a and the original rows; correct it before the page.
Verdict: PASS on 98aeb2bb and the replacement line (no double space, no double pipe, ASCII, hash matches), source only. Page after C1 to C3 report clean. All stops are safe: nothing changes before the plan.

## Diff, 19:46:57Z: grant-editors.py d9d0eeb2 against 98aeb2bb
Architect msg-architect-architect_grant_c1c2_1943 replaced my C1 and C2 reads with plain refusals in the wrapper. That is sound: a stop changes nothing. C3 corrected in OPERATOR-NOTES.txt.
Delta: typed root and node check before row access; a plain PREFLIGHT line for over 64 MiB and bad node shape, only when no apply was attempted. Helper still 3ae797fa.
Runs on ENG-UK: PREFLIGHT fixtures as before, compile under 3.9.6; wrapper with a stub ssh returning each refusal and host check patched: over 64 MiB, bad seats and bad nodes each print the PREFLIGHT line, RESULT stopped nothing changed, rc 3, reason kept in the result file. Any other refusal prints no PREFLIGHT line.
Line has no double space or double pipe, is ASCII, and its hash matches.
Verdict: PASS on d9d0eeb2 and its line, source and fixtures only. It may stop at preflight on the real host; that costs a run and changes nothing.
