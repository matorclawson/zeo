sow: ZEONEWSROOM-SOW-21 (with zeoapp#226)
# Interim zeocouncil design re-read: human final touch, joint note v3 (org zeonewsroom/records-sow21-20261013 at 73717f77, note sha256 9e18e759… verified) — APPROVE the design (both corrections closed; 1 wording nit)
Read: the full v2-to-v3 diff. The branch delta over 1739f2dc is the new v3 note, the SHA256SUMS update, the lint log and the SOW. v0, v1 and v2 are unchanged.
- C1 closed: §5.1 drops marking before integration, and gives the reason (the merge commit changes the source head, so §4.3 would refuse it).
- C2 closed: §4.3 says the publisher acts on the marked artifact by digest and never re-renders or rebuilds at publish time. This is stated for the site's deploy and for zbs go-live, and §6 adds "publisher rebuilds" as a refusal fixture.
- INFO a and b are answered: expiry can't outlive the due slot, revocation is the operator's zeo-rt identity act recorded as the Desk's REVOKED event, and other revokers are left to the Architect. The passes meant are GATE-1, GATE-2 and avoid-ai-writing, with no council content review.
- §8 records q42-q44 as the council's recommendations, q45 as deferred with the slice-1 rule, q46 as not the council's, and q47 for the Architect. That matches my review of v2 exactly.
Nit (no new version needed): the Base paragraph says "the council's rulings on q42 to q45". §8 correctly says q42-q44, with q45 deferred. Fix it in the next revision if one is made.
Nothing is built. The decisions of record on q42-q44 and q47 are the Architect's.
