---
sow: zeo-rt
rev: aj
n: 36
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-25
supersedes: ai
requested_by: "R-36 amendment 1 §R-36j (evidence/zeo-rt/ZEO-RT-SOW-36/R-36-amendment-1-as-received.txt); operator 2026-09-24 ~22:00Z: 'add the gold mirror and the token watch to your queue, after your items 1 and 2. Start the R-36j findings, now seven, before building any of it'"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 5972c769
last_head_work_repo: 3f2197aa
issue_first: true
next_three_acts:
  - "operator (R-36 rollout step 1): the scratch private repo with both R-36a rulesets, the status and mirror Apps, and a role App plus fork on matorclawson; the live half waits on them"
  - "ZEO-RT: run the seven live tests as prerequisites appear; item 5 is now five tests; if item 4 or 5 fails, stop and report before anything is locked"
  - "ZEO-RT, queue after #159: the gold mirror (R-36k, with who merged each gold PR and a notice for any merge not by the operator), the token watch (hourly, R-36i), then zeo release tag on the fork (R-36l)"
ledger:
  - claim: r36j-read-half
    state: FINDING
    commit: zero-employee@3f2197aa
    check: "read only: GitHub docs, Woodpecker v3.18.1 docs and source, every claim tagged docs/source/community/inferred with its URL (evidence/zeo-rt/ZEO-RT-SOW-36/r36j-read-half.txt). One live read: ruleset 21196807 on private rodriveracom/zero-employee (evidence live-ruleset-21196807.json). Nothing was written to GitHub or Woodpecker"
---

# ZEO-RT-SOW-36: the R-36j findings, read half

R-36j asks for each of seven items to be read or tested live before anything is built. This SOW is the **read half**: what the docs and source say, and the smallest live test for each, with who has to create what first. Every item still needs its live test; none is settled by reading alone. The full text with citations is `evidence/zeo-rt/ZEO-RT-SOW-36/r36j-read-half.txt`.

## One live fact

Rulesets are enforced on `rodriveracom`'s private repos today. Ruleset 21196807 on `zero-employee` is `active`, and #156 could only merge through the operator's bypass. So the docs' condition (rulesets and CODEOWNERS on private repos need GitHub Pro or above) is met. Nothing else was tested live.

## Where each item stands

1. **Fork sync with an App token.** `merge-upstream` takes an installation token with Contents: write on the fork. The docs don't say whether GitHub also checks read access to gold, so this needs a live test. The architect's user credential certainly works. There is also a fallback that needs no gold access for the App: fetch from gold with a reader, then push to the fork with the App.
2. **Cross-fork PR.** A write collaborator may open one (docs). The credential must be a classic token or gh OAuth with `repo`. A fine-grained token can't do it (docs), and neither can a role App (GitHub staff, 2019). Live test: that the gold ruleset doesn't refuse opening the PR.
3. **Woodpecker on the fork.** Activation needs admin on the fork only. Nothing in v3.18.1 checks for forks or upstream (source). Statuses land on the fork. Live test: webhooks, including after a sync.
4. **The status App.** A ruleset can pin a required check to one App (`integration_id`), and only Apps create check runs (docs). ZEO-RT proposes a pinned check run. Live tests: posting on a fork PR's head in gold; whether a pinned commit status is accepted; and that a status forged with `matorclawson`'s token is refused. The forgery test matters because Woodpecker's `repo` token can post statuses on gold while `matorclawson` is a write collaborator.
5. **The lock.** A write collaborator is refused push, tag create, delete and force-push (docs). "All branches and all tags" takes two rulesets, one per target. CODEOWNERS needs a `* @rodriveracom` line, because a file no line matches has no owner. Live tests: the refusals for starting and re-running a workflow with Actions off, and that `matorclawson`'s approval doesn't satisfy the code-owner review.
6. **The status App's source.** Woodpecker's API: `GET /api/repos/lookup/{full_name}`, then `GET /api/repos/{id}/pipelines?branch=main&event=push&status=success`. There is no commit filter, so the App matches the commit itself and checks every workflow's state. The fork's owner controls its pipeline config, so the App should also compare the pipeline's config with gold's. The planted-status shapes for the test are in the evidence.
7. **The gold mirror.** The planned read-only App can clone and read rulesets, branch rules, collaborators, issues, PRs and every comment (docs). It can't read Actions settings or classic branch protection without Administration read. It can't read bypass actors, ruleset history or merge-method settings without write. Per R-36j, ZEO-RT records that the operator exports those himself after each change, unless the elders add Administration read.

## A design point for the elders (R-36a)

A ruleset that blocks updates on `main`, with only the admin role as bypass, turns every merge into gold into an **admin bypass merge**. On GitHub, a bypass skips the other rules too: the required check and the code-owner review. They would then bind only by the operator's own care. This comes from GitHub community threads, not the docs, and needs a live test (item 5).

If it holds, a shape to consider:
- block create, delete and force-push on every ref;
- leave "update" on `main` to the pull-request rule, with its required check and code-owner review, and no bypass;
- the write collaborator (`matorclawson`) is still refused a direct push, because the pull-request rule requires a PR;
- only the operator can merge, because the code-owner review needs his approval.

The elders rule; ZEO-RT only reports.

## Prerequisites for the live half

**Operator** (R-36 rollout step 1, plus a scratch repo):
- a scratch private repo on `rodriveracom`, with `matorclawson` as a collaborator;
- the two rulesets, CODEOWNERS and Actions turned off on that scratch repo, not on gold;
- the status-only App and the read-only mirror App, with their keys on matormini.

**The `matorclawson` account holder:**
- a role App for the fork tests (Contents write, Pull requests write, Metadata read);
- the fork of the scratch repo;
- Woodpecker login as `matorclawson` and activation of the fork.

If creating the App needs a web session on `matorclawson`, that session is the operator's.

## Update, 2026-09-25 02:40Z: amendment 2 answers this SOW

R-36 amendment 2 (`evidence/zeo-rt/ZEO-RT-SOW-36/R-36-amendment-2-as-received.txt`, sha256 `3a9b7f9e…`) replaces amendment 1 in full. It answers both questions:

- **The lock is ZEO-RT's shape** (R-36a). One ruleset blocks every other branch and every tag, with the operator as the only bypass. `main` has the pull-request rule with no bypass for anyone. The operator's code-owner review and the green check bind every merge. Stale approvals are dismissed, and approval of the latest push is required.
  - The price: the architect could press merge on a batch the operator already approved. That is ruled out by rule and caught by the gold mirror.
- **Release tags** (R-36l). No automated identity tags gold. `zeo release tag` tags the fork, on the commit gold merged, after checking it is on gold's `main`. v0.13.0 is held until zero-employee's fork exists; `cmd/zeo/VERSION` and the deploy records identify it until then.
- **R-36j item 5 is now five live tests** on the scratch repo:
  1. the architect is refused a push to `main`, any other branch write, a tag, and a workflow;
  2. it cannot merge a PR that is unapproved or whose approval a push dismissed;
  3. its approval does not satisfy the code-owner review;
  4. the operator cannot merge on a red or missing check, and is offered no bypass;
  5. the operator's merge of an approved, green PR is a normal merge.

  **If test 4 or 5 fails, ZEO-RT stops and reports before anything is locked.** The elders then re-rule R-36a.
- **The gold mirror also records who merged each gold PR** (R-36a, R-36k item 7). A merge by anyone but the operator, or by auto-merge he enabled, is a defect that sends the one-sentence notice.
- **ZEO-RT's stopping of its merge jobs** is recorded as done under R-36f.
