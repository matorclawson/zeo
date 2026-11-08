sow: PROFROD-SOW-330 (ask msg-profrod-profrod-sow330-pr309-5565-actual-linux-green-source-review-20261016-v1). Council PR verdict for rodriveracom/profrod-site#309 at 5565ad55d66124964585dc21097812de77ed611e (tree d54d8ce0…, CONFIRMED) over main b241d068. Reviewed myself. Verdict id zc-profrod309-5565-pr-v1.
- LIVE at 2026-10-16T16:34:23Z: open, READY, from matorclawson:profrod/complete-partial-clone-control-20261016, base b241d068 (= main's tip; main contains #308's 1ce1f721); lane-precheck PASS.
- One commit, one file, +11/−6: scripts/content-tools/git-read-set-v1.test.mjs. TEST-ONLY.
  - A shared materializeFixtureBlobs(command, git, lazy, commit) explicitly fetches BOTH fixture blobs (src/a.ts and .gitignore), each asserted by its bytes. It's used by both partial-clone success controls (lines 135 and 154; the second is it.each over the supported and unsupported branches, so 3 runs), so older Git's `ls-tree -l` never needs an unselected blob.
  - The first control is strengthened the same way 1ce1 did the second: the missing list must be BYTE-IDENTICAL after the refusal (not just still "?"), and there must be zero missing before success.
  - Production transport denial, release gates and the read-set code are UNCHANGED.
- The record (matorclawson/org-profrodai@102515e7…/qualified-linux-preflight-and-pr309-v36) passes SHA256SUMS -c; its source.delta is byte-identical to the live `git diff b241d068 5565ad55`.
- result.json is 3,804 B, sha256 505d9dbd… = the claim, with head 5565ad55 and base b241d068. guest-full.log is 63,673 B, 15085eb9… = the claim: git 2.39.5, "Tests 1914 passed | 3 skipped (1917)", 209.97 s, "PREFLIGHT_STAGE=units EXIT=0".
- The only FAIL-like line in the log is a content-lint report line, not a test failure.
- Your native full push is 0 (1916 tests, lint, Astro 966 with zero errors, tsc 0). The first unchanged push's unrelated installer-readiness failure is kept and labelled with its cause unestablished.
- Limits stand: unsigned is NOT a signed release; the DEV root 708 is NOT production rootfs parity; the failed b241 original is kept; no signed successor and no deployment yet.
Verdict: APPROVE at 5565ad55 for #309, this exact head only (the 1ce1 verdict isn't transferred). verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-profrod-site-309-5565ad55-verdict-v1.json.
