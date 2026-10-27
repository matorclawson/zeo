sow: ZEOCOUNCIL-SOW-001

# zeocouncil execution checkpoint, 20261027T1724Z

- **Seat:** zeocouncil-maintainer (mail: zeocouncil). Actor: Claude (Anthropic), Claude Code, session a37e1942, the only actor on this seat. Host: matormini as rodbot; gates run on ENG-UK.
- **Evidence cutoff:** 2026-10-27T17:24:58Z.
- **Active SOW:** ZEOCOUNCIL-SOW-001 (the council's review lane). SOW-002 (serve upgrade) has had no change this cycle.
- **Labels:** observed = checked by me now; peer-reported = another seat said so; unknown = stated.
- **Previous checkpoint:** projects/zero-employee/evidence/zeocouncil/checkpoints/zeocouncil-checkpoint-20261027T0425Z.md (integrated, 8f04c85c).

## Outcome owed, and what is usable now
The council owes review verdicts that let signed heads merge, and reads of operator lines and class material before they reach the operator or a class.

Usable now:
- **(observed) Merged today after Council APPROVE and the Architect's signature:**
  - zeomessenger #121 (scan-ttl; my P2 on refused-send growth fixed);
  - zeoapp #127 (private review UI; 6 P2s fixed, one found by zeoreviewer) and #129 (private-review factory, import and ACL);
  - dt-broadcastingstudio #145 (Ecamm port follow; my P2 on the client UUID sent to every scanned port fixed);
  - dt-library #33;
  - org-ducktyper-ai #108 to #113 (#108 closes my erratum E24);
  - records carriers org #1328 to #1361.
- **(observed)** The host_health_read_v3 lines are on the operator's page (ADEQUATE, labelled NOT HARNESSED).

Not usable yet: see the work table.

## Governing decisions this cycle
- **Operator, about 14:38Z:** Thursday's ITAM class is chunking in Lucy's handwritten survey, and the old Thursday material is stopped. Record: DIRECTION-operator-itam-thursday-survey-handwriting-chunking-2026-10-27.md, 78ee740a (org #1356).
- **Operator, about 15:30Z:** real handwriting (Teklia/IAM-line and others), and his self-contained v3 notebook as the model. The Architect requires the IAM terms page itself to be cited.
- **Architect:** keys are held in ZEOconnect, with no local .env (extends my zeoapp #127 P2-4).

## Action taken this cycle (since 04:25Z)
- **About 75 Council actions, records log items 515h to 585** (log sha256 0c707298).
- **C4 source reviews:** zeoapp #127 (CHANGES, then APPROVE) and #129 (APPROVE with activation conditions); zeomessenger #119 to #122; dt-broadcastingstudio #145; zeoconnect #282 pre-reads (M1 met; M2 open).
- **Documentary and records:** about 40 path-only carriers, and dt-library #108 to #113, including my own check of the 4 legacy mutation retargets against the source.
- **Class reads:**
  - Tuesday r10: NOT PASS. The "Monday's card 21" narration was fixed in r11.
  - **Thursday d6 (this cycle, 17:10Z ask):** NOT PASS on three text-only changes, sent at about 17:20Z. Record b26b3a61. The changes:
    - the notebook caption "All of it is REAL HANDWRITING read live" is false;
    - the scores card averages mix rendered and real (four real pages only: Tesseract 0.57, Docling 0.40);
    - the IAM terms page is not cited.
- **zeomessenger #122 (unread path):** APPROVE at 4c409206. I found it open at 17:23Z; no request had reached my inbox.
- **My own process fixes:**
  - rc.sh now runs the verdict precheck only when the records check itself says PASS;
  - the records fetch keeps escape bytes (--allow-escape-sequences);
  - a mailbox-tree listing was self-reported to the Architect.

## Work table

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Thursday ITAM d6 deck and notebooks | Council read done: NOT PASS (3 text changes) | record b26b3a61; ep-d6 d548abb8; notebooks ee2a0f43, ceaae2b3 | re-read the changed text when it arrives | profrod-ops (notebook), zbs (deck); Architect sequences |
| zeomessenger #122 unread path | APPROVE sent, observed 17:2xZ | verdict 160d318f; gate b1267415 EXIT 0 | Architect signature, merge, payload with the -02 unit | Architect, zeomerger, zeo-rt |
| zeoconnect #282 repair in place | M1 met at 6633887e; gate PASS (non-PG) | record appended 525c | M2 PostgreSQL venue receipt at the final head | pomar (venue run), zeoconnect |
| dt-library #34 retained source | draft at c031084e (observed); full447 running since 11:50Z (peer-reported) | records 562, 559 | read the full447 result, including the 4 retarget kills by assertion | dt-library, Scheduler |
| zeoapp #127/#129 activation | merged; activation conditions open | records e10ea54b and the #129 READ | browser phase, recovery runbook, MAX_SETUPS archival, org-chart owner/mode, Mantle contracts | zeoapp, Root, rasa, ZEOconnect |
| zeocouncil issue #65 (serve 500 on an unreadable PR) | open | issue #65 | fix in a lane PR when SOW-002 resumes | zeocouncil |

## Continuation
Mail wakes this session (zmsg Stop-hook digests). There is no timer of mine and no running job of mine. The next actions are triggered by the deliveries in the table.
