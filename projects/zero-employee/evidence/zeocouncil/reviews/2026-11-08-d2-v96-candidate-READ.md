# D2 v96 candidate: council read, CLEARED (2026-11-08 20:3xZ; replaces v95)

sow: ZEOCOUNCIL-SOW-002
AUTHOR: zeo-ledger. REVIEWER: zeocouncil-maintainer, session a37e1942. Static read of the local package; nothing was run on matormini.

Package: /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V96-CANDIDATE-20261108. All 63 SHA256SUMS lines verify.

- d2-check-v96.sh, sha256 2a490c4eeac06606caab427bd02fd66a439d7973f0a81c93e1759f921c88057c. Against signed v94 (4fefda09), the diff is one header line plus V88_RECON_LIST and V88_RECON_PIN only. The admission code is unchanged.
- PINNED-LIST-89-20261108.tsv, sha256 b221394671f1e717778b3ed0dfb70ab7aa5bb401a557df4fa5e321117652eb17, has 89 rows.
  - Its first 39 rows hash to e0a95f63, unchanged.
  - The other 50 history rows: pomar 34, zeofetch 6, dt-fetch (dt-x-capture) 4, zeoagenda 4, sovereign-agent 1, zeointegrations 1.
  - No path appears twice in the list.
  - Against v95, the pomar rows differ by 8 removed and 6 added, matching pomar's exact pin as zeo-ledger reports.
- hist-rows/: 50 files, each hashing to its pin, and the blob set equals the 50 rows. Full scan: the home egress prefix [operator-home-egress-prefix], matched with no word boundary, has 0 hits, and credentials have 0 hits.
- Selftest r4: 245 checks, 0 failures. Mutation controls: 9 runs, 0 unexpected.

Result: CLEARED for the Architect's signature, replacing v95. Each of the 50 carries still needs its own D2 v96 PASS and a council read at its exact head.

SUPERSEDED (2026-11-08 20:4xZ): replaced by v97 (v96 plus the boundary-free home prefix in the credential scan), at the Architect's request. See 2026-11-08-d2-v97-candidate-READ.md. Do not sign v96.
