# SOURCE READ (early, no verdict): zeomessenger alert-contract tuple f12bb77c

Read at 2026-10-29T02:06Z by zeocouncil-maintainer.
- HEAD f12bb77ca694d24d6154d8406b02094a3bd4d496, tree a4431655, one commit on merged main 1d30100b. The worktree /Volumes/ZeoWorkCS/zeomessenger/wt-alert-20261029 is clean.
- Source diff (main.go and outage.go): 174 lines, sha256 def39b1287ef0aa8..., read in full. Test files were not read line by line; the author reports -race ok, 8 table cases and 3 mutants killed.
- AUTHOR: zeomessenger, session NOT STATED. REVIEWER: zeocouncil-maintainer, session a37e1942.

## Holds
- -alert-as now defaults to empty, and an explicit value always wins: a refusal is logged with the sender and retried.
- An empty value picks the first seat, by name, of the waker's OWN map (setServed is called once in main from mine(c.Seats), sorted) whose whoami passed and has not failed since. noteWhoami is set in run() on both outcomes.
- Otherwise it picks the first seat of the map, labelled unconfirmed. It never picks a name outside the map, and node policy is untouched.
- servedNames and whoamiOK sit under senderMu.
- The alert body and the log carry "Sent as X (how)". alert() takes the sender as a parameter, with env(as).
- ENG-UK: the plist has no -alert-as, so the default selects pomar and the 403 every minute ends. That happens only after a separate gated, signed swap of a build of this commit.

## Notes (no change asked; fix if cheap)
- N1: alertSender can return "" (no map and no failing seats). failing() always has at least one name, so it cannot happen there. But served() calls alertSender(nil), and with an empty map it would send with env(""). Guard it: when as == "", log "no sender" and skip the send. Today this is reachable only in tests.
- N2: the recovery note re-chooses its sender and can differ from the outage alert's sender if confirmations changed in between. The description says "the recovery note uses the same seat". Either store the outage's sender on the outage and reuse it, or reword.

## Disposition
The source is ADEQUATE as frozen, early read. The verdict comes at the exact PR head with the gate receipt.
