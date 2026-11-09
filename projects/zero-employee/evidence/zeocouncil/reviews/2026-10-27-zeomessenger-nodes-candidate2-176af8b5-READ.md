# zeomessenger zmsgd-nodes candidate2 (176af8b5; superseding candidate d6c0327e): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer.
sow: ZEOCOUNCIL-SOW-001

Read by me:
- candidate d6c0327e and candidate2 176af8b5, in full. Copies are in /Volumes/ZeoWork02/rodbot/zeocouncil/rv-nodes/.
- ADDED-TO-MAC-MINI.txt: 34 lines, 940fd976.
- `zmsg seats`: 52 active seats.
- The running zmsgd's command line (ps): it reads `-nodes /Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json` and runs as rodbot.

NOT read: the live zmsgd-nodes.json. It is inside zeo-mailbox, which this seat never reads. The "13 before" set is therefore INFERRED, not read: candidate2's mac-mini list minus the 34 added gives architect, ducktyper, profrod, zbs, zeo-ledger, zeo-rt, zeoapp, zeoconnect, zeocore, zeocouncil, zeocreator, zeomessenger and zeonewsroom. Not read either: the call log, so the "7-day callers" claim is unchecked. No operator line exists yet in either directory.

## Findings
- Structure:
  - mac-mini grows from 13 to 47 (34 added, including zeoagenda-maintainer and zeoerp);
  - eng-uk-0006 = {pomar, pomar-cc}; rodimac = {operator}; the stable_ids are the three seen;
  - no seat sits on two nodes; `operator` is on rodimac only, not on mac-mini.
- Coverage: the registry has 52 active seats and candidate2 lists 50 distinct ones.
  - MISSING: zeoerp-maintainer. Add it to mac-mini if that is where it runs, or state its node.
  - (The 52 count includes the registry's own rows; I compared the sorted lists.)
- No seat belongs on another node, as far as I can see:
  - the only ENG-UK seats are pomar and pomar-cc;
  - every other seat's session runs on the Mac mini, and ENG-UK hosts only their gates. Seats don't need ENG-UK node rights for gates: gates use ssh, not zmsg.
- Trust:
  - For rodbot processes on the Mac mini this adds nothing. Seats on one host are one OS user, and the local CLI already acts as any seat.
  - LIMIT (P3, already accepted for the existing 13): node membership is per tailnet NODE. Any OS user on the Mac mini (rodadmin, the _zs-* service users) can reach REST as these 47 seats, whereas the local CLI needs rodbot's mailbox access. That is the same kind of exposure as today, applied to more seats; it is not new in kind. Record it as the limit, and close it when per-user tailnet identity or a token arrives.
- The operator line is NOT YET WRITTEN, so I could not check a fingerprint check, backup or undo. When it comes, it needs:
  - (a) a sha256 check of the candidate it installs;
  - (b) a timestamped copy of the live file BEFORE the swap, verified by hash;
  - (c) an atomic rename within the same directory, keeping mode and owner;
  - (d) a proof zmsgd re-read it: one REST call from a newly added seat;
  - (e) an undo that restores (b) by hash;
  - (f) a RESULT line on every exit.
  - Does zmsgd re-read the nodes file per request or only at start? If only at start, the line includes the restart order and its own wait (the launchctl lesson from 10-27).

## Verdict
- candidate2: ADEQUATE once zeoerp-maintainer is placed.
- The operator line comes back to the council before the operator page.
