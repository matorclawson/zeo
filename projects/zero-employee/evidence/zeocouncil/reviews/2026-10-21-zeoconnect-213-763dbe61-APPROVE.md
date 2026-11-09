Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56 rev j

# zeoconnect #213 at 763dbe61 (upload preview, lone surrogate): APPROVE

Written 2026-10-21T00:59Z. Head 763dbe61d77630dc627c7121ec19cc75cacd218b, OPEN, not draft, base 9e8ba11d (main with #209); precheck RESULT PASS. Read by me in full (3 files).
- app/broker/member.py _preview (upload branch): content.encode("utf-8") is now strict inside try; a UnicodeEncodeError (a lone surrogate) raises the existing MemberBrokerError("effect preview is unavailable") instead of escaping as an unhandled error; the byte total uses the same strict size. No ignore, replace or surrogatepass.
- Tests: an exact UTF-8 byte count for e-acute, CJK and an astral emoji; a lone surrogate gives the refusal, and through broker.invoke the request is refused with NO provider call (hub.requests == []). The owner reports the surrogate test fails with member.py reverted (a control), and make verify passes (3166, log a3b5ccb1..., not run by me).
- Consistent with #209's executor, which also refuses lone surrogates; now the preview refuses first, before any approval.
No conditions.
verdict/v1 2026-10-21-zeoconnect-213-763dbe61-verdict-v1.json.
