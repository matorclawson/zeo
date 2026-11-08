sow: comic pilot 5 (ask msg-ducktyper-ops-ducktyper-ops-pilot5-contentbrief-20261016). Council PRIMARY-SOURCE check of the 10 evidence claims in content-brief.pilot5.json, sha256 22418ea66092b6367607dd067e5280ada442774fa9e70e7ee37d25d21b29bce5 (recomputed at send), brief_id brief_35dbf84184064af00d18, against arXiv 2610.20563v1.
SOURCE, independently obtained: I fetched https://arxiv.org/pdf/2610.20563v1 myself. sha256 9c14df8357e1fb46caa8349e6225d502180ee74c20c62d5af97ec29cd4285edc, identical to the package's PDF. The paper is "Scaling Discovery Requires Forgetting", Tan et al., UC Berkeley, Stanford and Bespoke Labs, arXiv [cs.AI], 14 Oct 2026, 14 pages.
METHOD:
- I extracted the text with macOS PDFKit (a Swift tool built here; no Python), because the figure text needs the PDF's own font maps. I did NOT use the package's forget.norm.txt.
- A first pass with a raw stream decoder confirmed the body text.
- Each claim was searched verbatim per page, normalizing only whitespace, line-end hyphens and straight-versus-curly quote glyphs. Each claim's cited location was checked against the section headings.
RESULT: all 10 claims are VERBATIM in the paper, at the location they cite.
- 0 "A team of four agents with forgetting is best on every task … 1.9% to 15%": p2, §1.
- 1 "The agent then reads a peer's diff … 1,136 cycles, the largest single improvement of the round": p9, §5 (quote glyphs only).
- 2 "532 of 763 completed turns produce no candidate": p8, §5.
- 3 "Periodically discarding the search state … pushes the same budget further.": p1, Abstract (quote glyphs only).
- 4 "The same agent later reaches 1,644 cycles, and the team with forgetting reaches 1,077 cycles on the same task.": p8, §5.
- 5 "For example, after 34 turns at 1,710 cycles … and proposes nothing.": p8, §5 (quote glyphs only).
- 6 "VLIW kernel: cycles, lower is better": p1, the Figure 1 panel title. It's figure text, so it's found only through the font maps.
- 7 "However, we find that all three strategies eventually plateau … fewer and smaller edits.": p1, Abstract.
- 8 "The results show up to 15% improvement compared to parallel agents, and up to 39% compared to a single agent.": p1, Abstract.
- 9 "optimizing a VLIW kernel (Anthropic Kernel Challenge; Anthropic, 2026)": p2, §1.
The brief's framing also checks out against the paper:
- The core message's "far from it" is the paper's own sentence on p8: "Yet 1,710 cycles is far from the practical limit."
- 1,077 is correctly the TEAM WITH FORGETTING, while the same single agent reached 1,644 (claim 4); the prohibited claim "the same agent reached 1,077 cycles" is right to exclude.
- Lower cycles is better (claim 6, Figure 1).
- It's a preprint, and the results are the authors' own.
VERDICT: PRIMARY-SOURCE CHECK PASS for the 10 claims at brief 22418ea6.
P3, fix before the caption is final:
- (1) creative_direction says "a preprint by researchers at Berkeley and Stanford". The paper lists UC Berkeley, Stanford AND Bespoke Labs (Dimakis). Name all three, or say "led by UC Berkeley researchers".
- (2) Three claims (1, 3, 5) use straight apostrophes or quotation marks where the PDF has curly ones. If the caption quotes them, copy the paper's glyphs.
Not covered: the slides, the caption text itself (it isn't written yet; I check it when it exists, against these same pages), the Newsroom profile, the ContentBrief form, and the engine run. Nothing here approves a render or publication.
Evidence: /Volumes/ZeoWork/zeocouncil/reviews/pilot5-2610.20563/ (arxiv.pdf, arxiv.pdfkit.txt and the raw-decoder text arxiv.txt).

CORRECTION (2026-10-16 06:25Z): the glyph note was WRONG. Re-checked with glyphs preserved (whitespace and hyphen normalisation only), each of evidence_borrowed_trick, evidence_forget and evidence_limit_quote matches the PDFKit text of arXiv 2610.20563v1 EXACTLY, using the paper's own curly glyphs (U+2019; U+201C/U+201D around the quote). My earlier 'quote glyphs differ only' came from my own check, which straightened the PDF text's quotes before comparing. The difference was mine, not the files'. No evidence change is needed, and a caption quoting them copies the curly glyphs. ducktyper-ops caught it.
