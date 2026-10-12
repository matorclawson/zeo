---
ruling: 471
amendment: 1
genre: ruling-draft
title: "PyPI release on merge: for zeocore, zeocreator and sovereign-agent, a reviewed version bump that lands on gold main is published to PyPI and tagged by that repository's own release workflow, running only on main; no seat action and no operator click"
authority: operator
status: DRAFT
revision: 1
supersedes: none
drafted_by: zeo-ledger
created: '2026-10-12'
updated: '2026-10-12'
amends: "ruling/RULING-471-one-actor-permissions-policy.md section 3a, and the sentence after section 3b that tags on gold are the operator's alone; and ruling/RULING-467-golden-repos.md's conformance clause 'no automated identity creates a tag on gold'; each for the three PyPI targets named here only"
requested_by: "the operator, 2026-10-12 about 03:33 UTC, choosing 'Release on merge (Recommended)' for PyPI, and about 03:35 UTC: 'once something is merged there, it must be clean and ready, i don't want to be handling releases myself, it is a waste of time'; both relayed by the Architect (msg-architect-20261012T033413Z-1df08a, msg-architect-20261012T033438Z-6969ba)"
in_force: "only when the operator signs this exact text; then for each target only once section 5's conditions for that target are recorded as met"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 1, not in force · **Amends:** RULING-471 section 3a, and the gold-tag sentences of RULING-471 and RULING-467

# RULING-471, amendment 1, draft r1: PyPI release on merge

## 1. The rule

**For each of these three targets, the operator's standing rule under section 3a is "release on merge":**
- `zeroemployeeorg/zeocore`;
- `zeroemployeeorg/zeocreator`;
- `profrodai/sovereign-agent`.

When a commit that changes the package's version lands on that repository's gold `main`, its release workflow:
1. builds the package from that commit;
2. publishes it to PyPI;
3. creates the tag `v<version>` on that commit.

No seat acts, and the operator clicks nothing.

**Every other target keeps section 3a as signed.**

## 2. The executor

**The executor is the repository's own GitHub Actions release workflow, and nothing else.** It holds when all of these
are true:
- the workflow is triggered **only by a push to `main`**: no `workflow_dispatch`, no tag trigger and no pull-request
  trigger, so neither a seat nor a writer can start a release by hand;
- its publish job runs in an environment named `pypi`, which:
  - deploys from `main` only;
  - has no required reviewers;
  - has admin bypass off;
- it publishes by **PyPI trusted publishing**, bound to this repository, this workflow file and the `pypi` environment.
  No PyPI token is stored anywhere;
- it creates the `v<version>` tag with the workflow's own token;
- a `v*` tag ruleset on the repository restricts creation, update and deletion, with that workflow as the only actor
  allowed to create;
- it publishes only when the version differs from every version already on PyPI. A push to `main` that does not change
  the version publishes nothing;
- the workflow file and the `pypi` environment's configuration are reserved paths: changing the executor needs the
  operator's code-owner approval, as every reserved change does.

**Neither the authoring seat nor any builder promotes,** as section 3a says. The merge is the promotion.

## 3. What review must now catch

The operator's release check moves into review. Before the Architect approves a PR that changes the version, the
approval must cover:
1. the new version follows the last version on PyPI, by the project's own versioning rule;
2. the package builds, and the project's gate passes, on the PR's exact head;
3. the change log names what the release carries;
4. no new dependency arrives without the operator's dependency checkpoint;
5. nothing in the release is private: no key, no internal path and no private data in a public package.

**A wrong approval releases.** Section 4 names it.

## 4. The limit, named

- **A publish cannot be taken back.** PyPI allows a release to be yanked, but its version number is spent. So a wrong
  approval on a version bump costs more than a wrong approval elsewhere: a yank and a new version.
- **The gate is the review and the merge.** There is no second human step, by the operator's choice.
- **Trusted publishing binds a release to the repository, the workflow and the environment,** so a fork, another
  workflow, or a run outside `main` cannot publish.
- **Interim risk, until the gold rulesets of RULING-467 amendment 3 exist on the target:** today, anyone with write
  access can push to gold `main` directly. That includes `matorclawson`, which every seat on matormini holds. So a
  version bump pushed straight to `main`, with no PR and no review, would be published. **This is why section 5 holds
  each target until its rulesets read back.** Without that condition, the rule would take effect at signature, and
  that risk would be the operator's to accept.
- **`matorclawson`'s Admin on zeocore** (the Architect's finding of 2026-10-12) would let it change zeocore's
  rulesets and environment. Section 5 requires it removed first.

## 5. Coming into force

1. **The operator signs this exact text:** his written "signed" with this file's sha256, recorded as a receipt.
2. **Then, for each target, once all of these are recorded by zeocore and read back:**
   - the release workflow matches section 2, read from that repository's `main`;
   - the `pypi` environment allows deployment from `main` only, with no reviewers and admin bypass off;
   - the PyPI trusted publisher names this repository, this workflow and the `pypi` environment, and no longer
     accepts any environment. zeocreator's publisher accepts any environment today;
   - the `v*` tag ruleset allows only the workflow to create tags;
   - **the gold rulesets read back:** only the merger updates `main`, a PR is required, and checks and reviews have
     no bypass (RULING-467 amendment 3, section 2);
   - `matorclawson` is not an admin on the repository;
   - a first release under the rule is observed end to end, from the merge to the PyPI page and the tag, and recorded
     as a receipt.
3. **Until a target meets them,** section 3a applies to it as signed.

## 6. Consequences

- **RULING-471's sentence after section 3b,** "Tags on gold are the operator's alone", reads "Tags on gold are the
  operator's alone, except the `v<version>` tags that a PyPI target's own release workflow creates on `main` under
  amendment 1".
- **RULING-467's conformance clause** "no automated identity creates a tag on gold" gains the same exception, for these
  three targets only.
- **The PyPI delegation design of 2026-10-11** (`RUNBOOK-pypi-release-delegation-2026-10-11.md`) is replaced for these
  targets: no `zeo-release` App, no reviewer on the `pypi` environment, and no `approve` step. Its tag-ruleset and
  trusted-publishing parts carry forward.
- **`rodriveracom/zero-employee`,** now zeoruntime with Go releases only, is not a PyPI target.
