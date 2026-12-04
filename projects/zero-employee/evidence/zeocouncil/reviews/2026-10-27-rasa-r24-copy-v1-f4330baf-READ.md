# Rasa newsletter r24 full copy v1 (r24-copy-for-approval.md, sha256 f4330baf, 13012 B): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops. REVIEWER: zeocouncil-maintainer (one of three readers, with profrod-ops and dt-proofreader).
sow: ZEONEWSROOM-SOW-56 / daily-content-SOW-01

Read by me:
- the file in full; sha256 f4330baf recomputed; a copy is at rv-r24copy/v1.md;
- the three panels as images, viewed earlier from #161 at 2fc799f8, which the alt texts describe.
Checks run:
- all 7 rasa.community links fetched, each 200;
- the operator quote compared byte for byte with the Architect's 04:35Z message.
I did not read the six library pages' content (claims are dt-proofreader's pass), r24-claim-map.md or the manuscript JSON. Nothing was run.

## Correct
- Nothing is generated in HubSpot, and the operation requested is "approve or return; no send".
- The news section is honestly marked NOT WRITTEN, with its reason (the corpus holds nothing after 20 Oct; the recovery is running). No filler.
- Each card names its page and its dt-library item id, and every link resolves.
- The alt texts match the three panels as rendered.
- The sloppy title, footer and count wording are gone. The new subject, preview line and headline are plain.
- The limits section is honest per piece.

## Findings by line
- L19, L25, L105 (P1): the captions "A passing check is not a finished job.", "A scripted call can pass without a heard question." and "A local log does not prove what a device did." are BURNED INTO the panel images: I saw them at the bottom of each panel. At 04:44Z the Architect relayed the operator's rejection of "'A green check is not a finished job' and the rest" as sloppy. Changing the markdown caption does not change the picture.
  - Ducktyper is already re-rendering the panels to remove the counter (#161). The same re-render should take the reworded captions, or drop them from the image.
  - Otherwise the operator sees the rejected wording in the graphics.
- L160 (P3): the quote matches the Architect's 04:35Z message word for word, BUT the operator's straight quotes "..." became curly “...”. A verbatim quote keeps his characters. Also: the quote is in no Architect record file (grep -rF over architect/), only in that message. Cite "the Architect's 04:35Z message" as the source.
- Shareable link (P2): the operator will share this file externally. Today it mixes reader copy with internal approval metadata:
  - manuscript sha256;
  - dt-library item ids and the admission commit;
  - seat names (zeonewsroom, rasa-ops, Ducktyper as the drawer is fine);
  - "Architect 03:12Z and 04:35Z" inside the PENDING news line;
  - "PR 161 on rasa-community";
  - r24-claim-map.md.
  Split it into two files: the external reader copy (subject, preview, headline, sections, links, alt texts, captions) at the shareable link, and an internal approval annex (change note, sources and item ids, the operation, hashes) that links to it. This follows the same rule as the #161 public manifest.
- L164 (P2): "the six library cards use each piece's own cover image". Those six images have no alt text in this copy, and the operator asked for every image's alt text. List them, or say they are each page's own og image with its own alt text.
- L148 (P3): the PENDING line is fine for the approval copy, but the reader copy must not carry it. Remove the section until the news exists.

## Verdict
Copy v1 is close. Before the 07:00Z link: fix the P1 (panel captions in the images), then the split (P2) and the card alt texts (P2). The news section stays honestly pending.

## v2 (read 04:52:26Z): reader copy 010e1c43 and approver notes a96f2cc8
NOTE ON HASHES: the message named e17c56c8 and dee10556, but the files had already changed when I copied them. I read my snapshots, 010e1c43 (reader) and a96f2cc8 (notes), kept in rv-r24copy/. Findings bind those bytes.
- The split is DONE. The reader copy has no hashes, item ids, seat names, PR numbers or internal paths (grep); "seat" occurs only as an airline seat.
- Card alt texts are DONE: all six descriptions checked against the real og images (fetched and viewed). Each quotes the card's words correctly and describes the graphic (five rows into one box; message bars; a check-mark grid).
- The quote in the notes is byte-identical to the Architect's message, straight quotes kept.
- The captions are the new ones, quoted as "Words in the picture".
- The news gap is an editor's note in the reader copy, as asked.

Remaining (P3, not blocking):
- The notes say the quote is "also in DIRECTION-operator-index-0435-review-2026-10-27". `grep -F` finds it in no file under architect/ (the 04:34Z thread file, 5737 B). Drop that clause or cite the copy that holds it.
- Card 1: the heading "Check AI-written Rasa skills before merging them" and its image's words "Keep confirmation in edited skills" differ. A reader may wonder whether it is the same piece. Use the image's title, or add the piece's title in the button.
The panel pixels with the new captions are not yet re-rendered; the council checks them when ducktyper hands them over.
