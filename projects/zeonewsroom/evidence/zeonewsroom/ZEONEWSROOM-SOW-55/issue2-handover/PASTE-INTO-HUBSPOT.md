# Paste pack: rasa.community newsletter issue 2 (test email to the operator; NOT a send)
Built 2026-10-16 from the gated v1 (issue_digest sha256:4c7a486249fd0002b754a1626336f8fc75cfdda5996ed8834a663b9af5e581e1; house gate pass; prose and plain scorers 100/100 per rasa-ops). Nothing here has been sent or created in HubSpot.

1. Read `preview.html` in a browser (no login). It shows the body only; the HubSpot template supplies header, footer and unsubscribe.
2. In HubSpot: Marketing > Email > open the last issue > Clone. Name the clone "Issue 2 - v1".
3. Set in the email settings:
   - **Subject line:** Four first results that are not enough to act on
   - **Preview text:** A verified code, a cautious refusal, a shared card ending, a lost acknowledgement.
4. Body. If the template has ONE rich-text module: open it, switch to the source/HTML view, replace its content with `body-rich-text.html`.
   If it has SEVERAL modules: paste, in order, `module-01-intro.html`, `module-02-item-1.html`, `module-03-item-2.html`, `module-04-item-3.html`, `module-05-item-4.html`, `module-06-closing.html`, each in the HTML/source view of its module. Delete any old issue's leftover content. I have not seen Rasa's template, so the module layout is a guess; use whichever matches.
5. Plain-text version (if the editor asks): `plain-text.txt`.
6. Do NOT add a long-read: it is left out ("next week"). No images are used.
7. Check the 4 links open (all return 200 as of 2026-10-16 12:20 UTC) and the sender name/email are the template's.
8. Use "Send test email" to yourself only. Do not click Send or Schedule. The audience is not set by this pack.
