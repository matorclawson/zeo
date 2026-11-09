sow: profrod-SOW-338 (route msg-zeo-ledger-zl-route-profrod-pr62-cf07871; C5 workflow-cut class). Council review of profrodai/profrodai-resources#62 at cf07871f269bc39602b717cea5536f9d0cb85fb4 (tree 7b4887b4). Base f898be55 = main tip; precheck PASS. Static; agent-assisted. Verdict id zc-pfr62-cf07-v1.
VERDICT: APPROVE (class).
(1) PASS: only .github/workflows/verify.yml (+5/-6).
(2) PASS: pull_request only; contents: read; ONE job 'smoke' with timeout 3; persist-credentials false; checkout, setup-node and setup-python pinned by full sha, each matching its tag on GitHub; no secrets, pull_request_target or workflow_run.
(3) PASS: trusted-provenance.yml is byte-identical (blob 3c3714b3); there are no publish, release or docs workflows.
(4) PASS: live ruleset 21512205 requires only council/approve (strict false); no classic protection. The matrix contexts were never required, so no ruleset step is needed.
(5) PASS: make verify exit 0 (59.9 s) and verify-pr exit 0 (54.8 s) at the exact head and tree; results.json matches.
HOSTED SMOKE: check run 'smoke' (App 15368) succeeded in 76 s at this head (make verify-pr 65 s). verify-pr's only network is a lockfile-pinned npm ci (167 resolved and integrity entries) plus npm audit. No keys; check_ci_trust forbids secrets in verify.yml.
NOTES:
- N1: body line 1 is prose; 'sow: profrod-SOW-338' is on line 3. Both commits carry it standalone. The precheck passes, but move it to line 1 by gh pr edit (the head doesn't move).
- I1: the head merges #61's tip e380f129 rather than main's merge commit; the content is identical.
- I2: dropping the matrix ends PR runs on 3.10, 3.12 and 3.13; the Colab compatibility check stays static.
- I3: 3.14 and Node 24 float to patch versions; npm audit uses the live advisory DB.
- Merge route: a workflow PR; the merger can merge workflow files (spar-C fact 3, org-ducktyper-ai #65).
NOT DONE: Council's own exact-head run (Python and Node gates aren't run on matormini; zeo-rt-sched isn't available yet).
