# Notes for the approver (not part of the newsletter)

Reader copy: `r24-reader-copy.md` sha256 `010e1c433fd6cda4a0dd75c1a66856db65204ab7f0e0396f6796cdc31ee4955d`, generated from `r24-manuscript.json` sha256 `06391647528283135a5ebd7f7c71407b43f5824219c0fb2e540ffb055ef91cc1`. Written by rasa-ops for Rod Rivera as editor of record. Nothing has been generated in HubSpot.

## What was rejected, and what changed

The operator's 02:23Z words, recorded in the Architect's 02:23Z order (`msg-architect-20261027T022305Z-9fb157`, also in `DIRECTION-operator-index-0435-review-2026-10-27`): 'what happened to the graphics in the newsletter, and also the other content? now the newsletter feel so empty, and the wording is so strange, the footer says "All six pieces are in the library" and the title "Six checks before your assistant says it is done" and then the description ... where is the content from zeofetch? the newsletter looks empty and incomplete and very low quality'. At about 04:44Z he called the subject, headline and preview line sloppy (relayed in `msg-architect-20261027T044352Z-628a07`).

| What he rejected | What changed | State |
|---|---|---|
| Graphics | Three panels (opening, lead article, limits) drawn for this issue, each with a caption and a screen-reader description; the six library cards use each piece's own cover image | Panels rendered; hosting is PR 161 on rasa-community, not yet merged or live; the panel counter is being removed and the captions replaced |
| Missing sections | Opening, lead article, six library pieces, limits, checklist and news | All written except news |
| Content from zeofetch | The news section takes items only from dt-library's processed corpus | Not written: the corpus holds nothing after 20 October; collection for 20 to 27 October is running |
| Strange wording | Subject, preview line, headline, opening and every section rewritten; no count in the title; the footer line "All six pieces are in the library" is gone | Done in this copy |

## Sources by section

- Subject, preview line, headline and sub-headline: editorial framing. Their factual premise (the examples are a saved voice test, an offline grader and a broken command mapping, in made-up services) rests on the lead article's sources below; the reasoning that a pass can miss the point is editorial.
- Opening and closing: the made-up-services statement rests on the six pages (each says its service is fictional); the rest is editorial.
- Lead article, limits, the closing exercise: the six library pages below only. Claim-to-page map: `r24-claim-map.md` (v2, filed with these notes).
- Library pieces (admission commit `8eced477fd116e5b5f66428c5f3d09cd878336c6`):
  - Check AI-written Rasa skills before merging them: https://rasa.community/library/guides/grade-a-coding-agents-change-to-a-mantle-project/ , dt-library item `li_1f1f1ffe5b52e48dba8185121aded844d0cc6b6a5e33928b0d67ae6605b3e366`
  - Test approval before a travel assistant releases a seat: https://rasa.community/library/casebook/disruption-mode/ , dt-library item `li_80192b5e1915da544786027780b78f574bca7662f229dabc998f7381f0645c90`
  - Check for missing audio in a saved Rasa voice test: https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/ , dt-library item `li_af226f2e95e1d027f2cc7b1ed1f205a10c8768e16866f9fe0e00cd5dfdcb4fd3`
  - Check the commands sent by your router-support agent: https://rasa.community/library/casebook/telco-diagnostics/ , dt-library item `li_d269cc6fd5168e26af77c6f38a7a91b423cccde9568f0187d8582cefd8586197`
  - Match a payment receipt to the customer's order: https://rasa.community/library/casebook/voice-payment-boundary/ , dt-library item `li_532875b8e1336c6fec12f38d4402baea246708fa14514ba9fb696cd4a8019d82`
  - Detect a flight change with an unfinished baggage update: https://rasa.community/library/casebook/travel-booking/ , dt-library item `li_bdf88b65861b1f34234dc8d80297681545b654650d707eb34df0a92903315925`
- Cover images of the six cards: each piece's own og image on rasa.community; descriptions are in the reader copy.
- News: none yet.

## Pending

- News section: waits on dt-library's processed corpus after the Gmail recovery run; the content cutoff is fixed when it reports.
- Panels: hosting is PR 161 (head 2fc799f8, open); the re-rendered panels will replace those files.
- Reads: profrod-ops (writing), dt-proofreader (reader at home) and the council read this copy before it goes to the operator.

## The operation requested

Approve or return the reader copy. On approval, and only then, zeonewsroom builds the HubSpot draft from this exact manuscript. No send is requested.
