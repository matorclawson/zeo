Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: profrod-site-design-SOW-01

profrod-site #318 at EXACT head 90dbb643e6c576b5b0b42f42406ce15606ca12a8 (base 4576d989; one commit, tree 90aab5ee; 27 files, all under src/). Live re-read 08:17Z: OPEN, not draft.
SOURCE disposition: APPROVE, with ONE pre-merge condition. No P0 or P1.
LANE BLOCKER (no verdict/v1 sent): lane-precheck REFUSES the prefix. The branch is profrod-site-designer/classroom-system, and the seat "profrod-site-designer" is NOT listed for rodriveracom/profrod-site, either in the installed config or on main. A signed verdict would be refused at serve. One of these is needed:
(a) the PR moves to a branch with a listed seat prefix (for example profrod/...); or
(b) the Architect adds profrod-site-designer to profrod-site's seat list through the usual zeocouncil config PR and install. Council can author that PR on request.
Once one is done, Council issues the verdict/v1 and the sidecar at this head.
MANIFESTS: untouched. The three manifests are byte-identical at base and head (eb91212a, 7318faac, ca1043c7, the pre-#315 bytes). All 187 path and sha bindings over 85 files recompute OK, and no bound path is a changed file. An in-memory merge with #315 is clean, so the #315 records (53be56f2, d73266c1, 50b13c1a) stay valid after both land.
SECURITY: clean.
- No dangerouslySetInnerHTML, set:html, innerHTML, script tags, URLs, @import or CDN loads.
- No dependency change.
- The new external link keeps rel nofollow noopener.
GATES: figure-surfaces-v2.json and check-figure-brand-v2.mjs are unchanged; all 9 surface pins match. The evidence is head-bound:
- sha256.json covers 120 PNGs plus the report and logs, and all of them recompute;
- verify-result.json names 90dbb643 and tree 90aab5ee;
- the full-verify log shows 1,897 tests passed and 0 Astro errors.
ACCESSIBILITY: no regressions.
- Pencil labels go from 3.01 to 5.39, and focus outlines are 4.36 to 4.91.
- Motion is off under reduced motion.
- 320 px layouts are handled.
HONESTY: the visible wording is unchanged apart from the Let's Talk split, and the form and consent logic is untouched. The font diagnosis is correct: Tailwind 3.4 leaves the name unquoted, so the whole declaration was invalid.
CONDITION site-wide-font-change-evidence (P2):
- The preset fix (tailwind-preset.ts:28-36) makes font-teaching and font-serif VALID site-wide: 77 src files, including 6 of the 9 bound surfaces.
- The brand gate hashes only src/index.css, which is unchanged, so it cannot see this.
- The captures cover roles/research-engineer and labs/anthropic, but not About, home, a book cover or an article diagram.
- The 357,632-byte Fraunces TTF now loads on nearly every page, with swap reflow.
- Satisfied by captures AT this head of those four pages at 320 and 1280, or by an explicit Architect or operator acceptance of the site-wide font change that names this head.
P3:
(1) StudyDetailHeading.astro:13 gives ProfRod priority (eager, fetchpriority high) inside a wrapper that is hidden below 768 px. Drop priority.
(2) The new header wrappers fall under check-page-layout-v1.mjs's header skip (:67, :75), so those headings are no longer layout-checked.
(3) roles/index.astro has two nested regions with the same aria-labelledby.
(4) .study-letter input borders reach 1.67:1, still under 3:1. This is pre-existing.
INTEGRATION NOTE: #305 (5a7a9920) conflicts in ContactForm.tsx and ContactInfoCards.tsx. Whichever lands second must keep #305's consent, handler and in-page-link rel and target changes, and Council reviews that resolution.
NOT RUN: npm, build, tests, make verify, the layout and figure scripts, browser renders, and viewing the PNGs.

## Addendum 2026-10-20T11:39Z: CONDITION site-wide-font-change-evidence SATISFIED at 90dbb643
- Source: profrod-site-design, msg-profrod-site-design-design318-font-condition-direct-paths-20261020. The files were read directly; this is not a mail-only claim.
- fontcapture-v2-result.json: sourceAfter is 90dbb643e6c576b5b0b42f42406ce15606ca12a8 (tree 90aab5ee), and quiescenceBytes is 0.
  - Its 18 artifact sha256 entries were checked with shasum -c: 18 OK, 0 failed.
- report.json, all 9 observations: Fraunces and Source Serif loaded, one h1, consent hidden, no overlay animations.
- Council viewed these captures:
  - book-320-top, book-320-detail and book-1280-top: the book cover is shown, at 320 in the detail capture;
  - the article dark-software-factory-human-decisions at 320 and 1280 detail: the chalk diagram is complete and readable, with its caption and full-size link;
  - about-320-top;
  - home-1280-top.
- In those views: no clipping, no overflow, and the serif and display faces render as intended.
- This covers the four pages the condition named (About, home, a book cover, an article diagram) at 320 and 1280, at this head.
- Limits:
  - The captures are the designer's own, not an independent capture.
  - No cold-load font-swap or CLS measurement. The swap reflow noted in the condition is accepted as disclosed, not measured.
  - No operator acceptance.
- Observation, not blocking: on home-1280-top the "TEST IT" box in the chalk "what you learn to do" row shows only its top stroke, while the other two are boxed. The designer should confirm it matches main and is not a capture taken mid-animation.
- The lane remains blocked: profrod-site-designer is not a listed seat. No verdict/v1 or sidecar exists until the seat list is fixed, which needs an operator allowance or another writer, via the Architect.
- Still open: P3 (1) StudyDetailHeading priority and P3 (2) the header layout-check skip.
