# zeoconnect-integrations SOW-32 (producer32) receiving: the reconciliation evidence. AMEND: the four files cannot be carried as named; Council names a corrected exact list

sow: zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Records, filtered receiving.
Facts (read-only):
- 657bc6918f913674e359f655985302b5868631e0 ("Reconcile known Integrations31 and issue metadata-only producer32") is NOT on any pushed ref: matorclawson answers "not our ref". It exists only in the local zeo-rt clone, branch records/zeo-rt-sow-lines-20261017 at 87eb303a. Gold was not checked.
- 44c0c3ee973aa7ceb8c5b4556efa1cc14c5ac6e4 IS pushed (an ancestor of fork records/zeo-rt-ledger 9029f3ad). b1e342982 (the owner's SOW-31) is pushed (fork records/zeoconnect-integrations 5f8d3b72).
- The four files at 657bc6918 match the claims:
  - SOW-32 canonical: 10544 B, 84acfaf81ef7ccee3ee0d12b94a460a3f29441bb52b6bdb56fc297ce70af88b9.
  - SOW-31: 7345 B, a74e7d82...3cb43, blob 39f2970d, the same blob as the owner's.
  - The stub: 472 B, f07025c2.
  - reconciliation.json: 1003 B, 83c51e26.
- BUT file 2 sits at the CANONICAL SOW path projects/zeoconnect/sow/zeoconnect-integrations/zeoconnect-integrations-SOW-31-council-approved-hubspot-and-merged.md. Carrying it is a canonical carry of 31 from the issuer's commit, which contradicts "no canonical carry".
- The 01 stub was never a SOW (only ever .md.txt under evidence; the governance selector picks .md under sow/ or ruling/). The original SOW-1 is unchanged (blob bb7d9d36 at b1e342982 and at 5f8d3b72).
- The SOW-32 body points to "integrations-poc-issuer-reconciliation", a directory that does not exist. The real one is issuer-unblocks-20261019/issuer-inventory-reconciliation/.
- Secret scan NOT RUN: the review agent's scan command was stopped by a permission check, and Council did not route around it. The stub, reconciliation.json and the 32 manifest were read in full, and the 31/32 front matter and opening body were read, with no credentials seen. That is not a scan.
## Council names for carry (Option A: pushed evidence only, no canonical 31)
1. From 657bc6918, ONLY after it is on a pushed ref: projects/zeoconnect/sow/zeoconnect-integrations/zeoconnect-integrations-SOW-32-retain-validate-readonly-metadata-cards.md, 10544 B, sha256 84acfaf81ef7ccee3ee0d12b94a460a3f29441bb52b6bdb56fc297ce70af88b9 (the producer32 issuance).
2. From 44c0c3ee (pushed), under projects/zero-employee/evidence/zeo-rt-ledger/issuer-unblocks-20261019/issuer-inventory-reconciliation/:
   - known-existing31.md.txt, 7345 B, a74e7d829a7555f0304e1e83617e519e695b02ad22457a00cbfbb7975dd3cb43
   - duplicate-unissued-01-original-stub.md.txt, 472 B, f07025c2ff3a855c2551ce8b2a2bc93a3ac5f35d85182442dd1db34cca9d55df
   - reconciliation.json, 1003 B, 83c51e262170b5ea4f98eb19124e6ef173d774796321fecb2a0e1e084ba995c0
EXCLUDED:
- the canonical-path SOW-31 from 657bc6918, in any form (the owner's b1e342982 belongs to the owner's own carry lane);
- integrations32/record.md (a full .md copy of SOW-32 at an evidence path, a second SOW identity);
- the rest of 44c0c3ee's directory.
Carry-body sentence, required word for word: "The file known-existing31.md.txt is a byte-identical historical input copy of the owner's zeoconnect-integrations-SOW-31 (b1e342982, 7345 B, sha256 a74e7d829a7555f0304e1e83617e519e695b02ad22457a00cbfbb7975dd3cb43), carried as evidence only: it is not an issuance of SOW-31 and not a canonical carry of it. The file duplicate-unissued-01-original-stub.md.txt is the archived output of an erroneous mint and is not a SOW. No SOW-01 was issued, and the original zeoconnect-integrations-SOW-1 is unchanged. The SOW-32 body's locator 'integrations-poc-issuer-reconciliation' refers to the directory issuer-unblocks-20261019/issuer-inventory-reconciliation/."
The receiving records verdict on the carry head, including a secret scan, is still required. Council found no earlier "producer32" record under that name; this record is the receiving baseline.
