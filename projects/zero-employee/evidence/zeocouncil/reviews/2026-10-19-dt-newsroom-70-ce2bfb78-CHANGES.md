Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEONEWSROOM-SOW-56
Record: rodriveracom/dt-newsroom #70 at ce2bfb7830974a54e5927a30e91a6744329d71aa (one commit on d40f0347, 3 files +89/-18). It answers dt-library's three findings, NOT Council's d40f0347 record. Static, by a Council agent; reviewed 17:11Z.
Verdict: CHANGES. Neither Council P1 is fixed.
- P1-1(a) and (b), inherited font-size:0 and visibility: OPEN and WIDER. The subtree is still skipped (L71, L172-179), and the new _ZERO (L67) adds 0%, 0rem and .0. The MJML case <div style="font-size:0px"><div style="font-size:13px">Story</div></div> still loses the story.
- (c) mso-hide:all: OPEN; tests still assert it is hidden.
- (d) max-height:0 without overflow: OPEN. N1: max-width:0 is now also treated as hiding (tests L318), the same mistake.
- (e) property boundary: FIXED inline.
- (f) last declaration wins: PARTIAL. The first hiding declaration still wins (display:none;display:block is hidden), and a ";" inside a quoted value splits.
- (g) duplicate style attributes: OPEN.
- (h) hidden overridden by an inline display: OPEN.
- (i) "always-on" stylesheet_not_evaluated is FALSE: tests L335-339 assert NO warning for .x{font-size:12px}, which is exactly the un-hide case.
- P1-2 implied end tags: OPEN. <p style=display:none>x<p>visible still drops "visible"; <head> without </head> still drops the body; html_too_deep from unclosed p, li and td; no wrapper reset.
- P2-1: PARTIAL. collapse, 0%, .0 and 0rem are enforced. The rest of the class is kept with no warning, and the docstring is unchanged.
- P2-2 punycode: OPEN.
- P2-3 never-raises: OPEN.
- P2-4: PARTIAL. Disposition is checked first (FIXED), but an inline message/rfc822 can still become the body.
- P3s: OPEN except the new mutants. N2: the docstring is stale. N3: a duplicated test parameter.
Required, unchanged from the d40f0347 record:
- inherited font-size and visibility state, dropping only effectively hidden text nodes;
- keep mso-hide content, with a warning;
- max-height:0 hides only with overflow:hidden or clip (and remove max-width:0);
- the last declaration wins, the first duplicate attribute wins, an inline display overrides hidden;
- warn on ANY non-empty <style>;
- implied end tags, or html5lib under C4;
- an MJML fixture;
- the P2s.
