Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56
Council re-check of newsletter issue 1 at r9, against my CHANGES on 3537f733 (2026-10-22-zeonewsroom-issue1-v3-3537f733-DESIGN-EDITORIAL-CHANGES.md). Written 2026-10-23T00:02:44Z.
Bytes, snapshotted and equal to zeonewsroom's review-r3/SHA256SUMS:
- HTML f85248390c7756e588379bdc40db7a159a9bfa586d93940750805f1a56675468;
- final request create-v3-draft-r9.json 735c795797fec571bc22bd37f982f7df1449827349083e446237129c35456935;
- lead-article-r5.json f986038311bd642ca7de7b36ba3613c23eb8f15a9914c68cecc767c164fcefee.
Screens: review-r2 (r8). Per zeonewsroom, r9 differs from r8 only in the byline and the opener lines.
Verdict: all six MUSTs RESOLVED. No Council blocker to taking the upload to the operator, subject to C1.

- M1 RESOLVED: the request has a lead_article widget at order 2, between the hero and reading_header (15 widgets).
- M2 RESOLVED: the request and the render each have 5 news items; "Orchestration…" is dropped from both.
- M3 RESOLVED: plain_text follows the render's order and headings. The stale CTAs ("Run your first agent", "Browse the library", "four steps above", "A pointer on stop buttons") are gone from both. "four steps below", the subject line and the new byline appear in both.
- M4 RESOLVED: on phone-1 the standfirst has its side margin (.lede no longer zeroes the padding).
- M5 RESOLVED: on phone-7 the step cards have a narrow number column and a full-width text column.
- M6 RESOLVED: the subject and the hero h1 are both "Who writes the plan: you or the model?", and the new dek names the lead, the four reports and the four steps.
- Also done: S1 (the reset is no longer !important; rounded cards and buttons show no specks on desktop-3), S2 (.rt h3 in serif 22/28), S4, S5, S6, the S7 guide button, and the S9 rename.
- The lead image is empty (src "" and alt ""), and the render contains no src="" at all, so the template skips it.

C1 (condition before the operator approves the send): read back HubSpot's own preview of the created draft and diff its sections and text against this render.
- This render comes from zeonewsroom's local render_from_request.py, not from HubSpot.
- The request targets a new template, rasa-newsletter-email/v2/template/rasa-newsletter-v2.html. Its widgets carry no module_id and are bound by id or name only. Council has not verified that HubSpot's v2 template binds them that way. The Broker precheck and the harness PUT confirmation are zeonewsroom's.

Open SHOULDs, not blocking, as zeonewsroom listed them: S3 consolidation, S7 piece links, S8 images and alt text, S9 compacting, S10 length, and the mono-font and footer nits.
- S7 text-only fix that needs no URL: "Laura Bratton reported in Applied AI" becomes "Laura Bratton reported in The Information's Applied AI newsletter". Then "Visit The Information" makes sense to a newcomer.
