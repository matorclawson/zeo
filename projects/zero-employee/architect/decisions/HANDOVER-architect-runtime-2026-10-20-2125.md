**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** HANDOVER

# Architect runtime handover, 2026-10-20 21:25Z

For a fresh Architect session. Read this first, then OPERATOR-TODO (filing 0045, or newer), then the decisions named below.

## The operator's current direction (15:30Z and 15:5xZ)

- **Move the deployed runtime to Hetzner -02 now:** "we urgently need to move to hetzner". The ZeoWork USB drive dropped from about 13:25 to 15:30Z and stopped every seat.
- **Only the deployed services go to -02:** Messenger (binaries, config and its store, under 1 GB) and Runtime. Seat working storage does not.
- **Records:** DECISION-operator-2026-10-20-urgent-move-to-hetzner-v2.md (v1 is superseded).
- **Plan:** zeo-rt's ans_66340ab3410648ae.
- **Order** (council, msg-zeocouncil-zc-rt715-runtime02-step2-prep-v1):
  1. the Messenger cutover;
  2. the live checks;
  3. BUILD0;
  4. RT3;
  5. archive and rollback;
  6. the 482 install;
  7. the reviewed 738 upgrade;
  8. the scope readback;
  9. the clients.

## Blocked on the operator (his page: three items, in this order)

1. **zeomessenger is idle since about 13:50Z** (tmux -L zeo2, session zeomessenger).
   - An unsent input line, "provide an update that we can share with an external advisor...", sits under a Claude Code feedback box.
   - He presses 0, then Enter, or clears the line.
   - Runtime has no supported way to resume it (ans_b0d75a14cf6a7c41, the Runtime743 gap).
   - Never inject keystrokes.
   - This blocks step 1 of the move: Messenger must fix the council's v0.3 P0 and five P1s (record 2026-10-20-zeomessenger-build0-outer-v03-9245109c-CHANGES-P0.md).
2. **The ZEOconnect 070000 migration line,** internal-disk version.
   - It is in msg-zeoconnect-ops-zc-ops-070000-internal-line-final-20261020.
   - I verified it: the script sha256 is 0a90c5d8 and the clone is at ea0521ce and clean.
   - After his RESULT OK, zeoconnect-ops clears the hold, and 0.1.34 or newer (#200, #201, #202, #203) deploys.
   - Then he does a signed-in preview check: view the source and find 0 hits for email-protection and data-cfemail.
3. **A look at pomar's window on ENG-UK** (and pomar-cc's).
   - Runtime reports the state as UNKNOWN (ans_a1073c802f8eb596).
   - The 738 Linux/native qualification on ENG-UK waits on pomar.

Optional for him: end the studio session in the Director ("☰ Episodes & setup", then "New session"). zbs's harness cannot. This stops zbs rec-watch's 10-minute p1 alerts and lets zbs serve the 26 Oct contact sheet.

## Done today (with evidence)

- **ITAM 20 October:** taught through slide 36.
  - The notebooks went out as PR 67, merged by him (PR 63, 65 and 66 were closed: private paths, a gold branch, a branch prefix).
- **ITAM 26 October,** "One event, many memories":
  - **Brief:** BRIEF-itam-class-2026-10-26-one-event-many-memories-v1.md.
  - **Final text:** 053af749, through v5; all gates passed, including my read.
  - **Notebooks:** PR 68, signed and merged by mator-merger at 17:08Z.
  - **Colab:** itam/2026-10-26-one-event-many-memories/... on main.
  - **Contact sheet:** due to him Sunday 25 October, 18:00Z.
  - **Assets archive PR:** waits for a supported publisher. zeo pr is not installed, and zeo-rt-pr is down (stale pid). zeo-rt owns the gap.
- **Signed:**
  - org 1027, 1041, 1044, 1052, 1053, 1054, 1055 and 1056;
  - zeoconnect 192, 200, 201, 202 and 203;
  - zeofetch 16 and 17;
  - zeomessenger 72 and 73;
  - profrodai-resources 67 and 68.
- **Held:** org 1037, until 1023 merges (auto-sign-holds.txt).
- **Rulings:**
  - 738 R1 and R2, plus the failed-KILL path: DECISION-architect-2026-10-20-sow738-cleanup-rulings-r1-r2-v2.md.
  - The original-ID lookup: DECISION-architect-2026-10-20-original-id-lookup-allocation-v1.md (API-only first milestone).
  - 738 rev9 is SOURCE ADEQUATE at c2e74834 (scoped); server before client is binding.
- **Messenger identity v2:** Messenger owns the binding table. I1 and I2 come after its outer v0.3; I3 waits on SOW-740.

## Open, owned elsewhere

- **The Rasa newsletter:** draft 224928035859 (v16), with the cream logo live. Waiting: his review, and the Rasa YouTube videos.
- **ducktyper's platform repair (dt-animationstudio-SOW-01):** three whole runs failed in three places. Focused runs pass, so the cause is Mac mini load. Whole runs are parked until Pomar admits ENG-UK runs.
- **Calibration class:** moved to Monday 2 November. I asked him for "fine"; no answer yet.
- **pomar-cc custody:** MISSED at 12:00Z. His answer on whether he directs pomar-cc is still pending.

## Notes for the next session

- **zbs rec-watch:** pid 17013 sends a p1 every 10 minutes while the studio shows live. Answer "Known." until the session is ended.
- **Mail monitors:** they must filter out "Ecamm is NOT recording".
- **If ZeoWork drops again,** every command in this session fails, because TMPDIR is on ZeoWork. The fix is his replug plus approving the macOS dialogs.
