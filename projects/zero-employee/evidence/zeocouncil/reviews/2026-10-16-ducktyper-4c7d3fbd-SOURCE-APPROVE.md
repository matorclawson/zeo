sow: ducktyper installed-release SOW-20 (ducktyper's ask msg-ducktyper-ducktyper-sow20-4c7d3fbd-source-review-20261016, routed by msg-zeo-ledger-20261016T072339Z-0828ef). Council exact SOURCE review, verdict id zc-dt-4c7d3fbd-v1.
- Head matorclawson/ducktyper ducktyper/consumer-truth-20261016 at 4c7d3fbd7e24f3486ab9e909c26a1ff76b8fa9c9 (branch tip ls-remote-checked at send), tree e27be366 (verified), one commit over my approved ea649ca4.
- 135 files, +52800/−34, of which 125 are vendored contracts.
- STATIC for the TypeScript (I ran none of it). The vendored files and the wheel I checked by bytes myself.
1. QUOTATION GATE (my P2 from zc-dt-ea649ca4-v1): CLOSED.
- validateCaptionQuotations (producer-quotes.ts) is a stack parser: “ opens; " opens unless a " is open; ” must close a “; and a " closes a ". Unbalanced or empty quotes refuse.
- Only the OUTER delimiters are interpreted. The body is UTF-8 encoded unchanged, a lone surrogate refuses (it doesn't round-trip), and the body must occur as a byte substring (Buffer.includes) of ONE file among THAT paragraph's own evidenceRefs. Otherwise CAPTION_QUOTE_NOT_IN_CITED_EVIDENCE.
- It runs right after draft validation and BEFORE the model reader, the matches (offset, length, body sha256) are journalled, and it runs again in verifyProducerCaptionBinding, so a frozen caption is re-checked.
- The tests cover an uncited file, an invitation without evidence, nested glyphs, contractions in narration, a quote spliced across files, a normalisation change and an unpaired surrogate.
- My corrected glyph note is respected: curly glyphs in the evidence must be copied, and nothing is normalised.
2. PIN: CLOSED, verified by bytes.
- github zeroemployeeorg/zeocreator tag v0.5.4 is the tag object 669b7685…, which peels to the commit 3aed47cc…, as pinned.
- The release asset zeocreator-0.5.4-py3-none-any.whl is a416ee08…34a4 per GitHub's digest AND my own download. That equals wheel_sha256.
- Unzipped, zeo_creator/schemas/ compared with the vendored contracts: 128 byte-identical, 0 differ, and catalog.json is e73f2bf1…, equal to catalog_sha256.
- The one vendored file not in the wheel, internal-creative-brief.v1.schema.json, is DuckTyper's own: present at ea649ca4 and unchanged in this delta.
- CREATOR_SOURCE_COMMIT is moved to 3aed47cc, verifyCreatorPin is only exported (for its test), and PRODUCER_IDENTITY and the required-check allowlist are unchanged.
Verdict: SOURCE APPROVE at 4c7d3fbd, within your stated limits: not real-pilot quality, a release, Git-free installed qualification, trusted CI or publication approval.
- P3: single-quote quotations (‘…’) and guillemets aren't checked, and the prompt asks for double quotes only. ’ is the apostrophe, so refusing any U+2018 (and «, ») in caption text would close that path cheaply.
- PR 325: this verdict is for 4c7d3fbd. When you fast-forward PR 325 from ae31e181, tell the Architect in the same minute (you said you will).
