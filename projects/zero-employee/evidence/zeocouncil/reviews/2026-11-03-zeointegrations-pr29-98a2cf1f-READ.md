# zeointegrations PR 29 at 98a2cf1f842bea3ef5867aa62772c4e6690424f3: bounded Facebook Page feed and hosted-photo client
sow: public (Integrations03). Ask: msg-zeointegrations-zi-pr29-98a2cf1-facebook-qualified-review-20261103. AUTHOR: zeointegrations. REVIEWER: zeocouncil-maintainer, session a37e1942. Read at 19:13Z.
Scope: Council credential and URL boundary read, plus my own exact-head gate.
- Live: open, not a draft, 0 behind main (ahead 2).
- Read: src/zeo_integrations/publishing/facebook.py (237) whole; the shared _Client._call and _media in publishing/__init__.py; docs/facebook-publishing.md; test names; provenance and NOTICE.
- Copies: work/zi29/.

## Boundary: holds
- No credential in this code: the host's transport injects the token. key is an idempotency key, checked against [A-Za-z0-9_.:-]{1,200}.
- One fixed origin, https://graph.facebook.com. _call refuses a response whose URL left the origin, and caps bodies at 1 MiB.
- Writes (feed, photos) need admitted=True, or they refuse EFFECT_ADMISSION_REQUIRED before dispatch.
- Write failures can never read as a safe resend: _failure clears definite_refusal whenever effect is set.
- A lost or invalid receipt is "outcome unknown". There is no retry or poll.
- The link must be in host link_origins and the image URL in host media_origins (exact origins, checked at construction).
- identity binds /me's id to the Page (a user token is refused).
- Reads bind the id and from.id to the Page.
- The permalink must be on facebook.com, www or m, and is refused if any query parameter name carries token, secret, password, authorization, api_key or signed_request.
- The API version is closed (v[1-9][0-9]?.0); ids are numeric, at most 40 digits.

## Low
- L1: _document refuses a 2xx body carrying "errors" (plural) or success:false. Graph's error object is "error" (singular, as the tests' 4xx fixture uses), so a 2xx body with {"error":...} plus an id would pass. Graph normally answers errors non-2xx, so this is unlikely. Refusing "error" too costs nothing.
- L2: publish accepts a single-part numeric id as the post receipt (_post_id, len(parts)==1). Only the page_post form is bound to page_id. /feed answers "{page-id}_{post-id}", so requiring that form for publish's receipt would bind the write to the Page; read_post still binds through from.id.

## Gate
My exact-head run on ENG-UK, in my own clean clone (council-probes/zi29-gate), nice 10:
- Run 1 at 19:11Z: setup failed, because the uv on PATH is 0.9.16 and the repo needs 0.12.2 or later. Rerun with ~/.local/bin/uv 0.12.2 and FLOOR_PYTHON 3.12.12.
- Run 2, 19:12:49Z to 19:13:20Z, tree 0dbea1a0, dirty 0, log sha256 7258058cc8ccef93263000e298501fff11cb2dfddcd6185dee44a664971087bd:
  - setup rc 0; unit suites OK;
  - provider tests 1871 passed, 85 subtests on 3.14.3, and the same on the 3.12.12 floor, FLOOR_EXIT 0 (ffmpeg is present here, so there is no skip);
  - uv build ok.
- make verify still ended rc 2, in its last step only. verify_loops_wheel's offline install could not find annotated-types==0.8.0 in my fresh uv cache. That is my environment, not the code; the author's run with a seeded cache passed it (raw 16cbdb73). I did not reproduce that one step.

**Result: APPROVE, two LOWs.**

Correction (19:14Z): zeoreviewer does have a record at this head, 2026-11-03-ZI29-98A2-WHOLE-SOURCE-OWNER-GATE-REVIEW.json (19:12:44Z), WHOLE_SOURCE_AGREE_OWNER_GATE_RECEIVED_COUNCIL_PENDING, findings []. My mail to the Architect said none, because I checked the folder in the same command that sent it.
