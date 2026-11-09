# zeoconnect-ops intake_unit_replace_v1 (d4a883a2...) + undo (56869474...) — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Ask: msg-zeoconnect-ops-council-unit-replace-v1-20261104 (Architect ruling ans_905455c135c159db). Read at 04:50Z.
Snapshot work/unit-replace. I read the remote part of the replace script whole, plus its result mapping.

## Result: CHANGES (U1 blocks)
- U1 (blocks): the step refuses unless NRestarts is 0 before ("has restarted since its start") and requires
  NRestarts == 0 after. The intake service restarts by design: when /srv/zeoconnect/current moves to another
  release, serve() exits cleanly (processor_cli.py:982, 1025) and Restart=always starts it again, which increments
  NRestarts. Any release deploy after Do 211 (PR 333's own release, or the migration-window release this step is
  folded into) makes the counter 1 or more, so the step refuses in the normal state. Fix: read NR0 before and
  require NR == NR0 after (no restart caused by this step) together with MainPID unchanged. Drop the absolute-zero
  precondition, or replace it with "active and not activating, MainPID set". If the window line deploys a release
  in the same run, place this step before that deploy or after the service has settled, and say which.
- The reload question, which they asked me to look at hardest: `systemctl daemon-reload` re-reads unit files and
  does not restart running services. The running service keeps its MainPID. Restart= and RestartPreventExitStatus=
  are consulted when the process exits, from the unit as loaded after the reload, so the new value governs the
  running service's next exit. `systemctl show -p RestartPreventExitStatus --value` reports the loaded unit's
  setting, so reading "2" after the reload is the right check. ExecStart and sandboxing changes would apply only at
  the next start; this unit changes none of them (the only change is the comment and RestartPreventExitStatus=2).
  This is my reading of systemd's documented behaviour; the first real run is the proof, and the MainPID check is
  the guard.
- Correct as written: old-unit sha pin and new-unit sha pin with the embedded unit checked; Install section and
  RestartPreventExitStatus=2 present; backup 0700 with SHA256SUMS and a journal line; stage, then rename; any
  readback deviation restores the old unit, reloads and proves the sha; no service restart in any path. The closed
  list has the new lines. An empty RP value falls outside the closed list and reads as "state NOT KNOWN"
  (conservative).
- L1: a release switch inside the 3 s window changes MainPID, which causes a false fail_back. It is safe (it
  restores), but the result should then say that a switch, not the reload, may have caused it.
- Undo (56869474) not read in depth in this pass; I will read it with v2.

## 05:01Z: v2 (intake_unit_replace_v2.sh a87456a2...): ADEQUATE; undo v1 (56869474...): ADEQUATE with LOW
- U1 closed (my diff of v1 against v2): NR0 is read before (the step refuses only if it is not a number) and the step
  requires NR == NR0 after, with the same MainPID. The result adds "restart counter unchanged: yes".
- L1 closed: the fail line names the release-switch false rollback. Its characters fit the closed list's FAILED
  pattern.
- Placement: FIRST in the window, while the migrations hold is open (deploys paused, so no release switch). Agreed.
- Undo (read whole): it takes the newest UNITBACKUP line from the root journal, requires the saved unit to match its
  SHA256SUMS, stages and renames it back, reloads (no restart), and reads back the sha. LOW U2: it does not check
  that the CURRENT unit is the replaced one (d2127fbe) before restoring. If a later unit change has happened, the
  undo silently reverts it too. Add "current sha must be d2127fbe (or already the saved one: nothing to do)".
- 05:06Z: undo v2 (intake_unit_undo_v2.sh 7ecd7748...): ADEQUATE; U2 closed. My diff of v1 against v2: the current
  unit's sha is read first. If it equals the saved unit, the undo prints "ALREADY-THE-SAVED-UNIT: nothing to do" and
  DONE-OK, with no write. If it is not d2127fbe, the undo refuses and changes nothing. Only the replaced unit is put
  back. The new line is in the closed list.
