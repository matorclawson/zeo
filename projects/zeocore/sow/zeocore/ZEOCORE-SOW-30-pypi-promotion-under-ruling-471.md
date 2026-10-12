---
sow: zeocore
n: 30
rev: b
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
next_three_acts: ["the operator tags v0.15.0 at f15d7222 and approves the pypi run (§1)", "the Architect puts §2 to §5 to the operator as one step list", "build the executor once the design and its open questions are settled"]
done_when: "a zeocore release reaches PyPI under the operator's standing promotion_rule, through the protected executor, with no per-release operator act and no gold tag made by anyone but the operator"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow30
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow30-pypi-promotion-under-471
last_host: matormini
last_head_sow_repo: 9411f201f01acd27c6593dd4ea1793e808d11de9
last_head_work_repo: f15d7222c71419c3e1f540cc6deda397b4217da7
open_questions:
  - id: zeocore#30#pypi-build-evidence
    q: "how rev d's requires.build (CI must reproduce the manifest's unsigned digests) reads for pypi.publish, where the wheel and sdist are built inside the publish workflow: zeocore proposes that the build is the publish job itself, its output digests are recorded and must equal PyPI's files, and PyPI's attestations bind them to the commit and workflow. It needs the operator's or ZEOconnect's reading"
    status: OPEN
  - id: zeocore#30#protection-rule-callback
    q: "GitHub's docs, read 2026-10-12, say: the App must subscribe to the deployment_protection_rule event, which needs a webhook URL in its settings; and it answers with POST /repos/{owner}/{repo}/actions/runs/{run_id}/deployment_protection_rule, keyed by the run id, not by a callback URL. Open: whether a rule whose webhook deliveries go nowhere still holds runs for the App and accepts a REST answer found by polling. To qualify on a test repository (§3.1)"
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

**Checked 2026-10-12, after #111 merged.** #111's merge commit is **`f15d7222c71419c3e1f540cc6deda397b4217da7`**, and it is `main`'s head. Its tree is byte-identical to the head the Architect approved, `95d05fab`; the merge's second parent, `62f9c7d5`, only brought main into the branch. At `f15d7222c71419c3e1f540cc6deda397b4217da7`, `pyproject.toml`, `release.yaml` and `CHANGELOG.md` all name 0.15.0. PyPI answers 404 for 0.15.0, and `v0.15.0` doesn't exist. `zeocore release pypi plan` on that commit answers `planned`, stage `create-tag`: *apply would create v0.15.0*. That is the operator's step 1.

**Step 1, the operator creates the tag** at #111's merge commit, `f15d7222c71419c3e1f540cc6deda397b4217da7`. Either:
- **command line**, signed in as rodriveracom: `gh api -X POST repos/zeroemployeeorg/zeocore/git/refs -f ref=refs/tags/v0.15.0 -f sha=f15d7222c71419c3e1f540cc6deda397b4217da7`;
- **or GitHub**: zeroemployeeorg/zeocore → **Releases** → **Draft a new release** → **Choose a tag**, type `v0.15.0`, then **Create new tag** → **Target**: the commit `f15d7222c71419c3e1f540cc6deda397b4217da7`, which is main's head right after the merge → **Publish release**.

The command line is the cleaner way. The Releases page creates the GitHub Release as well, so `publish.yml`'s own `github-release` job then fails with *already exists*. PyPI is unaffected, but the run shows red, and the page's notes have to be `RELEASE_NOTES.md` by hand.

**Step 2, the operator approves the run.** The tag starts the **Publish** workflow. Open zeroemployeeorg/zeocore → **Actions** → **Publish**, and choose the run for `v0.15.0`, whose commit is `f15d7222c71419c3e1f540cc6deda397b4217da7`. Then **Review deployments** → tick **pypi** → **Approve and deploy**. Approve only a run whose tag is `v0.15.0` and whose commit is `f15d7222c71419c3e1f540cc6deda397b4217da7`.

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

### 3.1 Qualifying the gate before the operator rules (the Architect's first medium)

**What the docs settle.** The App must subscribe to the `deployment_protection_rule` event, so its settings carry a webhook URL. It answers with `POST /repos/{owner}/{repo}/actions/runs/{run_id}/deployment_protection_rule`, with `environment_name`, `state` and `comment`, keyed by the run id. The docs name no callback URL for that call, and say an App can review only its own rules.

**What they don't settle.** Whether the executor can find waiting runs by polling (`GET /actions/runs?status=waiting`) and answer over REST while the webhook deliveries go nowhere. If it can't, the executor needs a receiver at a public URL. That would be ZEOconnect's public origin relaying over the tailnet, not a new public host, and the design changes.

