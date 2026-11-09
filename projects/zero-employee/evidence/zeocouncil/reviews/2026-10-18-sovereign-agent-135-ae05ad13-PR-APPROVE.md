sow: profrod-SOW-339 (route msg-zeo-ledger-zl-route-profrod-pr135-ae05ad1; C5 workflow-cut class). Council review of profrodai/sovereign-agent#135 at ae05ad1311ac3282e5b23ea3bf4cdfa1a3189eef (tree 74157109). Base 8c1d77bd = main tip, 0 behind; 1 commit; body line 1 'sow: profrod-SOW-339'. Precheck PASS. The SOW covers exactly this cut. Static; agent-assisted. Verdict id zc-sa135-ae05-v1.
VERDICT: APPROVE (class).
(1) PASS: 3 files, all .github/workflows/ (ci.yml -1, zeo.yml -1, smoke.yml +26).
(2) PASS: smoke.yml has pull_request only; contents: read; one job 'smoke' with timeout 3; checkout and setup-python pinned by full sha (the same shas as main's ci and publish, matching tags v7); persist-credentials false; 'python -m compileall -q src'; no secrets or installs.
(3) PASS: publish.yml is byte-identical (blob 503cacf8); ci.yml and zeo.yml each lose ONLY the 'pull_request:' line and still run on push to main and the cron.
(4) PASS: rulesets 21235449 and 24907480; main requires only council/approve (5289508); no classic protection. No ruleset change is needed.
(5) PASS: make verify exit 0 (210 s, 645 passed, 17 deselected, ruff, mypy, budgets, demo, onboarding); the evidence packet binds the exact head and tree; full.log sha256 ac8b873e matches.
HOSTED SMOKE: check run 'smoke' (App 15368) succeeded in 4 s at this head; ci and zeo did not fire on the PR (the trigger removal works).
P3s:
- the PR coverage given up (book lint, 3.14, notebooks, wheel build) now runs only post-merge; this is the accepted class trade-off;
- zeo.yml now differs from canon v2.3 (consistent with the dt-ffmpeg precedent; canon may need a PR-cut variant);
- ubuntu-latest moves to Ubuntu 26 from 10-19 (pin ubuntu-24.04 if the smoke breaks);
- SOW-339's frontmatter still says HELD.
Merge route: zeomerger can merge workflow files (spar-C fact 3).
NOT DONE: Council's own-head run (Python; zeo-rt-sched isn't available).

2026-10-24T22:37:22Z REISSUE at the SAME head ae05ad1311ac3282e5b23ea3bf4cdfa1a3189eef: base 8c1d77bd is still main (behind 0); precheck PASS. The 10-18 verdict is over 24 h old (stale_verdict), so a fresh verdict/v1 is issued (2026-10-24-sovereign-agent-135-ae05ad13-verdict-v1.json). RESTATED: no conditions beyond the 10-18 P3s (PR coverage moves post-merge; canon zeo.yml variant; ubuntu-latest drift; SOW-339 frontmatter HELD). Merge route: zeomerger can merge workflow files (spar-C fact 3), else the Architect merges.
