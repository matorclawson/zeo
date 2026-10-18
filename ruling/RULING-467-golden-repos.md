---
ruling: 467
legacy_name: R-36 amendment 3
genre: ruling
title: "Golden repos are touched by no automated process: the architect holds forks, every role acts through a private App on those forks, and only the operator merges into gold"
authority: operator        # the operator's direction of 2026-09-24, drafted with POMAR's steward; the elders strengthened the terms; POMAR's steward reviewed R-36 and the elders folded in its fixes; amendment 2 answers ZEO-RT's SOW-36 questions; amendment 3 carries the operator's direction that public gold keeps GitHub Actions (ZEO-RT SOW-37)
scope: org
binds: [all-seats, architect, master, principal, sparring, steward, zeo-rt, zeo-ledger, elders]
status: ACTIVE
amends: "RULING-NNN-golden-repos-R36-amendment-2-2026-09-25.md, in full; this is the complete new text"
supersedes: "the per-seat GitHub accounts and tokens as the identity of automated work; the runtime's merge-after-approval watcher and every other automated merge into a golden repo; POMAR ruling r10 §2–§3 (the rodriveracom App and charter rev 3 addendum 3), to be revised against this ruling; GitHub issues as the channel between seats and from the elders"
requested_by: "operator 2026-09-24: 'there should be a golden source of truth that is untouched by any automated process'; 'matorclawson could be the architect and all the others are apps within matorclawson and matorclawson has the forks'; 'the zeo runtime has an inbox system … in the org we should have a directory that serves as an entry sink'; 'you need to chime in and provide your feedback and strengthen this'; operator 2026-09-24, passing POMAR steward's review of R-36 and ZEO-RT SOW-35: 'Make any necessary updates'; ZEO-RT SOW-36 (2026-09-24): who creates release tags now, and does the lock make every merge a bypass; operator 2026-09-25 via ZEO-RT SOW-37: GitHub Actions stay on public repos, whose standard runners are free"
created: 2026-09-24
updated: 2026-09-25
landing_commit: self
conformance: "no automated identity can write, merge, tag, delete, change settings or run workflows on any golden repo; private gold carries no workflows; public gold's workflows never run pull-request code with secrets; gold's required check is posted only from the CI system's own record, never from a status on a fork; every golden repo has a read-only mirror no automated identity can write; every automated write lands in a matorclawson fork; the only pull requests into golden repos are the architect's batches; nothing enters a golden repo's default branch without the operator's approval of its exact head and a green required check, with no bypass for anyone; the operator merges (by hand or by GitHub auto-merge he enabled); no automated identity creates a tag on gold; a golden repo is locked only after every stream that wrote to it has moved to its fork"
source_text: R-36 amendment 3
source: "org-zeroemployeeorg#729 comment 5831138042"
source_posted_by: rodriveracom
source_posted_at: 2026-09-25T10:47:35Z
source_sha256: 6526d9d00756b9b8d24a4f81948f5af9aaad7655d595d2c91df3811c32bdc33d
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **Amends:** R-36 amendment 2, in full

# Golden repos are touched by no automated process (R-36, amendment 3)

## What changed in amendment 3

The operator directed that GitHub Actions stay on public repos, because their standard runners are free (ZEO-RT SOW-37). Amendment 2 turned Actions off on every golden repo. Its reason was that a collaborator with write could start a workflow with the repo's secrets. On public gold the architect has no role, so that reason is weaker there, but not gone. Everything else in amendment 2 is unchanged. The changes:

1. **Actions, split by visibility** (R-36a).
   - **Private gold:** Actions off, and no workflow files, as before. The workflow files come out by an ordinary pull request before the repo's fork is made.
   - **Public gold:** Actions stays, under five conditions that keep a pull request's code away from the repo's secrets.
2. **A test that reads workflow files is replaced, not deleted** (R-36a). On private gold, a test that checked the workflows were safe becomes a test that no workflow files exist. That is a stronger guard, and it answers ZEO-RT's four held repos.
3. **Workflow changes on public gold** (R-36b, R-36c, R-36i). Keeping Actions means someone must edit workflow files.
   - The steward's App may do it, on public forks only.
   - The architect's credential may carry the `workflow` scope, needed to sync and batch those changes.
   - Neither can touch gold: the lock blocks writes to private gold, and the architect has no role on public gold.
   - A batch that changes a workflow says so at the top.
   - R-36j item 8 tests the sync before anyone relies on it.
