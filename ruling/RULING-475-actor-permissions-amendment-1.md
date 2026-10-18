---
ruling: 475
legacy_name: "RULING-471 amendment 1"
genre: ruling
title: "A release on every merge: each merge to a golden main cuts a release programmatically, with a computed version; PyPI uploads and site and app release feeds run from the release; consumer seats deploy and work with releases and never decide whether or when one happens; the operator clicks nothing"
authority: operator
scope: org
status: ACTIVE
landing_commit: self
drafted_by: zeo-ledger
created: '2026-10-12'
updated: '2026-10-12'
amends: "ruling/RULING-471-one-actor-permissions-policy.md section 3a, its section 3 row 'other deploys, and tags on gold', and the sentence after section 3b that tags on gold are the operator's alone; and ruling/RULING-467-golden-repos.md's conformance clause 'no automated identity creates a tag on gold'"
requested_by: "the operator, 2026-10-12: about 03:33 UTC choosing 'Release on merge (Recommended)' for PyPI; about 03:35 UTC 'i don't want to be handling releases myself, it is a waste of time'; about 03:46 UTC 'the profrod-site consumer seat should deploy whenever there is a new release, same for ducktyper or for all the others'; about 03:50 UTC 'the consumer seats are also responsible for daily operations such as creating new content, like with ducktyper, or uploading content like in zeonewsroom, etc'; about 03:58 UTC 'we do a new release after merge in the golden repo, and then the consumer seats can work with it, and for example update pypi, etc, but the release cycle and cadence have to be completely programmatic and not depend on a seat'; relayed by the Architect (msg-architect-20261012T033413Z-1df08a, msg-architect-20261012T034530Z-1a821c, msg-architect-20261012T034706Z-d37851, msg-architect-20261012T035112Z-a45af2), with its review of r1 (ans_60c87b32e814fbae) and its approval of r4 with three rulings written in as r5 (ans_3a7d39dc7a4e986c)"
source_text: "projects/zero-employee/design/RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r5.md, revision 5"
source_file_sha256: 8a24b73def136a707d90425b3c111c7826e29568afa5c3dfad6019c190fb9dcb
source_commit: cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc
adopted_by: "the operator signed this exact text on 2026-10-12 between about 22:37 and 22:39 UTC: \"signed 8a24b73def136a707d90425b3c111c7826e29568afa5c3dfad6019c190fb9dcb\", relayed verbatim by the Architect (msg-architect-20261012T223729Z-7b2e72); receipt at projects/zero-employee/evidence/zeo-ledger/RULING-475/operator-signature-receipt.md"
in_force: "since the operator signed it, 2026-10-12 about 22:37 to 22:39 UTC; for each golden repository once section 6's conditions for it read back"
numbered_by: "zeo-ledger, the integrator (R-30d), under its own number because RULING-471 already has a live text: the signed amendment amends it, and the corpus rule allows one live claimant per number, as RULING-469 did for R-42 amendment 1"
integrator_fields: [ruling, legacy_name, genre, scope, status, landing_commit, source_text, source_file_sha256, source_commit, adopted_by, in_force, numbered_by, integrator_fields]
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 5, not in force · **Supersedes:** draft r4 · **Amends:** RULING-471 section 3 and 3a, and the gold-tag sentences of RULING-471 and RULING-467

# RULING-471, amendment 1, draft r5: a release on every merge

**What r5 changes, wording only, on the Architect's approval of r4 (ans_3a7d39dc7a4e986c):**
- **private gold:** the shared component runs on Pomar, triggered by `main` moving. This includes the records
  repositories. RULING-467 keeps Actions off there, and that stands;
- **signing:** no key ever becomes an Actions secret.
  - For Python packages, PyPI trusted publishing's attestation is the signature.
  - Runnables are signed by Pomar's signed build on its macOS host, where the key is in custody. That build is their
    release step.
  - The org's sign-all-runnables rule is met this way (section 3b);
- **the PyPI upload stays programmatic,** from the release event;
- **consumer role runs are programmatic jobs,** a launchd job or Pomar, not tool calls inside a Claude session.

**What r4 changes, on the operator's words of about 03:58 UTC:**
- **every golden repository, not five targets.** Each merge to a golden `main` cuts a release.
- **The version is computed, never bumped by a seat.** The default is a patch increment. A minor or major increment
  comes only from a declared field in the merged PR, which review checks.
- **PyPI uploads and release feeds are downstream of the release.** r3's "publish when the version changes" is gone,
  because every merge now changes the version.
- **Consumer seats act on releases** and never decide whether or when one happens.
- r3's review points stay:
  - the `v*` ruleset with no bypass actor;
  - no circular first-release condition;
  - the reserved paths as the operator's rare veto.

## 1. Producers and consumers

**Every seat holds one role per target,** recorded as the role field in `actors.yaml`.

