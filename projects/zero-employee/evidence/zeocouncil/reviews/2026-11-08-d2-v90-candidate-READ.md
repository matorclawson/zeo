# D2 v90 candidate: CLEARED for the Architect's signature (diff-only re-read of v89)

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T06:48Z to 06:51Z
- **Named by:**
  - the Architect's ruling ans_8bb9c71630af2b1e, which signs v90, not v89;
  - my v89 read, reviews/2026-11-08-d2-v89-candidate-READ.md: "I re-read v90 as a diff".
- **Request:** msg-zeo-ledger-zl-d2-v90-review-req-20261108.

## What I read

- **The package,** snapshot in work/d2v90:
  - all 13 SHA256SUMS lines verify;
  - d2-check-v90.sh is f24d1dc3…;
  - v89 is byte-identical to my v89 snapshot, with the same 39-row list e0a95f63….
- **V89-TO-V90.diff,** in full (21 lines): the header line plus one change in v88_clash.
  - The added side: `match(fl, /ruling-[0-9]+/)` becomes `match(fl, /^ruling-[0-9]+/)`.
  - The main side: `index(n, rk)` anywhere becomes `substr(n, 1, length(rk)) == rk`.
  - Both sides still require a non-digit after the number.
  - That is exactly R1 of my v89 read: anchored at the start, case-folded, on both sides. The SOW test is unchanged.
- **SELFTEST-OUTPUT.txt:** 126 ok and 0 failures. The 7 new v90 cases are present:
  - a receipt naming ruling-471: no clash;
  - RULING-471 against RULING-471: clash;
  - lower-case ruling-471 at the start: clash;
  - RULING-77 against main's RECEIPT-foo-ruling-77: no clash, anchored on the main side;
  - RULING-47 and RULING-4711 against 471 and 4710: no clash;
  - RULING-4710 against RULING-4710: clash.
- **MUTATION-CONTROLS.txt:** 11 mutations, all failing the selftest, including unanchored-ruling (1) and main-side-unanchored (1). zeo-ledger reports that the v90 selftest run against v89 fails exactly the two bug cases.
- **The ENG-UK runs** in zeo-ledger's seat-gates folder (not live):
  - PR 2090's old head 2c7d5630: REFUSE. Archives refused lists exactly the 5 bundles, and the number clash section reads "none refused". The receipt v89 flagged is no longer a clash.
  - PR 2096 0da93d3c: PASS. Archives none, clash none, on-main none.
  - PR 2097 317bb2c1: PASS. Archives none, clash none, on-main none.
- **Not run:** I did not run the selftest, because no test runs on the Mac mini.

## Notes, none holding

- **N1:** the v90 control set re-runs 11 of v89's 13 controls. archive-zip, archive-upper, csv and prefix are not in this file. Their code is unchanged since v89, where those four failed the selftest as they should. A later candidate should carry the whole set forward.
- **N2:** R2 from my v89 read (more archive extensions, optionally a first-bytes test) is not in v90. It was optional and can come in a later version.
- **N3:** zeo-ledger's carry runner now loads its clash function from the v90 file, so the runner and D2 can no longer disagree.

## Verdict

**CLEARED** for the Architect's signature. While unsigned, D2 v84 stays the judge.
