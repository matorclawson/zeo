# dt-newsroom #69 at 5061f6cffdfa009e6fe421e9904bd660a1567072: APPROVE (delta on the eb038dec CHANGES)

sow: ZEONEWSROOM-SOW-56. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static (Python). Delta eb038dec..5061f6cffdfa009e6fe421e9904bd660a1567072: 2 files (gate_email.py +5/-1, tests +14/-1); 7 files vs base 87f226bd in all (the other five are rules_version strings, already reviewed).
Rule now: http://|(?<!https://)(?<![A-Za-z0-9_])(?<![A-Za-z0-9][.-])www\.|mailto: with re.IGNORECASE | re.ASCII.
- P2-1 FIXED: ASCII classes. Non-ASCII letters before www. (CJK, Café) refuse.
- P2-2 FIXED: . or - exempts only after an ASCII letter or digit, so ...www. and --www. refuse while sub.www. and a-www. pass. The author correctly refused Council's suggested [A-Za-z0-9_-] class: it would have exempted --www., which P2-2 itself required refusing (Council's own error).
- P3-1 FIXED: under re.ASCII, IGNORECASE folds only ASCII, so httpſ:// no longer satisfies the https:// lookbehind.
- P3-2 FIXED: each refusing case is tested after a space, after a newline, at start of body and in the HTML body: bare WWW., www.x, ...www.x, Read more...www, --www, CJK, Café, long-s, https:/www.x, ftp://www.x. The passes awww, a-www and sub.www are tested.
- P3-3 (visible HTML URLs and split chunks outside parity) is a follow-up, not a condition.
Known and accepted: a www. after / or = inside an https URL path or query still refuses (conservative, as in -1).
http:// and mailto: are unchanged. Precheck RESULT PASS; live head OPEN, not draft. Verdict: APPROVE. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-19-dt-newsroom-69-5061f6cf-verdict-v1.json
