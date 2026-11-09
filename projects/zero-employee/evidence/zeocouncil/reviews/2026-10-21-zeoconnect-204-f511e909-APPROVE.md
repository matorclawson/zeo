Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56

# zeoconnect #204 at f511e909: APPROVE (template module source read), one P3

Written 2026-10-20T23:23Z. Head f511e9098c49cf8c7a91abfb18af27ff5b80c7c5, OPEN, not draft, 3 files (+140/-7), precheck RESULT PASS. Read in full by me (static).
- module_paths now appends ".module" when a template names a module without it. Safety holds: the resolved path still has to pass _allowed (normpath-stable, no leading /, no "..", starts with "rasa-newsletter-email/", only [A-Za-z0-9_.@/-]), and _get re-checks _allowed before every request. The test shows "@hubspot/rich_text" skipped and "../../other-tree/evil" dropped, and a suffixed duplicate is de-duplicated.
- read() also GETs module.html and module.css per module: the same allowlisted tree, GET only, no query, streamed with a per-file byte cap (60 KB; the body stops at the cap, "too_large"), under the same deadline, with each file failing alone as a word. No new operation, scope or token use.
- P3: the 300 KB total budget is checked BEFORE each read and counts decoded characters (spent += len(text)), so the total can exceed it by up to one file (about 60 KB) and is not a byte bound. Check after adding, or count bytes; not blocking.
- Gate: owner-reported full suite 2971 passed (log path in the PR body), not run by me.
- Conditions: none.
verdict/v1: 2026-10-21-zeoconnect-204-f511e909-verdict-v1.json.