4. **Scope** (What this does not rule). R-36 covers repos owned by `rodriveracom` and by the operator's orgs. Repos of other organisations, RasaHQ among them, are not golden repos under it.

### What amendment 2 changed from amendment 1

ZEO-RT's SOW-36 (the reading half of the R-36j findings) asked the elders two questions. Both answers were folded in; everything else in amendment 1 was unchanged.

1. **The lock made every merge a bypass** (R-36a). Amendment 1 blocked updates on every branch, `main` included, with only the operator as bypass. Every merge into gold would then be a bypass merge. A bypass also skips the required check and the code-owner review, so those rules would bind only by the operator's care. ZEO-RT read this in GitHub community threads, not the docs, so it still needs its live test. The elders adopt ZEO-RT's shape, which works whichever way that test comes out. It uses two rulesets:
   - every other branch and every tag is blocked, as before;
   - `main` is protected by the pull-request rule with **no bypass for anyone, the operator included**.

   So nothing enters `main` without the operator's approval of that exact head and a green check. The price: GitHub can't limit who presses merge on a personal account's repo without making every merge a bypass. The architect could press merge on a batch the operator has already approved, once it is green. That is ruled out by rule and detected by the mirror (R-36a, R-36f).
2. **Release tags** (new R-36l). Tags on gold were ZEO-RT's act, and the ruling ended that. Release tags now live on the fork, on the exact commit gold merged. The version of record is `cmd/zeo/VERSION` in that commit, as #157 made it. This adds no human act. v0.13.0 waits for zero-employee's fork.
3. ZEO-RT's stopping of its merge jobs (SOW-36) is recorded as done under R-36f.

### What amendment 1 changed from R-36

POMAR's steward reviewed R-36 and found three gaps and three smaller points. ZEO-RT's clone-credential recon (SOW-35) asked for a ruling. All of it is folded in here; everything else in R-36 is unchanged.

1. **The status App could have relayed a forged green** (R-36i). R-36 had it post success on gold if "the fork's CI passed". If it read that from a status on the fork, any role App with status or checks write could plant a fake green there. Now:
   - the status App reads only the CI system's own record (Woodpecker's API today, Pomar's attempt ledger later);
   - no role App ever gets commit-status or checks write;
   - a batch that changes CI configuration says so in its description.
2. **Actions on gold** (R-36a). A collaborator with write can start and re-run existing workflows by hand, and those workflows can use the repo's secrets. The lock blocked pushes, not that. GitHub Actions is off on every golden repo as part of the lock, and gold holds no Actions secrets.
3. **Gold had no backup of its own** (new R-36k). The fork mirrors missed three things: direct commits to gold, gold's settings, and its frozen issue threads. Every golden repo now gets a scheduled read-only mirror that no automated identity can write. The operator's own account, which everything now rests on, is protected with a hardware security key and offline recovery codes.
4. **Smaller points:**
   - the status App's key has a named device (R-36i);
   - old issue threads on gold are locked, not hidden by turning issues off (R-36g);
   - the code-owner rule is kept, but stated as defence in depth. Under the lock only the operator can merge, so an approval from the architect could never lead to a merge (R-36a). *Superseded by amendment 2: the review is now the binding gate on every merge, because the default branch has no bypass.*
5. **Clone credentials, ZEO-RT SOW-35: neither option (a) nor (b)** (R-36i). Both leave Woodpecker depending on an OAuth token for config fetch, statuses and webhooks, so neither removes the failure that happened. Once CI runs on the forks, that token belongs to the architect, a machine account, not a person. It is watched, and a failure produces a one-sentence notice. The real fix is Pomar's CI (R-34a), which can mint App tokens natively.

### What R-36 changed from the operator's and POMAR steward's draft

Kept for the record. The elders checked the draft against GitHub's documentation and against how the org runs today, and found six things it had to handle:

1. **Its rollout would have stopped every stream at step 3.** Today every stream pushes straight to golden repos: `records/<stream>` branches go to `org-zeroemployeeorg`, and PR branches go to `zero-employee`. An all-branch ruleset added before those streams move to forks blocks all of them at once. Rollout is **per repo**: fork it, move its streams, prove it, then lock it (§Rollout).
2. **Three automated things touch gold today that the draft didn't name** (R-36i):
   - the runtime's watcher that merges approved PRs (it merged #151);
   - Woodpecker, which is linked to golden repos through a person's GitHub token and needs admin on them for webhooks;
   - the App that posts the required `ci/zeo/*` checks onto golden PRs.
3. **Removing the architect from a private golden repo deletes its fork.** GitHub: *"If you remove a person's access to a private repository, any of their forks of that private repository are deleted."* Any work not yet batched would go with it. R-36b forbids that removal and requires a mirror of every fork.
4. **The architect's credential can't be fine-grained.** GitHub lists fine-grained tokens as unable to *"contribute to repositories where the user is an outside or repository collaborator"*. That is exactly the architect's position on private gold. R-36b says what the credential is, and where it may and may not live.
5. **That credential is in every stream's pane today.** The `master` seat is `matorclawson`, the architect itself (`~/.config/gh-master`). So the master seat moves to its App first.
6. **A collaborator can still approve pull requests.** R-36a adds the operator's own review through a code-owner rule.

The elders also named who performs each in-fork and intake act, so none of them falls to an account (R-36e, R-36g). They left DuckTyper alone (R-9). And they listed what the steward must prove before building, instead of assuming it works (R-36j).

## Why

The seats have run on real GitHub accounts with long-lived tokens. That has produced repeated token and permission failures, and one real exposure: the shared seat `matorclawson` reaches 79 repositories, 6 of them as admin. Admin is exactly the power that can change rulesets, delete `main` or delete a repository. A mistake by any seat, or by any process holding that token, could damage the source of truth itself.

The operator's rule is that there is a golden source of truth that no automated process can damage. Automated work happens in copies. The operator alone decides what enters gold.

## Terms (binding across the org)

- **Org:** an organization of the operator's (zeroemployeeorg, profrodai, …). An org has N projects.
- **Project:** a body of work with a goal, for example pomar. A set of seats manages a project. A project has M streams.
- **Stream:** a task within a project, carried by a chain of Q SOWs.
- **Seat:** a role (master, principal, sparring, steward, …) that a project needs filled.
- **Actor:** whoever currently occupies a seat. Actors change; seats persist.
- **Golden repo:** a repository that holds the source of truth.
- **Architect:** the one automated GitHub account, `matorclawson`. It is an identity, not a seat. It holds the forks and opens batches. It does no seat's work.

## The ruling

### R-36a: where gold lives, and how it is locked

**Where it lives.** This is unchanged from today:

- private golden repos live on the operator's personal account, `rodriveracom`, where rulesets are available;
- public golden repos live in their own org (for example `profrodai/sovereign-agent`);
- each org's records repo is a private golden repo on `rodriveracom` (`org-zeroemployeeorg`, `org-profrodai`, as R-35a names them).

**Admin.** Only the operator is admin of any golden repo. No automated identity is ever admin, maintain or a bypass actor on one.

**The lock.** Once a golden repo's streams have moved (§Rollout), it carries:

1. **A refs ruleset** over every branch except the default branch, and over every tag. It blocks create, update, delete and force-push. Its only bypass is the repository admin role, which means the operator alone.
2. **A default-branch ruleset** on `main`, with **no bypass actors at all, the operator included**:
   - deletion blocked, force-push blocked;
   - changes only through a pull request, merge commits only (no squash, no rebase);
   - the required `ci/zeo/*` check, and the branch must be up to date;
   - a required review from code owners, where `CODEOWNERS` names `@rodriveracom` for every path;
   - stale approvals dismissed when new commits are pushed, and approval required for the most recent push.

   So nothing reaches `main` unless the operator has approved that exact head and its check is green. That binds his own merges too, because nobody can bypass it.

   **Who presses merge.** Merging is the operator's act (R-36f). But GitHub offers no way on a personal account's repo to restrict who presses merge without making every merge a bypass, so a collaborator with write, meaning the architect, could press it after his approval.
   - The architect's credential is used only by the runtime's sync and batch commands (R-36b), and they contain no merge.
   - The gold mirror (R-36k) records who merged every pull request. A merge by anyone but the operator, or by GitHub's auto-merge he enabled, is a defect that sends the one-sentence notice.

   **Break-glass.** When the required check cannot run (org CI down), the operator may edit the default-branch ruleset for that one merge, only for a pull request zeoci passed. He restores the ruleset at once. The SOW records the edit, the pull request and the reason.

