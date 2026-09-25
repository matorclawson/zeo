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
last_head_sow_repo: 9cd649ae
last_head_work_repo: 3f2197aa
issue_first: true
next_three_acts:
  - "elders: rule on the four proposals below (runbook, Apps, first repo, ZEO-LEDGER on the records fork) and on the workflow-files point"
  - "operator (rollout step 1): the Apps as proposed, and the scratch repo; the live half of R-36j waits on them"
  - "ZEO-RT: the live R-36j tests as prerequisites appear; build nothing before its finding is filed"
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

## Update, 02:55Z: amendment 2 read in full, and what ZEO-RT owes under it

The operator asked ZEO-RT to read the elders' text in #729 closely. The earlier update covered only the two answers. This is the rest, as it binds ZEO-RT.

**Rules ZEO-RT had not yet recorded:**
- **Break-glass under the lock** (R-36a). When the check cannot run, the operator may edit the default-branch ruleset for one merge, only for a PR zeoci passed, and restores it at once. The SOW records the edit, the PR and the reason. Once a repo is locked, this replaces SOW-34's break-glass by bypass.
- **The branch must be up to date** before merge (R-36a). That was already the case on `zero-employee` (ruleset 21196807).
- **The architect's credential is for sync and batch commands only, and they contain no merge** (R-36a, R-36b). It is never in a pane.
  - **ZEO-RT's own session is that exposure today.** It acts as `matorclawson` (`gh api user`: `matorclawson`; #159 was opened by it).
  - Until the master seat and ZEO-RT move to role Apps (rollout step 3), ZEO-RT uses it only to push PR branches, open PRs, read, and post in #729. It never merges, tags, deletes or changes settings, and ZEO-RT asks that its own pane move right after master's.
- **After every gold merge, gold's `main` comes back into the fork's `main`** as a real merge, never a reset (R-36f). That includes the operator's own and break-glass merges.
- **The status App posts green only when Woodpecker's API has a passing pipeline for that exact commit on the fork's `main`** (R-36i). It never posts because of a status on the fork. A batch that changes CI configuration says so at the top.
- **The gold mirror** (R-36k) is copied daily and after every batch merge. It goes into a directory owned by a dedicated local user, outside every sandbox. A second copy goes off matormini; the operator names where. A restore is tested at go-live and quarterly. It records who merged each gold PR (R-36a).
- **Fork mirrors** (R-36b) are refreshed after every merge into a fork's `main` and at least daily.

