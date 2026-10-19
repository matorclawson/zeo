# Gate record: rasa.community newsletter, issue 1 (2026-10-12)

**Status: MANUAL GATE PASSED. NOT AUTHORIZED FOR PUBLICATION BY NEWSROOM.**
- The desk (PR-1) is unmerged, so no PUBLICATION_AUTHORIZED exists.
- The operator's approval of the test send in the browser is the human verdict.
- The Architect is asked to name this a one-off exception to the central-gates ruling.

## Source
- rasa.community main at ee51e074eed3a3094eac73bc6dfd34a38a77d677, editorial/release-schedule.json.
- The six casebook pieces have publishAt from 2026-10-07T18:00Z to 2026-10-12T09:00Z.
- Every sentence is traced to its piece's opening, description or keyTakeaways. Nothing is outside the pieces.

## Checks run, 2026-10-12 about 11:35 UTC
| Check | Result |
|---|---|
| Each of the 7 links returns live HTTP 200 | pass (six pieces plus /library/casebook/) |
| Each live h1 equals the source title | pass (6/6) |
| Tomorrow's piece (banking-risk-step-up) is not referenced, and is 404 live | pass |
| rasa.community prose scorer (scripts/prose/score.mjs at ee51e074; floor 85, zero P0) | 98; P0 0, P1 0, P2 1 (sentence-uniformity) |
| rasa.community plain-language scorer (scripts/plain/score.mjs at ee51e074; floor 80, zero P0) | 100 |
| Operator-rejected patterns (calibration set 2026-10-11: process narration, self-justification) | none, by reading |
| zeocore 0.11.0 EmailDraft.model_validate, plus audience.require_recipients() | pass |
| create_draft arguments at most 60,000 bytes | 8,436 |

The scorers ran outside the site, on issue.md, with the site's locked package versions (gray-matter 4.0.3, unified 11.0.5, remark-parse 11.0.0, remark-gfm 4.0.1, remark-directive 4.0.0).

## Not done, and why
- **No Newsroom desk events.** The desk isn't merged, and the editor resolver is absent.
- **No model call.** No model drafted or reviewed the issue.
- **No HubSpot render or test send.** That's zeoconnect's step and the operator's approval.

## PLACEHOLDER fields in email-draft.json (the operator's or HubSpot's to supply)
- content.template_path, and the rich-text module name that holds the HTML
- from_email. In zeocore it is HubSpot's from.replyTo, so the reply-to and the sending address are one field, and a zeo.ac address must be a sending domain connected in that HubSpot account.
- subscription_id and office_location_id
- audience.list_ids: the operator-test list only

## Known model gap
zeocore's EmailDraft has no preview-text field, so the preheader is hidden text at the top of the HTML.

## Revision 2, 2026-10-12 about 11:50 UTC: through Newsroom's pipeline end (pipeline.py)
- The HTML is now wrapped in `<div lang="en-GB" dir="ltr">`, following the Architect's escaping and language rules (ans_b0273979c3179be7).
- **NewsletterIssueDraft** `newsletter_issue_52c76005efc33f75a573`, with issue_digest `sha256:8ca32452bd1d1876f14df48a25ca5c3fdec8baaf45ebe1830c224d3d7025dd27`.
  - The GenerationTrace is honest: strategy `hand-written:zeonewsroom`, model_ref null.
  - input_digests are the six source files' sha256 at ee51e074.
- **NewsletterQualityReview** `newsletter_quality_46832f31caa4a098e2f7`, with blocking_findings empty (this manual gate). human_review_required, preview_required and test_send_required are all true.
- **The real path refuses** without a human: `newsletter requires current human acceptance`. Newsroom records no ACCEPTED on anyone's behalf.
- **DRY RUN, in a separate throwaway in-memory database:**
  - A labelled non-human acceptance (`DRY-RUN-NOT-A-HUMAN-VERDICT`) lets `prepare_newsletter_draft` emit `create-draft-request.DRY-RUN.json`: operation hubspot.newsletter.create_draft, idempotency_key newsletter_draft_d20c94b0e9090da33602, sends_email false, requires_runtime_approval true.
  - Its HTML and plain text equal issue.html and issue.txt, apart from the trailing newline that zeocore's Text strips.
  - The key doesn't depend on the acceptance, so the real run emits the same request once the operator accepts and the placeholders are filled. Filling them changes the arguments, and with them the key.
- The publication id is still `rasa` in Newsroom's registry; the rename to `rasa.community` is PR-2.

## Wording decision, 2026-10-12 about 12:00 UTC (the Architect's point in ans_36e8419a13e56603)
"A correct device correction was rejected by our parser" stays, because it's the live page's h1, word for word. Changing it would make the heading disagree with the page it links to. The piece says "Our original parser rejected them", and that's rasa.community's own tutorial code, not a fictional service, so "our" is accurate. The entry's summary already says "the parser".

## Revision 3, 2026-10-12 about 12:05 UTC: one payload (zeocreator's binding note, ans_3d9621cb31e0275d)
- email-draft.json is now exactly the `arguments.draft` of create-draft-request.DRY-RUN.json, which is what Newsroom's prepare_newsletter_draft emits.
- The earlier email-draft.json came from build.py and kept the HTML's trailing newline (html digest a2de93dd...). The pipeline strips it. Only the pipeline's payload is valid now.
- Payload digests (Creator canonical_digest of each string). The ACCEPTED patch and any check before create_draft bind these:
  - html_digest sha256:9f5447627a7397d4c5d9c63eb9ae015862a1204acc33b60ada2bcc096d2cb00a
  - plain_text_digest sha256:60296550eb2c54053c55f18fd11a59ca8bdfee446ed6af477c446b07e7ad39a4
- The issue digest is unchanged: sha256:8ca32452bd1d1876f14df48a25ca5c3fdec8baaf45ebe1830c224d3d7025dd27. The content is identical, apart from trailing whitespace.

## Revision 4, 2026-10-12 about 16:30 UTC: build.py no longer writes email-draft.json
zeocouncil's LOW 2 on SOW-15. pipeline.py (prepare_newsletter_draft) is the only producer of the EmailDraft. build.py renders issue.html and issue.txt, which are unchanged byte for byte.
