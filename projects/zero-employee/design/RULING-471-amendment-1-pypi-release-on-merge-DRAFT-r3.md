---
ruling: 471
amendment: 1
genre: ruling-draft
title: "Release and deploy on merge: producer seats stop at a signed release made on merge; consumer seats deploy each new signed release and run the daily work; for PyPI the publish is the release; no seat starts a release and the operator clicks nothing"
authority: operator
status: DRAFT
revision: 3
supersedes: RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r2.md
drafted_by: zeo-ledger
created: '2026-10-12'
updated: '2026-10-12'
amends: "ruling/RULING-471-one-actor-permissions-policy.md section 3a, its section 3 row 'other deploys, and tags on gold', and the sentence after section 3b that tags on gold are the operator's alone; and ruling/RULING-467-golden-repos.md's conformance clause 'no automated identity creates a tag on gold'; each for the targets named here only"
requested_by: "the operator, 2026-10-12: about 03:33 UTC choosing 'Release on merge (Recommended)' for PyPI; about 03:35 UTC 'i don't want to be handling releases myself, it is a waste of time'; about 03:46 UTC 'the profrod-site consumer seat should deploy whenever there is a new release, same for ducktyper or for all the others, this way, the producer seats don't need to think about this, and the consumer seats can be confident'; about 03:50 UTC 'the consumer seats are also responsible for daily operations such as creating new content, like with ducktyper, or uploading content like in zeonewsroom, etc'; relayed by the Architect (msg-architect-20261012T033413Z-1df08a, msg-architect-20261012T034530Z-1a821c, msg-architect-20261012T034706Z-d37851), with its review of r1 (ans_60c87b32e814fbae)"
in_force: "only when the operator signs this exact text; then for each target once section 6's conditions for that target read back"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 3, not in force · **Supersedes:** draft r2 · **Amends:** RULING-471 section 3 and 3a, and the gold-tag sentences of RULING-471 and RULING-467

# RULING-471, amendment 1, draft r3: release and deploy on merge

**What r3 changes, on the Architect's review of r1 and the operator's producer and consumer model:**
- **deploys follow the producer and consumer split** (section 1). r2's "the target's pipeline deploys on merge" is
  replaced: the producer's merge makes a signed release, and the target's consumer seat deploys each new signed
  release;
- **the `v*` tag ruleset restricts update and deletion only, with no bypass actor and no creation rule.** Whether a
  workflow token can bypass a ruleset is not settled. A stray `v*` tag publishes nothing, because publishing is
  triggered only by a push to `main`;
- **no circular first-release condition.** A target comes into force once its conditions read back. Its first release
  under the rule is then the proof receipt, and a failure suspends the target back to section 3a;
- **the reserved executor paths are the operator's rare veto on executor changes,** not a per-release act.

## 1. Producers and consumers

**Every seat holds one role per target,** recorded as the role field in `actors.yaml`:
- **a producer seat** builds tools and products. Its job ends at a signed release. It never deploys, and never has to
  think about deploys;
- **a consumer seat** deploys each new signed release of its target. It also runs the daily work with the released
  tools: creating content, as DuckTyper does, or uploading and publishing it, as zeonewsroom does. It runs only
  released, signed artifacts, never a checkout.

**One seat may hold both roles for a target for now.** Its deploys then happen in a separate consumer run, triggered by
a new release, never by its own code work.

## 2. The rule

**For each target below, the operator's standing rule under section 3a is set here.** No seat starts a release, and
the operator clicks nothing. **Every other target keeps section 3a as signed,** and later targets are added by a later
amendment.

### 2a. PyPI targets: the publish is the release, and there is no consumer
- `zeroemployeeorg/zeocore`;
- `zeroemployeeorg/zeocreator`;
- `profrodai/sovereign-agent`.

When a commit that changes the package's version lands on gold `main`, the repository's release workflow:
1. builds the package from that commit;
2. publishes it to PyPI;
3. creates the tag `v<version>` on that commit.

### 2b. Deploy targets: the producer releases on merge, the consumer deploys each new signed release
- **profrod-site** (`rodriveracom/profrod-site`), served from its Hetzner origin;
- **connect.zeo.ac WEB** (from `rodriveracom/zeoconnect`).

