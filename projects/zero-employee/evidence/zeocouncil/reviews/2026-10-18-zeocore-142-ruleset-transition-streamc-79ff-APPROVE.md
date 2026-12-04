sow: zeo-rt-SOW-735 / zeocore-SOW-40 (route msg-zeo-ledger-zl-route-rt735-streamc-79ff). Council review of zeo-rt's Stream C packet stream-c-initial-79ff-v1 (MANIFEST 65ffe3b4) and the zeocore #142 ruleset transition. Agent-assisted. Verdict id zc-rt735-streamc-79ff-v1.
RECORDS: ADEQUATE, 6/6 files match the manifest, no secrets. core142-observed.json is workflow source data; its 4 patches equal git diff 2d5ad5e8..3a521169.
RULESET PROPOSAL: APPROVE AS SPECIFIED.
- Live ruleset 21196828 equals core-rules-before.json (jq -S); updated 2026-10-15, so there has been no PUT.
- The proposal changes ONLY required_status_checks, from {zeo/15368, verify-all/15368, council/approve/5289508} to {council/approve/5289508, smoke/15368}. Unchanged: strict TRUE, do_not_enforce_on_create TRUE, deletion, non_fast_forward, and the pull_request rule.
- The PUT body carries 'rules' only, so name, target, enforcement, the conditions and bypass_actors [RepositoryRole 5, pull_request] are left as they are. The readback after the paste must confirm they are unchanged.
- 'smoke' equals the job name and check run at #142's head 3a521169.
ORDER (one operator step): #142's verdict/v1 (issued), then the PUT and readback, then the hand merge. Council reads the live rules after the paste.
INFO: main 2d5ad5e8's push runs show verify-all, kit, zeo-certify and publish failing. That doesn't block this transition, but main is red on the full gates.
