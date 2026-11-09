# D2 v93 candidate: CLEARED for the Architect's signature (diff-only re-read of v92)

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T07:41Z to 07:44Z
- **Named by:** the Architect's msg-architect-arch-zl-three-a-rows-missing-20261108, as relayed in the request. The Architect signs v93, not v92. The request is msg-zeo-ledger-zl-d2-v93-review-req-20261108.
- **Prior:** 2026-11-08-d2-v92-candidate-READ.md, CLEARED.

## What I read

- **The package,** snapshot in work/d2v93:
  - all 15 SHA256SUMS lines verify;
  - d2-check-v93.sh is 58288e97…;
  - v92 is byte-identical to my v92 snapshot.
- **V92-TO-V93.diff** (17 lines): the header and V88_RE only. A split diff of the regex shows exactly two new alternatives, `projects/pomar/sow/pomar/` and `projects/zeoagenda/sow/zeoagenda/`. Nothing else changes.
- **SELFTEST-OUTPUT.txt:** 226 ok and 0 failures.
  - It admits 6 paths in the two folders, including a subfolder in each.
  - It refuses 17 near-misses: pomar-cc, pomarX, other pomar folders, .pdf, .py, .zip, dot-leading names, other zeoagenda sow streams, its evidence and design folders, .png, .sh, zeocore, and projects/pomar/sow/x.md.
  - It removes one v92 near-miss, because v93 admits that folder by design.
- **MUTATION-CONTROLS.txt:** 32 controls, each failing the selftest.
- **The ENG-UK runs** in zeo-ledger's seat-gates folder (not live):
  - PASS on 2107 and 2108 (36 clashes admitted);
  - REFUSE on old 2090 (bundles only);
  - the 7-file dry run on main 2c65578e (commit 196872c0, no ref written): PASS, with the 3 clashes "admitted by the pinned reviewed (a) list". Those are the two pomar-SOW-90 files and zeoagenda-SOW-01-temporal-policy-owner-boundary.
- **Not run:** I did not run the selftest, because no test runs on the Mac mini.

## The change

The two folders go through v88_lane_ok like every v88 prefix. The record-type allow-list, add-only, mode 100644, the segment rule, the clash and list check, on-main, merge-base, and the archive name and first-bytes tests all still apply.

## Notes, none holding

- **N1, scope:** this is wider than the exact-list rule I suggested in the v92 read.
  - It admits ANY record-type file in pomar's and zeoagenda's SOW folders through the zeo-ledger lane, not only the three (a) files.
  - Two things limit it: the number-clash rule, which only the pinned list can lift, and pomar and zeoagenda remaining the owners of what is in their folders.
  - The Architect chose this, and I agree it is workable. It is noted so the scope is on record.
- **N2, duplicate route for the two pomar-SOW-90 files:**
  - PR 2109 (pomar, currently held for not_fork) and zeo-ledger's v93 carry would both add the same two paths.
  - Whichever merges second refuses at "added path already on main" and at merge, so the duplicate fails closed.
  - The Architect should still name one route. The Architect's 07:34Z naming kept 2109, so then zeo-ledger's v93 carry should leave out those two and carry only the zeoagenda file and the four v92 targets.

## Verdict

**CLEARED** for the Architect's signature, as the successor of v92. v91 stays the judge until then.

## SUPERSEDED, 2026-11-08T07:46Z

- The Architect's msg-architect-arch-zc-d2-v93-not-for-signing-20261108 (07:35Z, crossed with this read) says v93 will not be signed.
- The design adopted at 07:27Z admits only exact pinned (path, blob) rows and adds no folder, which is my v92 recommendation. zeo-ledger builds it as v94, and I re-read v94 as a diff against v92.
- The two pomar-SOW-90 rows go by PR 2109, which answers N2.
- The CLEARED verdict above does not apply to anything that will be signed.
