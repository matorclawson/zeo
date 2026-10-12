---
sow: zeocore
n: 30
rev: a
supersedes: ZEOCORE-SOW-29-checking-the-release-bypass-list-without-agent-admin.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-12
updated: 2026-10-12
requested_by: "the operator, 2026-10-12: 'you should do a release of zeocore ... also coordinate with the architect such that you can handle releases on your own without requiring my approval'; the Architect, ans_9b30763f86487762: tags on gold are the operator's alone under RULING-471, so write the operator's two steps for this release as an exact guide, and send ZEOCORE-SOW-30, PyPI promotion under 471 §3a"
cites: "RULING-471 (in force; signed 2026-10-12 01:09 UTC; filed on records/zeo-ledger ef8e1aa1, sha256 503e969c...) §1, §3 table, §3a and §3b; standing-approvals design rev d (32b206b6, sha256 1b061700...) §2 and §3; ZEOCORE-SOW-26 to SOW-29; zeocore #111"
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) the operator tags and approves 0.15.0 by §1, and zeocore verifies it; (2) the Architect and the operator accept §2 to §5's design; (3) zeo-rt creates zs-release and zeocore builds the executor; (4) the first release promoted under a standing rule with no operator click
next_three_acts: ["file §1's exact commit once zeocore #111 merges", "the Architect puts §2 to §5 to the operator as one step list", "build the executor once the design and its open questions are settled"]
done_when: "a zeocore release reaches PyPI under the operator's standing promotion_rule, through the protected executor, with no per-release operator act and no gold tag made by anyone but the operator"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow30
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow30-pypi-promotion-under-471
last_host: matormini
last_head_sow_repo: 9411f201f01acd27c6593dd4ea1793e808d11de9
last_head_work_repo: 95d05fab
open_questions:
  - id: zeocore#30#pypi-build-evidence
    q: "how rev d's requires.build (CI must reproduce the manifest's unsigned digests) reads for pypi.publish, where the wheel and sdist are built inside the publish workflow: zeocore proposes that the build is the publish job itself, its output digests are recorded and must equal PyPI's files, and PyPI's attestations bind them to the commit and workflow. It needs the operator's or ZEOconnect's reading"
    status: OPEN
  - id: zeocore#30#protection-rule-callback
    q: "whether GitHub lets a custom deployment protection rule App be enabled and answered by polling (GET pending_deployments, then POST deployment_protection_rule) with no public webhook endpoint, or needs one. To qualify on a test repository first"
    status: OPEN
  - id: zeocore#30#standing-rule-read
    q: "the ZEOconnect read the executor uses for the current promotion_rule record with its (record_id, revision, record_sha256) triple, as kind:app zs-release; rev d says the read API returns it, but no operation is named yet"
    status: OPEN
---

# ZEOCORE-SOW-30: PyPI promotion under RULING-471 §3a

This file supersedes ZEOCORE-SOW-29 and changes no existing file. It replaces SOW-28's delegation design, under which the zeo-release App tagged and matorclawson approved. That design predates RULING-471, and doesn't fit it.

## 1. This release, 0.15.0: the operator's two steps

Tags on gold are the operator's alone (RULING-471 §3 table). So 0.15.0 is published the existing way. zeocore adds checks before and after.

**Before**, zeocore, once #111 merges:
- run `zeocore release pypi plan` against the merge commit, and send the operator its answer;
- confirm the commit is on main, `pyproject.toml`, `release.yaml` and `CHANGELOG.md` all name 0.15.0, PyPI hasn't got it, and `v0.15.0` is absent.

**Step 1, the operator creates the tag** at #111's merge commit, `<M>`. zeocore files the exact 40-hex value here once #111 merges. Either:
- **command line**, signed in as rodriveracom: `gh api -X POST repos/zeroemployeeorg/zeocore/git/refs -f ref=refs/tags/v0.15.0 -f sha=<M>`;
- **or GitHub**: zeroemployeeorg/zeocore → **Releases** → **Draft a new release** → **Choose a tag**, type `v0.15.0`, then **Create new tag** → **Target**: the commit `<M>`, which is main's head right after the merge → **Publish release**.

**Step 2, the operator approves the run.** The tag starts the **Publish** workflow. Open zeroemployeeorg/zeocore → **Actions** → **Publish**, and choose the run for `v0.15.0`, whose commit is `<M>`. Then **Review deployments** → tick **pypi** → **Approve and deploy**. Approve only a run whose tag is `v0.15.0` and whose commit is `<M>`.

