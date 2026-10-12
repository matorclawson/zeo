# Qualifying zeo-release as a deployment protection rule: the operator's test setup

**Created:** 2026-10-12 · **Seat:** zeocore · **For:** the operator, through the Architect · **Serves:** ZEOCORE-SOW-30 §3.1, open question `zeocore#30#protection-rule-callback`.
**Requested by:** the operator, 2026-10-12 about 02:23 UTC, answering "should zeocore write that setup as a guide in the org": "Yes, write the test guide (Recommended)" (relayed by the Architect, ans_0ac7774059949d68).

## What this tests, and why it needs you

SOW-30 makes the zeo-release App the only gate on the `pypi` environment. One fact can't be read from GitHub's docs: **whether the App can hold and release a run by polling GitHub and answering over REST, while its webhook deliveries go nowhere.** If it can, the executor needs no public receiver. If it can't, the design changes (SOW-30 §3.1).

App settings, repositories and environments are yours (RULING-471 §3), so you make the setup. zeocore runs the test and files the result into SOW-30 rev c before you rule. **Nothing here touches a golden repository, the `pypi` environment, a tag or a secret.**

Read 2026-10-12: zeo-release (App 5279316, owned by rodriveracom) has Contents: write and Metadata: read, and subscribes to no events. Custom protection rules work on public repositories on any plan, so the test repository is public.

## The four steps

### 1. Create a public test repository

github.com/organizations/zeroemployeeorg → **New repository**:
- name `zeo-release-qual`, **Public**, tick **Add a README file**;
- then **Settings → Collaborators and teams → Add people**: `matorclawson`, role **Write**. This lets zeocore start the test workflow on this repository only.

**Grants:** a throwaway repository with nothing in it, and matorclawson write access to it alone. matorclawson gets nothing on any golden repository (ruling r7).
**Undo:** **Settings → Delete this repository**.

### 2. Give zeo-release the protection-rule permission and event

github.com/settings/apps → **zeo-release** → **Edit**:
- **Webhook:** tick **Active**. **Webhook URL:** `https://zeo-release-qual.invalid/hook`. Leave **Secret** empty. The `.invalid` name never resolves, so deliveries go nowhere; that is the condition under test. If GitHub refuses that URL, use `https://example.com/zeo-release-qual`; deliveries then carry only this public test repository's run metadata.
- **Permissions & events → Repository permissions:** **Actions: Read-only** and **Deployments: Read and write**. Leave Contents and Metadata as they are.
- **Subscribe to events:** tick **Deployment protection rule**.
- **Save changes.**

Then accept the new permissions for the installation: github.com/organizations/zeroemployeeorg/settings/installations → **zeo-release** → **Configure** → **Review request** → **Accept new permissions**. On the same page, under **Repository access**, add `zeo-release-qual`.

**Grants:** zeo-release can read Actions runs and answer deployment protection rules in the repositories it is installed on. The rule only applies where an environment names it, and step 3 names it only on `qual`. The installation's other repositories see no change in behaviour. The App can't approve a `pypi` run, because `pypi`'s rule is still required reviewers.
**Undo:** the same Edit page: untick **Deployment protection rule**, set Actions and Deployments to **No access**, untick webhook **Active**, and save. Remove `zeo-release-qual` from Repository access.

### 3. Create the `qual` environment

zeroemployeeorg/zeo-release-qual → **Settings → Environments → New environment**, name `qual` → **Configure environment**:
- **Deployment protection rules:** tick **zeo-release**. Tick nothing else: no required reviewers, no wait timer.
- **Allow administrators to bypass configured protection rules:** **unticked**.
- **Deployment branches and tags:** **Selected branches and tags** → add `main`.
- **Save protection rules.**

If zeo-release isn't offered under Deployment protection rules, step 2 hasn't taken effect yet: check the event subscription and the accepted permissions. That alone is a result worth sending.

**Grants:** zeo-release decides when a `qual` deployment runs. Nothing else.
**Undo:** **Environments → qual → Delete environment** (or step 1's undo removes everything).

### 4. Add the trivial deploy workflow

zeroemployeeorg/zeo-release-qual → **Add file → Create new file**, path `.github/workflows/qual.yml`, content exactly:

```yaml
name: qual
on: workflow_dispatch
permissions: {}
jobs:
  deploy:
    runs-on: ubuntu-latest
    environment: qual
    steps:
      - run: echo "qual deployment ran for $GITHUB_SHA"
```

→ **Commit changes** directly to `main`. This is a test repository, so a direct commit is fine.

**Grants:** a manually started job that prints one line and holds no permissions and no secrets.
**Undo:** delete the file, or step 1's undo.

Then tell the Architect it's done. Nothing else is needed from you.

## What zeocore then does, and what counts as qualified

zeocore, as matorclawson and with zeo-release's installation token through the existing token path (no new key is made or moved):
1. **Starts a run:** `POST /repos/zeroemployeeorg/zeo-release-qual/actions/workflows/qual.yml/dispatches` on `main`.
2. **Holds:** checks the run waits on `qual`, by polling `GET .../actions/runs?status=waiting`.
3. **Others can't approve:** as matorclawson, `POST .../actions/runs/{run_id}/pending_deployments` with `approved` must be refused.
4. **Approves:** with the App's token, `POST .../actions/runs/{run_id}/deployment_protection_rule` with `environment_name: qual`, `state: approved`. The job must then run.
5. **Rejects:** a second run, answered with `state: rejected`, must not run.

**It qualifies** if 2 to 5 all hold with the webhook going nowhere. Either way, the result and each call's status go into SOW-30 rev c, for the Architect to bring to you.

## Afterwards

Once you've ruled on SOW-30, undo steps 1 to 4 in reverse, or keep the repository for the next re-qualification. The production setup is a separate step list (SOW-30 §5). It narrows zeo-release's permissions and removes Contents: write. Nothing in this guide is a production setting.
