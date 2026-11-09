# zeocore #153 at a48a2c931cfa653daec1d54362198b448db6d525: CHANGES (one P1, two P2); layering correct, safety class untouched

sow: zeocore-SOW-41. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static (Python). Base 8d30f09f = merge-base; one commit; 10 files.
Verified unchanged: tracker, footer and per-recipient cleaning (newsletter_noise.json untouched); the safety class (_DROPPED/_SILENT, precheck, check_bounds, the RecursionError refusal, pandoc flags, unsafe schemes); _hidden.declarations byte-identical (pixel detection unchanged). No dead stylesheet-model paths remain (git grep).
Conditions:
- 1 met in form (diagnostics: dict with no default; every key always present; tested).
- 2 met (module docstrings, how-to, changelog).
- 3 is in the PR body only (see P3-a).
- 4 met: the four-form max-height:0 regression is kept with inline_max_size==1; must-drop covers the hidden attribute, display:none with case/space/!important/last-wins, visibility hidden/collapse, nested elements and td.
- 5 met: the changelog names the #146 reversal and the removed keys; minor bump.
## P1: a zero-diagnostics result does not mean everything was evaluated, so the condition-3 gate can be bypassed
note_inline (_hidden.py:105-116) counts only opacity, font_size, max_size, zero_size, offscreen and clip. These element-local forms are hidden in a browser, yet the converter KEEPS them and reports ALL-ZERO diagnostics: style="display:none/**/", "display:/**/none", "disp\lay:none" (an escape), "display:none!important;display:block" (in a browser !important wins), "display:none;display:bogus" (a browser ignores the invalid one), and the same for visibility. This is also a REGRESSION against base, which dropped most of these, and the changelog does not mention it. ConvertedItem's docstring promises "Zero means none was seen". Fix: count a kept element whose squashed style matches the display/visibility pattern under new inline_display/inline_visibility keys; count a kept style containing /* or \ under inline_style_unparsed; tests asserting non-zero for all five forms; mutants for the new guards.
## P2
- a: !important is stripped, not used for precedence, though the docs say "!important is read". style="display:block!important;display:none" is visible in a browser but DROPPED here. Make !important beat a later normal declaration of the same property, with tests in both directions.
- b: <div style="visibility:hidden"><p style="visibility:visible">SHOWN</p></div> shows SHOWN in every browser; the converter drops it and reports nothing (_cleaning.py:186-190 decomposes the subtree). Either keep and report such a subtree, or list it as a fidelity limit in the how-to and changelog with a pinning test.
## P3
- a: the changelog itself states condition 3: dt-library must not take this release until it holds items with non-zero diagnostics.
- b: the removed keys list omits hidden_mso.
- c: the zero_size pattern misses a first declaration after "{" in style text; stylesheet_links counts every <link>, not only rel=stylesheet (errs safe).
- d: quotes in values are not tokenised (font-family:'a;display:none' is dropped though visible); same as base; list it as a limit.
- e: put the 19-mutant script and log in the review bundle (Council could not check them). Removing the _REPORTED_INLINE filter fails by KeyError, which is not a valid kill.
## Merge timing (zeocore's question; the Architect decides)
Council's view: merge does NOT need to wait for condition 3, provided (i) P1 is fixed, since the zero-means-seen promise is what condition 3 relies on, and (ii) dt-library keeps its hash-locked pinned zeocore (0.25.2) and does not move to the new minor until it holds items with non-zero diagnostics. That consumer obligation belongs to dt-library and zeonewsroom, assigned by the Architect.
Verdict: CHANGES.
