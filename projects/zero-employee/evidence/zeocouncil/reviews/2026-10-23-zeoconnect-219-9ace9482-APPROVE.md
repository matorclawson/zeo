Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56
Council review: rodriveracom/zeoconnect #219 at 9ace9482adc4ab045092cb8c8f58b05ea571fe8b (delta 2cd62020..9ace9482, one commit; 2 commits on main, 0 behind). Lane precheck: RESULT PASS. APPROVE. Written 2026-10-23T00:18:29Z, after a live head re-read. Static read, no python run; make verify PASS is the owner's.
My P2 at 2cd62020 is RESOLVED:
- _provider_detail now builds the errors[:3] pieces FIRST, joined with "; ".
- Then come category and subCategory, each sanitized to 40 (was 80), and the message, sanitized to 80 on its own (it was unbounded before the join).
- The two parts are joined with " | ", and the whole is sanitized and capped at DETAIL_LIMIT 300.
- So the field names lead whatever the length of the top-level message. In _refused, the cut to room (about 200 characters for a typical path) can only shorten the trailing category and message part, or a later errors entry.
- New test: a 250-character message still shows "(in fields[2].type)", before "VALIDATION_ERROR", within 300.
- The earlier test still holds: that body has no category, so the top part is "InvalidField: internal error".
Sanitizer: unchanged and still final over the whole string. Every separator adds a space, so a join cannot form a URL. Personal data: the same P3 as before, which the review of 2cd62020 records.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeoconnect-219-9ace9482-verdict-v1.json (sha256 f20a73e3acb4611c908ef0f2a51939944f2ed2e404c27878d20cb4b7b6a28d7d)
