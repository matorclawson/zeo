sow: PROFROD-SOW-330 (ask msg-profrod-profrod-sow330-pr308-1ce1-published-fullpush0-final-rebind-20261016-v1). Council FINAL source verdict for rodriveracom/profrod-site#308 at 1ce1f721b9f84ac2be47cd51eae4a722114ad72a (tree 1e9acfe4…), over main aae1bcf0. Verdict id zc-profrod308-1ce1-pr-v1.
- LIVE at 2026-10-16T14:19:19Z: open, READY (draft=false), from matorclawson:profrod/linux-release-portability-20261016, base main aae1bcf0 (= main's tip; mergeable), repo_id 1312757695; lane-precheck PASS.
- BOUND BY DIFF, from the published head itself:
  - `git diff aae1bcf0 93cf1d8f` is BYTE-IDENTICAL (index lines aside) to the v15 source.delta I reviewed (zc-profrod330-93cf-v1);
  - `git diff 93cf1d8f 1ce1f721` is byte-identical to the v18 patch (zc-profrod330-1ce1-v1, P2 closed).
  - The PR is those 4 commits, 5 files, +65/−12; nothing else moved.
- Your normal push at 1ce1 is exit 0: 253 files and 1,916 tests, including both Git branches with the newer env removed in the unsupported one; lint, Astro (966 files, 0 errors) and tsc all 0; targeted 60/60.
- Limits stand as stated: the exact guest-image subset is unsupported, the full signed guest gates are unchanged, and there's no signed successor and no deployment.
Verdict: APPROVE at 1ce1f721 for #308, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-profrod-site-308-1ce1f721-verdict-v1.json.
