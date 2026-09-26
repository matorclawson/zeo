---
ruling: 467
legacy_name: R-36
genre: ruling
title: "Golden repos are touched by no automated process: the architect holds forks, every role acts through a private App on those forks, and only the operator merges into gold"
authority: operator        # the operator's direction of 2026-09-24, drafted with POMAR's steward; the elders strengthened the terms
scope: org
binds: [all-seats, architect, master, principal, sparring, steward, zeo-rt, zeo-ledger, elders]
status: SUPERSEDED
superseded_by: 467   # the complete later text of this ruling, landed beside it (r1 D5)
supersedes: "the per-seat GitHub accounts and tokens as the identity of automated work; the runtime's merge-after-approval watcher and every other automated merge into a golden repo; POMAR ruling r10 §2–§3 (the rodriveracom App and charter rev 3 addendum 3), to be revised against this ruling; GitHub issues as the channel between seats and from the elders"
requested_by: "operator 2026-09-24: 'there should be a golden source of truth that is untouched by any automated process'; 'matorclawson could be the architect and all the others are apps within matorclawson and matorclawson has the forks'; 'the zeo runtime has an inbox system … in the org we should have a directory that serves as an entry sink'; 'you need to chime in and provide your feedback and strengthen this'"
created: 2026-09-24
updated: 2026-09-24
landing_commit: self
conformance: "no automated identity can write, merge, tag, delete or change settings on any golden repo; every automated write lands in a matorclawson fork; the only pull requests into golden repos are the architect's batches, merged by the operator (by hand or by GitHub auto-merge he enabled); a golden repo is locked only after every stream that wrote to it has moved to its fork"
source_text: R-36
source: "org-zeroemployeeorg#729 comment 5822885964"
source_posted_by: rodriveracom
source_posted_at: 2026-09-24T21:55:30Z
source_sha256: 171cf328a4e9e571ccad2792b55c9aaf1e87901d652fa6bec475052e41ab83b3
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, status, superseded_by, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `ACTIVE`

# Golden repos are touched by no automated process (R-36)

## What the elders changed from the operator's and POMAR steward's draft

The draft's design stands. The elders checked it against GitHub's documentation and against how the org runs today, and found six things it has to handle:

1. **Its rollout would have stopped every stream at step 3.** Today every stream pushes straight to golden repos: `records/<stream>` branches go to `org-zeroemployeeorg`, and PR branches go to `zero-employee`. An all-branch ruleset added before those streams move to forks blocks all of them at once. Rollout is now **per repo**: fork it, move its streams, prove it, then lock it (§Rollout).
2. **Three automated things touch gold today that the draft didn't name** (R-36i):
   - the runtime's watcher that merges approved PRs (it merged #151);
   - Woodpecker, which is linked to golden repos through a person's GitHub token and needs admin on them for webhooks;
   - the App that posts the required `ci/zeo/*` checks onto golden PRs.
3. **Removing the architect from a private golden repo deletes its fork.** GitHub: *"If you remove a person's access to a private repository, any of their forks of that private repository are deleted."* Any work not yet batched would go with it. R-36b now forbids that removal and requires a mirror of every fork.
4. **The architect's credential can't be fine-grained.** GitHub lists fine-grained tokens as unable to *"contribute to repositories where the user is an outside or repository collaborator"*. That is exactly the architect's position on private gold. R-36b now says what the credential is, and where it may and may not live.
5. **That credential is in every stream's pane today.** The `master` seat is `matorclawson`, the architect itself (`~/.config/gh-master`). So the master seat moves to its App first.
6. **A collaborator can still approve pull requests.** Rulesets block writes but not approvals, so an approval from the architect could satisfy a golden repo's review rule. R-36a now requires the operator's own review through a code-owner rule.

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

1. **A ruleset over all branches and all tags** that blocks create, update, delete and force-push. Its only bypass is the repository admin role, which means the operator alone.
2. **A pull-request rule on the default branch:**
   - merge commits only (no squash, no rebase);
   - the required `ci/zeo/*` check;
   - a required review from code owners, where `CODEOWNERS` names `@rodriveracom` for every path. An approval from the architect then never counts.
3. **Wiki and Projects turned off.** Those are the collaborator writes a ruleset doesn't cover.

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

- **What it is.** GitHub's fine-grained tokens cannot act on repositories where the account is a collaborator, so this credential is a classic token or `gh`'s OAuth login. It carries only the `repo` scope, plus `read:org` if the public-gold batches need it. It never carries `delete_repo`, `admin:*`, `workflow` or `write:packages`.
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

**Permissions** are the minimum the role's work needs on the forks (typically contents and pull requests), and never Administration.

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

- The operator merges. He may press the button himself, or he may enable GitHub's auto-merge on the pull request. With auto-merge, GitHub merges once his review and the required check are satisfied, and the merge is his act.
- No automated identity merges into gold, ever. This ends the runtime's merge-after-approval watcher and every stream's merging into a golden repo.
- Batches are merged with a merge commit, so the fork's history stays an ancestor of gold.

**After a merge.**

- The architect brings gold's `main` back into the fork's `main`. If the fork moved on meanwhile, this is a real merge, not a forced reset.
- If the operator commits directly to gold, the architect merges that back into the fork the same way.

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

