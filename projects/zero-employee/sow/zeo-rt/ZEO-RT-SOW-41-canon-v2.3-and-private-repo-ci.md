---
sow: zeo-rt
rev: ao
n: 41
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: an
requested_by: "operator 2026-09-25: 'the priority is on making pomar robust and on serving private repos that can't be served anymore with github actions'; 'go and continue and don't stop'; SOW-40 (zeo.yml waits for the canon, org #276)"
status: RULING-REQUESTED
done_when: "the elders have ruled A (canon v2.3: adopted, and who issues it) and B (interim Woodpecker on gold for the busiest private repos, or wait for forks), and ZEO-RT has carried out what they ruled"
restaufwand: "the elders' ruling; then about 2 h for the five canon re-sync PRs and, if (ii), about 2 h per linked repo"
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 4f0e0d26
last_head_work_repo: 48d5541e
issue_first: true
next_three_acts:
  - "elders: adopt zeo.yml canon v2.3 (A), or name who issues it; ZEO-RT then opens the five byte-identical re-sync PRs"
  - "elders and operator: rule (B), whether the busiest private repos may be linked to Woodpecker on gold as an interim, or wait for their fork under the runbook"
  - "ZEO-RT: nothing built until ruled; the live R-36j items still wait on rollout step 1"
ledger:
  - claim: canon-v2.3-proposal
    state: FINDING
    commit: zero-employee@48d5541e
    check: "v2.2 bytes read from profrodai/sovereign-agent (sha256 f9bc8eb9…); v2.3 proposed (sha256 9d45eba3…), diff in evidence; SHAs resolved from each tag via the GitHub API on 2026-09-25"
  - claim: private-repo-ci-inventory
    state: FINDING
    commit: zero-employee@48d5541e
    check: "read only: 32 in-scope private repos (the operator's scope) with gate, activity and required checks (private-repo-ci-survey.tsv.txt); Woodpecker's active repos through the runtime's client (woodpecker-active-repos.txt)"
---

# ZEO-RT-SOW-41: zeo.yml canon v2.3, and the private repos that have no CI

## A. A proposed canon zeo.yml v2.3

Canon v2.2 (org #276, adopted byte-identical) already has timeouts and concurrency. Against R-36a's five conditions, it fails only two:
- **1:** no top-level `permissions`;
- **3:** `actions/checkout@v7`, `astral-sh/setup-uv@v5` and `actions/setup-go@v5` are on tags.

The proposed v2.3 changes exactly that: a top-level `permissions: contents: read`, and the three actions pinned to the SHAs their tags point to today (checkout `3d3c42e5…`, setup-uv `d4b2f3b6…`, setup-go `40f1582b…`). The header line reads v2.3. Nothing else changes: job names `zeo` and `zeo-certify` (required checks), steps, the pinned `zero-employee==0.12.0`, timeouts and concurrency.

- The full diff is in evidence, and the file parses.
- **Who uses it:** v2.2 in sovereign-agent; a drifted v2.2 in sovereign-agent-resources; the older v1 in ffmpeg-zeo, homework-pub-booking and zeocore. All five would re-sync to v2.3.
- **The canon is not ZEO-RT's to issue.** v2 was issued fleet-wide by zero-employee's Sparring in org #170/#276. ZEO-RT asks the elders to adopt v2.3, or to name who issues it. After that, ZEO-RT opens the five re-sync PRs.

## B. The private repos that lost GitHub Actions and have no CI now

**The survey:** 32 private repos in the operator's scope. The 21 with no commit since 2026-08-01 need nothing now.

**Woodpecker serves only four repos:** zero-employee (2), org-zeroemployeeorg (3), zeoapp (20) and ducktyper (21). Its API token belongs to `profrod-principal`, a per-seat account that R-36d retires.

**Active private repos with a declared gate and no CI:**

| Repo | Commits since 08-01 | Gate | Required check |
|---|---|---|---|
| rodriveracom/profrod-site | 100+ | make verify | none |
| rodriveracom/org-profrodai | 100+ | zeo corpus | `zeo` (Actions, being removed by #136) |
| rodriveracom/org-rasahq | 100+ | zeo corpus | none |
| rodriveracom/zeoconnect | 70 | make verify | none |
| rodriveracom/zeobroadcastingstudio | 52 | make verify | none |
| profrodai/zeo-theory-sources | 41 | make verify | n/a (org plan: no rulesets on private repos) |
| rodriveracom/zeonewsroom | 24 | make verify | none |
| rodriveracom/zeo-site | 5 | make verify | none |
| profrodai/profrodai-website | 2 | make verify | n/a |
| rodriveracom/quacktutorial | 2 | make verify | none |
| zeroemployeeorg/sovereign-agent-private | 2 | make verify | n/a |
| rodriveracom/dreamhuggers-expenses | 16 | pyproject only (no gate declared) | none |

Their gates run only seat-side today, so nothing independent checks a merge.

**The constraint.** R-36i links CI to the forks, not to gold, and the runbook moves repos one at a time, starting with zeonewsroom. Hardware is one org worker, and the operator's priority is Pomar and exactly these repos.

**The question for the elders and the operator:**
- **(i)** Wait for each repo's fork under the runbook. That is clean, but profrod-site, org-profrodai, zeoconnect and zeobroadcastingstudio stay unchecked for weeks.
- **(ii)** As an interim, link the four busiest to the existing Woodpecker on gold now, the way zero-employee and org-zeroemployeeorg run today, and move each to its fork when its turn comes. The cost is more org-worker load (each `make verify` runs minutes, one at a time) and one more activation per repo under a per-seat account.

ZEO-RT recommends **(ii) for profrod-site and org-profrodai only**, the two busiest, sized against the org worker's queue, with the rest waiting for their forks. Nothing is built until this is ruled.
