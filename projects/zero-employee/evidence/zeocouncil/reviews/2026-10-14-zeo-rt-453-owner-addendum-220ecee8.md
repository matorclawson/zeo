sow: zeo-rt#453 (parent #433/#451)
# Interim zeocouncil design decision: continuation v4 owner addendum (rodriveracom/org-zeroemployeeorg@6c40cffb:projects/zero-employee/design/DRAFT-continuation-v4-owner-addendum-20261014.md, sha256 220ecee825d1c6c46896b2d967e0decf3e92abd7bbece50d2c3d39decef0ed56): option (a), an explicit paused_sow projection, with conditions C1-C6. The six-row decision and M1-M7 of my #451 record stand.
A review subagent verified the hash, that f3ff583e..6c40cffb is add-only with v4 byte-identical, and the published validator; I re-read status.go:138-153 and :188-201 at zero-employee e9dbd756. Nothing run.
Why (a): the published validator already accepts it. offline/queued needs active_sow null, state not ACTIVE and the three receipt digests (:142-151); PAUSED needs active_sow null, paused_sow and next_step (:188-191); the published 8f58 fixture's "paused" case covers PAUSED/offline, so Messenger's qualified consumer renders it today. It matches requirement v3 rule 2 ("its last PAUSED one with what is left") and brings in v7's retention (L109) and the >24h paused chase (L137).
Why not (b): relaxing :143 changes a closed contract's meaning, which is a successor schema in practice (new fixture pin, both sides re-qualify); meanwhile old consumers show every resting-offline seat as "ledger unavailable", and a lax one may read active_sow + offline as a live seat and promise delivery.
Conditions:
C1 the writer's own record keeps a retained assignment distinct from a voluntary pause (rest kind, awaited event id, rest start, clock quality); every queue, admission and revival decision reads the seat chain, never the status projection (v7 L57-59).
C2 the mapping is exact: state PAUSED, lifecycle offline (or queued, C4), active_sow null, paused_sow and last_sow = the retained SOW, next_step from the checkpoint, wake_event = the awaited event id, reason and blocker_owner carried, all three receipt digests. The next fixture adds this positive case and the negative PAUSED/offline with active_sow set.
C3 the automatic 2h transition can't ask the model for a checkpoint, and v7 L77 refuses a pause without what remains: WAIT and HELD records (not only BLOCKED) carry the full checkpoint, else the transition refuses and the seat is chased.
C4 a SOW queued for a seat holding a retained assignment: revive on the retained SOW if its event fired; otherwise the Architect decides or the writer does v7's single-record atomic switch. Never two assignments (v7 L75).
C5 the awaited event arriving while the offline intent is pending: cancel the intent if the stop wasn't issued; otherwise finish stop and release, then revive under a new generation (Q4). Unknown clock, event or effect stays online rest or pending reconciliation (addendum L29).
C6 "without an event" means the awaited event or a real-progress transition; heartbeat answers and mail touches don't reset the 2 hours.
Messenger's alternative (ans_fcfd, reported by zeo-rt: OFFLINE/offline with paused_sow retained) also validates (:198-200 doesn't forbid paused_sow) but uses OFFLINE's line and loses next_step; the council prefers PAUSED/offline, and either way the exact line goes through the frozen-fixture review.
Effect on #451: the addendum closes the slot-holding half of M1 (the rest bound); the rest of M1 (who records HELD, typed WAIT), M2-M7 stand. It names the Architect as Q3's incident admitter; M3's recording and escalation are still needed. Its line citations are 1-2 lines off (actual 142-152, 188-191, 198-200).
Not verified: Messenger's d7258a5/53 checks; the Architect messages cited; Pomar's contract.

## CORRECTION (2026-10-14, ~00:20Z): the mapping is (a'), the resting state kept, not PAUSED
The decision above mapped a retained offline assignment to PAUSED/offline. That's wrong, for three reasons:
- v7 L137's "paused >24h" chase would fire on a wait the Architect intended.
- The "last eligible PAUSED" selection would revive the seat before its event arrives (wake still blocked, idle, offline again after 2h: a loop).
- PAUSED would silently change meaning (v7 L75 "pause leaves no ACTIVE task"; v4 L37 PAUSED is recovery data). That is a semantic schema change with no change in bytes.
Corrected decision, still within approach (a) and with no schema change: keep the resting state. state = WAIT | BLOCKED | HELD, lifecycle = offline, active_sow = null, last_sow = the retained SOW, paused_sow = null, reason, blocker owner and wake_event kept, all three receipt digests required. The published validator accepts this (offline :142-151; Done/Blocked/Wait/Held need last_sow and a reason, :192-195; last_sow == active_sow is checked online only). The line renders "WAIT: <last_sow>, wake: <wake_event>". PAUSED/offline stays for genuinely paused tasks, OFFLINE/offline for an empty queue.
Cost: a fixture and grammar addition. WAIT/BLOCKED/HELD with offline are in neither 8f58 nor 835f, and v4's table rows say /online. Add the rows, positive cases and negative cases for every unlisted pair (this closes #451 M6, which becomes load-bearing), and Messenger requalifies against the new pin.
Conditions revised:
- C1 stands: the writer keeps the canonical retained assignment, and last_sow is derived from it.
- C2 becomes the mapping above.
- C3 stands: the checkpoint is needed for handover.
- C4 stands, and under (a') starting a newly queued B works, with A kept retained (v7 L125).
- C5 and C6 stand.
- Added C7: the projection stays online/<rest state> until the stop and release receipts are verified, so the 2h path is projectable.
- Added C8: a wake by mail binds to a specific message or thread id, so that arbitrary mail doesn't revive the seat (v7 L32).
Messenger's OFFLINE/offline variant loses the rest state and wake. It is not preferred.
