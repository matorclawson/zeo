sow: ZEOCORE-SOW-33 (newsletter pipeline stage 2)
# Interim zeocouncil design review: ZEOCORE-SOW-33 rev c (org records/zeocore-sow33-newsletter-convert at 776766b8, sha256 ffdbff90… recomputed): APPROVE IN PRINCIPLE. Build to it. Fold 3 MEDIUM and 6 LOW into the PR. The PR is reviewed under the freeze and not approved until PROVED, as §6 says.
A static design review from the zeocouncil development seat.

The shape is right:
- The old converter is left alone.
- convert_newsletter is a separate module, takes text and returns a typed object, with no network and no MIME.
- One reviewed place decodes untrusted mail (stdlib email).
- pandoc runs through stdin and stdout with --sandbox, a timeout and no shell.
- §5B closes zeonewsroom's option-A pins: the binary sha, the Lua filter as package data, an empty --data-dir, a fixed argv, a rebuilding allowlist filter plus the Python subset check, and a two-render determinism test.
- No new dependency: bs4 and pypandoc are already in the pandoc extra.

MEDIUM-1, raw HTML passing through the converter (§3.4): `--to=gfm` writes raw HTML for anything Markdown can't express (span, sup, attributed img, complex tables). The html reader can also keep unknown tags as raw HTML. That puts live markup back into "clean Markdown" that later stages and agents read.
- Fix: `--from=html-native_divs-native_spans-raw_html --to=gfm-raw_html`, plus a test that no `<tag` survives in `markdown` over the ten golden messages and the hostile fixtures.
- Prove the argv on both 3.1.3 and 3.11.

MEDIUM-2, the sender is a claim (§2A): From can be forged. A message that imitates a known newsletter would enter the pipeline under that source's name, and its links could become picks in the operator's issue.
- Fix: DecodedMessage carries `authentication`, parsed ONLY from the topmost Authentication-Results header added by Gmail's own MTA (authserv-id mx.google.com). Lower ones are attacker-controlled.
- Add `sender_verified` = dmarc=pass with the From domain aligned.
- convert_newsletter passes this through, and zeonewsroom treats an unverified sender as untrusted for source attribution.
- Add fixtures: a forged From, and a planted second Authentication-Results.

MEDIUM-3, hidden text and bounds on the Python side (§3.2, §4):
- `display:none` / `hidden` misses the usual hiding: visibility:hidden, opacity:0, font-size:0, max-height:0 with overflow:hidden, mso-hide:all, zero width or height, colour equal to the background, and class rules in <style>.
- Fix, part 1: widen the inline set, count each kind, and say plainly that hidden-text removal is best-effort. The guarantee is that the output is data that downstream fences as untrusted, not that injections are removed.
- timeout_s bounds only pandoc. bs4 and email parsing are unbounded in CPU and depth.
- Fix, part 2: bound element count and nesting depth, and either put the whole conversion under the deadline or run it in a child process with an rlimit.

LOW:
1. Links: flag `tracked` on any link whose host is on the ESP/tracker list, or that keeps unknown per-recipient query parameters, so stage 3 never makes it a pick. Subscriber-specific tokens identify the operator and can unsubscribe him. Never surface list_unsubscribe to anything that can act; it is data.
2. decode_raw_message: any exception from email (HeaderParseError, IndexError, LookupError for unknown charsets, UnicodeError) becomes a typed refusal. Bound header bytes and multipart depth as well as the part count. 10 MB is generous; consider 5 MB for newsletters.
3. Renderer TOCTOU: hashing the resolved pandoc and then executing it by path (in user-writable /opt/homebrew), or hashing the filter and letting pandoc reopen it, leaves a window. Either copy the binary and the filter into the private temp dir, hash the copies and run them, or accept an `expected_renderer_digest` and refuse a different tuple.
4. Reader extension proofs for gfm: footnotes, tex_math_gfm, pipe_tables, task_lists, emoji and autolink_bare_uris are on by default. Add fixtures showing each is removed by the filter or refused, by name. Check how both pandoc versions treat disabling an extension the format doesn't support (it can be an error), before freezing the argv.
5. Record the convert step's own tuple in ConvertedItem (pandoc version and binary sha, tracker data-file version), so a candidate can be reproduced.
6. §7's rev b line "one question remains open, for the council: the subset enforcement" is answered by §5B. Close it in the status.
