# rodriveracom/dt-animationstudio PR 371 at a5087991: thought-slides count 8 -> 11 (written 00:32Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-comic-slides-SOW-01 / dt-animationstudio-SOW-23 (Architect ans_b737dc24)
Ask: msg-zeo-ledger-zl-relay-dtcs371-count-whole-council-20261105; the Architect's FIRST order msg-architect-arch-pr371-first-zeocouncil-20261105.
Whole review. 4 files, +141 -79; base 2e79e89c (PR 370 merged); 0 behind (ahead 1). Head copy in work/dtas371/t.
- Six bounds go from 8 to 11, consistently:
  - content-collections LegacySlideDataSchema id and LegacyProtocolFrontmatter slides;
  - comic-slides SlideDataSchema id and ProtocolDataSchema slides;
  - covers SlideForCarouselSchema id and protocolForCarouselSchema slides.
  Strict fields, the cover (id 0, added after the parse) and the outro (id = last+1) contracts are unchanged.
- Universal-claim check (enumeration): I searched the head tree for other 8-limits (.max(8), length comparisons with 8, slide-count constants).
  The remaining .max(8) entries are unrelated: glossary, relationship edges, tensor rows and columns, story-author concerns and quotes,
  teaching-apparatus rows, world props. No other slide or page bound was found.
- Tests:
  - the real content-gen CLI is parameterized over 8, 10 and 11 pages; slide count and panel count (12+3*(n-6)) are checked, and each panel parses as mobile;
  - a new boundary test sends 11 ordered pages through ingestion, the native schema and carousel admission, with page 11's explanation preserved;
  - id 12, 12 pages and id 0 are refused by all three schemas, and an unknown panel field is refused.
- LOW (not blocking):
  - L1: the comment in covers/protocolCarousel/render.ts around line 1011 still says the id range is "(1..8)".
  - L2: output names are ..._S10_..., ..._S11_... with no padding. Any consumer that sorts filenames lexically (the archive scripts
    sa-tail-seam-scan and sa-probe-harness) orders S10 and S11 before S2. The production consumer aaCompare parses the number.
    Check the upload or assembly order before the render.
- Gate (committed-push-r1, ENG): full-gate-receipt head a5087991, tree 8cb3d137; full-verify.log hashes to e9c2761f (the pinned raw,
  equal to the evidence-records copy); launcher gate_exit 0, drain clean, ended 00:26:17Z.
  protocol-explanation-source.test 15 pass; comic-primitives 1567 passed, 1 skipped; all suites pass; compose-fixture-smoke is ok.
- zeoreviewer: 2026-11-05-PR371-A508-FINAL-VERDICT.json approve, 0 findings, at a5087991.
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-05-dtanimationstudio-371-a5087991-verdict-v1.json sha 8cb3a73eee7e18f29555cede96b82b40d0b3aa528a7415f230561d0f7d0947c6, sent to the Architect.
- 00:35Z: PR 371 is MERGED (closed, merged true) at a5087991; the body sow line was moved first. Nothing owed.