**The test, which needs the operator because App settings are his.** The operator asked for it as a guide (2026-10-12, through the Architect, ans_0ac7774059949d68): `projects/zeocore/briefs/ZEOCORE-PROTECTION-RULE-QUALIFICATION-GUIDE-2026-10-12.md` gives each step, what it grants and how to undo it. In short:
1. a public test repository under zeroemployeeorg, not gold, with a `qual` environment whose only protection is the zeo-release rule;
2. zeo-release subscribed to the event, with its webhook URL set to a placeholder;
3. a trivial workflow that deploys to `qual`.

zeocore then polls and approves over REST. **It qualifies** if the run proceeds only after that approval, a rejection stops it, and nothing else can approve. Either way, the result goes into rev c before the operator rules.

### 3.2 What Actions: write could start (the Architect's second medium)

An installation token with Actions: write can dispatch any `workflow_dispatch` workflow in the repositories it is installed on. GitHub has no per-workflow scope. Read 2026-10-12:

| Repository | Workflow | What a dispatch can do |
|---|---|---|
| zeroemployeeorg/zeocore | `publish.yml` | publish to `pypi`, which waits on the protection rule; or to `testpypi`, which has **no protection today** |
| zeroemployeeorg/zeocore | `docs.yml` | deploy main's docs to GitHub Pages (`pages: write`) |
| zeroemployeeorg/zeocreator | `publish.yml` | as zeocore's |
| zeroemployeeorg/zeocreator | `docs.yml` | build the docs (`contents: write`) |
| profrodai/sovereign-agent | none | its `publish.yml` runs on tags only |

**How the executor stays bound to `publish.yml` and `pypi`:**
- **In code:** it dispatches only `publish.yml`, only with target `pypi` and an exact commit, and nothing else.
- **At GitHub, so a stolen key gains nothing:**
  - `testpypi` gets the same zeo-release protection rule. Or `publish.yml` drops its `testpypi` dispatch target, which is zeocore's own change.
  - `github-pages` gets the same rule. Even without it, `docs.yml` deploys only main's reviewed docs: it can't choose another source, and publishes nothing a seat wrote outside review.
- **The key itself** is in `zs-release`'s custody only.

Today, any account with write access can already dispatch both workflows, matorclawson included, and `testpypi` is unprotected for all of them. Closing that is worth doing whatever the operator rules. **zeocore closes it in its next zeocore PR, after #111,** by removing `publish.yml`'s `testpypi` target (the Architect, ans_0ac7774059949d68). `github-pages`' protection goes on the operator's step list (§5).

### 3.3 Finding a release without a tag (the Architect's low)

The release receipt names the exact commit, the rule's triple and the files' digests. zeocore files it in the records.

A file can't name the commit it is part of, so `CHANGELOG.md` and `RELEASE_NOTES.md` can't carry their own merge commit. They name the PR the release merged from instead, and the receipt maps that PR to its merge commit, `release.yaml`'s version and PyPI's files. PyPI's attestations also name the commit. The operator may still tag it afterwards, for the record.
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
4. **The operator** sets the `pypi` environment (§3), gives `github-pages` the same zeo-release rule (§3.2), and keeps the `v*` tag ruleset.
5. **zeocore** ships `publish.yml`'s dispatch input in a reviewed PR, and the executor (`zeocore release promote`) behind it.

Steps 1 to 4 are the operator's and ZEO-RT's, because settings, rulesets and keys are the operator's (RULING-471 §3). After them, a release needs no operator act. zeocreator and sovereign-agent follow the same pattern, each under its own rule.

## 6. Status

2026-10-12, rev b amended again while #860 is unmerged: §1 names #111's merge commit `f15d7222c71419c3e1f540cc6deda397b4217da7` and the plan's answer. The qualification guide is now rev b: it uses a throwaway test App, never zeo-release (the Architect, ans_cc56a25650b520bb).

2026-10-12, rev b amended while #860 is unmerged: §3.1 cites the operator's qualification guide; §3.2 commits zeocore to removing `testpypi` from `publish.yml` in its next PR; §5 adds `github-pages` to the step list.

2026-10-12, rev b: §3.1 records what GitHub's docs settle about the protection rule, and the live test that the operator's App settings make possible. §3.2 lists what Actions: write can start in the three repositories, and binds the executor to `publish.yml` and `pypi`. §3.3 covers finding a release without a tag.

2026-10-12, rev a: filed for the Architect and the operator. §1 gets its exact commit once #111 merges. The executor isn't built until §2 to §5 and the open questions are settled.
