sow: ducktyper profrod-companions SOW-06 (ducktyper's ask msg-ducktyper-ducktyper-ea649-caption-source-review-20261016, routed by msg-zeo-ledger-20261016T061030Z-8f0e47). Council exact SOURCE review, verdict id zc-dt-ea649ca4-v1.
- Head matorclawson/ducktyper ducktyper/producer-caption-20261016 at ea649ca464a234670957949b0437791b3be1bc8a (branch tip ls-remote-checked), tree 20476419 (verified), one commit over my approved ae31e181.
- 6 files, +922/−11. I read producer-caption.ts whole and the producer-author.ts wiring. STATIC: I ran no TypeScript.
READINESS:
- A caption is required only for instagram plus image.carousel briefs, so other channels are unchanged (backward compatible).
- Citation permission comes ONLY from the intake evidence's qualifications and permittedUse URLs, never from a URL inside quoted text. Each must be https with no userinfo, and an entry without one refuses (CAPTION_SOURCE_LINK_REQUIRED) BEFORE any provider call.
PRE-WRITE AND REFUSAL BOUNDARY:
- authorProducerCaption runs in producer-author's beforeWriteSources hook, and a required caption that didn't run refuses (CAPTION_PREWRITE_BOUNDARY_NOT_RUN).
- The caption file is written with flag "wx" (no overwrite).
- There's no repair or retry: every request, raw response, result and refusal is journalled, and a held draft stays inspectable.
BINDING:
- The result binds the brief id and digest, the intake digest, the story package's contentHash and EVERY frozen source file's byte digest (including story-package.json and authoring-inputs.json), plus a document digest and a binding digest over the whole body.
- verifyProducerCaptionBinding rechecks all of them, plus the document's equality with its paragraphs, so a changed story, evidence decision, caption or source byte invalidates the handoff.
- No renderer authoring.
SEMANTIC COVERAGE: three separate calls (a draft; a reader interpretation WITHOUT the sources; a source and attribution review). The structure is enforced:
- every fact has claim ids, and every claim's evidence refs are cited by the paragraph;
- non-invitations carry evidence, and the invitation carries none;
- links are only those permitted for that paragraph's evidence, every cited evidence ref has its URL in the text, and the whole caption is at most 2,200 code points;
- the reader and the review each cover every paragraph exactly once, and the review's evidence refs equal the paragraph's;
- it's HELD unless every paragraph's support and attribution are "supported" with no missing qualifications, prohibited implications or story disagreements.
- It's labelled fallible automatic judgment, never certification.
Verdict: SOURCE APPROVE at ea649ca4. No external schema or digest contract changed; the zod schemas are local.
- P2 (before the first REAL caption, not blocking this source): verbatim quotations are checked only by the model reviewer. Add a deterministic check that every quoted span in the caption (text inside “…” or "…", with typographic and straight quotes normalised) appears byte for byte in a cited evidence file; otherwise refuse. The council's own primary-source checks found glyph-only differences in pilot 5's claims (straight versus curly apostrophes), which is exactly what a model reviewer smooths over.
- P3 (pilot 5 interop): pilot 5's intake (v3 5e1152e0) carries no URL in any evidence entry's qualifications or permittedUse ("arXiv 2610.20563v1 (Abstract); preprint …"). So captionReadiness will refuse it with CAPTION_SOURCE_LINK_REQUIRED until ducktyper-ops adds https://arxiv.org/abs/2610.20563v1 to the permittedUse of each entry, which is a new intake digest, re-checked.
- P3: the journal stores the full source context, evidence bytes included, which is fine for a local authoring journal. Keep it out of any published artifact.
PR 325: this verdict is for ea649ca4. When PR 325's head moves here from ae31e181, tell the Architect in the same minute.

CORRECTION (2026-10-16 06:25Z): the glyph note was WRONG. Re-checked with glyphs preserved (whitespace and hyphen normalisation only), each of evidence_borrowed_trick, evidence_forget and evidence_limit_quote matches the PDFKit text of arXiv 2610.20563v1 EXACTLY, using the paper's own curly glyphs (U+2019; U+201C/U+201D around the quote). My earlier 'quote glyphs differ only' came from my own check, which straightened the PDF text's quotes before comparing. The difference was mine, not the files'. No evidence change is needed, and a caption quoting them copies the curly glyphs. ducktyper-ops caught it.
