---
ruling: 471
amendment: 1
genre: ruling-draft
title: "Release and deploy on merge: for the PyPI targets zeocore, zeocreator and sovereign-agent, and the deploy targets profrod-site and connect.zeo.ac WEB, what lands on gold main is released or deployed by that target's own pipeline, running only on main; no seat action and no operator click"
authority: operator
status: DRAFT
revision: 2
supersedes: RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r1.md
drafted_by: zeo-ledger
created: '2026-10-12'
updated: '2026-10-12'
amends: "ruling/RULING-471-one-actor-permissions-policy.md section 3a, its section 3 row 'other deploys, and tags on gold', and the sentence after section 3b that tags on gold are the operator's alone; and ruling/RULING-467-golden-repos.md's conformance clause 'no automated identity creates a tag on gold'; each for the five targets named here only"
requested_by: "the operator, 2026-10-12 about 03:33 UTC, choosing 'Release on merge (Recommended)' for PyPI; about 03:35 UTC: 'once something is merged there, it must be clean and ready, i don't want to be handling releases myself, it is a waste of time'; and about 03:40 UTC asking the Architect to handle 'how we deploy now with the golden repos and everything'; relayed by the Architect (msg-architect-20261012T033413Z-1df08a, msg-architect-20261012T033438Z-6969ba, msg-architect-20261012T033914Z-e9e397)"
in_force: "only when the operator signs this exact text; then for each target only once section 5's conditions for that target are recorded as met"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 2, not in force · **Supersedes:** draft r1 · **Amends:** RULING-471 section 3 and 3a, and the gold-tag sentences of RULING-471 and RULING-467

# RULING-471, amendment 1, draft r2: release and deploy on merge

**What r2 changes.** On the Architect's message of 2026-10-12 (msg-architect-20261012T033914Z-e9e397), r2 adds two
deploy targets, profrod-site and connect.zeo.ac WEB, under the same shape as the PyPI targets. It also amends the
section 3 row that keeps other deploys with the operator. The PyPI parts of r1 are unchanged, renumbered into sections
1a and 2a.

## 1. The rule

**For each target below, the operator's standing rule under section 3a is "on merge".** When a reviewed change lands on
that repository's gold `main`, the target's own pipeline releases or deploys it. No seat acts, and the operator clicks
nothing. **Every other target keeps section 3a as signed.**

### 1a. PyPI targets: release on merge
- `zeroemployeeorg/zeocore`;
- `zeroemployeeorg/zeocreator`;
- `profrodai/sovereign-agent`.

When a commit that changes the package's version lands on gold `main`, its release workflow:
1. builds the package from that commit;
2. publishes it to PyPI;
3. creates the tag `v<version>` on that commit.

### 1b. Deploy targets: deploy on merge
- **profrod-site** (`rodriveracom/profrod-site`), served from its Hetzner origin;
- **connect.zeo.ac WEB** (from `rodriveracom/zeoconnect`), served at connect.zeo.ac.

