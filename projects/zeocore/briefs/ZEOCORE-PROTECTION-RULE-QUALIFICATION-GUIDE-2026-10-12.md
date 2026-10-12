# Qualifying an App as the deployment protection rule: the operator's test setup

**Rev:** b · **Created:** 2026-10-12 · **Seat:** zeocore · **For:** the operator, through the Architect · **Serves:** ZEOCORE-SOW-30 §3.1, open question `zeocore#30#protection-rule-callback`.
**Requested by:** the operator, 2026-10-12 about 02:23 UTC, answering "should zeocore write that setup as a guide in the org": "Yes, write the test guide (Recommended)" (relayed by the Architect, ans_0ac7774059949d68).

## What this tests, and why it needs you

SOW-30 makes the zeo-release App the only gate on the `pypi` environment. One fact can't be read from GitHub's docs: **whether the App can hold and release a run by polling GitHub and answering over REST, while its webhook deliveries go nowhere.** If it can, the executor needs no public receiver. If it can't, the design changes (SOW-30 §3.1).

App settings, repositories and environments are yours (RULING-471 §3), so you make the setup. zeocore runs the test and files the result into SOW-30 rev c before you rule. **Nothing here touches a golden repository, the `pypi` environment, a tag, a secret or the real zeo-release App.**

**The test uses a throwaway App, not zeo-release** (rev b, the Architect, ans_cc56a25650b520bb). An App's permissions hold on every installation that accepts them, so widening zeo-release would widen it on the golden repositories too, before SOW-30 is ruled. And zeo-release's key belongs to your custody or the future executor, never a seat (RULING-471 §3a and §6b). zeo-release changes only after you rule on SOW-30. Custom protection rules work on public repositories on any plan, so the test repository is public.

## The four steps

### 1. Create a public test repository

github.com/organizations/zeroemployeeorg → **New repository**:
- name `zeo-release-qual`, **Public**, tick **Add a README file**;
- then **Settings → Collaborators and teams → Add people**: `matorclawson`, role **Write**. This lets zeocore start the test workflow on this repository only.

**Grants:** a throwaway repository with nothing in it, and matorclawson write access to it alone. matorclawson gets nothing on any golden repository (ruling r7).
**Undo:** **Settings → Delete this repository**.

### 2. Create a throwaway test App, and install it on the test repository only

github.com/settings/apps → **New GitHub App**:
- **GitHub App name:** `zeo-release-qual-test`. **Homepage URL:** `https://github.com/zeroemployeeorg/zeo-release-qual`.
- **Webhook:** tick **Active**. **Webhook URL:** `https://zeo-release-qual.invalid/hook`. Leave **Secret** empty. The `.invalid` name never resolves, so deliveries go nowhere; that is the condition under test. If GitHub refuses that URL, use `https://example.com/zeo-release-qual`; deliveries then carry only this public test repository's run metadata.
- **Repository permissions:** **Actions: Read-only** and **Deployments: Read and write**. Metadata: Read-only is added by GitHub. Nothing else.
- **Subscribe to events:** tick **Deployment protection rule**.
- **Where can this GitHub App be installed?** **Any account**, because the App is owned by rodriveracom and the repository is zeroemployeeorg's.
- **Create GitHub App.**

Then:
- **Install it on the test repository only:** the new App's page → **Install App** → **zeroemployeeorg** → **Only select repositories** → `zeo-release-qual` → **Install**.
- **Generate its key for the test:** the App's page → **Private keys** → **Generate a private key**. Save the downloaded `.pem` as `/Volumes/ZeoWork/tmp/zeo-release-qual-test.pem`, mode 0600, outside every repository. Tell the Architect that path and the App's id (shown on the App's page). zeocore reads the key from that file for the test run only, never copies it, and never writes it into a record or a message.

**Grants:** an App that exists only for this test, installed only on `zeo-release-qual`, which can read that repository's Actions runs and answer its deployment protection rules. It reaches no golden repository. zeo-release is untouched.
**Undo:** the App's page → **Advanced** → **Delete GitHub App**. That uninstalls it and invalidates its key. Then delete the `.pem` file.

### 3. Create the `qual` environment

zeroemployeeorg/zeo-release-qual → **Settings → Environments → New environment**, name `qual` → **Configure environment**:
- **Deployment protection rules:** tick **zeo-release-qual-test**. Tick nothing else: no required reviewers, no wait timer.
- **Allow administrators to bypass configured protection rules:** **unticked**.
- **Deployment branches and tags:** **Selected branches and tags** → add `main`.
- **Save protection rules.**

If zeo-release-qual-test isn't offered under Deployment protection rules, step 2 hasn't taken effect yet: check the event subscription and the accepted permissions. That alone is a result worth sending.

**Grants:** the test App decides when a `qual` deployment runs. Nothing else.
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

zeocore, as matorclawson and with an installation token minted from the test App's key file (step 2):
1. **Starts a run:** `POST /repos/zeroemployeeorg/zeo-release-qual/actions/workflows/qual.yml/dispatches` on `main`.
2. **Holds:** checks the run waits on `qual`, by polling `GET .../actions/runs?status=waiting`.
3. **Others can't approve:** as matorclawson, `POST .../actions/runs/{run_id}/pending_deployments` with `approved` must be refused.
4. **Approves:** with the test App's token, `POST .../actions/runs/{run_id}/deployment_protection_rule` with `environment_name: qual`, `state: approved`. The job must then run.
5. **Rejects:** a second run, answered with `state: rejected`, must not run.

**It qualifies** if 2 to 5 all hold with the webhook going nowhere. Either way, the result and each call's status go into SOW-30 rev c, for the Architect to bring to you.

## Afterwards

**When the test is done, delete the test App** (step 2's undo), whatever the result. Then undo steps 1, 3 and 4, or keep the repository for a later re-qualification with a new throwaway App. The production setup is a separate step list (SOW-30 §5): zeo-release changes only there, after you rule. Nothing in this guide is a production setting.
