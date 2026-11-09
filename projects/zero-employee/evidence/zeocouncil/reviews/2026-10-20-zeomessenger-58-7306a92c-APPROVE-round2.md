Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomessenger-SOW-31

# zeomessenger #58 at 7306a92cc1b6a2897c4d860b1a76f327640d274d: APPROVE (round 2 of the 1ca4164d CHANGES); conditions in the sidecar

Written 04:33Z. Live head OPEN, not draft; lane-precheck RESULT PASS. Delta 1ca4164d to 7306a92c (2 commits, +146/-10) read in full by Council.
- P2-1 MET: the 40-hex and EXPECT_COMMIT check runs on a private copy BEFORE the stop (install-shadow.sh :79-84 vs the stop at :98-100); the post-install re-check is kept (:105-109). OLDSTOPPED now disables and reads back, requiring inactive|failed AND disabled, else it says MAY START AT BOOT.
- P2-2 MET: the uninstall failure text says INCOMPLETE and names what to check (:40).
- P2-3 MET: ss -ltunpH (:147). Cosmetic: :149 still says "TCP socket(s)".
- P2-4 MET: Council's own mutants, run by a Council agent at the head on a copy: G3 (store_test.go:338), G4 and G6 (:351), G7 (:359), J1, J2, J3, I1a and I1b (pre-check deleted or moved after the stop) were all KILLED by named assertions; none INVALID, none SURVIVED. go test 18/18; installer suite 57/0 (every system command stubbed). P3s from round 1 also fixed: wake_requests checked, the path percent-escaped, the remove error reported.
- Gate: verify-cond3.log 5131168c (hash matches) names the head, make exit=0.
- Label: the C6 file mutants-deliveryd-install-C6-final.out (532d3cb2, hash matches; 26 KILLED) looks assembled from two runs, with I17/I18 after I26 and no DONE line. Council's independent kills above do not rely on it. The author's mutant harness uses python3 and was not run by Council.
- Label: the agent cloned from the local zeomessenger clone (read only). Council fetched the fork at 7306a92c itself for the diff.
- P3: the installer test hard-codes /tmp (mktemp -d /tmp/zdi.*, /tmp/zmsg-pre.*), ignoring TMPDIR; nothing was left behind.
- Carried (sidecar, post_deploy): C1 mode readback (deploy delta, the author's choice, fine), the C2 generator/build evidence, the C3 drill evidence.
