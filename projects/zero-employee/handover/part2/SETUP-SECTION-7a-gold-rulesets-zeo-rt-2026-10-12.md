# Section 7a: golden repository rulesets, latest session rulings

Status: OPERATOR PACKET SUCCESSOR; NO GOLD SETTINGS CHANGED. Architect ans_2adc84d52147bbe6 approves the session shape with the explicit corrections below; this successor folds them in without transferring an approval across different file hashes. This section is prepared from all 19 live repository IDs/settings, active main rules, 20 ruleset details and pinned CODEOWNERS queries. The full JSON is an operator template, not an unconditional activation script. The required Approver App id and scratch/custody prerequisites must be resolved first.

The canonical actors.yaml does not exist. Architect ans_827b589f08ff9539 explicitly adopts the 19-repository install-list/records substitute below until it lands. DuckTyper and RasaHQ repositories are excluded. r16 was independently fetched at org-zeroemployeeorg commit f8957047b2cc1b69382e874979b3fdc2121f50af, projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r16.md, SHA256 aa1028fbcf79c05dbbcdb63088fdbf1439123eaa5be327792dbc234439f99511. The precise quality projection is Architect ans_e9c23475acaa28c8. This does not reuse September main's superseded operator/manual-tag text.

## Current live inventory

All defaults are main and all numeric ids were read, not inferred. The caller is matorclawson. The sampled records preserve endpoint, UTC timestamps, exit, response and error for every read; metadata/raw rules are separate from desired policy. Parent rulesets are included; every returned list is below its requested 100-entry cap. Classic branch protection returned404, which is not treated as proof that no protection exists: effective rules and branch protected flags are recorded separately. Missing bypass_actors in a rule detail is UNKNOWN, not an empty array.

| Repository | ID | Visibility | Current active main rules | Current required CI (issuer App) | matorclawson admin |
|---|---:|---|---:|---|---|
| rodriveracom/zeoconnect | 1358284135 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeonewsroom | 1358566111 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeobroadcastingstudio | 1375044344 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeobroadcastingstudio-assets | 1402186799 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeoapp | 1376428358 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeomessenger | 1411750493 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeo-site | 1312759138 | private | 0 | None configured in active rulesets | false |
| rodriveracom/zero-employee | 1328057021 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeocouncil | 1414798797 | private | 0 | None configured in active rulesets | false |
| rodriveracom/profrod-site | 1312757695 | private | 4 | None configured in active rulesets | false |
| rodriveracom/zeomerger | 1414997236 | private | 3 | None configured in active rulesets | false |
| rodriveracom/zeoarchitect | 1412554656 | private | 3 | None configured in active rulesets | false |
| rodriveracom/org-zeroemployeeorg | 1271719396 | private | 4 | ci/zeo/org (4796237) | false |
| rodriveracom/org-profrodai | 1310247074 | private | 4 | zeo (15368) | false |
| rodriveracom/org-rasahq | 1354214339 | private | 3 | None configured in active rulesets | false |
| zeroemployeeorg/pomar | 1382567082 | public | 3 | None configured in active rulesets | false |
| zeroemployeeorg/zeocreator | 1357757063 | public | 0 | None configured in active rulesets | false |
| zeroemployeeorg/zeocore | 1337139177 | public | 4 | verify-all (15368), zeo (15368) | true |
| profrodai/sovereign-agent | 1219569035 | public | 3 | None configured in active rulesets | false |

The only measured matorclawson admin grant in these19 metadata responses is zeroemployeeorg/zeocore. It must be downgraded to write before activation, preserving required fork/collaborator access. The non-admin caller does not get bypass_actors fields for the other repositories; the operator must read those explicitly in the attended session. Existing CI fields are only observations of configured required checks. They are not evidence of a passing current run or adopted custody of a publisher.

## Exact desired split

For18 repositories: an active update-only rule for refs/heads/main, with type update, update_allows_fetch_and_merge=false and exactly Integration App5279341 as bypass actor. Public metadata re-read confirms mator-merger5279341 owned by rodriveracom and permissions contents write plus administration/checks/metadata/pull_requests/statuses read. This read does not prove the installations or key custody. rodriveracom/zeomerger receives no update-only ruleset; its reviewed exception is operator hand-merge, and its quality gates remain.

For all19: an active separate quality rule, empty bypass actors; pull_request required, count0, merge-only; dismiss stale reviews, code-owner review, and the global latest-push flag false, corrected by Architect ans_bcee699d8e2ff03c. Required statuses are council/approve pinned to OPERATOR_APPROVER_APP_ID plus each existing CI context/publisher pair in the table. The operator fills the positive numeric Approver App id from section2, never0, null, any-source or the fixture issuer. Strict up-to-date checks are the proposed current-base policy; the adopted merger config must name the same policy. Force pushes and deletions are blocked.