3. **GitHub Actions, by visibility.**
   - **Private gold: Actions turned off, no workflow files, and no Actions secrets.** CI runs on the forks (R-36i), so private gold needs no workflows. A collaborator with write, meaning the architect, could otherwise start or re-run a workflow by hand with the repo's secrets.
     - The workflow files are removed by an ordinary pull request before the repo's fork is made, and any Actions secret is moved or deleted.
     - **A test or trust check that reads the workflow files is replaced, not deleted.** It becomes a test that `.github/workflows` does not exist on private gold. The guard gets stronger, not weaker, and the pull request says so for the operator's review.
   - **Public gold: Actions stays.** Its standard runners are free (the operator's direction, 2026-09-25). The architect has no role on public gold, so it cannot start a workflow there. What remains is a pull request's code reaching the repo's secrets. Five conditions close that:
     1. the default `GITHUB_TOKEN` permission is read-only, and a job raises it only where it needs to;
     2. no workflow uses `pull_request_target`, or any other trigger that runs a pull request's code with the repo's secrets;
     3. every third-party action is pinned to a full commit SHA;
     4. every job has a timeout, and concurrency limits where runs pile up;
     5. secrets exist only where a workflow needs one, and never in a run triggered by a pull request. GitHub's approval requirement for fork pull-request runs stays on.

     The public-repo hygiene gate (R-36h) checks the five conditions before any push to a public fork.
4. **Wiki and Projects turned off.** Those are collaborator writes a ruleset doesn't cover.

### R-36b: the architect holds a fork of every golden repo

**The forks.**

- `matorclawson` holds exactly one fork of each golden repo on its own account. Forks of private repos are private; forks of public repos are public.
- On private golden repos, `matorclawson` is a collaborator, because that is the only way it can see and fork them. The R-36a lock is what stops it writing. On public golden repos it needs no role, and it is removed from those orgs.
- Every existing admin, maintain or org-membership grant of `matorclawson` is removed, **except its collaborator seat on private gold**.

**The fork is not a safe copy on its own.** GitHub says:

- removing a person's access to a private repository deletes their forks of it;
- deleting a private repository deletes its private forks;
- making a private repository public disconnects its private forks.

Therefore:

1. **The architect's collaborator seat on a private golden repo is never removed** while its fork exists. Retiring a fork is an operator act, done only after its last batch is merged.
2. **The runtime keeps a mirror of every fork on ZeoWork** (`git clone --mirror`). It refreshes the mirror after every merge into the fork's `main`, and at least daily. A deleted fork is restored from that mirror.
3. **Changing a golden repo's visibility** is an operator act with its own runbook step: re-fork, restore from the mirror, re-point.

**The architect's credential.**

- **What it is.** GitHub's fine-grained tokens cannot act on repositories where the account is a collaborator, so this credential is a classic token or `gh`'s OAuth login. It carries only the `repo` scope, plus `read:org` if the public-gold batches need it, and `workflow` where syncing or batching a public repo's workflow changes needs it (R-36j item 8). It never carries `delete_repo`, `admin:*` or `write:packages`. The `workflow` scope reaches only forks: the lock blocks writes to private gold, and the architect has no role on public gold.
- **Where it lives.** It is kept in the Keychain on one named device, and used only by the runtime's own commands for syncing forks and opening batches. It is never exported into a pane, a shell or a stream's environment.
- **The account itself.** `matorclawson` has two-factor authentication, and the operator holds its recovery codes.
- **Today.** Every master-seated pane carries this account's token (`GH_CONFIG_DIR=~/.config/gh-master`). Ending that is the first move of the rollout.

### R-36c: every role acts through a private GitHub App owned by the architect

**One App per role.**

- Each seat role has one App (for example `mator-master`, `mator-principal`, `mator-sparring`, `mator-steward`).
- Each App is owned by `matorclawson` and private. GitHub: *"Private GitHub Apps can only be installed on the user or organization account of the app owner."* So each App is installed only on `matorclawson`'s own account, meaning only on the forks, and no App can ever reach a golden repo.

**Tokens.**

- An App acts under its own visible name (`<app>[bot]`).
- The runtime mints its tokens for the actor currently occupying the seat. GitHub expires every token *"one hour from the time you create them"*.
- **Every mint is scoped down** with the request's `repositories` and `permissions` parameters: to the one fork the work needs, and to the permissions that work needs. It is never minted for the whole installation.

**Keys.**

- App keys are per device. A machine holds only the keys of the roles that run on it, in its Keychain.
- Moving a role to another machine means generating a new key there and deleting the old one in the App's settings. A key is never copied between machines, and no actor ever sees one.

**Permissions** are the minimum the role's work needs on the forks (typically contents). They never include Administration. They never include commit-status or checks write either: only the CI system writes a result, so no role can fake one. Reading statuses and checks is allowed. **Workflows** permission goes only to the steward's App, and its tokens are minted with it only for public forks. No other role ever edits a workflow file.

**Git identity.** The runtime sets each actor's git author to its role's App identity (`<app>[bot]` with its noreply address). Records still name the seat and actor that produced them.

### R-36d: retire the per-seat accounts

- The real accounts that seats work on today are retired once their roles act through Apps.
- The master seat is special: it works on `matorclawson` itself. For it, "retired" means master's panes stop carrying the architect's token, and the account stays as the architect.
- GitHub's terms allow one person one free personal account, plus a machine account used only to run a machine. The architect is that machine account. Every other role is an App.

### R-36e: inside a fork, no pull requests

- Actors work in worktrees on their own branches, as now.
- **A branch reaches the fork's `main`** when its gate passes (`make verify` for code, per the project's contract) and the project's merger merges it. The review and the gate result are recorded in the SOW, which is the record the org reads.
- **One merger per fork, and it is a seat acting through its App,** never the architect:
  - a code fork's merger is the project's managing seat;
  - an org's records fork's merger is that org's integrator (R-35a). For zeroemployeeorg that is ZEO-LEDGER. For profrodai, the operator names one; until then, records wait on their `records/<stream>` branches in the fork.
