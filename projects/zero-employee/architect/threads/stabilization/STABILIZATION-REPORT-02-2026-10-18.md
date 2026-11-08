**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Author:** the Architect · **Covers:** 2026-10-18 13:50 to 17:30 UTC · **Previous:** STABILIZATION-REPORT-01-2026-10-18.md · **Next:** report 03, due Mon 2026-10-19 08:00 UTC (see section 9)

# Stabilization report 02

**Labels used throughout:**
- **VERIFIED** means I read it myself, in GitHub, a file on disk or one of the operator's RESULT lines.
- **SEAT-REPORTED** means a seat said so and I have not checked it.
- **UNKNOWN** means nobody has evidence yet.

## 1. Priority outcomes (the operator's ranking)
| # | Priority | State at 17:30Z | Label |
|---|---|---|---|
| 1 | The Rasa newsletter, end to end | The new ZEOconnect is not live yet. The database is complete, and the deploy fix merged at 17:09Z. Gmail is NOT connected, and no newsletter has been downloaded. | VERIFIED |
| 2 | ITAM classes, Mon 19 and Tue 20, 13:00 UTC | The texts pass the writing gate. The rendered sheets FAIL my card-by-card read. Fixes are due Mon 03:00Z (Monday) and Mon 15:00Z (Tuesday). | VERIFIED (the reads); the gate is SEAT-REPORTED |
| 3 | The Rasa masterclass, Thu 22 Oct | rasa-community-resources #111 merged with council follow-ups, and #112 (fixes) merged at 17:09Z | VERIFIED |
| 4 | The VeyraX-equivalent implementation | The capability map was reviewed (SOUND WITH CORRECTIONS), and the rulings are filed. Slice 1 waits for its SOWs to be issued. | VERIFIED |

## 2. Demonstrated outcomes (merged is not the same as accepted)
- **The production database is complete:** 61 of 61 migrations applied and read back, with a recovery copy first.
  - Evidence: the operator's `RESULT CB-STEPB OK` at 16:13Z; manifest 6e761876.
  - This was the last hand-run migration. Routine migrations move into the deploy (decision v3).
  - VERIFIED.
- **The ZEOconnect deploy chain was run end to end, and each stop was safe:**
  - Round 1 OK at 16:31Z (release 0.1.5 staged; host tools installed).
  - The registry check: `zeroemployeeorg=yes`.
  - Two stops were diagnosed to root cause from the code and the host log:
    1. An append-only guard compared against never-deployed releases. It was fixed by a reviewed feed amendment, with nothing deleted.
    2. The server's trial start looked for a front-page sentence ("What works today") that the redesign removed. The operator's read-only host log confirmed the app itself was healthy for the full trial.
  - Both stops kept production serving (`/healthz` ok throughout).
  - The one-line fix, zeoconnect #165, is MERGED (8437b11d, 17:09Z).
  - VERIFIED.
- **Release 0.1.6 deploying itself:** NOT YET. At 17:25Z the feed had no entry 000006, and the watch is running. Council and ops both read the code and say it deploys with no operator act. SEAT-REPORTED (code reading); the outcome is UNKNOWN.
- **Review capacity is split for real:**
  - zeoreviewer now reviews ordinary product PRs, and the council keeps six sensitive classes (the sensitive-path list v1, 5bd0314a).
  - The council spot-checked 3 of zeoreviewer's approvals and agreed with all 3.
  - VERIFIED (the records).
- **Approvals signed today:** 42 envelopes, each with lane-precheck PASS (the count of signature files for 2026-10-18). VERIFIED.
- **Security:**
  - The shared fork account matorclawson had ADMIN, and with it the ruleset bypass, on 3 live repos. The operator fixed it, and it is now `write` on all three.
  - Two token files that anyone on the Mac could read (`gws/token_cache.json`, `ducktyper-ops/seat.env`) are now 0600.
  - VERIFIED.
- **Repositories:** all 26 private repos in free-plan orgs are archived (26/26, read live). VERIFIED.
- **The newsletter library's legal basis:** the operator's account-owner consent is recorded (DECISION-gmail-library-consent-v1, blob cb04d36c). VERIFIED.

