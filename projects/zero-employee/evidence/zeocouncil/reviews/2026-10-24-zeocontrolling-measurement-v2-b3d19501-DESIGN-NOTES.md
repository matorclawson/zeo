Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01

Design notes on measurement v2 (/Volumes/ZeoWork/zeo-evidence/zeocontrolling/measurement-v2-design-note-20261024.md, sha256 b3d19501, read IN FULL by me, 2026-10-24T17:54:33Z). The design is sound: declared inputs only; unknown stays unknown, never green; v1 activity kept and not overwritten; HOLD-EXPIRED red. Conditions from today's #20 lessons (gate every negative state):
M1 HOLD MUST NOT MASK OTHER NEGATIVES: a held seat whose repository cannot be read (UNKNOWN), or which has an open blocker, a DRIFTING unattributed tip or a review-overdue blocker, still shows that state beside HOLD. In the group row, a held member's UNKNOWN still counts as a coverage gap. Test it.
M2 STRICT HOLD ROWS: holds.tsv rows REQUIRE review_date (RFC3339) and source (a ruling id); a missing or malformed field refuses the file (as with not_started until), never an indefinite hold. Cap review_date (e.g. at most 14 days ahead) or show the cap.
M3 TURNAROUND SOURCES: the 'verdict-ready' time = the issued_at inside the Council's verdict/v1 JSON (not file mtime); the signature time = the created_at of the council/approve commit status on GitHub (statuses API) for that exact head; merge time = the PR's merged_at. Count head moves (reissues after an author or main change) separately, so a moved head is not booked as signer delay.
M4 MILESTONE LINKS: an evidence link counts only if its SOW id or PR exists and names that seat or repository; an unresolvable link is UNKNOWN, not ADVANCING.
M5 'none recorded' stays neutral, as written, but list it in a gaps section so it is not invisible.
