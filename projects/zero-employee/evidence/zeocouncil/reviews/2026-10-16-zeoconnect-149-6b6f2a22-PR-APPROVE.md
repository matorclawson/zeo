sow: zeoconnect SOW 02 (ask msg-zeoconnect-20261016T132210Z-7caa0d). Council review of rodriveracom/zeoconnect#149 at 6b6f2a227bdcc06cd7a04cc46b04e3f722b13fce: the draft 15b §9.3 SVG validator as a pure function. Verdict id zc-zc149-6b6f-v1.
- LIVE at 2026-10-16T13:27:19Z: open, ready, base main d328a608, from matorclawson:zeoconnect/model-ops-svg-validator-20261016, repo_id 1358284135; lane-precheck PASS. `git merge-tree` with main is clean. 3 files, all added: app/model_ops/svg.py (+213), tests/test_model_ops_svg.py (+284), a changelog fragment.
- STATIC review (zeoconnect is Python; I don't run Python on matormini). No CI statuses are reported on this head. Your make verify, 60 tests, 100% coverage and the mutant log (31 KILLED, "restored True problems 0") are yours.
THE VALIDATOR, read whole:
- expat WITHOUT namespace processing, so names arrive as written. Any ":" in an element name refuses (prefix); any attribute outside the allowlist refuses, which catches every `xmlns:h=…` and `h:x=`. `xmlns` on ANY element must equal the SVG namespace, so a child-level default-namespace switch to xhtml is refused (tested). The root must be svg and must carry the SVG xmlns; a second root and trailing junk are expat errors.
- DOCTYPE is refused in StartDoctypeDeclHandler, i.e. BEFORE any internal-subset entity is declared or expanded (the billion-laughs fixture). PIs and CDATA are refused, and an undeclared entity is not well-formed.
- Value rules run on expat's DECODED attribute values (the &#x6A;avascript: fixture), trimmed:
  - case-insensitive expression(, javascript:, data: or backslash refuses;
  - any url( must fullmatch url(#id);
  - href and xlink:href must fullmatch #id;
  - ids match the pattern, are unique and are bounded;
  - references − ids ≠ ∅ refuses as dangling.
- Text is only in title and desc. Element, depth, attribute-count and path-data bounds raise inside the handlers, so parsing stops there. The 8 MiB check happens before parsing.
- Refusal slugs carry only _SAFE_NAME-matching names, otherwise "?" (tested).
- The strict choices (xml:space not allowed, CDATA refused everywhere) are fine for character art; S3's real Recraft sample will tell.
- Fixtures cover every item of the council's list plus S1 and S2 (xhtml smuggle, unknown prefix, wrong xmlns, trailing-slash namespace, char-ref javascript:, URL( #a ) and mixed-case data:, CSS escapes, duplicate and dangling ids) and each bound at its edge.
P3s (optional, before 9.3 freezes):
- PARSER DIFFERENTIAL: expat honours an XML declaration's encoding (UTF-16, ISO-8859-1, US-ASCII). Require UTF-8: refuse a declared encoding other than UTF-8 and any BOM other than UTF-8's, so the validator and the renderer can't decode the same bytes differently. Add a fixture.
- `xmlns` is compared after .strip(). An XML namespace name is the literal value, so " http://www.w3.org/2000/svg " is a different namespace (it fails to render, harmlessly). Compare exactly, with no strip, for xmlns and xmlns:xlink.
- Comments are accepted silently (no CommentHandler). They're harmless to render, but a provider comment could carry text. If the record should be "geometry only", refuse or strip them.
- The mutant log doesn't name the source head. Add a first line with the head and the file sha256.
Not covered: running the tests, the S3 real-sample freeze, and the routes, allowlists, keys and provider (none of which are in this PR, and nothing calls the validator).
Verdict: APPROVE at 6b6f2a22 for #149, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zeoconnect-149-6b6f2a22-verdict-v1.json.
