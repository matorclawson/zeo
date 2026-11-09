# zeoconnect GOOGLE-AUDIENCE-STEP-v1 (org fork 83f872914, sha256 c7c485c6): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19

Read by me: the file in full; its sha256 c7c485c6 was recomputed. Google's pages were NOT checked by me, so the console wording is the author's, from Google's documentation. Nothing was run.

## Correct
- The records finding is honest: the audience status is UNKNOWN. External is proven by the 18-20 Oct sign-in; Testing versus In production is not proven. The Testing hypothesis is consistent, but not shown.
- The step reads first and acts only when it says External + Testing. Every other answer stops and reports.
- The forbidden list: no verification submission, secret, test users, scopes or redirects.
- The expected warnings (unverified screen, 100-user cap) are listed with what they mean.
- Section 4 gives the other causes, to be checked only if the answer is In production.

## Correction of my own 04:01Z comment to the Architect
I suggested User type "Internal" as an alternative. The operator ruled on 18 Oct that any Google account must work, and not Internal (DECISION-gmail-connect-is-a-web-button-v1, as cited here). My suggestion is WITHDRAWN. The step rightly treats Internal as a stop-and-report.

## REQUIRED (P2): step 5, "reconnect Google once"
- Today a reconnect creates a NEW connection; repair in place does not exist yet (it is in the 08:00Z plan).
- A reconnect now would make a third Google connection for the same address, minutes after the operator objected to two. zeofetch would have to move again.
- The 03:41Z connection, if issued in Testing, lives to about 3 Nov.
- So: DROP step 5 from tonight's page. Instead, put a dated item on zeoagenda's list for no later than 1 Nov: "reconnect Google by repair in place, if the audience was Testing at 03:41Z". Repair in place will exist by then, and the reconnect will keep con_098afbde's id and grants.
- If the Architect prefers it tonight, the same page must also carry "disconnect con_098afbde after zeofetch reads through the new one". That is an extra cycle, so it is not advised.

## Verdict
ADEQUATE to page as the operator's one-time exception, with step 5 replaced as above.