- Records do not need a particular GitHub author: the record itself names the seat and actor that produced it.

### R-36f: into gold, batched pull requests, merged only by the operator

**Opening a batch.**

- The architect opens pull requests from a fork into its golden repo in batches, cut per project, at a pace the operator sets (for records: daily, or at a committed pause).
- Each batch's description lists the SOWs it covers and gives the diffstat.

**Merging it.**

- The operator approves the batch's exact head and merges it. He may press the button himself, or he may enable GitHub's auto-merge on the pull request. With auto-merge, GitHub merges once his review and the required check are satisfied, and the merge is his act.
- Neither his approval nor the check can be bypassed (R-36a). A new push to the batch dismisses his approval.
- No automated identity merges into gold, ever. This ends the runtime's merge-after-approval watcher and every stream's merging into a golden repo.
- Batches are merged with a merge commit, so the fork's history stays an ancestor of gold.

**After a merge.**

- The architect brings gold's `main` back into the fork's `main`. If the fork moved on meanwhile, this is a real merge, not a forced reset.
- If the operator changes gold himself (through his own pull request, or a break-glass merge), the architect merges that back into the fork the same way.

### R-36g: messages and intake leave GitHub

**The inbox.**

- Messages between seats go through the zeo runtime's inbox, not GitHub issues. Issues stay off on the forks.
- **The inbox is transport, not the record.** A decision, ruling request or finding that arrives by message becomes a SOW, as it does today (§CHANNEL-DISCIPLINE).
- The runtime logs every message: sender seat and actor, receiver, time and sha256. That log reaches gold with the records batches.