When `main` moves on gold, the target's deploy pipeline runs in this order:
1. it builds exactly that commit, as a signed build (for profrod-site, Pomar's signed build);
2. it deploys the build by the target's existing deploy steps;
3. it reads the deployed target back;
4. **if a readback fails,** it rolls back to the previous release, and alerts the owner seat and the Architect.

## 2. The executors

### 2a. PyPI: the repository's own release workflow, and nothing else
It holds when all of these are true:
- it is triggered **only by a push to `main`**. No `workflow_dispatch`, no tag trigger and no pull-request trigger, so
  neither a seat nor a writer can start a release by hand;
- its publish job runs in an environment named `pypi`, which:
  - deploys from `main` only;
  - has no required reviewers;
  - has admin bypass off;
- it publishes by **PyPI trusted publishing**, bound to this repository, this workflow file and the `pypi` environment.
  No PyPI token is stored anywhere;
- it creates the `v<version>` tag with the workflow's own token;
- a `v*` tag ruleset on the repository restricts creation, update and deletion, with that workflow as the only actor
  allowed to create;
- it publishes only when the version differs from every version already on PyPI. A push to `main` that does not
  change the version publishes nothing.

### 2b. Deploys: the target's own deploy pipeline, and nothing else
It holds when all of these are true:
- its only trigger is gold `main` moving, and it deploys only the commit `main` points to. No seat starts it, and it
  takes no commit, branch or build as input;
- it deploys only a signed build of that exact commit, and records the build's identity with the deploy;
- its readbacks are named per target in its own design. A failed readback rolls back to the previous release by
  itself;
- its credentials are the pipeline's own, held where RULING-471 puts credentials, never in a seat's user;
- **it is consistent with section 4's one deploy mechanism.** profrod's Hetzner deploy chain is one of section 4's
  named, expiring transitions. ZEO-RT checks both deploy designs against section 4 and says whether they share one
  component.

### 2c. For every target
- **The executor's own definition is a reserved path:** the workflow or pipeline file and its environment
  configuration. Changing the executor needs the operator's code-owner approval, as every reserved change does.
- **Neither the authoring seat nor any builder promotes,** as section 3a says. The merge is the promotion.

## 3. What review must now catch

The operator's release check moves into review. Before the Architect approves a PR, the approval must cover these
points.

**For every target:**
1. the build and the project's gate pass on the PR's exact head;
2. no new dependency arrives without the operator's dependency checkpoint;
3. nothing private ships: no key, no internal path, and no private data in a public package or site.

**For a PyPI target, on a PR that changes the version:**
4. the new version follows the last version on PyPI;
5. the change log names what the release carries.

**For a deploy target:**
6. the target's own pre-deploy checks pass on the exact head. For profrod-site, that includes its brand and editorial
   surface checks.

**A wrong approval releases or deploys.** Section 4 names it.

## 4. The limit, named

- **A PyPI publish cannot be taken back.** PyPI allows a release to be yanked, but its version number is spent.
- **A deploy can be rolled back,** and the pipeline does so on a failed readback. A wrong change that passes its
  readbacks stays live until the next merge or a revert.
- **The gate is the review and the merge.** There is no second human step, by the operator's choice.
- **PyPI's trusted publishing binds a release to the repository, the workflow and the environment,** so a fork,
  another workflow, or a run outside `main` cannot publish.
- **Interim risk, until a target has the gold rulesets of RULING-467 amendment 3:** today, anyone with write access
  can push to gold `main` directly. That includes `matorclawson`, which every seat on matormini holds. So a change
  pushed straight to `main`, with no PR and no review, would be released or deployed. **This is why section 5 holds
  each target until its rulesets read back.** Without that condition, the rule would take effect at signature, and
  that risk would be the operator's to accept.
- **`matorclawson`'s Admin on zeocore** (the Architect's finding of 2026-10-12) would let it change zeocore's
  rulesets and environment. Section 5 requires it removed first.

## 5. Coming into force

1. **The operator signs this exact text:** his written "signed" with this file's sha256, recorded as a receipt.
2. **Then, for each target, once all of these are recorded by its owner and read back:**
   - **every target:**
     - the gold rulesets read back: only the merger updates `main`, a PR is required, and checks and reviews have no
       bypass (RULING-467 amendment 3, section 2);
     - `matorclawson` is not an admin on the repository;
     - the executor's file and configuration are on the reserved list;
     - a first release or deploy under the rule is observed end to end, from the merge to the live target, and
       recorded as a receipt;
   - **PyPI targets, recorded by zeocore:**
     - the release workflow matches section 2a, read from `main`;
     - the `pypi` environment allows deployment from `main` only, with no reviewers and admin bypass off;
     - the trusted publisher names this repository, this workflow and the `pypi` environment, and no longer accepts
       any environment. zeocreator's publisher accepts any environment today;
     - the `v*` tag ruleset allows only the workflow to create tags;
   - **deploy targets, recorded by the owner seat** (profrod with Pomar for profrod-site, zeoconnect for connect.zeo.ac
     WEB):
     - the pipeline matches section 2b, read from its design and its configuration;
     - a rollback is exercised once, against a staging or throwaway target, and the previous release comes back.
3. **Until a target meets them,** section 3a and the section 3 deploy row apply to it as signed.

## 6. Consequences

- **RULING-471's section 3 row** "other deploys, and tags on gold: only the operator" reads "other deploys, and tags
  on gold: only the operator, except the deploys and `v<version>` tags that amendment 1's targets' own pipelines make
  on merge".
- **RULING-471's sentence after section 3b,** "Tags on gold are the operator's alone", gains the same exception for
  the PyPI targets.
- **RULING-467's conformance clause** "no automated identity creates a tag on gold" gains the same exception, for the
  three PyPI targets only.
- **Signing this text is the operator's standing rule for these five targets.** When ZEOconnect's standing-approvals
  record (section 3b) exists, it records the same rule, and does not need a second act from him.
- **The PyPI delegation design of 2026-10-11** (`RUNBOOK-pypi-release-delegation-2026-10-11.md`) is replaced for the
  PyPI targets: no `zeo-release` App, no reviewer on the `pypi` environment, and no `approve` step. Its tag-ruleset and
  trusted-publishing parts carry forward.
- **`rodriveracom/zero-employee`,** now zeoruntime with Go releases only, is not a PyPI target.