The updater bypass must never be added to the quality ruleset. GitHub ruleset schemas and active branch-rule readback are documented in the [primary REST reference](https://docs.github.com/en/rest/repos/rules?apiVersion=2022-11-28); the [rules guide](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets) describes the individual restrictions. Exact observed responses are the evidence here.

Do not simply add this quality rule alongside existing main review rules and assume count0 wins: overlapping restrictions combine, so the old required-count1 rule would still demand a review. The attended plan compares each current rule id, exact conditions, parameters and bypasses with the new manifest; it updates/replaces only the matching main quality projection after review. Unrelated tag rules and their update/deletion protections remain distinct; the observed release-tag rules do not block creation of new version tags. No blanket rule deletion or evaluate/disabled mode is treated as enforcement.

CODEOWNERS was not returned from .github/CODEOWNERS, root CODEOWNERS or docs/CODEOWNERS at any of the19 pinned heads. Architect ans_2adc84d52147bbe6 accepts that absence for this session: the code-owner parameter stays true but is inert until a reviewed file exists. Each repository seat adds suitable reserved-path coverage as follow-up, not a session gate. The ruled reserved-path protection is the merger's explicit operator-approval requirement and the Council two-voice rule under r16 section2 item4. Actual service/configuration readback must establish those enforcement inputs; source or an empty CODEOWNERS query is not a live proof. No catch-all code-owner file is introduced here.

## Actual scratch results and limits

The Architect admitted matorclawson/zeo-ruleset-scratch, repo id1415314882. Private rule creation returned403, specifically GitHub Pro/public feature availability. With explicit ans_ac4b87bff56ea7a9 permission, every reachable tree, tag and historical blob was checked before public publication; the complete union is exactly README.md and rt-ruleset-fixture.txt, no workflows, private paths, org data or keys. The prepublication inventory was sent to the Architect first. README describes a disposable fixture.

An actual public quality rule with no bypass was installed. Because the production Approver App does not exist, App15368 is only the declared fixture issuer; it is never substituted into the gold template. The ruled-false rerun retained six provider negative outcomes: missing required fixture check; green council/approve from the wrong matorclawson publisher; a stale merge-sha parameter; direct main update without a PR; actual forced rewind; main deletion while another branch was temporarily default. Main remained f958567d0c15ae97409b388a606eba969371bb4b, default was restored and the repository is now archived. These are specific GitHub fixture outcomes, not live Merger qualification.

Two material boundaries were measured:
- The actual merger-only updater rule could not be installed: provider422 says mator-merger must be part of the ruleset source or owner organization. The original scratch failure remains UNPROVEN. Under ans_2adc84d52147bbe6 it is not a gate for this session; the first real bypass proof is on gold after the App is installed, exact step4 readback, then a real merge of a trivial approved PR. No empty bypass or substitute App was silently used.
- The first quality projection required a GitHub review even on an ordinary txt-file PR at count0. Architect ans_bcee699d8e2ff03c corrected require_last_push_approval to false. The matrix was rerun on a fresh synthetic head; readback has count0, code-owner review true, stale dismissal true and latest-push false. The missing/incorrect App checks still reject and the unintended last-pusher review error disappears. Receipt/head binding supplies ordinary freshness; code-owner review plus stale dismissal retains the reserved-path condition. Both original and corrected outcomes are retained.

The positive actual Merger/Approver merge, real custody and reboot proof, reserved-path owner approval, veto/base/receipt/provenance and uncertain-merge reconciliation remain unproved. The two-file-only fixture does not claim coverage of nonexistent CODEOWNERS or real service identities. No gold was mutated. The completed scratch venue was archived as instructed, rather than left active indefinitely.

## Attended application and readback, after the named holds close

1. As the first attended operation, the operator downgrades matorclawson on zeroemployeeorg/zeocore, numeric repo1337139177, from admin to write. Use the operator's administrative route and immediately read back that exact collaborator permission, retaining fork access. RT has not performed this mutation; the current shared caller cannot revoke its own administrative boundary as a substitute for the operator's session.
2. Pin gold-rulesets-manifest.7a.json, numeric repository ids, default branches, current rule snapshots and current protected head. Confirm the operator's administrative caller and actual App/installations from section2; reject any mismatch or unresolved placeholder. Complete the chosen private-file custody and positive service-user readback. CODEOWNERS absence and the scratch422 do not block this session under the named ruling.
3. For each repo, compare the proposed change with the live rules immediately before mutation. Explicitly update/replace the reviewed legacy main quality rules; never layer the new count0 projection over a remaining legacy count1 requirement. Preserve unrelated tag rules and all existing CI issuer pins, merge-only, no quality bypass and fork access. Apply the update-only bypass only for actual App5279341, except the hand-merge zeomerger exception.
4. Read back exact rule ids, active enforcement, refs/heads/main target, updater bypass exactly App5279341 (except zeomerger), quality bypass exactly[], count0, latest-push false, code-owner requirement, strict checks, exact context/App pairs and merge-only methods. Re-read effective branch rules and the full bypass arrays with the operator's admin route; re-read matorclawson roles and prove no admin.
5. After actual Merger App installation and custody, perform one real merge of a trivial approved PR on gold through the admitted service path. Preserve exact approved head, App identities, receipt, status, ruleset readback and resulting merge SHA. This is the first actual positive bypass/custody proof; the previous scratch422 remains unproven. A hand merge does not establish Merger bypass, and the Merger's own operator-hand-merge exception stays distinct.
6. If a stage fails, stop, keep the exact snapshot and remaining repositories, and report the stage. Do not disable quality, install any-source checks or invent signer identities. Rollback restores only the reviewed prior snapshot through the operator's route.

The JSON distinguishes observed state, desired template and remaining actual service inputs. All earlier packet and raw evidence bytes stay unchanged. This7a folds the Architect's five session rulings into the already delivered v2: latest-push false, no CODEOWNERS gate, zeocore downgrade first, explicit legacy-rule replacement, and actual positive Merger proof on gold. No gold settings changed. The approval notice named earlier short hashes c0b320fa/a0abf109 while RT's delivered v2 hashes are6d7c9094/a3a44ad1; this successor states its full hashes in the courier and asks the Architect to use those exact bytes, without silently equating different packets.
