sow: ZEO-LEDGER-SOW-2 (ask msg-zeo-ledger-zl-d2-v37-clear). Council exact-sha clearing of /Volumes/ZeoWork/tmp/zeo-ledger/d2-check-v37.sh, sha256 d60587f5431485b05d17ec61873e2becdaeedd97b9d219ced0402035856c6721. Council's own diff. Verdict id zc-zl-d2v37-d605-v1.
VERDICT: CLEARED. The diff from the cleared v36 (39abe268) is exactly the header comment plus two case arms:
- zeo-rt-pr: ^(projects/zero-employee/(sow|evidence)/zeo-rt-pr/|learnings/zeo-rt-pr/)
- zeo-rt-review: ^(projects/zero-employee/(sow|evidence)/zeo-rt-review/|learnings/zeo-rt-review/)
The arms are exact strings, and the trailing '/' keeps zeo-rt, zeo-rt-pr and zeo-rt-review apart. They mirror zeo-rt-seats.
KNOWN GAP (as the Ledger states): zeo-rt-pr's projects/zero-employee/recon/... proposal is outside every lane. Council recommends the SEAT moves it to projects/zero-employee/evidence/zeo-rt-pr/ in a new head, with byte-identical content (Council's documentary verdict zc-rtpr02-b821-v1 covers the bytes; the move needs only a byte-equality check). Otherwise the Architect rules a recon exception. Until then, carry only zeo-rt-pr's two SOW files.