**A producer seat** builds tools and products. Its work ends when its reviewed PR merges, and the release follows by
itself. It never bumps a version, never cuts a release and never deploys.

**A consumer seat** works with releases:
- it deploys each new release of its target;
- it runs the daily work with the released tools, such as creating content (as DuckTyper does) or uploading and
  publishing it (as zeonewsroom does);
- it runs only released, signed artifacts, never a checkout;
- it never decides whether or when a release happens.

**One seat may hold both roles for a target for now.** Its consumer work then happens in a separate run, triggered by a
new release, never by its own code work.

## 2. The rule: a release on every merge

**For every golden repository, the operator's standing rule under section 3a is set here.** No seat decides the
cadence, and the operator clicks nothing.

### 2a. The release
Each merge to a golden `main` cuts one release of exactly that commit, in this order:
1. **the version is computed:**
   - a patch increment over the last release by default;
   - a minor or major increment only when the merged PR declares it in its declared release field;
2. **the tag** `v<version>` is created on the merged commit;
3. **the changelog section** is written from the merged PRs since the last release;
4. **the artifacts** are built from that commit and signed as section 3b says, which meets the org's signing rule;
5. **the release event** is published, naming the version, the gold commit and the signed artifacts.

**A repository with no artifact** still gets its version, tag, changelog section and release event.

### 2b. Downstream of the release, programmatically
- **Packages:** a PyPI target's upload runs from the release event: `zeroemployeeorg/zeocore`,
  `zeroemployeeorg/zeocreator`, `profrodai/sovereign-agent`, and any later package.
- **Sites and apps:** the release event goes to the target's release feed, for example profrod-site (Pomar's signed
  build) and connect.zeo.ac WEB.
- **No seat starts or gates these steps.** A consumer of a package picks up the new release, for example by bumping its
  own pinned dependency on it. It does not upload it.

### 2c. Consumers act on releases
For each new release on its target's feed, the consumer seat:
1. verifies the signature and the provenance: the gold commit it was built from is on `main`;
2. deploys it;
3. reads the target back;
4. rolls back to the previous release if a readback fails;
5. tells the producer and the Architect the outcome.

**Its daily operations then use that release.**

**Consumer role runs are programmatic jobs,** a launchd job or a Pomar job. They are not tool calls inside a Claude
session. A session's safety check rightly refuses production deploys, and a consumer must not depend on a person
approving one.

## 3. The executor: one release path

### 3a. One shared release-on-merge component
RULING-471 section 4 names one release path, and zeocore builds it as a generic, shared workflow. It covers the
version computation, the tag, the changelog, the signing hook, the release event, and the PyPI upload as an option.
**A repository uses it unchanged.** Its own release file names the options it uses, and is not something a seat edits
per release.

**It holds when all of these are true:**
- **its only trigger is a push to gold `main`.** No `workflow_dispatch`, no tag trigger and no pull-request trigger, so
  neither a seat nor a writer can cut a release by hand;
- **it releases exactly the commit `main` points to,** and takes no version, commit or build as input;
- **the PyPI upload, where used:**
  - runs in an environment named `pypi`, which deploys from `main` only, has no required reviewers and has admin bypass
    off;
  - publishes by **PyPI trusted publishing**, bound to the repository, the shared workflow and the `pypi` environment;
  - stores no PyPI token anywhere;
- **a `v*` tag ruleset** restricts update and deletion, with no bypass actor and no creation rule;
- **no signing key ever becomes a GitHub Actions secret** (section 3b).

### 3b. Where it runs, and how releases are signed
- **On public gold,** it runs as the repository's own GitHub Actions workflow on `main`, which RULING-467 amendment 3
  allows.
- **On private gold, the records repositories included,** RULING-467 keeps Actions off and holds no workflow files, and
  that stands. There the same shared component runs on Pomar, triggered by gold `main` moving, with the same rules.
- **Python packages on PyPI:** PyPI trusted publishing's attestation is the signature. It is made with Sigstore and bound
  to the repository, the workflow and the environment. No Keychain key is involved, and the GitHub-hosted runner holds
  none.
- **Runnables,** meaning binaries, apps and site bundles, are signed where the key is in custody: by Pomar's signed build
  on its macOS host. That build is the release step for those targets. On public gold it is triggered by the release
  event, and on private gold by `main` moving.
- **The org's sign-all-runnables rule is met this way.**

### 3c. Consumers and the reserved veto
- **Each target's consumer is named in `actors.yaml`.** Its deploy credentials are its own, held where RULING-471 puts
  credentials, never in a producer's user. One consumer component serves every target, as section 4's one deploy
  mechanism; ZEO-RT checks each target's design against it. profrod's Hetzner deploy chain stays a named, expiring
  transition until then.
