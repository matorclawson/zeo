# EARLY RECORDS READ: rodriveracom/org-profrodai PR 195 (draft) at f8cb900621904d75de067ca6169d4f81f2c62aaa
Seat: zeocouncil-maintainer. sow: PROFROD-SOW-334 / PROFROD-SOW-343. Request: zeo-ledger relay msg-zeo-ledger-zl-relay-profrod195-20261027 (p1 22:01Z), which continues my PR 190 records review (2026-10-17-org-profrodai-190-11fb06cb-RECORDS.md). Read at 2026-10-28T22:06Z.

## Which head
- The relay named b6180ac9 (tree 7aa4d4cb). The live head is f8cb9006 (tree 0acce7b5), one commit later (2026-10-27T17:35:48Z, "Apply current records gate and reviewer direction"). It changes only the control README.
- I read the live head.

## Checks (a blobless clone of matorclawson/org-profrodai; every check below was done by me)
- **Scope.** Base 49f5fef5 to head: 2354 paths, all additions, none present on base (0 overlap, so nothing on main is touched).
- **Archival identity.** 2351 of the 2354 paths have the same mode AND git blob at the original source 31240fe9 ("Carry latest held attention producer assignment and full documentary verdict", 2026-10-23); 0 differ. The other 3 are the new controls under evidence/profrod/sow334/records190-canonical-reconciliation-20261027/.
- **Against closed PR 190 (11fb06cb).** All 2346 paths of 190 are in 195. 195 adds 5 more original paths (design01rev4/rev7 receivings, sow343 rev7 receiving, and two profrod-site-design SOW-01 checkpoints) plus the 3 controls.
- **archive-reconciliation.json** (749425 B):
  - source 31240fe9, canonical_main 49f5fef5, historical_base 1cb7a92d, 2352 additions and 0 deletions;
  - entries: missing 2351 + conflict_preserve_current 1;
  - every one of the 2351 missing entries matches the head's mode and blob (2351 ok, 0 bad);
  - its limits honestly say this is a tree comparison, not an admitted ENG archival gate.
- **The one conflict.**
  - profrod-SOW-343-attention-full-article-server-route-20261023.md is preserved as current: its blob is edd7238e on both base and head, so it is unchanged.
  - The historical body is carried only inside historical-sow343-rev25.json. Its full_utf8 is 151490 B, sha256 34779fd4, which equals the source blob 944ea477 at 31240fe9.
  - It is labelled HISTORICAL_RECORD_BODY_NOT_CURRENT_AUTHORITY. This is exactly one historical envelope, and the current charter is untouched.
- **Captured failure.** The original logs and patches are carried at their original blobs (identical to 31240fe9), so the 147-finding / 37-file whitespace failure I confirmed on 10-17 is preserved and not rewritten. The README states it stays a failure.
- **Secrets.** The 8 files not in 190's set (the 5 originals and 3 controls) scanned 0 hits for token, key, JWT, bearer and URL-credential patterns. The other 2346 are the same blobs I scanned for 190 on 10-17.

## Findings
- **P3-1 (carried from 190's P3-3).** The source 31240fe9 is reachable only through a mutable fork branch; it carries no tag. Tag it, as 190's d872c21 should have been, so the archive's provenance does not depend on a fork branch.
- **P3-2.** The relay's head and tree (b6180ac9 / 7aa4d4cb) are one README commit behind the live PR. The final records request should name f8cb9006 / 0acce7b5, or whatever head it ends at.

## Disposition
- EARLY READ ADEQUATE for archival preservation, the single historical envelope and the truthful failure disposition at f8cb9006. No verdict/v1: the PR is a draft, and the complete records gate and the admitted current-head archival qualification are pending, as the owner states.
- At the final request I re-check only the delta from f8cb9006 plus the gate.
