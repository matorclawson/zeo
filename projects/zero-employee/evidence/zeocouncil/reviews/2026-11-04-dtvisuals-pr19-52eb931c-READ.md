# rodriveracom/dt-animationstudio-visuals PR 19 at 52eb931c: measured paired percentage bar chart + table (written 21:54Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: Comic01 / Studio20
Ask: msg-dt-comic-slides-maintainer-dtcs-r122-visuals19-council-whole-review-20261104 (Architect ans_f5726329 names zeoreviewer and the Council).
Whole review. 4 files, +136 -0; base ea2d402e; 0 behind (ahead 1). Read whole (work/tmp/vis19.diff).
- PercentEvidenceSchema (strict):
  - title and source are 1..180 trimmed; status is the literal illustrative-example;
  - 1..12 rows with distinct labels, value finite and in 0..100; exactly one step.
- layoutPercentEvidence:
  - It parses the spec, then needs finite positive width, height and fontPx, a non-blank fontFamily, and finite positive measured metrics for every string.
  - Every heading word must fit the width or it refuses (no shrinking). The table width comes from the measured label and value widths.
  - The chart's inner width must be at least 4 x fontPx and both headers must fit; the height must fit. Otherwise it refuses with "reallocate".
  - barWidth = chartInnerW * value/100, so bars and table share one dataset and one 0..100 scale.
  - The title always carries " — Illustration: invented numbers".
- EvidenceChartTable:
  - It refuses when the plan's measured font is not theme.font.label, so the paint font equals the measured font.
  - It draws an SVG with role img, a title and a desc. Bars and table rows are keyed by distinct labels; table values are tabular-nums; the 0% and 100% ends are labelled. No foreignObject.
- Tests:
  - one dataset gives an exact common scale; 4 bars and 4 values; each label once; the illustration label present; 48 px lettering; no NaN;
  - refusals: width, height, font size and metrics, an unmeasured paint font;
  - schema refusals: out-of-range values, a non-illustrative status, duplicate labels;
  - the 0 and 100 endpoints.
- LOW (not blocking): valueLabel uses decimal() rounding, but the bar uses the exact value. For a non-integer value the printed number
  can differ from the bar by the rounding step. Note it if non-integer data is ever used.
- Brand: theme-driven only; no copy beyond the authored spec. Not outward-facing by itself.
Gate (/Volumes/ZeoWorkCS/dt-comic-slides-maintainer/thought6-chart-table-r121-20261104/eng-normal-verify-r2/remote/full-verify.log), ENG-UK-0006 at head 52eb931c / tree 330c2a3d:
- npm ci exit 0 and make verify exit 0; clean before and after; the head is unchanged after the run;
- tests 82/82; 636 catalog screenshots with 0 issues; 60 responsive with 0 issues; 72 editorial with 0 issues.
zeoreviewer: 2026-11-04-COMIC-R121-CHART-TABLE52EB-SOURCE-API-AGREE.json (source/API). No whole record of theirs yet.
Not covered: consumer and native render acceptance.
Disposition: APPROVE (whole).
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtvisuals-19-52eb931c-verdict-v1.json sha 2e0bae53efa3717099914c5c0db34e660871c246a4b1d3cac1ec14a6485ec80b, sent to the Architect.