- **The executor's definition is a reserved path:** the shared release component, each repository's release file and
  `pypi` environment, and each consumer's deploy configuration. **This is the operator's rare veto on changes to the
  executor itself,** not a per-release act. Releases and deploys never wait for him.

## 4. What review must now catch

The operator's release check moves into review, because every merge releases. Before the Architect approves any PR,
the approval must cover:
1. the build and the project's gate pass on the PR's exact head;
2. the declared release field is absent, meaning a patch release, or names a minor or major increment the change
   justifies;
3. the PR's title and description are fit to stand as its changelog entry;
4. no new dependency arrives without the operator's dependency checkpoint;
5. nothing private ships: no key, no internal path, and no private data in a public package, site or app;
6. for a deploy target, the target's own pre-release checks pass on the exact head. For profrod-site, that includes its
   brand and editorial surface checks.

**A wrong approval releases,** and downstream steps and consumers act on it. Section 5 names it.

## 5. The limit, named

- **Every merge to a PyPI target publishes a new version.** A PyPI publish cannot be taken back: a release can be
  yanked, but its version number is spent.
- **A deploy can be rolled back,** and the consumer does so on a failed readback. A wrong release that passes its
  readbacks stays live until the next release or a revert. A revert is itself a merge, and so a new release.
- **The gate is the review and the merge.** There is no second human step, by the operator's choice.
- **Provenance binds what runs to what was reviewed:**
  - trusted publishing ties a PyPI release to the repository, the shared workflow and the environment;
  - consumers deploy only signed releases built from a gold `main` commit.

  So neither a fork nor a checkout reaches PyPI or a live target.
- **Interim risk, until a repository has the gold rulesets of RULING-467 amendment 3:** today, anyone with write access
  can push to gold `main` directly. That includes `matorclawson`, which every seat on matormini holds. So a change
  pushed straight to `main`, with no PR and no review, would be released and acted on. **Section 6 holds each
  repository until its rulesets read back.** Without that condition, the rule would take effect at signature, and that
  risk would be the operator's to accept.
- **`matorclawson`'s Admin on zeocore** (the Architect's finding of 2026-10-12) would let it change zeocore's rulesets
  and environment. Section 6 requires it removed first.

## 6. Coming into force

1. **The operator signs this exact text:** his written "signed" with this file's sha256, recorded as a receipt.
2. **Then each golden repository is in force once all of these read back:**
   - **every repository:**
     - the gold rulesets: only the merger updates `main`, a PR is required, and checks and reviews have no bypass
       (RULING-467 amendment 3, section 2);
     - `matorclawson` is not an admin on it;
     - it uses the shared release component of section 3a unchanged, triggered only by gold `main`;
     - the `v*` tag ruleset restricts update and deletion, with no bypass actor;
     - the executor's files are on the reserved list;
   - **a PyPI target, recorded by zeocore:**
     - the `pypi` environment allows deployment from `main` only, with no reviewers and admin bypass off;
     - the trusted publisher names the repository, the shared workflow and the `pypi` environment, and no longer
       accepts any environment. zeocreator's publisher accepts any environment today;
   - **a deploy target, recorded by its producer and consumer:**
     - its release feed lists each release with its gold commit;
     - its consumer seat is named in `actors.yaml`;
     - the consumer refuses an unsigned release, and a release built from a commit not on `main`, against a
       non-production target;
     - its rollback restores the previous release, against a non-production target.
3. **The first release under the rule is recorded as the proof receipt:** from the merge, through the release, to
   PyPI or the live target where there is one.
4. **If a release, or a step downstream of it, fails under the rule,** that repository is suspended back to section 3a
   until the cause is fixed and the conditions read back again. The owner records it, and the Architect is told.
5. **Until a repository is in force,** section 3a and the section 3 deploy row apply to it as signed.

## 7. Consequences

- **RULING-471's section 3 row** "other deploys, and tags on gold: only the operator" reads "other deploys, and tags
  on gold: only the operator, except the releases, `v<version>` tags, downstream steps and consumer deploys of
  amendment 1".
- **RULING-471's sentence after section 3b,** "Tags on gold are the operator's alone", gains the same exception.
- **RULING-467's conformance clause** "no automated identity creates a tag on gold" gains the same exception: the
  shared release component creates `v<version>` tags on gold `main`.
- **Signing this text is the operator's standing rule for every golden repository.** When ZEOconnect's
  standing-approvals record (RULING-471 section 3b) exists, it records the same rule, and does not need a second act from him.
- **`actors.yaml` carries the role field,** producer or consumer, one per seat per target. ZEO-RT adds it.
- **Hand-bumped versions and per-release edits of a release file end** wherever a repository comes into force.
- **The PyPI delegation design of 2026-10-11** (`RUNBOOK-pypi-release-delegation-2026-10-11.md`) is replaced: no
  `zeo-release` App, no reviewer on the `pypi` environment, and no `approve` step. Its trusted-publishing part carries
  forward.
