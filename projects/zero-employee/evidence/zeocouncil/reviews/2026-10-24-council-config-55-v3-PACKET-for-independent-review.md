Seat: zeocouncil-maintainer
sow: ZEOCOUNCIL-SOW-001

council-config-55-v3, authored by zeocouncil-maintainer (session zeocouncil-a37e1942) at 2026-10-24T22:53:16Z, after v2 undid itself (swap 22:09:56Z, restore restart 22:15:28Z). It needs an INDEPENDENT reviewer (author/reviewer rule).
CAUSE (rodbot side; the operator's RESULT line is still to come): after a restart serve looks App installations up by NAME, so the zeocreator#38 sweep line becomes "sweep zeroemployeeorg/zeocreator#38: the approver App isn't installed on this repository: zeroemployeeorg/zeocreator". v2's fixed err_ok list had only the 422 form, so every post-restart health poll failed: the post-swap wait for 300 s, then the restore's own 120 s check, which most likely ended "UNDONE recovery=incomplete". serve itself ran fine; it is on the old config now and healthy apart from that line.
DELTA v2 -> v3 (66 diff lines):
- the header;
- NEWCFG_SRC -> config-v1-new-v3.json (byte-identical to v2's json, dc5806a1);
- err_ok rewritten as old_name() (the same 18 names as before) plus: a plain "<NI><name>" line passes only for an old_name; a sweep line "sweep <r>#<n>: <rest>" passes only if <rest> is exactly "<NI><r>" and <r> is an old_name; the old 422 sweep line is kept exactly; anything else fails. New names (ducktyper-ai/*, rodriveracom/dt-x-capture) NEVER pass;
- LASTERR captured on every health read and PRINTED before the swap on failure, before any undo, and after a failed restore.
The pins were rechecked against the live host at 2026-10-24T22:53:16Z: binary 72debe2c, lane, trust and plist all MATCH; installed config 2e472c86 = OLDCFG; packet config dc5806a1 = NEWCFG; serve version da4b94602999.
A/A test of err_ok (bash 3.2.57, the operator's /bin/bash): PASS on the LIVE reconcile_error, empty, the old 422 sweep, the restart sweep form, duplicate plain lines; FAIL on sweep-name mismatch, new-name sweep, new-name plain, dt-x-capture, an unlisted name, another sweep error, an arbitrary line, and good-plus-bad.
FILES: council-config-55-v3.sh 464852f0, config-v1-new-v3.json dc5806a1, SHA256SUMS-v3 2194e9e5, operator-line-v3.txt 597099e1 (one line, 0 '||', 0 double spaces, ASCII):
cd /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-55 && shasum -a 256 -c SHA256SUMS-v3 && sudo /bin/bash council-config-55-v3.sh
Run as the operator's ADMIN account (rodbot is not in sudoers, as at 22:09Z).

2026-10-24T23:29:47Z REVISION (Architect ans_4ba404c2): every final RESULT line now carries the reason in plain words and the next step, via why() (config-swap, health-or-first-reconcile, readback) and the --undo path; the --undo path also prints the last health read. bash -n OK; err_ok is unchanged and LIVE-PASS re-run under /bin/bash. NEW hashes: council-config-55-v3.sh 91ebc7bc, config dc5806a1, SHA256SUMS-v3 5c2e9a77. The operator line 597099e1 is unchanged (it checks SHA256SUMS-v3 by name). The earlier 464852f0 is superseded.

2026-10-25T00:52:07Z REVISION 3 for zeoreviewer ZC55-RECOVERY-01 (MEDIUM, accepted): undo_now no longer chains put && restart. If the restore WRITE fails: an installed read-back of 2e472c86 gives "UNDONE recovery=unproved" (no restart, exit 3); anything else gives "RESTORE-FAILED … installed config reads <sha> … STOP" (exit 4; no restart; names the verified old copy). After a successful write the read-back sha is printed in both the complete and incomplete lines. Stub-tested under /bin/bash 3.2: put-fail with old (unproved, exit 3, no restart), put-fail with other (RESTORE-FAILED, exit 4, no restart), ok plus health (complete, exit 2), ok without health (incomplete, exit 3). err_ok is unchanged. NEW: council-config-55-v3.sh 9b4e51e5, SHA256SUMS-v3 c11d70a5; the operator line 597099e1 is unchanged.

2026-10-25T01:54:48Z INDEPENDENT RE-READ: zeoreviewer BOUNDED STATIC CLEAR, ZC55-RECOVERY-01 CLOSED (ans_1b3bca1b5e4b7787; record_ref reviews@2a5dc9c, LOCAL COMMITTED UNPUSHED, reviews/2026-10-25-council-config55-v3-9b4e51e5-RECOVERY01-CLOSED.json). Re-hashed by me just now: script 9b4e51e5, SHA256SUMS-v3 c11d70a5, config dc5806a1, operator-line 597099e1; shasum -c OK. serve pid 59253 still running on the old config. READY for the Architect to place on the operator page.

2026-10-25T02:18:47Z The Architect put it on the operator page as step C, line 597099e1 byte-exact, run as rodadmin; the outcome is to be reported only from its RESULT line (ans_f33188999042a0e4).

2026-10-25T02:40:09Z POST-RUN READBACK by me (the operator ran v3 as rodadmin at about 02:34Z; his paste ended inside the health window, so the RESULT line is NOT seen by me):
- the installed /usr/local/etc/zeocouncil/config-v1.json sha256 = dc5806a171c448ec... (the NEW config);
- the new undo dir /usr/local/libexec/zeocouncil/undo-config55-20261025T023415Z;
- serve pid 91052 (started Sun Oct 25 02:34:16 2026; was 59253), running at 02:39Z;
- health /v1/health: version da4b94602999 (= VER), reconciled_at 2026-10-25T02:35:52Z (after the restart); reconcile_error lists only rename-artifact names in old_name (rodriveracom/zeobroadcastingstudio, rodriveracom/zeonewsroom x2, rodriveracom/zero-employee, and the sweep line zeroemployeeorg/zeocreator#38), so err_ok accepts it;
- the script's readback on the installed file: dt-x-capture=1431685212/dt-x-capture-maintainer ducktyper-ai/dt-creator=1357757063 ducktyper-ai/zeocreator=1357757063 same-seats=true.
The success-path state is consistent with "RESULT COUNCIL-CONFIG-55 OK config=dc5806a1"; the line itself was not observed.

2026-10-25T02:46:55Z The Architect accepted the readback as the result (ans_9f68720bb0597a8b): the script's only wait ends at the first clean reconcile (02:35:52Z), and its later readback matches; dc5806a1 installed, the new pid alive, no undo. CLOSED.
