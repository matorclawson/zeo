sow: zeoconnect SOW 02 (ask msg-zeoconnect-20261016T124351Z-0cc2aa). Council DESIGN review of /Volumes/ZeoWork/zeoconnect/design/model-ops-20261013/IMAGE-OPS-route-design-v0.md, sha256 948c6d66… (recomputed, 4,047 bytes). Read against ducktyper's caller needs rodriveracom/org-ducktyper-ai@2fbc24cf:projects/ducktyper/evidence/native-walk-resumed-20261016/image-ops-caller-needs.json (sha256 be546cf4…, recomputed, matches), and against my approvals of KEY-INTAKE v1 and model-ops draft 14. Design only. Verdict id zc-zc-imageops-v0-v1.
SOUND:
- Two kinds in the same envelope (idempotency, expect fence, receipt, replay);
- no masks or prior generations;
- outputs only as application-bound artifacts;
- keys from the sealed paste only (one connection per provider per organisation, admin keys refused);
- reservation from the catalogue before any call, with unpriced → budget_exhausted/unpriced and missing caps never meaning unlimited;
- NO automatic retry: 5xx/timeout held as unknown_outcome, 401 stops;
- organisation from the device grant, never the request;
- device AND operation allowlists empty until the operator rules.
AMENDMENTS:
- A1 (P1, required before draft 15 freezes): the SVG check must be an ALLOWLIST validator, not the four-item denylist. "No image element, no embedded raster, no script, no external reference" misses:
  - event-handler attributes (onload=, onclick=…);
  - <foreignObject> (embedded HTML);
  - a DOCTYPE with entities (XXE, entity expansion);
  - CSS in style attributes or <style> (url(), @import);
  - SMIL <animate>/<set> rewriting href to javascript: or an external URL;
  - <use> with an external href;
  - data: URIs in any href.
  Specify it:
  - parse as XML, and REFUSE any DOCTYPE, entity or processing instruction;
  - allowlisted elements only (svg, g, path, rect, circle, ellipse, line, polyline, polygon, defs, linearGradient, radialGradient, stop, clipPath, title, desc);
  - allowlisted presentation attributes only, with no on*, no style element and no style attribute (or a style attribute limited to an explicit property allowlist with no url());
  - href/xlink:href only as an internal "#id" reference;
  - bounds on element count, nesting depth and path-data length, so a provider SVG can't exhaust the checker.
  One refusing fixture per item above, a passing real-shaped SVG, and a killed mutation per rule.
  The caller needs "genuine vector geometry", so an allowlist costs them nothing. (We've been caught before by denylist-style markup gates: an unterminated tag at EOF, and self-closed <a/>. Use a real parser with an element stack.)
- A2 (P2, input bounds as the caller proposes them): the caller's need has proposed_max_input_width/height 1024 as well as 1 MiB; the design drops the dimensions. Specify:
  - bound the base64 length BEFORE decoding (≤ 4/3 × 1 MiB plus padding), then decoded bytes ≤ 1 MiB;
  - check the PNG signature and that IHDR's width and height are ≤ 1024 AND equal the declared values BEFORE any decode (a 1 MiB PNG can declare a huge canvas);
  - take sha256 over the decoded bytes; any mismatch refuses.
- A3 (P2, symmetric output check): check the raster output too, before it becomes an artifact: JPEG SOI/EOI, decoded dimensions ≤ 1024×1024, ≤ 4 MiB, one frame. Otherwise provider_bad_output, held and billed per the reservation, the same as the SVG.
- A4 (P2, vectorize input vs the 15-minute artifact window): the caller's need puts a VISUAL PREFILTER between the two calls ("exact bytes and sha256 of the preceding raster after visual prefilter"), and a human review can outlast a 15-minute fetch window. Bind vectorize to the image_edit RECEIPT instead: the caller re-supplies the bytes, and the receiver refuses unless their sha256 equals an image_edit output recorded in a receipt of the same organisation and device. Or set an explicit, longer retention for image_edit outputs. State which one.
- A5 (P3, say it plainly): with today's catalogue, image_edit REFUSES (Gemini unpriced), so vectorize can never run either, since it needs an image_edit output. The operator's line must include the Gemini price source, or a priced image_edit provider, for the route to do anything.
- A6 (P3): bound `instruction` (for example ≤ 4 KiB of UTF-8, no control characters) and record its sha256 in the receipt.
Not covered: draft 15's text (it doesn't exist yet), Recraft's and Gemini's actual APIs and terms, product art review, and the operator's values.
Verdict: DESIGN APPROVE WITH AMENDMENTS A1–A6. A1 must be in draft 15, which I'll review when it's written.