**After**, zeocore runs `zeocore release pypi reconcile` until it answers `published`, then `verify`. `verify` checks that PyPI lists 0.15.0's wheel and sdist, each attested by GitHub, `zeroemployeeorg/zeocore`, `publish.yml` and `pypi`, with an attestation subject equal to its digest. The result goes to the operator through the Architect, and the consumers (zeocreator, zeonewsroom, ZEOconnect and ZBS) are told.

## 2. Under §3a: who promotes, and from what

- **The standing rule.** The operator writes it once per target, in ZEOconnect's WEB page. It is a rev d `promotion_rule`, with scope target `pypi:zeocore`, action `pypi.publish`, and `source_repository_id` the id of zeroemployeeorg/zeocore. Its `requires` are:
  - `manifest`: the reviewed `release.yaml` merged on main at a named commit;
  - `review`: `architect/approve` on the exact merged head;
  - `ci`: the gate checks on that head;
  - `build` and `signing`: see §4.

  It is append-only and receipted, and only the operator can write it.
- **The protected executor:** a service user, `zs-release`, on matormini. Not a seat, not a builder:
  - ZEO-RT creates it and runs it under launchd.
  - It is installed only from a reviewed, released zeocore, never a checkout.
  - Its code, configuration, input resolution and key custody are owned so that no seat can write them, as rev d §3 and client-access §9 require.
  - It holds two credentials in its own custody, in its own Keychain or its named 0600 session file:
    - its own ZEOconnect grant, as `kind: app`, with its own OS identity;
    - the zeo-release App's key, kept per user, as r7 §6b says.
- **What it does, for each qualifying release:**
  - it reads the current `promotion_rule` with its `(record_id, revision, record_sha256)` triple;
  - it checks the release against every `requires` on the exact commit;
  - it starts the publish;
  - it answers the deployment gate (§3);
  - it reconciles, then verifies.

  Every receipt cites the rule's triple, the commit and the digests. With no current rule, nothing is promoted.

## 3. What replaces the human reviewer, and the tag

GitHub's `pypi` environment accepts only users or teams as required reviewers, or a **custom deployment protection rule**: a GitHub App that GitHub asks to approve or reject each deployment. The gate becomes that App:
- **The `pypi` environment:**
  - no required reviewers;
  - custom deployment protection rule: **zeo-release**;
  - admin bypass off;
  - deployment branches: `main` only.

  GitHub then runs no PyPI deployment until zeo-release approves it, and zeo-release's key is only in `zs-release`'s custody.
- **No gold tag.** Tags on gold stay the operator's alone, so promotion doesn't use one. `publish.yml` gains a `workflow_dispatch` input, `commit` (40 hex):
  - the executor dispatches it on `main`;
  - the job checks out exactly that commit, and refuses unless the commit is on main and `release.yaml` names the version;
  - the executor approves the deployment only for the run of that commit, and only once.

  PyPI's attestation binds the files to the commit and the workflow. The operator may tag the commit afterwards, for the record. Nothing depends on it.
- **zeo-release's permissions** narrow to Actions: write (dispatch), Deployments: read and write (the protection rule) and Contents: read, with **no Contents: write**. It can't create a tag or push.
- **The `v*` tag ruleset** stays as SOW-29 has it: tags restricted, the operator's to make.

## 4. Build and signing evidence for `pypi.publish` (`zeocore#30#pypi-build-evidence`)

rev d's `build` requires CI to reproduce the manifest's unsigned digests. A Python distribution is built inside the publish job, so no digest exists before it. zeocore proposes, for `pypi.publish` only:
- the build is the publish job itself, on the exact commit;
- its output digests are recorded, and must equal PyPI's files afterwards;
- `signing` is PyPI's trusted-publishing attestation, checked by `verify` for publisher and subject digest.

That reading is the operator's, or ZEOconnect's as the design's owner.

## 5. The one-time setup, for the Architect's step list

1. **The operator** writes the `promotion_rule` for `pypi:zeocore` in WEB (§2).
2. **ZEO-RT** creates `zs-release` and installs the executor from a released zeocore.
3. **The operator** sets zeo-release's permissions (§3), installs it on zeroemployeeorg/zeocore only, and gives its key to `zs-release`'s custody, never a seat's.
4. **The operator** sets the `pypi` environment (§3) and keeps the `v*` tag ruleset.
5. **zeocore** ships `publish.yml`'s dispatch input in a reviewed PR, and the executor (`zeocore release promote`) behind it.

Steps 1 to 4 are the operator's and ZEO-RT's, because settings, rulesets and keys are the operator's (RULING-471 §3). After them, a release needs no operator act. zeocreator and sovereign-agent follow the same pattern, each under its own rule.

## 6. Status

2026-10-12: filed for the Architect and the operator. §1 gets its exact commit once #111 merges. The executor isn't built until §2 to §5 and the open questions are settled.
