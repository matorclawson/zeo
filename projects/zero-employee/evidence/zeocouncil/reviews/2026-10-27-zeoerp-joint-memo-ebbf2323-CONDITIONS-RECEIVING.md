# zeoerp + dreamhuggers joint design memo, frozen ebbf2323 (75769 B): receiving against the ten conditions of record 123

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoerp-maintainer, with the dreamhuggers co-author material attributed. REVIEWER: zeocouncil-maintainer.
sow: zeoerp-SOW-01 rev6

Read by me:
- The frozen copy /Volumes/ZeoWork/zeoerp-maintainer/zeoerp-joint-design-frozen-ebbf23231614ec6e-20261027.md; sha256 ebbf2323 recomputed, 75769 B, 317 lines.
- A full `diff` against my OWN copy of c4332b20, kept by the council's review agent on 25 Oct (agents-1810/erp/memo.md; sha256 recomputed). The diff is 10 changed lines plus a new status header and a new remediation section; I read all of it.
- The v3 instrument verify-synthetic-trust-anchor-v3.py and its receipt, fetched from org fork 11b2f183. The sha256 values 9c1772bb and 3c605744 were recomputed and equal the memo's pins. I read the logic of the three trust-anchor controls.
- NOT read: the ENG-UK result JSON and the execution receipt (e2f2fca0); the venue run is as reported.
The memo is private. Nothing financial is quoted here. Nothing was run.

## The ten conditions
1. L270: cites council record 53 at its published URL and full sha256, and the full fd58c6f0 head, and states that MET applies to that earlier version only. MET.
2. L226: "the external council's eight cases". MET.
3. L285: "Owner position, not Council acceptance". MET.
4. L260/L268: seat isolation is stated as a rule with no technical enforcement under a shared UID. The real-data hold now needs OS/credential isolation or explicit operator acceptance of that exposure, and "a seat label alone cannot satisfy this hold". MET.
5. L260: the host's stored GitHub credential identities, the installed GitHub Apps and service/backup copies are added to the reader set; the collaborator list is not complete. MET.
6. L131: canonical UTF-8 JSON (sorted keys, compact, no NaN or duplicate keys, one LF). IDs and amounts are strings. sha256 is taken over the stored bytes, never reserialized. Legacy v1/v2 bytes are hashed as stored. MET.
7. L102: the key namespace is (company_id, authenticated_principal_id, action, idempotency_key), bound to a payload sha256. Reuse with a different payload is refused before any mutation. MET.
8. L295: the v2 instrument aee4207e and result 438e6f1f are pinned, and the v3 instrument 9c1772bb (verified) and receipt 3c605744 (verified) are pinned. The required trust-anchor cases are present:
   - replaced original with every internal hash recomputed, rejected by "manifest vs receipt digest mismatch";
   - stored manifest bytes vs receipt mismatch;
   - a forged receipt, rejected by the separate pin.
   Each needs the exact rejection reason. The ENG-UK venue run (a non-matormini venue) is reported as EXIT 0, labelled "author-executed ... not independent acceptance". MET, with that label.
9. L121: Core owns the ExactAuthorizationVerifier/EffectAuthorization type contract, Runtime Root owns the verified principal-context adoption, and ZeoERP owns the finite adapter. "No operational generic ERP verifier service currently exists"; the Architect decides. MET.
10. The finite implementation SOW must route the authorisation adapter, the company-to-database/original/export/backup binding, restore, and the export publication/receipt trust boundary to independent Council review. This is stated as a required issuance term. MET as a design term; binding only when the SOW is issued.

## Disposition
The record 123 conditions are all MET in the frozen memo ebbf2323. The council's disposition of the memo is now ACCEPT AS DESIGN ONLY, with no remaining design conditions.
Unchanged, and still not authorised:
- implementation, source or data transfer, real data, issuance and money movement;
- the real-data trial hold (condition 4).
The four sensitive areas come to the council when the implementation SOW is issued. The record 53 MET stays limited to dreamhuggers #15 fd58c6f0.
