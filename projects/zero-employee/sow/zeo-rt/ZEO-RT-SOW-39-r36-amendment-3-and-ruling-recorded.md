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
last_head_sow_repo: 0d1e6552
last_head_work_repo: afc0e6ac
issue_first: true
next_three_acts:
  - "ZEO-RT: file the R-36j item 9 finding (each public golden repo's Actions state: default token permission, pull_request_target, pinning, secrets and their users)"
  - "ZEO-RT: zero-employee follow-up PR adding a 'no .github/workflows' test (replacing the two #160 removed); sovereign-agent-private removal PR with its checks replaced the same way"
  - "ZEO-RT: bring the public tuning PRs (zeocreator#13, heist#2, sovereign-agent#106, zeocore#75, now drafts) within R-36a's five conditions after item 9"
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