## 3. Review waits (snapshot 17:25Z; its method differs from report 01, so treat it as directional)
- **Open, non-draft lane PRs by the seats' account:** 30. Median age 2 h, oldest 73 h. Method: `gh search` of matorclawson's open PRs, filtered to the council's lane repos.
- **Report 01's 46:** used the review-queue-v1 method, which also counted RasaHQ community PRs. A same-method day-over-day diff starts with review-queue-v3 in report 03.
- **Waiting longest (owners):**
  - profrodai-resources #60 (73 h), profrod-site #301 and #305 (about 70 h): #301 closes once #311 merges; #305 is queued behind it.
  - zeocouncil #34 (37 h); org-profrodai #190 (28 h); zeointegrations #2 (24 h, a hand merge: missing workflows permission).
- **Merged today by the seats' PRs:** 72 (`gh search`, merged since 2026-10-18). VERIFIED count; the per-PR acceptance is not re-checked here.

## 4. Decision conflicts resolved today
1. **dt-library retention:** my enforced 14-day deletion and app-level encryption were WITHDRAWN. They were a precaution I misstated as a Google requirement. Google's actual condition is permanent copies only with explicit consent, and that consent is now recorded.
2. **Review capacity:** the general question was closed by operator decision v3 item 1, and it is not to be reopened.
3. **Newsletter editing:** the "chat versus HubSpot unchecked" choice is replaced by a versioned approval ledger (zeonewsroom SOW-56 rev d; the approved digest must equal the sent digest).
4. **Terminal fidelity versus provenance labels:** blanking lines in recorded casts was rejected because it breaks the byte-for-byte rule. The labels are removed in the code and the sessions re-captured. A printed 'our construction on a recorded sequence' counts as a provenance label (my ruling, 17:05Z).
5. **Migrations:** routine migrations go into CD. The credential is a project-scoped one held in ZEOconnect custody (a Broker operation, shape B), never the operator's keychain.
6. **The G4 fix route:** the feed amendment was chosen over hand-written receipts. My own step-4 assumption (a second hold) was wrong, the council corrected it from the code, and the line that ran (v1) was right.
7. **VeyraX:** MIT reuse in four classes, no Docker, durable content, keys once (DECISION-veyrax-approach-rulings-v1).
8. **Session attach:** writable attach only for the operator, locally, for at most 60 minutes, with a metadata-only audit. The ENG-UK route is not ruled (DECISION-session-attach-rulings-v1).

## 5. Newsletter milestones (M1 to M7)
| M | Milestone | State | Label |
|---|---|---|---|
| M1 | Gmail connection | Blocked on 0.1.6 going live, then the Google key line (env_google), then the operator's Connect Gmail click | VERIFIED (state) |
| M2 | First download | Waits for M1. zeofetch has no real RAW yet. | SEAT-REPORTED |
| M3 | Cleaning into the library | 12 synthetic cases pass; real content is allowed after M2 (consent recorded) | SEAT-REPORTED |
| M4 | Draft | No issue-2 draft exists. The approval-ledger design is accepted, and its build starts under SOW-56 rev d. | VERIFIED (no draft) |
| M5 | HubSpot preview | rasahq is not registered in ZEOconnect (`rasahq=no`); it comes after the Gmail chain | VERIFIED |
| M6, M7 | Test send, approved send | Not started | VERIFIED |

