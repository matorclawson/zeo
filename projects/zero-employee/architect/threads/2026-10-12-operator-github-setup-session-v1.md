# The operator's one GitHub setup session: v1 (being assembled)

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** DRAFT, assembling; the operator runs it only when the Architect marks it READY · **Author:** the Architect (runtime seat)

**Why:** the operator, 2026-10-12, verbatim:
- "I won't do prs anymore";
- "i don't want to be handling releases myself";
- "Prepare all the instructions for github in a dedicated doc";
- "My time is the most precious thing in this organization."

Everything below is a one-time act that only an owner or Admin of the repositories can do. After this session, merges, releases and deploys run without him:
- **the merger** merges what the Architect approved;
- **release-on-merge** publishes PyPI versions;
- **deploy-on-merge** updates profrod.ai and connect.zeo.ac.

Each section says what it grants, how to check it, and how to undo it. Sections are added by their owners and reviewed by the Architect before this file is marked READY.

| # | Section | Owner | State |
|---|---|---|---|
| 1 | gh `workflow` scope, and PR housekeeping for the Claude seats | Architect | **ready**: `GUIDE-fork-work-unblock-operator-v1-2026-10-12.md` |
| 2 | The approver App: the council's approval signal (the operator, 04:15 UTC: the council gives the greenlight, not the Architect) | Architect | **ready** below; key custody moves to the council's service user (zeo-rt section 5), pending amendment 3 r15 |
| 3 | mator-pr installations on the three accounts | Architect | **ready**: below (one ID received; two still needed) |
| 4 | PyPI: no reviewer, main only, and v tags that can't be moved or deleted (zeocore, zeocreator, sovereign-agent); then approve zeocore's release-on-merge workflow edit in its session; then fix zeocreator's PyPI publisher to environment `pypi` on pypi.org | zeocore | **ready**: `2026-10-12-setup-section-4-pypi-release-on-merge-zeocore-rev-b.md` (sha256 6dc7736c, rev b; zeocore's session could not commit it, so the Architect holds it) |
| 5 | The merger's Mac user (zs-zeomerger), its Keychain key and its launchd service; and the council's user zs-zeocouncil holding the approver key | zeo-rt | **accounts ready** (v3c, section 03cf7136, script 9f34bf73); key custody: a 0400 file in each role account home (operator chose 09:12 UTC); import lines and reboot proof pending (v3d) |
| 6 | The Architect's move to `za-architect` | zeo-rt | pending; source is setup guide v1 at f5e3e557 (sha 1d48bc50); under r15 it holds no approval key |
| 7 | Gold rulesets: update-only (merger is the only bypass) plus quality (no bypass) | zeo-rt | **ready** (c0b320fa, manifest a0abf109, with rulings 7a: latest-push off, zeocore admin downgrade first) |
| 8 | ZEOconnect: Google Internal app, LinkedIn, Meta, key pastes, TikTok application | zeoconnect | **ready**: final text, every path checked against official docs (org f22ec522, setup-section-8-connections.md, sha256 67db5cc7) |
| 9 | Two signatures: RULING-467 amendment 3 r16 (sha256 aa1028fb, org f8957047; the council approves PRs; approved 06:22 UTC), and RULING-471 amendment 1 r5 (sha256 8a24b73d, d3c2d5c3); then the one hand merge, zeomerger PR 1 at 8b2ddcac (approved 04:35 UTC, tests green) | zeo-ledger | **ready**: zeo-ledger setup section v8 (sha256 3335d271, org 75c342a6), which stops unless the head begins 8b2ddca |
| 10 | Actions on fork PRs for RasaHQ/rasa-community | Architect | **ready**: below |

---

## Section 2. The approver App

**Why:** the merger accepts an approval only as the `council/approve` commit status created by this App's numeric id. Its key lives only in the council's service user (amendment 3 r15). The Architect no longer approves. A seat holding the shared matorclawson login can set a status of the same name, but never as this App. That makes the approval unforgeable without taking you out of the loop (amendment 3 r14, option 2).

1. Signed in as **rodriveracom**, open https://github.com/settings/apps/new
2. Fill in the form:

| Field | Enter |
|---|---|
| GitHub App name | `mator-approver` (if it's taken, `mator-approver-zeo`). This is the name RULING-467 amendment 3 uses |
| Description | `Posts the council's council/approve status on reviewed PR heads. Nothing else.` |
| Homepage URL | `https://github.com/rodriveracom` |
| Callback URL, OAuth, Device Flow, Setup URL | empty, or not ticked |
| Webhook: Active | **untick it** |
| Repository permissions | **Commit statuses: Read and write**. Metadata: Read-only, which GitHub sets itself. Everything else: **No access** |
| Where can this GitHub App be installed? | **Any account** |

3. **Create GitHub App.** Write down its App ID and Client ID. **Don't generate a key yet.** Section 5 generates it straight into the council's role account `_zs-zeocouncil` (r16 calls it zs-zeocouncil; macOS role accounts carry a leading underscore).
4. Install it, choosing **Only select repositories** each time:
   - on **rodriveracom**: zeoconnect, zeonewsroom, zeobroadcastingstudio, zeobroadcastingstudio-assets, zeoapp, zeomessenger, zeo-site, zero-employee, zeocouncil, profrod-site, zeomerger;
   - on **zeroemployeeorg**: pomar, zeocreator, zeocore;
   - on **profrodai**: sovereign-agent.
5. Copy the three installation IDs.

**Check:** `curl -s https://api.github.com/apps/mator-approver` shows permissions `{"metadata":"read","statuses":"write"}` and no events.
**Undo:** the App's page → Advanced → Delete GitHub App.

## Section 3. mator-pr: confirm the three installations

mator-pr (App 5280408) was created at 01:45 UTC and matches the guide. One installation ID was reported: **170441777**, with its account not yet named. Open https://github.com/settings/installations and https://github.com/organizations/zeroemployeeorg/settings/installations, plus profrodai's equivalent. For each account, note mator-pr's installation ID, and install it where it's missing, as `GUIDE-mator-pr-app-operator-v1-2026-10-12.md` Part 2 describes.

**Send back:** `mator-pr: rodriveracom = ___, zeroemployeeorg = ___, profrodai = ___`

---

*Sections 4 to 9 are added here as their owners deliver them. The Architect checks every command, and marks this file READY once they are all in.*

## Section 4 progress (2026-10-12 about 03:55 UTC)
**Steps 1 and 2 are done.** The operator ran them, and the readback is recorded by the Architect: every pypi environment is `["branch_policy"]` with `["main"]` only, and the tag rulesets "release tags" are active, with ids 24907474 (zeocore), 24907478 (zeocreator) and 24907480 (sovereign-agent).

## Section 4b. zeocreator's PyPI trusted publisher (pypi.org, about 2 minutes)
Read from PyPI's provenance by zeocore (`ans_62154f109a1a80aa`): zeocreator 0.5.4 was published by `profrodai / zeocreator / publish.yml`, with **no environment**. The repository has moved to zeroemployeeorg, so its next publish fails until this is fixed. zeocore and sovereign-agent already name `pypi`, and need nothing.
1. Open https://pypi.org/manage/project/zeocreator/settings/publishing/ while signed in to PyPI as the project owner.
2. **Add a GitHub publisher:** Owner `zeroemployeeorg`, Repository `zeocreator`, Workflow `publish.yml`, Environment `pypi`. Click Add.
3. **Remove** the old entry `profrodai / zeocreator / publish.yml (Any environment)`.

**Check:** the page lists exactly one publisher, `zeroemployeeorg/zeocreator`, `publish.yml`, environment `pypi`. **Undo:** remove it and re-add the old one.

## Section 4c. One approval in zeocore's session (in person, about 1 minute)
zeocore's Claude session refuses, as "security weaken", the workflow edit that removes the human approval from releases. Only you can approve it. When zeocore says it is ready, attach to its session (`tmux -L zeo2 attach -t zeocore`). At its prompt, approve the release-on-merge edit to `.github/workflows/publish.yml` and `release-plan.yml`, then detach (Ctrl-b d). zeocore finishes, tests, and opens the PR. The merger merges it, and the next merge cuts the first automatic release.

## Section 8 fill-in lines (answer in the session, no separate message)
- Workspace domain the Google project sits under: ______
- YouTube channel owned by: [ ] your Workspace account directly  [ ] a Brand Account
- Notion pages, BigQuery datasets and Supabase projects ZEOconnect may use: ______
- Policy pages: contact privacy@zeo.ac (forwarded to your inbox); operator named "Dreamhuggers PTE LTD (Singapore)" (your answers, 04:18 UTC)

## Section 10. Actions on fork pull requests (RasaHQ/rasa-community), about 1 minute
rasa's website PR 123 comes from the matorclawson fork, and no workflow run started for it, although the workflow triggers on every pull request (rasa's check, 2026-10-12 07:24 UTC). The seat's account has no admin access, so it can't see the Actions settings. Signed in as an owner of **RasaHQ/rasa-community**:
1. Open https://github.com/RasaHQ/rasa-community/settings/actions
2. Under **Fork pull request workflows**, allow workflows to run on pull requests from forks. For approval, choose **Require approval for first-time contributors who are new to GitHub** (or the lightest option offered), so the collaborator `matorclawson` runs without a click.
3. Save.

**Check:** push nothing; the next push to rasa's PR starts a run. **Undo:** restore the previous setting on the same page.
If RasaHQ's own policy forbids this, say so, and rasa keeps running its checks locally, as it does today.
