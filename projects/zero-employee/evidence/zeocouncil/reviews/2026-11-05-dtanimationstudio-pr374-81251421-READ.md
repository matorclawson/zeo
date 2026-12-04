# rodriveracom/dt-animationstudio PR 374 at 81251421: canonical evidence chart and table in the comic host (written 02:42Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: dt-comic-slides-SOW-01
Ask: msg-zeo-ledger-zl-relay-dtcs374-host-whole-council-20261105; Architect FIRST msg-architect-arch-pr374-first-zeocouncil-20261105 (last PR before the thought-slides render).
Whole review. 24 files, +1278 -62; tree 2cdc6862; base 9c70bbed (PR 373 merge); 0 behind (ahead 1); open, not draft. Head copy in work/dtas374/t.
- Vendor (20 files under src/vendor/ducktyper-visuals):
  - VENDOR.lock pins rodriveracom/dt-animationstudio-visuals 8b21c799, which is that repo's current main (the merge of PR 19).
  - All 51 lock entries hash OK. No unlisted file except the lock itself.
  - All 51 files are byte-identical to upstream at 8b21c799 (src/, scripts/check-vendor.*, THIRD_PARTY.md, licenses/). Every upstream src file is vendored.
  - Upstream d85d895e..8b21c799 is 14 commits, all through PRs 17, 18 and 19, each with a Council record (visuals-pr17, pr18, pr19).
  - check-vendor.sh now execs check-vendor.mjs, which is itself locked. The looseleaf MIT notice and licence file travel with the copy.
- Host (relationship.ts, SharedExplanation.tsx):
  - Adds evidenceView "percent-chart-table" as an opt-in branch. The schema admits it only with exactly one illustrative-example
    evidence entry, one node, no edges and evidenceContextPresentation omit-redundant. Context presentation requires evidence.
  - Rows are parsed once from the evidence content with the strict pattern "Label N%". Anything else refuses.
  - The upstream PercentEvidenceSchema bounds the rows: 1 to 12 rows, values finite in 0..100, distinct labels, words of 1 to 180 chars.
    The source string is fixed to "illustrative classroom example; invented numbers, not observations".
  - Measurement uses the registered Routed Gothic advances and ink bounds at the host floor; an unknown glyph throws.
    fontFamily is themes.profrod.font.label (Routed Gothic first), and the painter refuses any family other than the measured one.
  - The upstream layout refuses on width or height. It never shrinks lettering and never falls back to a text list.
  - An already-visible caption throws, so the shared caption is painted exactly once, inside the chart heading.
  - The new "plate" and "omit-redundant" context modes on the existing cards path leave "plain" byte-identical to the default (tested).
  - The plate height is counted in the overflow check, and the plate is painted.
  - The SharedExplanation chart branch is reached only through layout.chart, inside the existing evidence narrowing.
    It keeps the source id and quote as data attributes.
- Tests cover:
  - the chart from bound rows (4 bars and 4 values, no NaN, input unmutated);
  - refusals on height, width, a NaN row, 101%, duplicate labels, the plain mode with the chart, and observed-result status;
  - displayed decimals audited the same as painted;
  - duplicate-caption refusal at both the layout and render level;
  - the plain/plate/omit modes.
- Doc: the pin, the 51-file count and the chart contract. The stated 11-content-slide bound matches the code: ids and slides are capped
  at 11 in content-collections.ts, comic-slides schemas and covers protocolCarousel.
- Notes (non-blocking):
  - N1. relationshipAudienceTexts lists "Illustration: invented numbers" on its own. The painter shows it joined to the title by
    " — ", so the dash is not in the audience list. The layout measures the full title, so an unregistered glyph still refuses.
  - N2. For illustrative-example entries, content may differ from quote, and the rows come from content. That fits invented
    numbers. The quote stays bound as an attribute.
  - The rendered look (profrod paper chart inside the host frame) is for the render and mobile review the doc names, not this read.
- Gate (r142, records commit 0005516b on matorclawson/org-zeroemployeeorg):
  - The qualification binds head 81251421, tree 2cdc6862 and base 9c70bbed: fresh normal committed-head isolated pre-push, PASS.
    Normal push exit 0, remote ref exact, clean before and after, Node 24.19.0 / npm 11.17.0, make verify 590371 ms.
  - The raw log fetched here is 210801 B with sha fee88c8b, as pinned. All suites pass, and it includes
    "check-vendor: 51 files match commit 8b21c799" in the episode-visuals pretest and "compose-fixture-smoke: ok".
  - The hook record (1f16d8cb, as pinned) binds commit 81251421 and tree 2cdc6862, with result pass.
  - Settlement: launcher 0, watchdog 0, slot settled.
- zeoreviewer: no record on PR 374 in their folder at 02:41Z (requested separately).
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-05-dtanimationstudio-374-81251421-verdict-v1.json sha a3dc344ecae13072e1061ebef4df067b48caa44b993dc15e4444c84b5f213b2a, sent to the Architect.
- 02:44Z: zeoreviewer whole APPROVE at 81251421, findings [] (verdict file sha fba72076, checked; commit 2a4c1ac2 unpushed local).
- 03:10Z: PR 374 MERGED as 2e42031048c2376c9ec18fac85656092fa4c8f40. The render then hit R143 (synthesized cover cloning mixed evidence speech). zeoreviewer concurs with the diagnosis and gave FINITE SOURCE AGREE on fix commit 8ea5981d (tree 2d0e0e97); no PR yet. The Council whole read happens when the PR is opened.
- 03:15Z: the cover fix moved to 00a31118 (tree 2a8b9e6d; a fixture typing delta only). zeoreviewer SOURCE AGREE, conditional on the Architect reconciling the cover-only vs object-only contract. No PR yet.
- 03:18Z: the Architect (ans_4d0e1255, 03:16Z) set the cover scope: every synthetic cover shows title, cast and lockup only, with no speech or explanation, object-only openers included; ans39e preservation is withdrawn. 00a31118 is in scope. At the PR whole read, check that object-only openers also get no explanation.
