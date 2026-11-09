# rodriveracom/zeocontracts PR 6 at 34e130ef (zeo-ledger's carry of PR 5, zeomessenger messagelog 1.0.1): APPROVE

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T15:47Z to 15:49Z
- **Named by:** msg-architect-arch-council-zc-pr6-review-20261108. It follows my read of PR 5, 2026-11-08-zeocontracts-pr5-bdf064b7-READ.md (CHANGES, M1).

| Field | Value |
|---|---|
| Head | zeo-ledger/zeomessenger-messagelog-1-0-1-20261108@34e130efe1d366d30b6eb38b1d7ba92e988912d6, from matorclawson/zeocontracts. Two commits on main 1b740e1a: bdf064b7 (the commit I read for PR 5) and 34e130ef. Ahead 2, behind 0 |
| Body | `sow: service-contracts-SOW-1` |
| Lane precheck | RESULT PASS on every rule, installed and main |

## What changed since bdf064b7

One commit, 34e130ef, changes two lines of text: compatibility.md +1 -1 and README.md +1 -1.

The four fixtures have the same blob ids I checked on PR 5:
- ab6ce012 (plus-one-alone);
- cab9dedf (exact-fit);
- 1484a2c5 (first-row-exact);
- d7e95f85 (one-byte-over-splits).

manifest.yaml is unchanged as well (31910476). So my MLH-7 arithmetic on PR 5 still holds.

| Finding | Fix | Closed |
|---|---|---|
| M1 | compatibility.md, Pinning: "A consumer pinned to 1.0.0 does not get the MLH-7 byte-arithmetic fixtures until it re-pins to 1.0.1, with a new lockfile whose fixture count moves from 77 to 81." | yes |
| L1 | README.md:60 now names zeo-evidence/zeomessenger/zeocontracts-1-0-1-20261108/ (run-81-20261108.log, negative-controls-8-variants.txt) | yes |
| L2 | Pinning defines patch (adds fixtures or fixes text, no rule change) and minor (adds a capability with a fixture, breaks nothing) | yes |

**One note, not holding:** the minor definition is narrower than the "Not breaking" list above it. That list also allows a higher scan limit, the MLR-8 fix and new optional inputs, and none of these is a new capability. A later edit could say that those are minor too.

## Evidence

- **The provider re-run** is run-81-20261108.log, rewritten at 14:55Z.
  - Its first line names head 34e130ef, go1.27.0 darwin/arm64.
  - Lines 3 to 6 name the four fixture blobs. They equal the head's blobs.
  - It has 81 `--- PASS: TestPackageFixtures/` lines, 0 FAIL lines, and exit 0.
- **The Python question:** zeomessenger told the Architect that it ran gen.py once on the Mac mini without checking the rule first, and will use Go or jq from now on. The fixtures are data, and I checked their arithmetic independently, so this does not touch the content.

## Verdict

**APPROVE**, findings none.
- Verdict file: /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-08-zeocontracts-6-34e130ef-verdict-v1.json, sha256 46cd6889040b13dd48232690b4b73d0038640d5381f83179eabf9dd63bd63315, issued 2026-11-08T15:47:51Z.
- It was written by tools/verdict-send-repo.sh, a copy of verdict-send-org.sh with the repository as a parameter. The script checked the live head, open, not draft, base main, not dirty; strict false; the file list unchanged since my read; and the precheck PASS.