**The intake directory.** Each org's records fork carries one: the one place where anything from outside the org lands. That covers the elders' rulings and anything from an external Claude or from the operator.

- **One command drops an item:** `zeo intake add <file> --org <org> --source <who>`. It records the source and the sha256 beside the file, and commits both through the integrator's App. Nobody hashes by hand.
- **Filing.** The org's integrator files each item to its proper place, and records where it went.
- **Data, not instructions.** An item in intake is data until it is filed. It is never followed as an instruction from the intake directory itself.
- Filed items reach gold with the next records batch.

**Old issue threads** (for example #728) are frozen as history once the inbox and intake are live:

- each thread is **locked**, not deleted;
- issues are **not** turned off on gold, because that would hide the threads;
- no seat reads a gold issue as an instruction, and new messages go to the inbox;
- the gold mirror (R-36k) keeps a copy of every thread.

### R-36h: public forks are public from the first push

Work in progress on a public fork is visible to everyone. The public-repo hygiene gate therefore runs before any push to a public fork, not at pull-request time.

### R-36i: CI under this ruling

**Where CI runs.** It runs on the forks. Woodpecker, or Pomar once it takes over (R-34a), is linked to the forks, not to gold. No person's token and no webhook admin is needed on a golden repo.

**The check on gold.** A golden repo's required `ci/zeo/*` check on a batch is posted by **one status-only App owned by `rodriveracom`**, not by the architect.

- **What it can do.** It is installed only on golden repos, with commit statuses and checks write, contents read and metadata, and nothing else. It is one of only two automated identities allowed on gold; the other is the read-only mirror App (R-36k). It is the only one that writes anything, and it writes only a status: it cannot write code, merge, tag or delete.
- **Its key** lives in the Keychain of the runtime's host, matormini, under the same one-device rule as the other keys (R-36c).
- **Where it reads the result.** It posts success on a batch's head commit only when the **CI system's own record** says the gate passed on that exact commit, in the fork, on the fork's `main`. Today that record is Woodpecker's API. Once Pomar runs CI (R-34a), it is Pomar's attempt ledger. **It never reads a status or check posted on the fork,** because a role could have written one. No role App has that permission (R-36c) anyway.
- **Changes to CI itself.** A batch that changes the CI configuration (`.woodpecker*`, `.github/workflows`, the `Makefile`'s gate targets, or the gate's scripts) says so at the top of its description. The operator then sees that the gate itself changed before he trusts its green.
- A batch is not re-tested for nothing.

**Clone credentials: ZEO-RT SOW-35 is answered.** The ruling is **neither (a) the App-token service nor (b) per-repo deploy keys.**

- Both options take the OAuth token out of the clone only. Woodpecker still needs it for config fetch, statuses and webhooks, so the failure of 2026-09-24 (a dead token stops all CI) would happen just the same.
- Option (a) adds a service that must stay up. Option (b) adds keys per repo that never expire, which the operator would rotate by hand.
- Under this ruling Woodpecker is linked to the forks. The token it holds is then the architect's, a machine account's, not a person's. Its reach is the forks, and the gold lock makes it harmless there.
- **The runtime watches that token.** It checks it on a schedule (for example, a config fetch on one fork). When the check fails, it sends the one-sentence notice (R-31d), for example: "Woodpecker's GitHub link for matorclawson has expired: sign in at <link>." That is the credential act R-31e already names.
- **The operator reads GitHub's security log** for the "ZEO Woodpecker matormini" authorization around 19:17–19:30Z on 2026-09-24. ZEO-RT records which of its SOW-35 hypotheses that confirms.
- **The lasting fix is Pomar's CI** (R-34a), which mints App tokens itself. Woodpecker's OAuth link is interim.

### R-36j: what the steward proves before building

Each of these is **read or tested live, never assumed**, and filed as a FINDING SOW before the matching build:

1. **Syncing a fork.** An App token scoped to a private fork can bring the golden repo's `main` into it through GitHub's fork-sync API; or only the architect's credential can.
2. **Cross-fork pull requests.** The architect's credential can open a pull request from its private fork into private gold on a personal account.
3. **CI on the forks.** Woodpecker can be linked to `matorclawson`'s forks, and it needs no role on gold.
4. **The status App.** It can post to a golden repo's default-branch pull request, and the ruleset treats its check as the required one.
5. **The lock,** both rulesets of R-36a, on a scratch private repo of the operator's:
   1. the architect's credential is refused for a push to `main`, for creating, updating or deleting any other branch, for creating a tag, and for starting a workflow;
   2. the architect cannot merge a pull request the operator hasn't approved, nor one whose approval a new push dismissed;
   3. the architect's approval does not satisfy the code-owner review;
   4. the operator cannot merge while the check is red or missing, and GitHub offers him no bypass;
   5. the operator's merge of an approved, green pull request is a normal merge, not a bypass.

   If item 4 or 5 fails, the elders re-rule R-36a before any gold is locked.
6. **The status App's source.** The status App refuses to post green when the fork shows a green status but Woodpecker's API has no passing pipeline for that commit. That is tested with a planted status on a scratch fork.
7. **The gold mirror.** A golden repo's history, rulesets, `CODEOWNERS` and issue threads are all recoverable from its mirror (R-36k), using only the mirror's read-only access, and the mirror records who merged each pull request. If the API won't return rulesets without admin, the finding says so, and the operator exports them himself after each change.
8. **Workflow changes through a fork.** On a scratch public repo and its fork:
   - a change to `.github/workflows` pushed with the steward App's token;
   - a fork sync, and a batch pull request, carrying that change.

   The finding records which credential and which scope each step needed. If the architect needs no `workflow` scope, it does not get one.
9. **Public gold's Actions settings.** For each public golden repo:
   - the default token permission, read from the API;
   - that no workflow uses `pull_request_target`;
   - that every action is pinned;
   - which secrets exist, and which workflows use them.

   Any repo that fails is fixed by a pull request before its fork is made.

### R-36k: gold has its own backup, and the operator's account is protected

**A mirror of every golden repo.**

- **What is copied:**
  - the full git history (`git clone --mirror`);
  - the repo's rulesets and settings, as JSON;
  - its issue and pull-request threads, as JSON.
- **When:** daily, and after every batch merge.
- **Who reads.** A separate **read-only App owned by `rodriveracom`**, with contents, metadata, issues and pull requests read, and nothing else. Its key is on the device that runs the mirror.
- **Where it goes.**
  - A location no automated identity can write except the mirror job itself: a directory owned by a dedicated local user, outside every stream's sandbox and checkout.
  - A second copy off matormini. The operator names where.
  - The fork mirrors (R-36b) stay separate. The gold mirror doesn't depend on them.
- **The test.** A restore from the mirror is tested once when it goes live, and once a quarter after that.

**The operator's account.** Under this ruling `rodriveracom` is the one account everything rests on. It uses two-factor authentication with a hardware security key, and its recovery codes are stored offline. Setting this up is the operator's act. The runbook's first step checks it's done.

### R-36l: release tags live on the fork

- **The version of record** is `cmd/zeo/VERSION` in the commit gold merged, as #157 made it. Every deploy already records that version and its commit. A tag is a label for that commit, not the release itself.
- **Where the tag goes.** No automated identity creates a tag on gold. After gold's merge has been brought back into the fork, the fork holds the very same commit. `zeo release tag` then tags that commit on the fork, through the managing seat's App.
  - Before tagging, the runtime checks that the commit is on gold's `main`. It never tags a commit that exists only on the fork.
  - The fork mirror (R-36b) keeps the tags.
- **No new human act.** The operator may put a tag or a GitHub Release on gold himself when he wants one, for example on a public repo that others download from. It is never required, and nothing waits on it.
- **Tags already on gold stay.**
- **v0.13.0** stays held until zero-employee's fork exists (§Rollout). It is then tagged on the fork at #158's merge commit on gold. Until then, `cmd/zeo/VERSION` and the deploy records already identify 0.13.0.

### DuckTyper (R-9)

Nothing in this ruling touches DuckTyper's repos, tokens or CI until DuckTyper's steward proposes its own move and the elders rule on it.

## For the steward (zeo runtime)

The runtime needs to do the following. The steward proposes how, through the normal PR and qualification path:

1. **Mint App tokens per actor on request,** from the device's key for the seat's role, scoped to the one fork and the permissions the work needs. Never printed, never written outside the runtime's own store.
2. **Route git and `gh` by fork.** Every remote an actor uses points at `matorclawson`'s fork, and credential helpers mint through the runtime. Any remote pointing at a golden repo is refused. The only exception is the runtime's own sync and batch commands, which use the architect's credential.
3. **Carry the inbox,** replacing issue threads, with its message log (R-36g).
4. **Run the intake flow:** `zeo intake add`, notify the integrator, and record each filing.
5. **Mirror every fork** on ZeoWork (R-36b), and **mirror every golden repo** with the read-only App (R-36k).
6. **Sync forks and open batches** as commands (`zeo gold sync`, `zeo gold batch`, or names the steward proposes), never as scripts.
7. **Post gold's required check from the CI system's own record** (R-36i), and **watch Woodpecker's token** with the one-sentence notice.
   - Tag releases on the fork only (R-36l).
   - Report any gold merge not made by the operator (R-36a).
8. **Amend R-35c:** `zeo stream up` checks that the seat's App can push to the fork, not to gold, and that the pane carries the role's App credential, not a per-seat account and never the architect's.

How ZEO-LEDGER's integration role (R-35a) maps onto merging inside the records fork and batching into gold is for the steward to propose, within R-36e.

The per-seat `~/.config/gh-<seat>` and `~/.config/zeo-seats/<seat>` layouts retire once the runtime mints App tokens.

## Rollout

The steward writes the runbook, one step at a time, each with a check and a revert. The operator performs every step that touches an account. A later step never starts while an earlier one is red.

**Once, for the org:**

1. **Operator:**
   - put a hardware security key on `rodriveracom`, and store its recovery codes offline (R-36k);
   - create the role Apps on `matorclawson` (private, minimum permissions, no status or checks write, no webhooks);
   - create the status-only App and the read-only mirror App on `rodriveracom`;
   - generate each key on the device that will run it.
2. **Steward:** file the R-36j findings, then ship token minting, routing and fork mirroring (items 1, 2 and 5).
3. **Master seat first:** its panes stop carrying the architect's token and act through `mator-master`. This ends the broadest exposure before anything else changes.

**Then per golden repo, one at a time,** starting with a low-traffic repo and not the runtime's own:

4. **Architect:** fork it. **Runtime:** mirror the fork and the golden repo, and prove a restore (R-36k).
5. **Steward:** link CI to the fork, and point the golden repo's required check at the status App (R-36i).
6. **Steward:** move every stream that writes to this repo onto the fork. Prove one full cycle: a stream's branch is merged into the fork's `main`, a batch is opened, and the operator merges it.
7. **Operator:** lock the golden repo with both rulesets (R-36a), including turning Actions off and clearing its secrets. Confirm the R-36j item 5 results hold on the real repo.

**Once every repo is moved:**

8. **Operator:** remove every remaining admin, maintain and org grant of `matorclawson` (never its collaborator seat on private gold). Reissue its credential as R-36b states.
9. **Steward:** ship the inbox and intake flow (items 3 and 4). **Operator:** lock the old issue threads (R-36g).
10. **Operator:** retire the per-seat accounts once no seat uses them.

Until a repo is moved, its streams keep working as they do today, under whatever interim their own rulings set. For pomar, that is ruling r9's wrapper and allowlist.

## What this does not rule

- The names of the Apps, and the exact permissions of each; the steward proposes them.
- Which seats each project has, and which device runs each role.
- The records batch cadence per org beyond the default above; the operator sets it.
- The order of golden repos in the rollout after the first; the steward proposes it.
- Where the gold mirror's second copy lives; the operator names it.
- Whether a public golden repo publishes GitHub Releases for outside users; the operator decides per repo (R-36l).
- DuckTyper's move (R-9).
- Repos of organisations other than the operator's, RasaHQ among them. They are not golden repos under this ruling, and nothing in it touches them.
- The revision of POMAR ruling r10, which the elders write against this ruling next.