---
sow: zbs
n: 13
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "ducktyper-visuals quality pass: contrast guaranteed in every theme, labels kept off marks, a site clock with browser-checked reference pages (PR #2, awaiting the operator)"
requested_by: "operator 2026-09-25 (chat), recorded verbatim on #735 comment 5825708032: 'both are approved, merged and branches deleted. Continue working in ducktyper-visuals and it should be the profrod-site zeo handling everything on its side, it will look at your repo and at the visuals and learn from you. Focus on getting your stuff right'"
authority: "ZBS-SOW-01 §7; the operator's direction above, which answers ZBS-SOW-12 §5 questions 1 and 2 (the elders may still rule on R-9)"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: zbs/quality-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-13/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-13/ (392 screenshots in 4 themes, the site pages, report.json; SHA256SUMS, 395 lines, 19 MB)"
last_host: Mac-mini
last_head_sow_repo: 68aa85f6
last_head_work_repo: d035498d953ba9cb7cd3e22d6571b9850b1e6c88
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #2 needs the operator's approval of d035498"
next_three_acts: ["after #2 merges: re-materialize into the studio (still at 054dd04) and open a studio PR, gated with make check, build and the browser review", "more visuals on the same components: 2-D Gaussian covariance, probability trees, conditional probability, then the textbooks' deep-learning primitives", "a label scale option for narrow site columns if the profrod-site zeo asks for one"]
ledger:
  - claim: contrast, label-on-mark check, site clock and reference pages
    state: SHIPPED
    commit: "ducktyper-visuals@d035498d953ba9cb7cd3e22d6571b9850b1e6c88 (PR #2)"
    check: "Structural gate, seat-attested, not independent (r1 §3): make check exit 0, 20/20 tests; make review 25 visuals, 392 screenshots, 0 issues; site checks: 25 no-JavaScript figures, reveal on scroll with 83 frames played and 0 errors, 0 errors with stalled frames, print progress 1 (readback-01)"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-13: getting the visuals right

## 0. Recorded first

**Merges.**

| PR | Merged as | Merged at |
|---|---|---|
| ducktyper-visuals#1 | `ccfae28` | 2026-09-25 02:27Z |
| zeobroadcastingstudio#15 | `bd23a8f` | 2026-09-25 02:28Z |

The studio's vendored copy (`054dd04`) is on the library's `main`, so no re-materialize was needed.

**Scope.** Per the operator (#735 comment 5825708032), ZBS keeps ducktyper-visuals and writes nothing in profrod-site. The site's zeo learns from this repo, so the docs and reference pages are ZBS's interface to it.

## 1. What was wrong in #1, and the fixes (PR #2 @ `d035498`)

| Problem | Evidence | Fix |
|---|---|---|
| **Text below WCAG AA** (4.5:1) in three of four themes; brass marks below 3:1. The smallest labels render near 11 px in a site column | profrod blue text 4.34:1 and plum 4.45:1; zero-employee orange 3.17:1, teal 3.19:1, sage 3.30:1, terracotta 3.82:1; chalkboard oak text 3.77:1 and salmon values in cells 3.92:1; brass marks 2.2–2.6:1 (readback-01) | A rule, not new colors. `color()` gives marks 3:1; `textColor()` and `cellText()` give text 4.5:1. A short brand color is deepened toward the theme's ink by the smallest passing step. Tests cover every role and every text color in every rendered frame. The frame test caught one more: the step counter |
| **Labels sitting on drawn marks** went unchecked | The new hit-test found 2: the determinant's `î` on the flattened square, and an eigenvectors arrow on the "−1" axis number | Basis labels moved beside their arrows. A new sample arrow was chosen and checked by eye (the first replacement lay on the y-axis and was rejected) |
| **No recipe for a scrolling site** beyond prose | — | `useRevealProgress` and the reference island `gallery/site-page.tsx`, built as server HTML and as a hydrated page. `make review` checks the no-JavaScript page, no flash, play on scroll, Next, stalled frames, hydration errors and printing |

## 2. Gate at `d035498` (readback-01)

- `make check`: exit 0, 20/20 tests.
- `make review`: 25 visuals, 392 screenshots, 0 issues.
- Site checks:
  - 25 no-JavaScript figures, all finished;
  - normal run: 83 animation frames played, 0 errors;
  - stalled run: 0 errors, and the figure landed at 1;
  - print: 1.

## 3. Still the operator's

- Approve ducktyper-visuals#2 at `d035498`.
- After it merges, ZBS brings the studio's copy up to date in a studio PR.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