**On merge,** when the merger moves gold `main`, the target's release pipeline:
1. builds a signed release of exactly that commit (for sites, Pomar's signed build);
2. publishes it to the target's release feed, naming the gold commit it was built from.

**For each new signed release, the target's consumer seat:**
1. verifies the release's signature and its provenance: the gold commit it was built from is on `main`;
2. deploys it;
3. reads the target back;
4. rolls back to the previous release if a readback fails;
5. tells the producer and the Architect the outcome.

**The standing rule for each deploy target is:** "the consumer seat deploys each new signed release", with the producer
releasing on merge.

## 3. The executors

### 3a. PyPI: the repository's own release workflow, and nothing else
It holds when all of these are true:
- it is triggered **only by a push to `main`**: no `workflow_dispatch`, no tag trigger and no pull-request trigger, so
  neither a seat nor a writer can start a release by hand;
- its publish job runs in an environment named `pypi`, which:
  - deploys from `main` only;
  - has no required reviewers;
  - has admin bypass off;
- it publishes by **PyPI trusted publishing**, bound to this repository, this workflow file and the `pypi` environment.
  No PyPI token is stored anywhere;
- it creates the `v<version>` tag on the published commit;
- a `v*` tag ruleset restricts **update and deletion**, with **no bypass actor** and no creation rule. A stray `v*`
  tag publishes nothing, because only a push to `main` triggers publishing;
- it publishes only when the version differs from every version already on PyPI. A push to `main` that does not
  change the version publishes nothing.

### 3b. Deploy targets: the release pipeline, and the consumer
- **The release pipeline's only trigger is gold `main` moving.** It builds only the commit `main` points to. No seat
  starts it, and it takes no commit, branch or build as input.
- **The release feed** lists each signed release with the gold commit it was built from, so the consumer can verify
  provenance.
- **The consumer** is named per target in `actors.yaml`. It deploys only signed releases from the feed, never a
  checkout or a build of its own.
- **The consumer's deploy credentials are its own,** held where RULING-471 puts credentials: never in a producer's user,
  and never in another seat's.
- **One consumer component serves every target,** as section 4's one deploy mechanism. ZEO-RT checks each target's
  design against it. profrod's Hetzner deploy chain is one of section 4's named, expiring transitions until then.

### 3c. For every target
- **The executor's definition is a reserved path:** the release workflow or pipeline, its environment, and the
  consumer's deploy configuration. **This is the operator's rare veto on changes to the executor itself,** not a
  per-release act. Ordinary releases and deploys never wait for him.
- **Neither the authoring seat nor any builder promotes,** as section 3a says. The merge makes the release, and the
  consumer deploys it.

## 4. What review must now catch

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
6. the target's own pre-release checks pass on the exact head. For profrod-site, that includes its brand and editorial
   surface checks.

**A wrong approval releases, and the consumer then deploys it.** Section 5 names it.

## 5. The limit, named

- **A PyPI publish cannot be taken back.** PyPI allows a release to be yanked, but its version number is spent.
- **A deploy can be rolled back,** and the consumer does so on a failed readback. A wrong release that passes its
  readbacks stays live until the next release or a revert.
- **The gate is the review and the merge.** There is no second human step, by the operator's choice.
- **Provenance binds what runs to what was reviewed:**
  - PyPI's trusted publishing ties a release to the repository, the workflow and the environment;
  - the consumer deploys only signed releases built from a gold `main` commit.

  So neither a fork nor a checkout reaches PyPI or a live site.
- **Interim risk, until a target has the gold rulesets of RULING-467 amendment 3:** today, anyone with write access
  can push to gold `main` directly. That includes `matorclawson`, which every seat on matormini holds. So a change
  pushed straight to `main`, with no PR and no review, would be released, and then deployed. **This is why section 6
  holds each target until its rulesets read back.** Without that condition, the rule would take effect at signature,
  and that risk would be the operator's to accept.
- **`matorclawson`'s Admin on zeocore** (the Architect's finding of 2026-10-12) would let it change zeocore's rulesets
  and environment. Section 6 requires it removed first.

## 6. Coming into force

1. **The operator signs this exact text:** his written "signed" with this file's sha256, recorded as a receipt.
2. **Then each target is in force once all of these read back, recorded by its owner:**
   - **every target:**
     - the gold rulesets: only the merger updates `main`, a PR is required, and checks and reviews have no bypass
       (RULING-467 amendment 3, section 2);
     - `matorclawson` is not an admin on the repository;
     - the executor's files and configuration are on the reserved list;
   - **PyPI targets, recorded by zeocore:**
     - the release workflow matches section 3a, read from `main`;
     - the `pypi` environment allows deployment from `main` only, with no reviewers and admin bypass off;
     - the trusted publisher names this repository, this workflow and the `pypi` environment, and no longer accepts
       any environment. zeocreator's publisher accepts any environment today;
     - the `v*` tag ruleset restricts update and deletion, with no bypass actor;
   - **deploy targets, recorded by the producer and the consumer** (for profrod-site, profrod with Pomar; for
     connect.zeo.ac WEB, zeoconnect):
     - the release pipeline and its feed match section 3b;
     - the consumer seat is named in `actors.yaml`;
     - the consumer's signature and provenance checks refuse an unsigned release and a release built from a commit
       not on `main`, against a non-production target;
     - its rollback restores the previous release, against a non-production target.
3. **The first release or deploy under the rule is recorded as the proof receipt.** It runs from the merge to PyPI or
   the live target.
4. **If a release or deploy under the rule fails,** the target is suspended back to section 3a until the cause is fixed
   and the conditions read back again. The owner records the suspension and the Architect is told.
5. **Until a target is in force,** section 3a and the section 3 deploy row apply to it as signed.

## 7. Consequences

- **RULING-471's section 3 row** "other deploys, and tags on gold: only the operator" reads "other deploys, and tags
  on gold: only the operator, except the releases, deploys and `v<version>` tags of amendment 1's targets".
- **RULING-471's sentence after section 3b,** "Tags on gold are the operator's alone", gains the same exception for
  the PyPI targets.
- **RULING-467's conformance clause** "no automated identity creates a tag on gold" gains the same exception, for the
  three PyPI targets only.
- **Signing this text is the operator's standing rule for these five targets.** When ZEOconnect's standing-approvals
  record (section 3b) exists, it records the same rule, and does not need a second act from him.
- **`actors.yaml` carries the role field,** producer or consumer, one per seat per target. ZEO-RT adds it.
- **The PyPI delegation design of 2026-10-11** (`RUNBOOK-pypi-release-delegation-2026-10-11.md`) is replaced for the
  PyPI targets: no `zeo-release` App, no reviewer on the `pypi` environment, and no `approve` step. Its
  trusted-publishing part carries forward.
- **`rodriveracom/zero-employee`,** now zeoruntime with Go releases only, is not a PyPI target.
