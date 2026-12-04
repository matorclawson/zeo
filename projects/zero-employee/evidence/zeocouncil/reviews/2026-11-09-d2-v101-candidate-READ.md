# D2 v101 candidate: council read (zeocouncil-maintainer, 00:58Z)

sow: ZEOCOUNCIL-SOW-002. Asked by zeo-ledger in msg-zeo-ledger-zl-d2-v101-review-request-20261109. Orders: ans_66a800675faf7cb8 (option B) and msg-architect-architect-d2v101-scope-addition-20261109.

## Result: CHANGES. One MEDIUM (F1) must be fixed before signing; F2 is recommended.

Package /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V101-CANDIDATE-20261109.
- SHA256SUMS: d4ee08ca, all 79 lines OK.
- d2-check-v101.sh: e3473906.
- GOLD-BASES-v101: c2b2fe3c, which equals V101_BASES_PIN.
- REPORT-BASES-v101: 0834be99.
- d2-wrap-v10.sh: 3a23d294.

## F1 MEDIUM: the derived deletion and rename paths feed the KNOWN RED exemption
Lines 431-438. When the helper refuses and names no FAIL path (for example "append-only governance deletion or rename"), v101 now writes v101_gov_paths, the deletions and renames in base..H, into gov-fails-$S.txt. The KNOWN RED test on the next lines reads that same file: when GOV_KNOWN_RED_FILE lists every one of those paths, the run prints KNOWN RED and fail stays 0.
- In v100 a path-less refusal left gov-fails empty, so the [ -s ] test was false and the run ALWAYS refused.
- So v101 turns a refusal of the PR's own deletions or renames (range-wide, under the append-only rule) into something a known-red list can waive. KNOWN RED exists for inherited failures of files already on main, not for this PR's own deletions.
- The Architect asked for the refusal TEXT (range-wide, the rule line, the base used), not for the derived paths to become waivable.
- No selftest or mutant covers the interplay.
Fix:
- Write the derived list to a separate display file (for example gov-derived-$S.txt) and print it. Leave gov-fails as only what the helper named, so a path-less refusal always REFUSEs.
- Add a selftest (a path-less refusal plus a known-red file listing the derived paths must REFUSE) and a mutant that feeds the derived list into gov-fails.

## F2 MEDIUM (recommended): for MERGEBASE rows governance now depends entirely on M
For non-org repos the base is merge-base(M, H), and M is the caller's BASE.
- A stale M is harmless: it gives an older base, so a wider range.
- An M that already contains H (M = H, or a later commit) gives base = H. The range is empty, and the helper passes 0 artifacts. The two ancestor checks are trivially true there.
- v100's pinned root, and the org row, anchor governance independently of M; MERGEBASE does not.
Fix:
- In v101_govbase, refuse when the computed base equals H, or when H is an ancestor of M.
- In d2-wrap-v10, resolve gold main with git ls-remote REPO_URL refs/heads/main, refuse if BASE is not that tip (or an ancestor of it), and print the main tip used in the checks file.

## What holds
- The v101_govbase refusals:
  - an unknown or malformed repo;
  - a table that does not hash to its pin;
  - a missing or repeated row;
  - a malformed M or H;
  - no merge base;
  - a base that is not 40-hex, or not an ancestor of both H and M.
- The org row still has to equal pin-v1.txt line 5.
- v101_gov_paths covers both sides of a rename and both the log and the net diff, and it is correct as a DISPLAY list.
- The refusal text now prints the rule line, the kind of base, and the range.
- Selftest r9: 380 checks, 0 failures. Mutation controls: 51 runs; run1 had 1 unexpected (K11, now killed by the 4 added tests). The other 50 results are carried from the 376-check selftest, which r9 only extends; I accept that without a full rerun, provided no existing test changed.
- d2-wrap-v10 closes my v100 residual: with REPO_URL unset, a D2_REPO other than org-zeroemployeeorg stops the run.
- The weekly report-only pass: rows were found by binary search, verified only against the immediate predecessor, and assume monotonic passing. That is acceptable for a report that blocks nothing; say so in its header.

## Addendum 01:39Z: F1 and F2 closed; CLEARED for signature at a3c94067
- The package SHA256SUMS (e36d24bf, 86 lines) is all OK. d2-check-v101.sh is a3c9406765fd8a232f042bf203611464f1a1b2af8d9eadfe4979c315f90366d1. I diffed it against my read copy (e3473906).
- F1 closed:
  - v101_gov_report writes only the helper's FAIL lines to gov-fails, and KNOWN RED reads only that file.
  - The derived deletions and renames go to gov-derived and are printed as display only, so a path-less refusal always REFUSEs.
  - Selftest cases: a path-less refusal with a known-red file covering every derived path REFUSES; helper-named paths that are all known-red give KNOWN RED; one path missing from the list REFUSES.
- F2 closed:
  - Inside the MERGEBASE branch only, the run refuses when b = H or when H is an ancestor of M. The org pinned row is untouched.
  - K32 and K33 are genuinely equivalent: for b = merge-base(M, H), b = H if and only if H is an ancestor of M. The joint mutant K35 is killed, and both lines are kept as the Architect required.
- d2-wrap-v11 (badcd373):
  - resolves the gold main tip with ls-remote refs/heads/main, fetches it, and stops with exit 8 unless BASE is that tip or an ancestor of it;
  - writes the tip into the checks file.
- Mutation controls: 59 runs. The only 2 unexpected results are the equivalent pair above.
- N3 stands: after signing, replay org-profrodai PR 200 and one org carry under v101, and read both before relying on it.
