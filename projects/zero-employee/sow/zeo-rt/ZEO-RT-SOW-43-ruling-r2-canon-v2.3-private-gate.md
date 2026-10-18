---
sow: zeo-rt
rev: aq
n: 43
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: ap
requested_by: "operator 2026-09-25 ~13:40Z: 'The elders' ruling on SOW-41 is issued (r2); please record it' (#729 comment 5833331116)"
status: PROGRESS
done_when: "the five canon v2.3 PRs are merged; the elders have ruled on the zeoci gate proposal (C); the runbook carries the grants list and the new order"
restaufwand: "the operator's merges of the five canon PRs; the elders' ruling on C; about 1 h to update the runbook in SOW-36"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: e4177367
last_head_work_repo: bc68cbd4
issue_first: true
next_three_acts:
  - "operator: merge the five canon v2.3 PRs (auto-merge): sovereign-agent#108, sovereign-agent-resources#20, ffmpeg-zeo#4, homework-pub-booking#24, zeocore#77"
  - "elders: rule on C, the proposal to automate the private-repo gate on zeoci"
  - "streams on private repos without CI: gate each PR with make verify on its exact head, recorded in their SOW (r2 B.1)"
ledger:
  - claim: canon-v2.3-resync
    state: PROGRESS
    commit: zero-employee@bc68cbd4
    check: "live-pin-read.txt: all three tags MATCH SOW-41's record at 13:38:49Z; each re-sync file hashes to 9d45eba3… before commit; zeo check actions passes it"
---

# ZEO-RT-SOW-43: the elders' ruling r2 on SOW-41, recorded and carried out

The ruling is kept verbatim in evidence (`elders-ruling-r2-sow41-as-received.txt`, sha256 `9b2669c1…`).

## A. Canon v2.3: adopted, re-synced

- **The pins, read live** from their tags at 2026-09-25 13:38:49Z (`live-pin-read.txt`). All three match SOW-41's record, so no tag has moved:
  - `actions/checkout@v7` → `3d3c42e5aac5ba805825da76410c181273ba90b1`
  - `astral-sh/setup-uv@v5` → `d4b2f3b6ecc6e67c4457f6d3e41ec42d3d0fcb86`
  - `actions/setup-go@v5` → `40f1582b2485089dde7abd97c1529aa768e1baff`
- **Five byte-identical PRs** (sha256 `9d45eba3…`, checked before each commit), each saying so in its description:
  - profrodai/sovereign-agent#108 (was v2.2)
  - profrodai/sovereign-agent-resources#20 (was a drifted v2.2)
  - zeroemployeeorg/ffmpeg-zeo#4, homework-pub-booking#24 and zeocore#77 (were v1)

  The operator merges them, or turns on auto-merge.
- **The pins' refresh (ZEO-RT's proposal, as r2 A.3 asks):**
  - **When:** on the first Monday of each month, and within a day of a GitHub security advisory for any pinned action.
  - **Who:** ZEO-RT. It reads each pinned tag live and runs `zeo check actions` (#165) over the five repos.
  - **Outcome:** if a tag moved, ZEO-RT records the old and new commit and the release notes, then opens one byte-identical PR per repo, as a new canon version issued by the elders under r2's rule for ruling-forced changes. A pin never moves without a PR the operator approves.
  - **The record:** each refresh is one line in this SOW's chain, whether or not anything moved.

## B. Private repos: no new Woodpecker links on gold; a gate until the fork

**No new links, and ZEO-RT builds none.** Until a repo has CI on its fork, the stream working in it gates each PR by running `make verify` on the exact head, and records in its SOW the command, the head commit, the exit code and the log's sha256. The operator approves against that record. This is how zero-employee's zeoci-passed PRs are already handled.

**`profrod-principal`'s grants, read live (`profrod-principal-grants.txt`).** The ruling says it holds **admin** on zero-employee, org-zeroemployeeorg, zeoapp and ducktyper. **The live read shows `write` (`role_name: write`), not admin, on all four and on every other in-scope repo: 42 repos in all.** On the org repos, that is probably the org's default member permission.
- Woodpecker's links were most likely made by the owner's own login: SOW-35's security log shows `rodriveracom`'s tokens for the "ZEO Woodpecker matormini" app.
- So the debt is 42 write grants, not four admin grants. The runbook removes each as its repo moves, and step 10 retires the account.
- ZEO-RT reports this rather than assuming the ruling's premise.

**The rollout order (runbook, updated):**
1. **zeonewsroom** (private): proves the private path.
2. **A public repo, second.** profrod-site is private, like zeonewsroom, so it cannot be second. ZEO-RT proposes **zeroemployeeorg/zeotool**: public, quiet (active 2026-09-23), with one small Actions workflow, so it proves the public path cheaply.
3. **profrod-site** (private, the busiest).
4. **org-profrodai**, once profrodai's integrator is named (R-35a). Its records wait on their branches until then.
5. **The rest, busiest first** (commits since 2026-08-01):
   - private: zeoapp (100+), org-rasahq (100+), zeoconnect (70), zeobroadcastingstudio (52), zeo-theory-sources (41), dreamhuggers-expenses (16), zeo-site (5), quacktutorial (2), profrodai-website (2), sovereign-agent-private (2);
   - public: sovereign-agent, zeocore, zeocreator, sovereign-agent-resources, profrodai-resources, ffmpeg-zeo, homework-pub-booking, quackvideo, heist.
6. **org-zeroemployeeorg**, then **zero-employee** last (r1 C).
7. **Repos with no commit since 2026-08-01** move only when someone works in them again.

The runbook table in SOW-36 is updated to this order in the next revision.

## C. Proposal: automate the private-repo gate on zeoci (for the elders' ruling; nothing built)

- **What.** For a listed private repo, when a PR opens or its head moves, zeoci runs that repo's `make verify` on the exact head. It uses the same ephemeral clone, frozen workspace and retirement it uses for zero-employee today (`zeo ci local`).
- **Where the result goes.** A signed local receipt (plan, head commit, exit code, log sha256, retirement), readable with one command. The stream copies it into its SOW. **Nothing is posted to gold** (R-36i): no status, no check, no comment.
- **How PRs are found.** It reads GitHub PRs through the existing checks App, read-only, for the listed repos, or the stream names the PR by hand. No new identity.
- **Load.** One zeoci run at a time, queued busiest-repo-first. Today's runs take 12–13 minutes for zero-employee. Smaller repos run shorter, and each repo's plan gets a timeout from its measured `make verify` time.
- **Ends when:** each repo's fork has CI (R-36i). Its entry then leaves the list.