**Old issue threads** (for example #728) are frozen as history once the inbox and intake are live. They are not deleted.

### R-36h: public forks are public from the first push

Work in progress on a public fork is visible to everyone. The public-repo hygiene gate therefore runs before any push to a public fork, not at pull-request time.

### R-36i: CI under this ruling

**Where CI runs.** It runs on the forks. Woodpecker, or Pomar once it takes over (R-34a), is linked to the forks, not to gold. No person's token and no webhook admin is needed on a golden repo.

**The check on gold.** A golden repo's required `ci/zeo/*` check on a batch is posted by **one status-only App owned by `rodriveracom`**, not by the architect. It is installed only on golden repos, with commit statuses and checks write, contents read and metadata, and nothing else.

- It posts success on the batch's head commit only if the fork's CI passed on that exact commit. A batch is not re-tested for nothing.
- This App is the one automated identity allowed on gold. It can write a status, and it cannot write, merge, tag or delete anything.

**Whose token CI uses.** Whatever identity CI uses to reach the forks, it has no write on gold, because the R-36a lock blocks every identity but the operator's. That settles ZEO-RT's open question on machine identity for clones: the lock is the backstop, and the steward's recon picks the mechanism.

### R-36j: what the steward proves before building

Each of these is **read or tested live, never assumed**, and filed as a FINDING SOW before the matching build:

1. **Syncing a fork.** An App token scoped to a private fork can bring the golden repo's `main` into it through GitHub's fork-sync API; or only the architect's credential can.
2. **Cross-fork pull requests.** The architect's credential can open a pull request from its private fork into private gold on a personal account.
3. **CI on the forks.** Woodpecker can be linked to `matorclawson`'s forks, and it needs no role on gold.
4. **The status App.** It can post to a golden repo's default-branch pull request, and the ruleset treats its check as the required one.
5. **The lock.** With the R-36a ruleset on a scratch private repo of the operator's, the architect's credential is refused for push, tag, branch delete and merge, and its approval doesn't satisfy the code-owner review.

### DuckTyper (R-9)

Nothing in this ruling touches DuckTyper's repos, tokens or CI until DuckTyper's steward proposes its own move and the elders rule on it.

## For the steward (zeo runtime)

The runtime needs to do the following. The steward proposes how, through the normal PR and qualification path:

1. **Mint App tokens per actor on request,** from the device's key for the seat's role, scoped to the one fork and the permissions the work needs. Never printed, never written outside the runtime's own store.
2. **Route git and `gh` by fork.** Every remote an actor uses points at `matorclawson`'s fork, and credential helpers mint through the runtime. Any remote pointing at a golden repo is refused. The only exception is the runtime's own sync and batch commands, which use the architect's credential.
3. **Carry the inbox,** replacing issue threads, with its message log (R-36g).
4. **Run the intake flow:** `zeo intake add`, notify the integrator, and record each filing.
5. **Mirror every fork** on ZeoWork (R-36b).
6. **Sync forks and open batches** as commands (`zeo gold sync`, `zeo gold batch`, or names the steward proposes), never as scripts.
7. **Amend R-35c:** `zeo stream up` checks that the seat's App can push to the fork, not to gold, and that the pane carries the role's App credential, not a per-seat account and never the architect's.

How ZEO-LEDGER's integration role (R-35a) maps onto merging inside the records fork and batching into gold is for the steward to propose, within R-36e.

The per-seat `~/.config/gh-<seat>` and `~/.config/zeo-seats/<seat>` layouts retire once the runtime mints App tokens.

## Rollout

The steward writes the runbook, one step at a time, each with a check and a revert. The operator performs every step that touches an account. A later step never starts while an earlier one is red.

**Once, for the org:**

1. **Operator:** create the role Apps on `matorclawson` (private, minimum permissions, no webhooks), and the status-only App on `rodriveracom`. Generate each key on the device that will run it.
2. **Steward:** file the R-36j findings, then ship token minting, routing and fork mirroring (items 1, 2 and 5).
3. **Master seat first:** its panes stop carrying the architect's token and act through `mator-master`. This ends the broadest exposure before anything else changes.

**Then per golden repo, one at a time,** starting with a low-traffic repo and not the runtime's own:

4. **Architect:** fork it. **Runtime:** mirror the fork.
5. **Steward:** link CI to the fork, and point the golden repo's required check at the status App (R-36i).
6. **Steward:** move every stream that writes to this repo onto the fork. Prove one full cycle: a stream's branch is merged into the fork's `main`, a batch is opened, and the operator merges it.
7. **Operator:** lock the golden repo (R-36a). Confirm the architect is refused (R-36j item 5).

**Once every repo is moved:**

8. **Operator:** remove every remaining admin, maintain and org grant of `matorclawson` (never its collaborator seat on private gold). Reissue its credential as R-36b states.
9. **Steward:** ship the inbox and intake flow (items 3 and 4), and freeze the issue threads.
10. **Operator:** retire the per-seat accounts once no seat uses them.

Until a repo is moved, its streams keep working as they do today, under whatever interim their own rulings set. For pomar, that is ruling r9's wrapper and allowlist.

## What this does not rule

- The names of the Apps, and the exact permissions of each; the steward proposes them.
- Which seats each project has, and which device runs each role.
- The records batch cadence per org beyond the default above; the operator sets it.
- The order of golden repos in the rollout after the first; the steward proposes it.
- DuckTyper's move (R-9).
- The revision of POMAR ruling r10, which the elders write against this ruling next.