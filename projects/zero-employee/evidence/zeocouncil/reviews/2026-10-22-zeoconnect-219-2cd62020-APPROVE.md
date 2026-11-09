Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56
Council review: rodriveracom/zeoconnect #219 at 2cd62020463601a7ddbbf690a99a061e533ec241 (one commit over main a8d15ce4, 0 behind): APPROVE, with one P2. Written 2026-10-22T23:41:57Z, after a live head re-read. The gate was answered late: it arrived at 23:27:15Z and the miss was reported before this verdict (zc-219-gate-miss-20261022).

Method: a static read of the full diff (hubspot_template_write.py +18/-3 net, the test +28, the changelog) and of the whole file at the head (sha256 c8c75a090a8760738dcb9992665ab426267cec4c000d413f686034bcd6b20a3b). No run, under the Council's no-python rule; make verify PASS (3287 tests) is the owner's. Lane precheck: RESULT PASS.

Sound:
- The sanitizer still covers everything. _provider_detail ends with sanitize_provider_text(detail, DETAIL_LIMIT=300) over the WHOLE joined string. That string is category and subCategory (each sanitized to 80), the top-level message, and each errors[] piece, where message and "(in <where>)" are each sanitized to 100. So URLs become [url], runs of 5 or more digits become #, runs of 24 or more [A-Za-z0-9_-] become [redacted] (HubSpot pat- tokens, JWT segments and UUIDs), and non-printable characters become spaces, also inside errors[] and "in".
- Joining cannot create a URL: every separator (": ", "; ", " ") puts a space between pieces, and _URL needs "://" with nothing between.
- Joining can only make a token-like run longer, which redacts more. That fails safe.
- Entries: only errors[:3], only dict entries, only str message and str in values, so non-str values are filtered before sanitizing. A str "in" is wrapped as "(in ...)" and sanitized.
- Cap: _provider_detail returns at most 300 characters. In _refused, room = 300 - len(told) - 3, and the detail is appended only when room > 0, cut to room, so told is at most 300 characters. _failed(..., DETAIL_LIMIT) caps it again. The stored "detail" is the same string, also at most 300.
- failure.word is http_<status>, so the prefix is bounded: about 34 characters + " path=" + at most 120 + " written=N", leaving at least about 127 characters of room.
- No headers, no correlationId and no body beyond these keys pass through.

P2, which can defeat the PR's purpose:
- The top-level message is joined BEFORE the errors[] entries and has no cap of its own (main capped the whole detail at 200, and now only the join is capped at 300).
- In _refused, the detail is then cut to room, about 200 characters for a typical path.
- So when HubSpot's top-level message is long, or category and subCategory are long, the errors[] pieces (the offending field) are cut away. The next refusal then still won't name the field, and that costs another operator approval.
- Fix (small): put the errors[] pieces before the top-level message, or cap the message at about 80 characters before the join.
- Test: add a case with a 250-character top-level message, and assert that "(in fields[2].type)" is still in the told message.
P3:
- The new test plants no secret inside errors[] (a URL with a token in "in", a 24-character token in errors[].message, or a 5-digit portal id). The final sanitizer covers these, but a regression guard for the new inputs would pin it.
- Personal data: the sanitizer has never stripped e-mail addresses, names or short tokens under 24 characters. That is the same as main (my #217 P3). #219 widens the inputs to errors[] text, which for template validation can quote template source. The recipient is the requesting device and the internal result record.
- "(in )" shows for an empty "in" string. Cosmetic.