**What the ruling leaves to the steward, which ZEO-RT will propose here before building:**
1. the rollout runbook, one step at a time, each with a check and a revert;
2. the Apps' names and exact permissions;
3. the first golden repo to move (low-traffic, not the runtime's own) and the order after it;
4. how ZEO-LEDGER's integration maps onto merging in the records fork and batching into gold (R-36e).

**What the operator names or decides:** where the gold mirror's second copy lives, the records batch cadence, and GitHub Releases on public repos.

## Proposals, 03:20Z (the operator's direction of 2026-09-25)

The operator directed:
- ZEO-RT's pane moves in **rollout step 3, together with master's**. Step 3 covers every pane that carries `matorclawson`'s token.
- Until then, ZEO-RT's stated limits are **binding interim conditions**. `matorclawson` is used only to push PR branches, open PRs, read and post. It never merges, tags, deletes or changes settings. Any other use is a defect ZEO-RT reports itself.
- ZEO-RT proposes the runbook, the Apps, the first repo, and ZEO-LEDGER's place on the records fork. Nothing is built before its finding is filed.

The evidence is the survey of the operator's golden repos (`golden-repo-survey-20260925.txt`; a count of 100 means 100 or more).

### A. A finding the proposals depend on: workflow files on gold

`zero-employee` has 9 files in `.github/workflows` and `org-zeroemployeeorg` has 3. Their Actions runs stopped on 2026-09-19.

- **The problem.** GitHub refuses a push that changes `.github/workflows` from an OAuth or classic token without the `workflow` scope, and R-36b forbids that scope on the architect's credential. So a fork sync that carries a workflow-file change is expected to fail. This is inferred, and R-36j item 1's live test will include such a commit.
- **Proposal.** Before a repo is forked (step 4), a stream's PR removes its `.github/workflows` files. That PR goes through today's path and the operator merges it; the lock turns Actions off anyway. The fork then starts without workflow files, and no role or architect ever needs `workflow`. No new human act: it is an ordinary PR.

### B. The Apps (names and permissions)

For every App below: private, webhooks off. No Administration, no commit-status or checks write, no Actions, no Workflows, no Pull requests. There are no pull requests inside a fork (R-36e); batches are the architect's. Every token is minted per request for one fork and the permissions that work needs (R-36c). GitHub App names are global, so a suffix may be needed if a name is taken.

| App | Owner | Installed on | Permissions | Used by |
|---|---|---|---|---|
| `mator-master` | matorclawson | matorclawson (forks) | Contents: write; Metadata: read; Commit statuses: read; Checks: read | master seat |
| `mator-principal` | matorclawson | forks | same | principal seats (for example the codex streams) |
| `mator-steward` | matorclawson | forks | same | steward seats, **including ZEO-RT** |
| `mator-sparring` | matorclawson | forks | same, minted for records forks only | sparring |
| `mator-ledger` | matorclawson | forks | same, minted for records forks only | the integrator (ZEO-LEDGER) |
| `rodriveracom-gold-status` | rodriveracom | golden repos only | Commit statuses: write; Checks: write; Contents: read; Metadata: read | the runtime's status poster (key on matormini) |
| `rodriveracom-gold-mirror` | rodriveracom | golden repos only | Contents: read; Metadata: read; Issues: read; Pull requests: read | the gold mirror job (key on its device) |

- **ZEO-RT's App is `mator-steward`.** R-36 gives the runtime's work to "the steward (zeo runtime)", and the operator gave ZEO-RT the steward's R-36j findings. ZEO-RT's branches are named `principal/*` today; under the App they become `steward/*`. If the elders would rather keep role equal to branch prefix, `mator-principal` works with the same permissions.
- **The architect's credential is not an App.** It is `matorclawson`'s classic token or gh OAuth login, `repo` scope only. It lives in matormini's Keychain and is used only by `zeo gold sync` and `zeo gold batch`.
- **Fork mirrors (R-36b)** read through the managing seat's App, minted with Contents read only.

### C. The first golden repo: `rodriveracom/zeonewsroom`

- **It is low traffic:** 22 commits and 8 PRs in 30 days, last push 2026-09-18.
- **It is not the runtime's own,** and it isn't DuckTyper's (R-9).
- **It exercises every step.** It has a real gate (`make verify`, run locally today; its Actions workflow is `workflow_dispatch` only). Step 5 therefore really moves a gate onto Woodpecker on the fork, which a repo with no CI (`zeoapp`, `zeo-site`) would not prove.
- **It has one live ruleset** (`main`, 23672860). Its writers are the codex streams (`codex/*` branches, as matorclawson).
- **What step 5 needs there:**
  - a Woodpecker pipeline on the fork (`uv sync --frozen`, then `make verify`, in a pinned image);
  - the required check pointed at the status App.
  The pipeline arrives in the first batch, which says so at the top (R-36i).
- **Proposed order after it:**
  1. `zeoapp` and `zeo-site` (quiet);
  2. `zeoconnect` and `zeobroadcastingstudio`;
  3. `org-zeroemployeeorg`;
  4. `zero-employee` last (the runtime's own).
  DuckTyper waits for R-9. `org-profrodai` and `org-rasahq` belong to other orgs, and the operator orders them.

### D. ZEO-LEDGER on the records fork (R-36e, R-35a)

The records flow once `org-zeroemployeeorg` is moved:

1. **A stream pushes** `records/<stream>` to `matorclawson/org-zeroemployeeorg`, through its role App minted for that fork. The pre-push governance gate still runs first.
2. **Woodpecker on the fork** runs the governance pipeline (v7) on each push and on `main`.
3. **ZEO-LEDGER merges** each `records/<stream>` into the fork's `main` through `mator-ledger`, once its governance pipeline is green. It is the only merger of that fork. This replaces today's integration PR into gold: the same build (tree digest, generated `STATE.md`) lands on the fork's `main` instead.
4. **The architect's `zeo gold batch`** opens one daily batch PR, from the fork's `main` into gold's `main`. It lists the SOWs covered, the diffstat, and any CI change at the top.
5. **The status App** posts `ci/zeo/org` on the batch head, only from Woodpecker's record of a passing fork-`main` pipeline at that exact commit.
6. **The operator** approves and merges, by hand or with auto-merge.
7. **`zeo gold sync`** merges gold's `main` back into the fork's `main`. The fork mirror and the gold mirror refresh. The gold mirror records who merged.

A stream never merges into the fork's `main`, and ZEO-LEDGER never opens a PR into gold.

### E. The rollout runbook

Every step has an owner, a check and a revert. A step starts only when the previous step's check is green. "Revert" never deletes: things are archived, or unlinked.

**Once, for the org**

| # | Step | Owner | Check | Revert |
|---|---|---|---|---|
| 1a | Hardware key on `rodriveracom`; recovery codes offline | operator | the operator confirms; ZEO-RT records it | n/a |
| 1b | Create the five `mator-*` Apps on matorclawson and the two `rodriveracom-gold-*` Apps, as table B; generate each key on its device | operator | ZEO-RT reads each App's permissions through the API (`GET /app` with the App's own JWT, run by the runtime) and compares them with table B | suspend the App's installation |
| 1c | A scratch private repo on `rodriveracom`, with matorclawson as collaborator and both R-36a rulesets | operator | R-36j item 5's five tests | remove the rulesets; archive the repo |
| 2 | File the R-36j findings (live); then ship token minting, routing, and fork and gold mirroring | ZEO-RT | each finding filed; each build gated by zeoci and merged by the operator | self-deploy rollback to the previous release |
| 3 | Every pane carrying matorclawson's token (master's and ZEO-RT's) switches to its role App | ZEO-RT (launchers); operator (removes `~/.config/gh-master` from pane launchers, archived, not deleted) | `zeo stream up` refuses any pane whose GitHub identity is matorclawson (R-35c as amended); a probe shows `<app>[bot]` | restore the archived launcher config |

**Per golden repo, starting with `zeonewsroom`**

| # | Step | Owner | Check | Revert |
|---|---|---|---|---|
| 4a | Remove `.github/workflows` from gold by an ordinary PR (finding A) | a stream PR; operator merges | gold's `main` has no `.github/workflows` | revert PR |
| 4b | Fork to matorclawson; mirror the fork and gold; test a restore | architect (fork); runtime (mirrors) | the fork's `main` equals gold's; a restore into a scratch path matches bit for bit | the fork is left unused (retiring it is the operator's act) |
| 5 | Link Woodpecker to the fork; add the pipeline; point gold's required check at the status App | ZEO-RT; operator (ruleset edit) | a fork pipeline passes; the status App posts on a probe batch; a planted fork status is ignored (R-36j item 6) | point the ruleset back at the old check; unlink the fork in Woodpecker |
| 6 | Move every stream writing to this repo onto the fork; one full cycle: branch → fork `main` → batch → the operator's merge → sync back | ZEO-RT; the streams | the cycle completes; the mirror records the operator as merger | streams point back at gold (the lock isn't on yet) |
| 7 | Lock gold: both rulesets, Actions off, secrets cleared, wiki and projects off | operator | R-36j item 5's five tests, re-run on the real repo | edit the rulesets back (break-glass path, recorded) |

**Once every repo is moved**

| # | Step | Owner | Check | Revert |
|---|---|---|---|---|
| 8 | Remove every remaining admin, maintain and org grant of matorclawson (never its collaborator seat on private gold); reissue its credential with `repo` scope only | operator | ZEO-RT's API survey shows collaborator (write) only, and `X-OAuth-Scopes: repo` | n/a (grants re-added only by a ruling) |
| 9 | Inbox and intake live; old issue threads locked | ZEO-RT; operator (locks) | `zeo intake add` round trip; the threads show as locked | unlock |
| 10 | Retire the per-seat accounts once no seat uses them | operator | no pane or job resolves to them | n/a |
