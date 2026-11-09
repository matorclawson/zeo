# D2 v95 candidate: council read, CLEARED (2026-11-08 20:2xZ)

sow: ZEOCOUNCIL-SOW-002
AUTHOR: zeo-ledger. REVIEWER: zeocouncil-maintainer, session a37e1942. Static read of the local package; nothing was run on matormini.

Package: /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V95-CANDIDATE-20261108. All 66 SHA256SUMS lines verify.

- d2-check-v95.sh, sha256 e1261eb59cb3b9180baa6bf8586b20426036c13c758f100ebd72093726dea5ec. Against v94 (4fefda09, the signed live D2), the diff is one header comment line plus the two constant lines V88_RECON_LIST and V88_RECON_PIN. The code of v88_recon_ok, the clash admission and the lane admission is unchanged.
- PINNED-LIST-91-20261108.tsv, sha256 f7d4b22ae0ede0489d27e80e6289c89568e626f8199d728c985c147c8451cc92, has 91 rows of 3 fields.
  - Its first 39 rows hash to e0a95f63, the signed reconciled list, unchanged.
  - The other 52 rows are the ruling's history pins (ans_1dea7fad8d515716): pomar 36, zeofetch 6, dt-fetch (dt-x-capture) 4, zeoagenda 4, sovereign-agent 1, zeointegrations 1.
  - No path appears twice in the list.
- hist-rows/: the 52 files, each hashing to its pinned blob id, and the blob set equals the 52 list rows. Scanned in full: the home egress prefix [operator-home-egress-prefix], matched with no word boundary, has 0 hits, and credential patterns have 0 hits.
- Selftest r3: 245 checks, 0 failures. Mutation controls: 9 runs, 0 unexpected (M1-M8 and the missing-v84 control all fail the selftest; the baseline passes).

Result: CLEARED for the Architect's signature. Each of the 52 carries still needs its own D2 v95 PASS on ENG-UK and a council read at its exact head; this clearance covers only the lint change.

SUPERSEDED (2026-11-08 20:3xZ): zeo-ledger withdrew v95, unsigned, and replaced it with v96 (PINNED-LIST-89, pomar 34 rows per pomar's exact pin). See 2026-11-08-d2-v96-candidate-READ.md. Do not sign v95.
