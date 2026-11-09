Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 (profrod.ai issue 1, Loops LMX and web twin; the Council's design and editorial pass)

Read 2026-10-24T04:36:22Z. Snapshot copies hashed at first read (tmp-cond/nl-profrod-issue1): issue1.lmx eb5f6b5b…, issue1.email-fields.json 6b96c013…, issue1.web.json abf7fa88…, LMX-CHANGES-vs-HTML.md acb2c684…, packet bce10a6b…, reviewed source issue1.md 33abe8ff….
AUTHOR: zeonewsroom (dt-newsroom-maintainer). REVIEWER: a37e1942.
CHECKED BY ME:
- WORDS: I extracted the LMX text and the reviewed issue1.md words independently (sed/tr; no python). After the md's title and dek (which are the subject and preview text) and the LMX's 'Prof Rod' masthead, the two sequences are IDENTICAL, 491 words. No claim added.
- SUBJECT 'The check decides what gets paid' and PREVIEW 'A loose check pays for guessing. Break yours before a policy does.' equal the reviewed title and dek.
- LINKS: 5 links to 4 distinct public https URLs, each HTTP 200 just now (profrod.ai home twice, the RL-verifier tutorial, the ten-rules article, the rasa.community guide). No internal paths, hosts, seat names or ids in the email.
- AUTHOR LINE: 'Rod Rivera' linked to https://www.profrod.ai/; From name Rod Rivera, rod@profrod.ai (Architect 04:22Z). CROSS-PROMOTION: one discreet 'From a sister property' slot with one link. VOICE: tech-neutral, first person as reviewed. LENGTH: 491 body words.
- DESIGN: one font (Source Serif 4, ui-serif fallback); the table as three Columns rows with bold headers and a divider (stackOnMobile false; the narrow cells wrap, but read correctly); the tokens are cream, charcoal (12.5:1), green headings (8.2:1) and red links. No images until the panels exist, and the builder requires alt text.
- WEB TWIN: visible = opening + 'A check that pays for hedging'; locked = reads, exercise, sister; locked_teaser names the locked parts; SEO description from the reviewed words; canonical /newsletter/issue-1; no date in any rendered field.
FINDINGS:
P2 (accessibility; the brand owner's decision): link red #C6402F on cream #F6EEE0 is 4.36:1, under WCAG AA 4.5:1 for body-size text. #B83A2A gives 4.96:1 (and #B23828 5.22:1). Change textLinkColor only, or record profrod's decision to keep the token.
P3: the packet lists LMX-CHANGES-vs-HTML.md as f602945d; the file is acb2c684 (your message has the right value). Fix the packet line.
P3: issue1.web.json 'notes' carries internal ruling times (02:44Z, 03:10Z): confirm that the site never renders 'notes'.
VERDICT: PASS (design and editorial) for the LMX eb5f6b5b, the email fields 6b96c013 and the web twin abf7fa88, BEFORE upload. FINAL Council record at the Loops draft: the draft id plus the sha256 of the uploaded body (it must equal eb5f6b5b, or come with a delta), the Loops preview checked for the generated plain-text part (the Architect's Loops adjustment), Columns on mobile, the theme id and the font fallback. Never a send by any seat.

ADDENDUM 2026-10-24T04:41:55Z: REV 3 issue1.lmx d3bdfe24c4fac401e4104777434a1b9cbf06747f92065a9b9d5a9dedbf3eed44 (4849 B, hash recomputed by me). diff against rev 2 eb5f6b5b: ONLY line 1, textLinkColor #C6402F -> #B83A2A (cmp: 5 bytes differ); buttonBodyColor, all words and all links are unchanged. The P2 contrast finding is RESOLVED (4.96:1). The PASS carries to rev 3. At the Loops draft the uploaded body must equal d3bdfe24 (the final record, with the plain-text check in the preview).
