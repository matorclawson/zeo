Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: the Council's probe plan for the zeocore HTML card renderer (the Architect's decision record 362ae751…, "Must-NOTs for the cards"). Written 2026-10-22T00:16:44Z, before the PR exists.
Each must-NOT is checked as an executable test against the REAL renderer, never by reading. The Council never runs python on matormini, so these cases are delivered to zeocore to add to the PR's own tests, and the run comes from zeocore or zeo-rt-sched as head-bound evidence. Each case is paired with a named mutant that must fail it.

M1 — no number from model prose: render only Core-validated DataRef values.
- Build a board whose DataRef payload has value 17 and a model output_text that says "temperature 99", "gate B42" and "delayed 3h". Assert the HTML contains 17 and none of 99, B42 or "3h".
- Feed a non-validated dict, or raw model text, in place of a DataRef: it must be refused or render "unavailable".
- Mutant: render from the turn's output_text.
M2 — REPLAY or sample label on every card.
- For each widget kind, with replay=True or a sample source, assert the label text is present inside EACH card element (count of cards == count of labels), not just once per page.
- A replay card is never rendered without the label, including on error or partial paths.
- Mutant: drop the label in one branch.
M3 — no key, token or capability in a card, page, URL or log.
- Plant canaries "sk-proj-CANARY…", "sk-ant-CANARY…", a 43-character brf_ capability and a BRIEFING_MCP_TOKEN in env, DataRef fields, source URLs and error messages.
- Assert no 8-character substring of any canary appears in the HTML, any URL or href in it, or captured logs (caplog plus stderr).
- Mutant: echo the source URL with its query string.
M4 — local only.
- Assert the HTML has no http:// or https:// resource loads (script/link/img/iframe src or href, CSS url(), @import, font-face) and no external hrefs.
- If a server is part of the PR, assert it binds 127.0.0.1 only: a socket bound to 0.0.0.0 or :: fails the test.
- Mutant: add a CDN link, or bind 0.0.0.0.
M5 — everything escaped; an invalid reference renders "unavailable", never partial values.
- Hostile strings in every text field:
  - <script>alert(1)</script>
  - "><img src=x onerror=1>
  - javascript:alert(1) in a URL field
  - </style>
  - a U+2028 or U+2029 separator
  - an RTL override
  - NUL
- Assert they come out escaped (no raw "<script", no "onerror=", no javascript: href).
- A DataRef with error set, a missing required field, or a wrong type renders exactly "unavailable" for that card, with no value from it.
- Mutants: skip escaping on one field; render the fields that were present.
Also checked at the review: the "-" lines; that the renderer reads only the validated WidgetBoard snapshot; and the dependency footprint (no new dependency without the operator's OK).

SUPERSEDED 2026-10-22T00:21:45Z by 2026-10-22-masterclass-cards-mustnot-probe-plan-v2.md (decision record v2: real data).
