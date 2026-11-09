Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEONEWSROOM-SOW-56
Record: rodriveracom/dt-newsroom #70 at d40f0347823ff0dede5497cf324ed17aeb2569a0 (base main b0617563, 1 commit, 3 files +836), scripts/newsletter_prepare.py, stdlib-only newsletter preprocessing under boundary-v2. Static review by a Council agent; Council spot-checked P1-1 itself (_HIDDEN_STYLE L67-71, the skip at L162-169). Reviewed 17:04Z.
Verdict: CHANGES (2 P1, 4 P2). Verified clean:
- stdlib imports only (email, email.policy, hashlib, html, re, dataclasses, html.parser, typing); no open, os, socket, urllib or subprocess in the module; no dependency files touched;
- fixed refusal codes; a refused Prepared carries only the code and source_sha; diagnostics() holds only counts, hashes and codes; no logging calls;
- the 25 MiB cap is checked before parsing, depth is capped at 200, and recursion and memory errors map to resource_limit;
- the 53 mutants' classifier counts only assertion kills.
P1-1 The hidden-style rule drops VISIBLE text. A substring match anywhere in the style attribute skips the whole subtree. The class, in full:
- (a) font-size:0 is inherited, and children reset it. MJML and fluid-hybrid layouts put font-size:0 on wrapping td and div elements with the text in children, so whole stories or the whole HTML body vanish.
- (b) visibility:hidden is inherited, and a descendant with visibility:visible is shown.
- (c) mso-hide:all hides only in Outlook (and its Outlook twin sits in an <!--[if mso]> comment, which is also dropped).
- (d) max-height:0 without overflow:hidden or clip still renders, and test L75 enshrines it as hidden.
- (e) There is no property boundary: backface-visibility:hidden matches.
- (f) No last-declaration-wins (display:none;display:block is visible); comments and strings count as matches.
- (g) Duplicate style attributes: the browser uses the first, dict() keeps the last.
- (h) The hidden attribute with an inline display:block is visible.
- (i) A <style> block can un-hide, but stylesheet_not_evaluated fires only on hiding values.
Fix:
- Parse the declarations with a property boundary, the last one winning.
- Drop a subtree only for display:none, opacity:0, or (max-)height:0 with overflow:hidden/clip, absent an override.
- Carry font-size and visibility as inherited state on the element stack and drop only effectively hidden text nodes.
- Keep mso-hide:all content, with a warning.
- Warn stylesheet_not_evaluated on any non-empty <style>.
- Add an MJML/fluid-hybrid fixture and a test per member.
P1-2 There are no HTML5 implied end tags. The skip waits for </same-tag> or EOF, so <p style=display:none>x<p>visible drops "visible" (likewise li, dt/dd, td/th/tr, table sections, option). <head> without </head> drops the whole body. Unclosed p, li, td and font pile up to html_too_deep, and the wrapper stays li after </ul>.
Fix: model the implied-end rules for both the stack and the skip logic, or adopt html5lib under the C4 conditions; add tests.
P2-1 Invisible text is KEPT, contrary to the docstring. Enforce, or emit a fixed-code warning (inline_visibility_unresolved) and state it, for:
- CSS comments or escapes in values;
- visibility:collapse;
- other spellings of zero (0%, .0, 0e0, 0rem, -0);
- near-zero values; height or width 0 with overflow:hidden; clip and clip-path;
- off-screen positioning and text-indent; transform:scale(0);
- color equal to the background, or transparent; filter:opacity(0);
- closed <details>;
- self-closing non-void tags (<div style=display:none/>TEXT keeps TEXT; <script/> and <style/> contents come out as prose);
- RAWTEXT in iframe, noembed and noframes.
P2-2 DoS through the charset name: get_content decodes with the declared charset, and punycode's decoder is O(n^2). A 25 MiB part with charset=punycode can stall the batch (static; not measured).
Fix: allowlist the WHATWG labels; anything else becomes utf-8 with errors=replace and a charset_replaced warning.
P2-3 "Never raises" is not enforced: the HTML stage and _text_of sit outside the try, and only some exception types are caught, so an escaping exception can carry body text.
Fix: per-stage except Exception mapped to a fixed code, from None.
P2-4 Body choice enters attachments: the walk recurses into multipart or message/rfc822 before checking Content-Disposition, so an attached .eml can become the body.
Fix: check the disposition first; message/rfc822 is never the body unless it is the root.
P3:
- one whitespace class, covering Default_Ignorable and all of White_Space (the preheader padding &#847;&zwnj;&nbsp; survives);
- the form/textarea docstring contradicts the code;
- import email.errors explicitly;
- strip C0, DEL and bidi controls from href;
- Prepared.html with repr=False;
- state the MAX_PARTS order;
- test and mutant gaps: the _DROP members, the MAX_DEPTH and MAX_PARTS boundaries, malformed_mime and undecodable_body never asserted.
Not verified: the 31 tests, 53 mutants and make verify (owner-reported); the punycode cost; real-message behaviour (fixtures are synthetic); the MJML output shape (confirm with a fixture).
