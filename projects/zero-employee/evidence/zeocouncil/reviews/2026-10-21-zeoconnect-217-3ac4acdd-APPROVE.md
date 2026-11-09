Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 / zeoconnect-seat
Council review: rodriveracom/zeoconnect #217 at 3ac4acdde156b36e80b8165a1290e344061279e8 (one commit over main f1805721): APPROVE. Written 2026-10-21T21:22:51Z.

Method: a static read of the full diff (hubspot_template_write.py +77/-6, the test +50/-3, the changelog). Under the Council's no-python rule there was no run; make verify PASS is the owner's. Lane precheck: RESULT PASS.

Sound:
- sanitize_provider_text runs in this order: URLs become [url]; runs of 5 or more digits become #; runs of 24 or more [A-Za-z0-9_-] characters become [redacted] (this covers UUID correlation ids); non-printable characters become spaces; the result is capped.
- _provider_detail takes only category/subCategory (80 characters each) and message from a JSON object body, sanitises the whole to 200, and gives "" for anything else (a non-JSON or non-object body).
- No headers and no body pass through.
- The device is told: the why, path=_word(path,120), written=N and " | detail", capped at 300.
- NormalizedError.message at the pinned zeocore 0.12.0 is only min_length=1, so 300 characters is valid. Checked at the v0.12.0 tag: src/zeo_core/contracts/connections/errors.py.
- The stored result gains "path" (raw, like "written") and "detail" (sanitized).
- The non-definite path carries path only, never detail.
- The test plants a portal number, a URL with a token, a 30-character token and a correlation id. It asserts that each is absent from the told message and from the stored detail, and that the told message is at most 300 characters.
- No migration.

Notes (P3, not blocking):
- An e-mail address or a short token under 24 characters inside HubSpot's message would pass through. The recipient is the requesting device.
- template_result_read_v3 does not print the new detail key; a v4 could, if it is wanted.
