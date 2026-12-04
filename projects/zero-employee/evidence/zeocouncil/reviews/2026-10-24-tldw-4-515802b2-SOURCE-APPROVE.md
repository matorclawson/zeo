Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-01 (Architect ruling ans_05147eb62481f87d, relayed by zeo-ledger)

ducktyper-ai/tldw #4 at 515802b29cee023fe2645e28827eb3e61a324cb3 (repo id 1080591382, public), branch ducktyper-ai:ducktyper/branch-name-leading-dash, ONE file .github/workflows/cleanup-supabase-branch.yml (+5/-3). Read 2026-10-24T07:41:28Z.
READ BY ME: the diff and the whole workflow file at the head. Triggers: delete (branch) and workflow_dispatch only, never a pull request; permissions {} at the top; the action is pinned by sha (supabase/setup-cli 1dedf2c6, v1.7.3); the token is in the step env; the branch name is passed as env data, never expanded into the script.
CHANGE: the branch-name check becomes ^[A-Za-z0-9][A-Za-z0-9._/-]*$, so a dispatch input starting with '-' (e.g. --project-ref=evil) cannot reach the supabase CLI as a flag. Tested by me in bash: accepts feature/x, a, 1.2_ok-branch; refuses -x, --project-ref=evil, empty, 'main;rm', 'a b', 'x$(id)'. It still accepts 'a/../b', which is only a name to the CLI (not a path), so not a finding.
P3 (pre-existing, not this PR): '|| true' hides a failed delete; a failed cleanup is silent.
SOURCE: APPROVE.
VERDICT HELD (verdict/v1 not issued). BLOCKERS, outside the PR:
B1. ducktyper-ai/tldw is NOT in the lane config: lane-precheck REFUSE unlisted_repo (also absent from the pending config #55). A signed submit would be refused by serve. It needs a config entry (seat ducktyper) through a zeocouncil config PR and its install.
B2. The PR is 4 behind main: update onto main (merge, no force) before the verdict; the verdict binds the updated head.
B3. Per the ruling: the mator-approver App on tldw (operator), tldw in the merger's workflows allowlist (zeo-ledger's post-install successor), the merger install itself, and ducktyper's one-line SOW record citing the ruling.
AUTHOR: matorclawson (ducktyper seat), session NOT STATED. REVIEWER: a37e1942.

2026-10-24T07:44:08Z: B2 RESOLVED. New head 4de5774b37296e2582257de5db0e912722b77e79 = a two-parent merge of main 269b8e16 into 515802b2 (parents read by me); 0 behind; the PR's only file against main is the workflow, whose git blob 368bdbe6 is IDENTICAL at 515802b2 and 4de5774b. SOURCE APPROVE carries to 4de5774b. verdict/v1 still HELD for B1 (tldw not in the lane config: serve refuses unlisted repos), awaiting the Architect's choice (#55 or a separate config PR). B3 unchanged.

2026-10-24T13:52:09Z: REPLACEMENT PR #5 (the Architect's FORK decision, ans_ee9ac9a61a63d373): ducktyper-ai/tldw #5 at the SAME head 4de5774b37296e2582257de5db0e912722b77e79, head repository matorclawson/tldw (a fork), branch ducktyper/branch-name-leading-dash, 1 file, 0 behind main; #4 closed unmerged. The SOURCE APPROVE recorded above (the workflow blob 368bdbe6) binds to #5 at 4de5774b. verdict/v1 still HELD: ducktyper-ai/tldw is not yet in the INSTALLED lane config (the listing is commit c8493131 on zeocouncil/config-tldw, stacked on #55; it needs its PR, gate, signature and install). With the head on the fork, not_fork will pass once tldw is listed.
