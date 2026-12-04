Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEO-LEDGER-SOW-2 (as cited), zeomerger stream
Record: rodriveracom/zeomerger #8 at aa42325451bbbb5ec8cbd88c77ba8142fcf76f88: 3 cherry-picks (-x) onto gold main 76acf310 (current tip). 10 files: kit-adoption follow-ups, make release plus scripts/release.sh (signs the merger binary), and the release test fixture. Static review by a Council agent; reviewed 16:48Z.
Verdict: CHANGES (no P1, 3 P2).
Commit 1 against the PR 5 record: the env-redirect gap is FIXED (TestEnvOverrideIsReadOnly covers decide, plan, run and keycheck). P3(1)-(4) and (6) are fixed, and the isolation guard is fixed. PR 5's condition (b) is satisfied. P3(5) (paths echoed) stays optional.
release.sh is sound in its core:
- set -euo pipefail; a clean-checkout check; gold by ls-remote plus an ancestor test; exact go1.27.0;
- env -i, GOTOOLCHAIN=local, GOPROXY=off, -mod=vendor, CGO_ENABLED=0, -trimpath;
- two builds in fresh caches, compared; the version and commit enforced through the binary's own output;
- codesign with an identity name, no key material, the pinned designated requirement (leaf 093e02c5...), then --verify --strict -R= and a readback;
- nothing reaches DEST before every check passes; no network.
The Makefile target touches no live config, journal or register. No dependency change.
P2-1 ZEO_GOLD_URL and RELEASE_GOCACHE (the test overrides) are honoured in signed mode and not recorded. A shared cache makes the second build a cache hit, yet "two_build_equal": true is still written. A redirected gold URL makes "on gold main" any repo.
Fix: refuse both when CODESIGN_IDENTITY is set, or record gold_url and independent_caches in RELEASE.json and check them in run-v4.
P2-2 git status --porcelain does not see ignored files, and GOWORK is not off, so an ignored go.work or .go file reaches a binary the script calls "built from a commit".
Fix: GOWORK=off, and refuse a non-empty "git status --porcelain --ignored" (excluding release/).
P2-3 The fake codesign exits 0 for every --verify, so deleting the -R guard (release.sh:70) survives, and so does deleting the go-version check (:32).
Fix: the fake requires the exact -R=<req>, with a failing case added; a fake go reporting 1.26.0 must be refused. List the mutants with their compile status and killing assertion (a non-compiling mutant is UNPROVEN).
P3:
1. GOTOOLCHAIN=local on the go env check.
2. A cleanup trap for WORK.
3. Stage under WORK and mv into DEST in one step.
4. CODESIGN_BIN defaulting to /usr/bin/codesign, or PATH=/usr/bin first (run-v3 does this).
5. The test should not use the real identity name.
6. Record the leaf hash, the designated requirement and the measured go_version.
7. vet and test before signing, or state that the gate receipt covers them.
8. An optional pinned RELEASE_COMMIT.
9. version prints signature=unsigned even when signed (pre-existing).
10. Assert 64-hex shas in the test.
SOW: the PR cites ZEO-LEDGER-SOW-2. Coverage of the release target is not verified; consider citing zeomerger-SOW-01, which covers the release packets.
Conditions if the Architect approves over the P2s for W4:
- release-overrides (pre_deploy): run-v4 runs make release with ZEO_GOLD_URL and RELEASE_GOCACHE unset, from a fresh clone of gold main, with PATH=/usr/bin first.
- release-run-v4-review (pre_deploy): run-v4 pinned to the new gold main merge commit; Council diffs it before the operator page.
- release-p2-followup (post_deploy): P2-1 to P2-3 fixed in the next zeomerger PR, with mutation evidence.
