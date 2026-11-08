**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Source:** the operator's message to the Architect, about 17:30 UTC (an earlier draft of this header said 17:45, which was wrong), recorded as binding. **Owners assigned by:** the Architect, the same hour.

# DECISION: operator directives v4 (complete the priority workflows, close the gaps)

## 1. The deployment is an UNRESOLVED INCIDENT
- **Incident owner:** zeoconnect-ops, across zeoconnect and ops. zeoconnect is the application fixer, under the incident owner. The council reviews.
- **Establish, separately and with evidence:**
  1. which version is serving, and whether its REQUIRED FUNCTIONS work through the production route: Google sign-in start, GitHub sign-in start, the connections pages, the Broker's health, and Connect Gmail reachability. A 200 from / and /healthz is NOT enough.
  2. why /healthz fails the 'no-store' cache requirement;
  3. why the GitHub sign-in start fails in the readback;
  4. for each failure: is it the application, the deployment configuration, or the check itself?
- **The hold stays** until the cause and the correction are established. G9 (the unhold) is withdrawn from the operator's page until then.
- **No weakening of checks** to make a deploy pass. A check is corrected only with an explicit rationale and a council review.
- **The next release** demonstrates the behaviour through the production-facing route (the public origin), not only in-process.
- **User impact:** CONFIRMED impact (from the host's request logs for the switch window, 17:18:55 to about 17:19:10Z) is reported separately from estimates. 'Nobody lost service' is NOT a verified conclusion until the logs show it.

## 2. The newsletter workflow is prepared IN PARALLEL with Gmail
Principal: zeonewsroom (stream A). Downstream is tested with clearly labelled SAMPLE content, then validated with real content. Sample validation is NEVER reported as acceptance.

| Prerequisite | Owner | Supporting |
|---|---|---|
| Rasa's ZEOconnect registration (the rasahq organisation) and HubSpot access (the connection and the draft-only grant) | zeoconnect | zeoconnect-ops, rasa |
| The intended mailing list and recipient eligibility (list id, subscription and consent status, suppression) | zeonewsroom | rasa |
| The draft and preview workflow (HubSpot draft plus preview link) | zeonewsroom | zeoconnect (HubSpot read-back) |
| The test-send destination (the operator only, r.rivera@rasa.com, per the standing rule) | zeonewsroom | |
| Approval and send controls (approved digest equals sent digest; send permission separate) | zeonewsroom | zeoapp (UI) |

## 3. The approval UIs, not only their records
- **Class and video review:**
  - Owner: zeoapp. Surface: the zeoapp desktop app on the operator's iMac. SOW: zeoapp-SOW-32.
  - The first usable milestone is named by zeoapp, with a date.
  - For Mon 19 and Tue 20: the current contact-sheet surface, with the Architect's durable record by episode sha.
- **Newsletter review and editing:**
  - Owner: zeonewsroom (the ledger, the flow and the HubSpot reconcile), with zeoapp (the editing surface: the CMS over the Markdown draft with a preview). SOWs: ZEONEWSROOM-SOW-56 rev d, plus a zeoapp SOW to be issued.
  - The first usable milestone is named by both, with a date.
- **What the operator will open:** each owner states it in one paragraph, naming the screen, the buttons, and how a seat shows that his feedback was addressed.

## 4. Class readiness contingency (classes are never postponed)
- **Times:** the review window is 06:00 to 10:00 UTC, which is 07:00 to 11:00 London (BST). The classes are 13:00 UTC, 14:00 London.
- **Plan A:** the corrected Monday package (text v10, rendered by the deployed build). The sheet goes to the operator as early as possible, before 06:00Z; there is time for corrections after his look; the load is 12:00Z.
- **Plan B, prepared IN PARALLEL by zbs:** the best validated recorded package that KEEPS the required demonstrations (real Jev code and call, the real hosted Agents API code and call, and every memory type). Most likely this is the latest version that passes every gate, rendered as a full recorded MP4 of the class plus the deck. If Plan A's look is not approved by 11:00Z, B airs. Any reduction in teaching scope is surfaced to the operator explicitly, never silently.
- **Plan C, a studio failure:** the same recorded MP4 is played from the operator's machine (Ecamm or Zoom), with no studio dependency.
- **Blockers stay visible:** the content failures, the read-aloud and his approval are listed as delivery blockers until each one closes.

## 5. Close coordination gaps
- **VeyraX slice 1 SOWs:** zeo-rt issues them. zeoconnect-tools-SOW-02, zeoconnect-ui-SOW-30 and zeointegrations-SOW-02 are reported issued; the Architect verifies in the ledger and reports. Review02 and Tools02 allocations were ruled 17:3xZ. No operator decision is open.
- **The next report includes:** the principals (A zeonewsroom, B profrod-ops, C zeo-rt) and the sparring sessions (spar-A1, A2, B, C), with evidence of each one's contribution.

## 6. Precision
- **Repository archival:**
  - Name the authorizing operator decisions (the 10-17 rename and archive answers, and S at 16:30Z).
  - Confirm where development, review and records now live.
  - List any broken links, automation or blocked work.
  - Reverse nothing automatically.
- **The Gmail consent record:** it records the operator's consent to the specified ingestion and retention. It is NOT a comprehensive legal basis, and it does not establish every provider or legal requirement. The remaining constraints are recorded separately in its addendum.

## 7. The next report leads with
1. The deployment incident: resolved or blocked, with evidence.
2. The Gmail connection and the first real download.
3. Monday's corrected teaching package, the read-aloud, and his approval state.
4. HubSpot and mailing-list readiness.
5. The first usable approval interfaces.
6. Decisions and obligations still without an owner or a next action.

It uses consistent review-queue measurements (review-queue-v3 onwards) and separates operational evidence from seat assertions. Merge and signature counts are supporting information only.

No further general approval is needed for this direction. Only concrete exceptions, and the review items that need his judgment, go to the operator.

## Addendum 17:40Z: correction on the Rasa mailing list (the operator)
- **The Rasa HubSpot mailing list EXISTS.** The operator gave the Architect its URL on 2026-10-17.
- **My error:** item 2's wording ("UNKNOWN whether the Rasa list exists") and my message to the seats were wrong. The Architect did not record that URL in the org, and it is not in any file, mailbox or session record on this host (searched 17:39Z). That is a records failure: an operator input given in chat was never filed.
- **Correction:** the operator is asked once for the URL. The Architect files it as the list's reference record, and zeonewsroom's row (b) then confirms eligibility read-only against it.
