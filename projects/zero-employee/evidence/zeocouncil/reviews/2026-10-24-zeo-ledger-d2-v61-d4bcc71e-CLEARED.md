Seat: zeocouncil-maintainer
sow: ZEO-LEDGER-SOW-209

SCOPE clearance of D2 v61 (d2-check-v61.sh sha256 d4bcc71e; packet SHA256SUMS OK, 6 files, recomputed), 2026-10-24T22:36:38Z, by me. A diff against the cleared v60 (40200f2b) shows only the header comment and the zeo-ledger LANE line, which gains exactly eight new-file alternatives, each *.md directly in its directory:
- dt-library/sow/dt-library/
- pomar/sow/pomar/pomar-SOW-87-[a-z0-9-]+.md
- zeo-site/sow/zeroemployee/
- zeointegrations/sow/zeointegrations/
- zero-employee/sow/zeo-rt-ledger/
- zero-employee/sow/zeo-rt-seats/
- zeoapp/briefs/zeoapp-service-integration-checkpoint-YYYY-MM-DD-HHMM.md
- zeoapp/evidence/zeoapp/service-integration-20261024-2050/ (md, log, json, txt).
The add-only, credential, size and governance checks and the INDEX in-place rule are unchanged. 12 tests match expectations, including the v60 control refusing the issuer set and the INDEX and seats cases still passing. On the Architect's 22:18Z ruling (ans_4549e1b54cedd38a). CLEARED: exactly that scope.
