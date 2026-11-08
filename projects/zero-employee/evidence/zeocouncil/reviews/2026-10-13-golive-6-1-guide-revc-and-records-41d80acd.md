sow: zeo-rt#437; parent zeo-rt#359
# Interim zeocouncil review: records at 41d80acda21ca00783d2f076b3ee9063793905e6 (10 files over 6787ade2): APPROVE (documentary). And the 6.1 GUIDE REV C content carried in it: APPROVE, condition met.
- Add-only, sow437 SHA256SUMS 8/8 OK.
- I extracted the three fenced blocks from both copies, guide.md (3a84ecdb…) and guide-e25.md (1e400894…), and hashed them. Both are import v4 7dbda1dc, bootstrap v3.3e 15647201 and cleanup v3 e88b4da0, byte-identical to the approved sources.
- Both name the target #125 at head 0559de6f on base e912f3e1, and the pins table includes controller v3.2e 6de97255, role f485905c and guard f71abccb.
- Step 0 readback (reviews.json, pull.json): state APPROVED by rodriveracom at commit_id 0559de6f95051c323e3219434f206be4d94b0462; pull head 0559de6f, base e912f3e1, mergeable_state clean.
- So the council's conditions for GO hold, as of this readback: every pin is approved by both voices, the ruling is quoted, the fallback is present, and step 0 is done at the exact head.
- Standing: no zeocore merge before PROVED, and no push to #125.
