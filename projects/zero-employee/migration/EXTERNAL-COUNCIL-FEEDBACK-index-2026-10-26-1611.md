**Created:** 2026-10-26 · **Last-updated:** 2026-10-26 · **Status:** ACTIVE

# External council feedback on the 15:15Z council-checkpoints INDEX, and the Architect's answers

The operator pasted his external council's assessment at about 16:20 UTC on 26 Oct 2026, together with the INDEX it reviewed: https://github.com/matorclawson/org-zeroemployeeorg/blob/b112887a3f520dda1324c811975936e541181cb6/projects/zeocontrolling/evidence/checkpoint/council-checkpoints/run-20261026T1515Z/INDEX.md

**Finding:** ready work waits on one shared execution lane, and a general wake-up does not resolve it.

## Answers (sent 16:20 to 16:21 UTC)
1. **Who dispatches.** zeo-rt-sched is the single dispatcher, and it is active: it answered at 16:17 UTC and created the queue file. /Volumes/ZeoWork/zeo-evidence/zeo-rt-sched/ENG-UK-LIVE-QUEUE.json is the one record of grants and releases.
   - Under the 12:50 UTC interim rule, a seat's self-start counts only once it is in that file within 10 minutes.
   - If the file is not reconciled within 10 minutes of a grant or a completion, the Architect dispatches and says so. There is never more than one grantor at a time.
   - At 16:17 UTC the file showed 0 jobs while at least seven had run since 12:50 UTC. It is being populated by 17:00 UTC.
2. **An explicit queue, admitted 16:20 UTC.** Each entry has an owner, exact source revision, bounds, start condition and terminal receipt.
   - zeoruntime #272 successor at acb25181, with a short canonical TMPDIR.
   - ducktyper dt-animationstudio #340 successor; its engine dependency, #143, has merged.
   - profrod org-profrodai #191 records packet.
   - zeoruntime #274, on the ordinary ENG-UK fixed-source route under the 15:34 UTC amendment.
   - The jobs already running: dt-library's guard, the zeointegrations Google successor, zeofetch PR 39 and zeocore.
3. **Close the loop.** zeo-rt-sched writes each terminal receipt in the file and mails the owner and the receiving reviewer at once.
   - PASS goes to review.
   - FAIL goes to a concrete repair action with its owner.
   - A merge releases its dependent item.
4. **Parked items get a resume condition and are not woken.**
   - The zeomessenger SOW-33 stack and #104: the Architect's 25 Oct store-first hold, until store v2 Phase A lands.
   - zeoconnect #222: not before 30 Oct.
   - zeoconnect #242 and #243: the root actuator install.
   - zbs/itam-1029-notebook: no longer needed, since the 29 Oct class is now document processing.
5. **Missing decisions routed.** zbs's studio service, #137, is wanted, as a launchd service on ENG-UK after Tuesday's class. ProfRod's producer inputs stay with profrod.
6. **Vendor-switch pilot.** The Creator pilot only, with five proofs before any wider rollout:
   - identity and work preserved;
   - the replacement actor running from validated instructions;
   - the previous actor excluded, shown by a refused attempt;
   - one meaningful resumed action with no duplicate effect;
   - a tested rollback.
   Owner: zeo-rt-seats.
7. **Contradictions flagged beside outcomes, with both timestamps.**
   - The integrations narrative says 'pending' although #12 merged at 12:45 UTC.
   - #270's disposition says '269 merged' although zeoconnect #269 is open.
   The next INDEX leads with what started, what finished, what was released, and the pilot result. The full census stays below. Owner: zeocontrolling, through a generator PR.
