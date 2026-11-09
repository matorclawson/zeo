# D2 v92 candidate: CLEARED for the Architect's signature (diff-only re-read of v91, the live judge since 06:59Z)

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T07:26Z to 07:31Z
- **Named by:** the Architect's ruling ans_cf2abc6ccea862af, and my v91 read's N2. The request is msg-zeo-ledger-zl-d2-v92-review-req-20261108.
- **Prior:** 2026-11-08-d2-v91-candidate-READ.md, CLEARED, then signed.

## What I read

- **The package,** snapshot in work/d2v92:
  - all 22 SHA256SUMS lines verify;
  - d2-check-v92.sh is 6699ae5d…;
  - v91 is byte-identical to my v91 snapshot.
- **V91-TO-V92.diff,** in full (55 lines):
  - **(a)** two alternatives appended to V88_RE and nothing else in the lane. A split diff of the regex shows exactly `projects/dt-creator/(sow|evidence)/dt-creator/` and `projects/zeoagenda/(ALIGNMENT|CHARTER|FIRST-HOUR)-[^/]+\.md$`.
  - **(b)** new cases in v91_magic.
- **SELFTEST-OUTPUT.txt:** 204 ok and 0 failures.
  - It admits 6 paths and refuses 13 near-misses: other dt-creator folders, another sow stream, .pdf, .py, .sh, a dot-leading name, lower-case "alignment", a subfolder, "ALIGNMENT.md" without a suffix, and OTHER-…, among others.
  - It has one case per new signature under a harmless name, and look-alike guards: 070701 text, non-hex after 070701, the digit 8 after 070707, LZIPS, LZIP version 2, !<archive>, !<arch> without a line feed, and 1f 9e.
- **MUTATION-CONTROLS.txt:** 27 mutations plus missing-v84. Every one fails the selftest, and none fails with 0.
- **The ENG-UK runs** in zeo-ledger's seat-gates folder (not live):
  - PASS on 2089, 2093, 2096, 2107 and 2108. The 2108 run shows its 36 clashes admitted by the pinned list.
  - REFUSE on old 2090 (2c7d5630), for its 5 bundles only.
  - The 4-target-file dry run on main 2c65578e (commit 3b9eaddb, no ref written): PASS.
- **Not run:** I did not run the selftest, because no test runs on the Mac mini.

## The code, checked

- **The new lane entries** go through v88_lane_ok like every v88 prefix: the record-type allow-list, add-only, mode 100644, and every segment matching `^[A-Za-z0-9_][A-Za-z0-9._-]*$`. So `[^/]+` in the zeoagenda name cannot admit a dot-leading or space-holding name. The number clash, on-main, merge-base and archive checks still apply.
- **The new signatures:**
  - compress .Z (1f9d), lz4 (04224d18), lzip ("LZIP" plus 00 or 01), ar/deb ("!<arch>\n"), rpm (edabeedb);
  - binary cpio (c771 or 71c7);
  - ASCII cpio: "070701"/"070702" followed by 8 hex digits (30-39, 41-46, 61-66), or "070707" followed by 6 octal digits (30-37).
  - All hex checked.
  - The two-byte binary cpio magic is the shortest of them. A text file cannot start with it, because 0xc7 0x71 is invalid UTF-8 and "q" followed by 0xc7 needs a non-ASCII continuation. A rare binary false positive would fail closed.

## zeo-ledger's open question: the 3 reconciled (a) files that are lane-outside

The files:
- pomar/sow/pomar/pomar-SOW-90-architect-code-now-single-pr-interface-review-20261024.md
- pomar/sow/pomar/pomar-SOW-90-nine-path-native-attestation-source-partition-20261024.md
- zeoagenda/sow/zeoagenda/zeoagenda-SOW-01-temporal-policy-owner-boundary-20261023.md

These explain the three list rows missing from PR 2108. My recommendation, for v93 rather than v92, so that v92 stays as read:

- Do not add three hand-written path entries.
- Admit to the lane exactly the paths whose (path, head blob) pair is a row of the pinned reconciled list, reusing v88_recon_ok.
- The lane then widens by nothing that has not already been through the owners' (a) decision, the Architect's pin and this Council read.
- Every other check still applies.
- A selftest should show that a listed path with a different blob still refuses.

## Verdict

**CLEARED** for the Architect's signature, as the successor of v91. v91 stays the judge until then.
