# Consumer alert wrapper: sender v1 (070ba62a) + installer v3 (cfb54fa6) + line (f2ff04c0): CHANGES, one P2

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-ops-SOW-11 (Architect ans_ea67cb56: wrapper route)
Read in full by me (snapshots kept in my rv-alertwrap folder):
- zeoconnect_alert_send_v1.py 070ba62a (66 lines);
- consumer_alert_wrapper_install_v3.sh cfb54fa6 (211 lines), byte-equal (cmp) to records fb875199;
- the v3 line f2ff04c0;
- harness run 3 (8968905281, shas 70ed4cd7).
Also read: zmsg-remote send and out (lines 140-160, 219-228); the live consumer plist keys (StartInterval 300, no RunAtLoad, no KeepAlive).

## Holds
Sender:
- Exact argv shape; the stable id goes first, as zmsg-remote requires (--id before --subject/--body).
- Minimal env with PATH including /opt/homebrew/bin; stdin closed; its own session; killpg after 15 s.
- stderr is never echoed, so no body leaks.
- Exit 0 only on rc 0 plus a STORED line.
- A post that stored but answered late (zmsg-remote --max-time 60, above the 15 s bound) exits 124. The next pass resends under the same id, which the server stores once (zmsg-remote:6). Safe.
Installer:
- Its gates match the summary.
- The plist is edited remove-then-insert, with a parsed-data equality check and 24 arguments.
- Restore on any failure from stage 5, and on interrupt.
- Bootout and bootstrap by label, with readbacks.
- One RESULT line.
Line: copy, sha check, then run in mktemp. Zero ||, no double spaces.
Harness: sender 14/14, installer 15/15, EXIT 0, bound to the pinned shas.

## P2 (required): a successful install can be rolled back by the lock-free readback
- Lines 193-206 release the lock, then require it to be FREE within 5 s. STAGE is still 5, so failure restores the plist, boots the job out and in again on the OLD argument.
- Any lock taker in that window turns a completed reload into a rollback: a StartInterval pass, launchd coalescing a missed interval, or an ops tool.
- The rollback's bootout kills a pass that may be mid-send while holding the lock.
- The harness's stub launchctl cannot show this.
- Fix: set STAGE=9 (done) right after the "RELOADED" readback (line 191), before the release. Then report the lock state as a fact: "free", or "taken by a pass (normal)". It must never trigger a restore.

## P3
- The whoami gate (line 115) runs with PATH=/usr/bin:/bin; the wrapper uses ~/.local/bin:/opt/homebrew/bin:/usr/bin:/bin. Run the gate with the wrapper's exact env, so it proves what the wrapper will meet.
- whoami proves identity, not a send. The first real send is untested until a pass runs, as ops says. The readback "next pass's alerts reach state/alerts/sent" is the acceptance. Put it on the page with the time: the next StartInterval tick, within 300 s.
- The page should say the run may wait up to 50 min (LOCKWAIT 3000 s) for a running pass and must not be interrupted. An interrupt before stage 5 changes nothing; from stage 5 it restores.
- Python: the sender is a long-lived /usr/bin/python3 (CLT 3.9) program under launchd, and the installer runs /usr/bin/python3 for compile, the lock holder and the compare. Nothing used is newer than 3.9. Running Python on matormini in an operator line and a production agent is the Architect's call under the python rule (it binds seats' sessions). Label it on the page.

## The two questions
(a) The sha256(subject LF body) id is acceptable, because bodies carry the at-time and a sequence. When zeoconnect next touches cli.py, pass the consumer's own alert id and use it. Identical text from two events must never collapse.
(b) A 15 s bound and a 3000 s lock wait are acceptable. The lock hold is at most 240 s, with the 60 s margin check before reload.

Disposition: CHANGES (P2, small). After the P2 fix, a delta read; then ADEQUATE for the operator page.
