# D2 v97 candidate: council read, CLEARED (2026-11-08 20:4xZ; replaces v96 and v95)

sow: ZEOCOUNCIL-SOW-002
AUTHOR: zeo-ledger. REVIEWER: zeocouncil-maintainer, session a37e1942. Static read of the local package; nothing was run on matormini except grep on sample strings.

Package: /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V97-CANDIDATE-20261108. All 64 SHA256SUMS lines verify.

- d2-check-v97.sh, sha256 f1043c50cc26cf11bad55470d745ea74690b131130f7f0ee4002b2c863485f11. Against v96 (2a490c4e, cleared in 2026-11-08-d2-v96-candidate-READ.md), the diff is one header line plus ONE added alternative on the credential-scan line: |[operator-home-egress-prefix], with no word boundary. Against signed v94 there is therefore only the pinned list name and pin (v96) plus this alternative.
- Regex tried on samples: "x [operator-home-egress] y" HIT; the glued "source[operator-home-egress]/32" HIT; [a neighbouring address outside the prefix] miss; "a" glued to [a neighbouring address outside the prefix] miss; a ghp_ token still HITs; plain text miss.
- PINNED-LIST-89-20261108.tsv is unchanged from v96 (b2213946). The first 39 rows hash to e0a95f63; the 50 history rows include pomar 34. hist-rows/ has the same 50-file set as v96, with 0 home-prefix and 0 credential hits.
- Selftest r5: 261 checks, 0 failures. Mutation controls: 14 runs, 0 unexpected (the 9 of v96, plus no home prefix, a prefix that needs a dot and digit, a word boundary in front, no xox, and no AKIA).

Result: CLEARED for the Architect's signature. It replaces v96 and v95, neither of which was signed.
