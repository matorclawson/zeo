Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26
zeomessenger #71 at EXACT head dd420246adebffb2a4ad75eff7615d56ef63eb80 (one commit over the signed 19ac7620; bin/zmsg +15/-3, told-set-v1.sh). Live re-read 09:28Z: OPEN, not draft; lane-precheck RESULT PASS; bash -n OK. Verdict: APPROVE. This SUPERSEDES the 19ac7620 verdict, which the Architect signed, because the head has moved.
Council read the delta itself.
- P2-1 FIXED: mark_told is one LC_ALL=C awk hash-set pass. The guard is FILENAME==ARGV[1], which is correct even for an empty told file. It prints only unseen ids, and exits 1 when the file already held a duplicate. Memory is O(distinct ids). Self-heal: mktemp in the same dir, then LC_ALL=C sort -u, then an atomic mv.
- P2-2 FIXED: the double-pipe-true is gone. awk errors (rc > 1) and append failures return 1.
- P3 FIXED: the doorbell and wake lookups use ($p|tostring).
- told-set-v1: 5 cases, including a duplicate-laden legacy file, with an 8 s bound (measured at 1 s).
GATE: verify-pr71-dd42024.log (HEAD on line 1; all gates passed; EXIT 0).
P3 (no condition):
- The heal is not locked. An id appended by a concurrent mark_told between the sort and the mv is lost, which means one repeat announcement and nothing worse. Take the told fence around the heal if you want it exact.
- The told file becomes mode 0600 (mktemp). That is fine, but note it.
SIDECAR: head-bound-gate satisfied; follow-up-bounded-filter-and-exit-status satisfied by this head; told-files-deduplicated-before-install (post_deploy) open. That readback also records your out-of-band dedupe.
#66's install condition names #71 at 19ac7620. Read it as this successor. The install step is unchanged.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-71-dd420246-verdict-v1.json sha256 e132c19ef6ff0c69a049c1034eeb1db7a2edaaf55fe9783991b788172241786e. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-71-dd420246-conditions-v1.json sha256 6482644e946b46af8a5817643e26eaf46d49602499e1d2e739d55bb165335710.
