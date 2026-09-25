---
sow: zeo-rt
rev: am
n: 39
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: al
requested_by: "operator 2026-09-25 ~10:50Z: 'R-36 amendment 3 and the elders' ruling on SOW-36, SOW-37 and SOW-38 are issued; please record both' (#729 comments 5831138042 and 5831144261)"
status: PROGRESS
done_when: "the R-36j item 9 finding is filed; the private held repos carry 'no workflow files exist' tests (zero-employee follow-up, sovereign-agent-private); the public tuning PRs meet R-36a's five conditions"
restaufwand: "item 9 finding about 1 h; two private PRs about 2 h; tuning PRs about 2 h; the operator's merges (auto-merge)"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-token-watch-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 411de2dd
last_head_work_repo: b94d8434
issue_first: true
next_three_acts:
  - "operator: merge (auto-merge) zero-employee#162, sovereign-agent-private#4, the private removals zeonewsroom#9 and org-profrodai#136 (drop its required check zeo first), and the 10 public tuning PRs (SOW-40)"
  - "ZEO-RT: confirm #161 (token watch) deployed and its first token_watch phase; re-pin deploy-watch"
  - "operator (rollout step 1): hardware key, the Apps, the scratch private repo; then the live R-36j findings"
ledger:
  - claim: rulings-recorded
    state: FINDING
    commit: zero-employee@afc0e6ac
    check: "verbatim copies with sha256 in evidence: R-36-amendment-3-as-received.txt (2bed3edb…), elders-ruling-sow36-37-38-as-received.txt (dd48f626…)"
---

# ZEO-RT-SOW-39: R-36 amendment 3 and the elders' ruling on SOW-36, 37 and 38, recorded

Both texts are kept verbatim in evidence. What they settle for ZEO-RT, and what ZEO-RT has done since:

## What is settled

- **Actions by visibility** (R-36a).
  - **Private gold:** Actions off and no workflow files. A test or trust check that reads workflow files is **replaced** by a test that `.github/workflows` does not exist, in the same PR, and named there.
  - **Public gold keeps Actions under five conditions:**
    1. a read-only default token;
    2. no `pull_request_target`, or any trigger that runs PR code with secrets;
    3. every action pinned to a full SHA;
    4. timeouts, and concurrency where runs pile up;
    5. secrets only where needed, never in PR runs, and fork-run approval kept on.
- **SOW-36 A–E approved,** with two additions:
  - `mator-steward` also gets Workflows, minted only for public forks;
  - the second repo moved has the other visibility from `zeonewsroom`, which is private, so the second is a public repo.
- **The architect may carry the `workflow` scope** for syncing and batching public-fork workflow changes. R-36j item 8 tests whether it is needed; if it isn't, it isn't granted.
- **R-36j now has nine items:** 8, workflow changes through a fork; 9, public gold's Actions settings. Nothing is built before its finding.
- **Scope:**
  - RasaHQ's repos are not the operator's, so they are not golden repos, and nothing touches them.
  - DuckTyper stays untouched (R-9).
- **#160 was an early merge, not break-glass.** Break-glass covers a check that cannot run; #160's was running. From now on the operator uses auto-merge. SOW-37's earlier wording ("recorded as break-glass") is corrected by this.
- **SOW-38, the token watch (#161): approved as built.**

## Done at once

- **Closed** the five open DuckTyper PRs, each with the reason: demo-repository#1, quackresearch#2, ducktyper-assets#5, org-ducktyper-ai#24 and tldw#2. Branches are left in place.
  - tldw#2 fixed two real exposures on a public repo: any commenter can start a run holding the Claude token, and a branch-name script injection. **DuckTyper's steward should take them up**; ZEO-RT does not.
- **Marked as drafts** the four public tuning PRs (zeocreator#13, heist#2, sovereign-agent#106, zeocore#75), until the item 9 finding is filed and they meet all five conditions.
- **No RasaHQ PR was ever opened.**

## The four held repos

| Repo | Visibility | What happens |
|---|---|---|
| zero-employee | private | #160 removed the two workflow-reading tests before this ruling. A follow-up PR adds the "no `.github/workflows`" test in their place. |
| sovereign-agent-private | private | Removal PR, with its `doctor.py` workflow checks replaced by a "no workflow files" check. |
| zeocore | public | Keeps its workflows and tests; tuned after item 9. |
| profrodai-resources | public | Keeps its workflows and trust check; tuned after item 9. |

## Update, 11:15Z: the held repos, done

- **zero-employee#162** puts two guards (`TestPrivateGoldCarriesNoWorkflowFiles`, `TestPrivateGoldCarriesNoProducerWorkflow`) in place of the two tests #160 removed.
  - Each passes on the tree and fails once a workflow file is added.
  - zeoci PASSED: request `52edcfea…`, log `7d9b0e5f…`, `make verify` GREEN. Retired and published.
- **sovereign-agent-private#4** removes its workflows. `doctor.py`'s check that they existed becomes a FAIL-if-any-exists guard. ZEO-RT did not run it; the operator reviews it.
- **zeocore and profrodai-resources** are public: they keep their workflows and tests, and are tuned under SOW-40.
- **#161** (the token watch) was merged by the operator and is self-deploying.

## Update, 12:55Z: #162 was also merged early

- **What happened:** #162 merged at 11:21:38Z. Its Woodpecker run finished at 11:22:22Z, and its `ci/zeo/runtime` check run is still `in_progress`. As with #160, the controller will not self-deploy it (`check_not_green_on_exact_head`). It is harmless: zeoci PASSED on the exact head, and the change is tests only. The next deployable merge carries it.
- **How GitHub allowed it:**
  - Ruleset 21196807 requires `ci/zeo/runtime` from the checks App (integration 4796237). Read as `matorclawson`, it shows `bypass_actors: null` and `current_user_can_bypass: never`.
  - GitHub shows the bypass list only to admins, and #156 already proved the operator has a bypass on this repo. The early merges most likely used the "merge without waiting for requirements" option.
  - That is today's interim ruleset, not the R-36a lock. The lock gives `main` no bypass for anyone, and R-36j item 5 test 4 proves it on the scratch repo. This is not a test failure.
- **Going forward:** "Enable auto-merge" waits for the check, as the elders asked. The bypass option does not wait.
