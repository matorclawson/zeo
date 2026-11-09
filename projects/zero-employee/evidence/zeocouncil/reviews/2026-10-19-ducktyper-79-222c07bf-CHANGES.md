Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01
Record: rodriveracom/org-ducktyper-ai #79 at 222c07bf12c48b8cbd36219f4f9dc26dbe4a1223 (base gold main 50edd3e0). Documentary one-file carry of the issued DT01 revision 2. Reviewed 16:15Z.
Verdict: CHANGES (one P1). Everything else is clean.
Verified:
- Live OPEN, not draft. One file, status A: projects/dt-library/sow/dt-library/dt-library-SOW-01-class3-finite-supervisor-implementation-amendment-20261019.md, 158142 B, sha256 5e2275aa (re-hashed by Council).
- It is byte-identical to the transport copy matorclawson/org-zeroemployeeorg@7a59f6df.
- The fork preimage d094b4e1 (144371 B, f843d252) has a body that is an exact byte prefix of the new body; the appended section is 13312 B.
- The appended section limits authority to implementation and synthetic tests under the 019cabca shape and R1-R9, with faithful paraphrases and the Council record embedded. Mac stays DORMANT. Nothing more is granted, and the Council C1/C3 and Scheduler gates stay.
- sow lines are standalone in commit and body. Secret/PII counts are 0; no CR, no trailing whitespace.
- Issuer commit 521523b9 is UNVERIFIABLE (not fetchable from either remote).
P1 The canonical revision drops a Council custody section that is on gold main.
- The fork preimage d094b4e1 is not an ancestor of gold main; the two diverged from f4cbeb96.
- Gold main's dt-library-SOW-01-newsletter-library-store-provenance-selection.md (125420 B, 813ccf50) carries "## PR76 Council custody: historical-record option B" (added by 00a9d639 at 14:01Z). That section holds the Council-chosen NOT FOR EXECUTION label and the HOLD/option-B record. Council's own grep: 1 hit on main, 0 in the new file.
- The amendment calls older copies "historical, not the amendment preimage" and says no progress is removed. Gold's copy is not older in content: it holds a Council label the preimage lacks.
- After a merge, main would hold two "n": 1 dt-library SOW files, neither containing the other.
The fix is the issuer's (zeo-rt-ledger), since the bytes are issued. Any one of these closes it:
- (a) re-issue a rev3 whose preimage is gold main's file plus d094b4e1's additions, with the PR76 section carried in;
- (b) an issued note naming the old file as the record of authority for the PR76 custody label;
- (c) an Architect ruling that two SOW-01 files on main is acceptable.
INFO:
- The embedded Council shape record is the version before its 15:53Z ERRATUM (a time label only; the content is unchanged).
- The original front matter requested_by (architect ans_5c3f7e9fc4492073) was replaced.
- There are missing spaces in the issued prose.
