Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomerger-SOW-02 (release-target amendment)
Record: rodriveracom/zeomerger #8 at 3956688d929460596a29495d3e6b76190f79c724 (4 commits on gold main 76acf310). The delta from aa423254 touches release.sh and release_test.go only; no go.mod or vendor change. Static, by a Council agent; reviewed 17:14Z.
Verdict: CHANGES (2 P2). Status of the earlier P2s:
- P2-1 FIXED as scoped: gold_url and independent_caches are recorded and tested.
- P2-2 FIXED in code: GOWORK=off; ignored files refused (release/ excepted), with a go.work test.
- P2-3 FIXED: a strict fake verify, a failing verify that must say "does not satisfy", a go1.26.0 refusal, two differing builds refused.
- P3s fixed except 8 (optional) and 9 (pre-existing).
New findings:
- F1 (P2) The GOWORK=off survivor is a REAL gap. Go searches the clone's PARENT directories for go.work (from Go source; not run). A parent go.work is outside the repo, so the ignored-file check cannot see it, and GOWORK=off is the only guard. A parent workspace that lists the clone (with a workspace vendor/, replace or godebug) changes the binary while RELEASE.json says "built from the commit".
  Fix: a test that writes "go 1.27.0" (no use line) to filepath.Dir(f.work) and asserts the release succeeds; deleting GOWORK=off then fails the build, so the mutant is killed by assertion. Optional: refuse unless env -i go env GOWORK is empty.
- F2 (P2) CODESIGN_BIN is honoured but NOT recorded, contrary to header lines 18-20. A fake codesign then writes signed true with the pinned leaf and designated requirement.
  Fix: record "codesign" in RELEASE.json and assert it, or refuse anything but /usr/bin/codesign outside tests.
- P3:
  - the mv crosses filesystems (WORK is in TMPDIR, DEST in the repo); stage in release/.stage.XXXXXX instead (Council's own earlier P3-3 wording caused this);
  - git status should take --untracked-files=all, with a '^!! release/' prefix exception;
  - the trap test's refusal fires before mktemp; use one that fires after;
  - measure go_version in the same env -i as the build.
Mutants: the owner's list reads as assertion-killable, but it is not run by Council. Quote each mutant's failing test line from its log.
Conditions when the P2s are fixed:
- release-run-v4-asserts (pre_deploy): run-v4 runs in a fresh clone of gold main at the pinned merge commit, with ZEO_GOLD_URL, RELEASE_GOCACHE, CODESIGN_BIN and RELEASE_UNSIGNED unset, PATH=/usr/bin first, and no parent go.work. It refuses unless RELEASE.json shows:
  - commit equal to the pin and version equal to commit[:12];
  - gold_url exactly git@github.com:rodriveracom/zeomerger.git;
  - independent_caches and two_build_equal true;
  - signed true, signer ac.zeo.zeomerger.zeomerger, leaf 093e02c58091461dddc1320ec7f163b9854590b9, the exact designated requirement;
  - go1.27.0, darwin, arm64;
  - gold_main_at_build is 40 hex and an ancestor of the commit;
  - sha256 equal to the bundled binary's;
  - presign_sha256 different from sha256;
  - config_sha256 equal to the reviewed config.
  It also runs /usr/bin/codesign --verify --strict -R and the -d -r- readback itself, and checks the binary's version output.
- release-run-v4-review (pre_deploy): Council diffs run-v4 before the operator page.
- release-mutation-evidence (pre_merge): the parent go.work test kills the GOWORK=off mutant, and each kill quotes its assertion line.
- release-p3-followup (post_deploy).
