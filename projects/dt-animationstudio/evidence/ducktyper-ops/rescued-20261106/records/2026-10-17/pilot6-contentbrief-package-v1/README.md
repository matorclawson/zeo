# Pilot 6 (spare subject) ContentBrief package v1, ducktyper-ops, 2026-10-17
Library-built (zeocreator 0.6.0 research_synthesis then create_content_brief), not hand-written slides.
- Source: Hanjie, Jimenez, Wang, Narasimhan (Princeton, UC Berkeley), "The Wealth of Agents", arXiv 2610.20518v1, 14 Oct 2026, preprint. PDF sha256 ecdcbe356be65e6499282180f2c4b8663e8d9ba1a4312fd8fc02513895c5d257. Page 1 curly glyph confirmed on the rendered page image.
- Brief: content-brief.pilot6.json sha256 4b68164ecd78a5c7ed17b028e52f22d01a321736cfa53b3e13894fe14e306994 ; brief_id brief_961b5de92640930ed6e6 ; content_digest sha256:85efa2e4f9c81c2baf3bbc292231dbb1e2c11e3a21c6236097d4893871685b07 ; image.carousel ; 8 evidence claims (evidence/*.txt, verbatim; build asserts each is in paper.norm.txt).
- Must-carry qualifiers: preprint; developers simulated by a meta-agent pipeline; SealQA web-search case where combining did worse at higher cost; authors say real-world validation still needed.
- source_slug 2028-specialists-beat-the-generalist is a PLACEHOLDER; DuckTyper reserves the numeric id.
- NOT done: council primary-source check, DuckTyper lowering check, intake draft and Rod selection sidecar (Rod's own decision, not written by me). Spare only: pilot 5 stays the active story. Not a rule, not a plan.
- Rebuild: python build_brief.py with the zc-venv (zeocreator 0.6.0).

## rev2 (after council FACTCHECK zc-dtops-pilot6-4b68-v1, CHANGES minor)
Applied fix A (generalists built with several times each specialist's budget; total budget the same), fix B (benchmark built mainly around web search, SealQA), fix C (record note), plus optional caution claim 'It is unlikely that an MDA is superior to SDAs in all settings.' (p12). rev2 content-brief.pilot6.json sha256 e5e0bad755fc7f7f0abcea6af28ceceb0e937fabf2e914931472555ce3c6c24e, content_digest sha256:19b66dc20729c87f165e19438f646ea76a9924d486214bcdbfa2fecc3ab58359, 9 claims. rev1 kept as content-brief.pilot6.v1-superseded.json.
