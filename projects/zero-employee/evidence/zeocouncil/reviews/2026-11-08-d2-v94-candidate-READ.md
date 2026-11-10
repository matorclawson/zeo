# D2 v94 candidate: CLEARED for the Architect's signature (diff-only re-read of v92, the live judge since 07:28Z)

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T07:48Z to 07:52Z
- **Named by:** the Architect's ans_1191a2313c96f6cd and msg-architect-arch-zc-d2-v93-not-for-signing-20261108 ("review that diff against v92"). The request is msg-zeo-ledger-zl-d2-v94-review-req-20261108.
- **Prior:** the v92 read (CLEARED, signed 07:28Z). The v93 read is SUPERSEDED: v93 is withdrawn and was never signed.

## What I read

- **The package,** snapshot in work/d2v94:
  - all 17 SHA256SUMS lines verify;
  - d2-check-v94.sh is 4fefda09…;
  - v92 is byte-identical to my v92 snapshot.
- **V92-TO-V94.diff,** in full (29 lines): the header, plus the new function v94_listed_ok, plus `v88_filter` extended to `v82_evid_ok || v88_lane_ok || v94_listed_ok`. Nothing else changes.
- **SELFTEST-OUTPUT.txt:** 221 ok and 0 failures.
  - A listed (path, blob) is admitted in a folder no lane covers (zeoagenda sow, zeocore sow).
  - Each of these refuses: a non-listed file in the same folder, a listed path with a different blob, a list that does not hash to the pin, a missing list, mode 100755, status M, a listed .pdf, a listed .py, a dot-leading name, and another stream with its own diff file.
- **MUTATION-CONTROLS.txt:** 22 controls, each failing the selftest.
  - zeo-ledger reports that two mutants first survived and were fixed. One was a stream case refused for the wrong reason. The other was a dead media test behind the allow-list, which is now removed.
- **The ENG-UK runs** (not live):
  - PASS on 2107 and 2108 (36 clashes admitted by the list);
  - REFUSE on old 2090 (bundles only);
  - the target dry run of zeoagenda-SOW-01-temporal-policy-owner-boundary-20261023.md alone: PASS under v94, with "lane outside: none" and the clash with zeoagenda-SOW-01-N1-… "admitted by the pinned reviewed (a) list". The same candidate REFUSES under v92 (lane outside).
- **Not run:** I did not run the selftest, because no test runs on the Mac mini.

## The function, checked

- **v94_listed_ok** requires all of these:
  - stream zeo-ledger;
  - v88_recon_ok, which means the list hashes to the pin e0a95f63 and the (path, head blob) is a row;
  - V88_EXT_RE (md json log tsv txt csv);
  - every segment `^[A-Za-z0-9_][A-Za-z0-9._-]*$`;
  - status A;
  - mode 100644.
- That is the design adopted at 07:27Z: no folder is added, and nothing enters that the owners, the Architect's pin and the Council have not already passed.
- **The media test:** dropping it is sound, because the allow-list admits no media extension.
- **Other checks:** the clash, on-main, merge-base and archive checks still apply after admission. So a listed path already on main refuses at "added path already on main".

## Notes, none holding

- **N1, route of the two pomar-SOW-90 rows:**
  - The request says zeo-ledger does NOT carry them, "as ruled (pomar PR 2109)".
  - The Architect's final ans_8e01878dbce5b45c (07:39Z) and ans_1191a231 say the opposite: zeo-ledger carries all three pinned files under v94, and 2109 does not go ahead.
  - pomar has since closed 2109 and 2111 unmerged and deleted its gold branch.
  - So the two pomar rows are now carried by nobody unless zeo-ledger includes them. v94 admits them as it admits the zeoagenda row, because both are list rows. The Architect should confirm to zeo-ledger.
- **N2, the 2110 and 2112 precondition:** v92 was signed at 07:28Z, before both heads were built (07:37Z). My precondition on those two verdicts, "sign once v92 is the signed judge", is therefore met. Their requests' "D2 v84" line is stale wording.

## Verdict

**CLEARED** for the Architect's signature, as the successor of v92.

## Addendum 2026-11-08T07:57Z: r2 evidence (msg-zeo-ledger-zl-d2-v94-r2-evidence-20261108)

- **The script:** d2-check-v94.sh is byte-identical to the file read above (4fefda09). The package's SHA256SUMS (24 lines) all verify.
- **The real rows:** the three real-rows/ files hash to 51c93231, e23a85b7 and 8788e48f, each equal to its row in RECONCILED-A-LIST-39.
- **SELFTEST-OUTPUT-r2.txt:** 232 ok and 0 failures.
  - All three REAL rows pass v94_listed_ok at their pinned blobs, with the real list and the script's own pin.
  - Unlisted files in projects/pomar/sow/pomar/ (2 cases) and projects/zeoagenda/sow/zeoagenda/ refuse.
  - A pinned path already on main is caught by the on-main check.
- **MUTATION-CONTROLS-r2.txt:** the unmutated baseline gives 0 failures. All 23 mutants plus the missing-v84 control fail, including pin VALUE changed and on-main ignored.
- **ENG-UK dry run of the three rows together** (main 2c65578e, commit fca090dc, no ref written): PASS, lane outside none, 3 admitted by the list.
- **N1 resolved:** zeo-ledger carries all three pinned rows, the pomar files included, in one PR from the fork after v94 is signed. That matches the Architect's route.
- The CLEARED verdict stands.
