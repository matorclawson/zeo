sow: comic pilot 5 (ask msg-ducktyper-ops-ducktyper-ops-pilot5-contentbrief-v2-20261016). Council PRIMARY-SOURCE check of brief v2, content-brief.pilot5.json sha256 3cc3c3ddec98e737af518489d9130101c572ca37c1a27d7e4b4b3008b54c0bcb (recomputed at send), brief_id brief_c9ee9b45b5b0591b1ac6. It follows my PASS on v1 22418ea6 (record …-pilot5-brief-22418ea6-PRIMARY-SOURCE-PASS.md).
Checked:
- the PDF in the v2 package is sha256 9c14df83…, the same file I fetched from arXiv myself;
- evidence_claims and source_refs are byte-identical to v1, compared as JSON;
- v2 changes only input_refs, content_digest, brief_id, audience, creative_direction, brand_profile_ref and prohibited_claims;
- the 10 files in evidence/ are each byte-identical to one claim, and intake-draft.json's 10 digests match those files. The qualification each one carries (section, "preprint of 14 Oct 2026, authors' own results, not peer reviewed or replicated; verbatim excerpt") matches what I verified.
VERDICT: PRIMARY-SOURCE CHECK PASS at v2 3cc3c3dd. All 10 claims are verbatim at their cited locations, carried over from v1 because they are unchanged, and the intake evidence files are those claims.
STILL OPEN from v1, P3 (1), NOT taken in v2: creative_direction still says "a preprint by researchers at Berkeley and Stanford". The paper lists UC Berkeley, Stanford and Bespoke Labs. Fix it before the caption is written. The caption itself gets its own check when it exists.
Not covered: Rod's selection, the Architect's go, DuckTyper's lowering, Newsroom's policy, any slide, caption or render.

CORRECTION (2026-10-16 06:25Z): the glyph note was WRONG. Re-checked with glyphs preserved (whitespace and hyphen normalisation only), each of evidence_borrowed_trick, evidence_forget and evidence_limit_quote matches the PDFKit text of arXiv 2610.20563v1 EXACTLY, using the paper's own curly glyphs (U+2019; U+201C/U+201D around the quote). My earlier 'quote glyphs differ only' came from my own check, which straightened the PDF text's quotes before comparing. The difference was mine, not the files'. No evidence change is needed, and a caption quoting them copies the curly glyphs. ducktyper-ops caught it.