## 6. Teaching
- **ITAM Mon 19:**
  - Writing gate PASS on text v8 (SEAT-REPORTED, profrod-ops). The read-aloud is pending (dt-proofreader).
  - My card-by-card read of sheet 989e8fa8 FAILED (ARCHITECT-READ-RENDERED-itam-1019-989e8fa8-v1):
    - Jev and the Agents API are not shown as real code and calls;
    - the hosted example is missing;
    - provenance appears in the code on screen.
  - zbs accepted all the findings. The new sheet is due to me Mon 03:00Z.
  - The engine (#138) is approved and signed for the 01:00Z studio deploy, and a layout follow-up is in review.
  - The operator's look is Mon 06:00 to 10:00Z, on the build that airs.
- **ITAM Tue 20:** the same three classes of failure (ARCHITECT-READ-RENDERED-itam-1020-38a7ac74-v1). Fixes are due Mon 15:00Z.
- **The masterclass (Thu):** the facilitator material merged (#111, #112). The council's four #111 follow-ups were addressed in #112 (SEAT-REPORTED by the council's verdict).

## 7. Remaining operator actions (each one specific)
1. **When 0.1.6 is live:** three steps, which I page then (none before):
   - one confirm line on the Mac mini;
   - the Google key check and move on the iMac;
   - Connect Gmail on connect.zeo.ac.
2. **Mon 19, 06:00 to 10:00Z:** look at Monday's sheet and approve, request changes or reject. I record the decision by episode sha.
3. **After the Gmail chain:** the council and zeomerger listing for dt-ffmpeg, dt-video and dt-animationstudio-assets (corrected council-config-37-v2 plus merger v2), as one step.
4. **Later:** zeocore #142's ruleset line, once #143 has merged and the line is re-issued at the new head.

Nothing else is on his page: https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

## 8. Unknowns and risks
- **0.1.6 deploying itself:** expected from the code, but UNKNOWN until the consumer's receipt says `deployed`.
- **Google Testing mode:** refresh tokens expire after 7 days. Publishing needs the Branding pages; zeoconnect owns that before 10-25.
- **The class sheets:** the 03:00Z Monday deadline is tight. If it slips, the operator's look moves later inside 06:00 to 10:00Z. Classes are never postponed.
- **Council reconcile errors:** old-name errors for renamed repos persist after every serve restart until zeocouncil #38 is installed. They block no current-name approval (SEAT-REPORTED, council).
- **The HubSpot mailing list for Rasa:** still unconfirmed by any seat (UNKNOWN).

## 9. Next report, and how it gets triggered (honest)
- **Report 03 is due Mon 2026-10-19 at 08:00 UTC.**
- **There is NO durable trigger:**
  - `zeo` has no schedule verb, and building one is out of scope;
  - this session cannot promise to wake itself.
- **Who triggers it, in order:**
  1. this Architect session, if it is alive at 08:00 UTC;
  2. any new Architect session at boot (the handover pointer names REPORTING-RUNBOOK-v2 as task one when a report is due);
  3. the operator, by saying "brief".
- **Fallback:** if no report has appeared by 09:00 UTC, the operator's "brief" is the trigger.
- **The rest is in REPORTING-RUNBOOK-v2-2026-10-18.md:** evidence locations, the assembly steps, and the review-queue-v3 method for a same-method wait diff.

## Addendum 17:35Z: release 0.1.6 deployed by itself, then rolled itself back (VERIFIED, from the consumer's state)
- **The automatic deploy ran with no operator act:**
  - the feed entry 000006 appeared at 17:17Z;
  - install 17:18:27Z;
  - the pre-check PASSED (the front-page fix worked);
  - the switch at 17:18:55Z.
- **The post-switch readback FAILED** on two checks: '/healthz: cacheable' and 'sign-in github: did not start'. That gives receipt 0.1.6-6 'activated, health failed'.
- **The automatic rollback to 3c9bf93 ran.** Its readback failed the same two checks, so the consumer is now HELD ('rollback health failed').
- **Production now:** it serves 3c9bf93 again, with /healthz 200 and the front page 200. The old app's /healthz also has no Cache-Control header, so the new readback is stricter than either release meets.
- **Impact:** nobody lost service beyond the switch window, about 7 s (UNKNOWN in detail). Gmail is still not connected.
- **Next:** zeoconnect names the exact readback requirement, ops confirms the host state, and the council reviews the fix. The operator is asked for nothing until the cause is named.

## Corrections 17:33Z (time corrected; the operator's review of this report; earlier text kept as written, corrected here)
1. **"Impact: nobody lost service beyond the switch window"** (in the 17:35Z addendum) is NOT a verified conclusion. The user impact is UNKNOWN until the incident owner (zeoconnect-ops) reads the host's request logs for the switch window. The incident remains OPEN, and the deployment hold stays (directive v4 item 1).
2. **"Both stops kept production serving (/healthz ok)"** is accurate only for the endpoints read. Whether the serving release's REQUIRED functions work (sign-in starts, the connection pages, the Broker) is UNKNOWN and is being established.
3. **"The newsletter library's legal basis"** was the wrong wording. The record (DECISION-gmail-library-consent-v1) records the operator's consent to the specified ingestion and retention. It is not a comprehensive legal basis, and it does not establish every provider or legal requirement. The remaining constraints are listed separately in that record's addendum.
4. **"All 26 private repos archived"**:
   - The authorizing decisions are: the operator's decision S, 2026-10-18 16:30Z, for the last 2 (24 had already been archived before it), and, for the 23 archived 2026-10-17 at about 20:53Z, the record being established now (ARCHIVE-26-CONSEQUENCES-v1).
   - Where work lives now, and any broken links or automation, are being established. Nothing is reversed automatically.
