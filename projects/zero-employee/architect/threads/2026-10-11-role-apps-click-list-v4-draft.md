# GitHub Apps: the operator's click list, v4 (draft for POMAR-CC SOW 23)

**Created:** 2026-10-11 · **Status:** DRAFT, for POMAR-CC to file; it SUPERSEDES the v3 draft · **Author:** the Architect

## Why v4: the v3 ownership rule was wrong
- v3 put the fork-only role Apps under **matorclawson**. Whoever owns an App can generate its private keys. matorclawson is the identity the agents act through, so its holder could mint any seat's key and commit as that seat. POMAR-CC caught this; it reverses decision 5.
- The operator ruled on 2026-10-11, reversing his earlier ruling of the same day: **every App is owned by rodriveracom, and only the operator can create its keys. Each seat lives in its own Mac user, with its key only in that user's Keychain.** This returns to the operator setup guide v1, Part A.
- What does not change: **where an App is installed decides what it reaches.** Fork Apps are still installed only on matorclawson's forks.

## The identity rules (all of them)
1. **Only the operator creates identities.** rodriveracom owns every GitHub App. No agent account owns one.
2. **One Mac user per seat** (`za-<seat>`). It holds that seat's tools, its Pomar workloads and its App key, in its own login Keychain. macOS keeps one seat from reading another's key.
3. **Reach comes from the installation.**
   - Seat and role Apps are installed only on that seat's forks under matorclawson.
   - Only three Apps reach golden repos: `zeo-architect` (read, comment and open PRs, no Contents write), `zeo-release` (Contents on the four PyPI repos, tags only by ruleset) and `mator-merger` (merges only on an approval receipt).
4. **Keys are made by the operator, once, on the machine that uses them,** and imported into that seat user's Keychain through ZEO-RT's importer. A key is never sent, never in a message, never in an image or the repo.
5. **matorclawson owns the forks and nothing else.** No agent signs in as it in the end state (setup guide, Part F).
6. **Detection:** a daily check of each App's key fingerprints against the issued list. Commits made through Apps show as verified on GitHub.

## Create every App as rodriveracom
Sign in as **rodriveracom**. Open `https://github.com/settings/apps/new`, once per App. Common fields:

| Field | Enter |
|---|---|
| Homepage URL | `https://zeroemployee.org` |
| Callback URL, Setup URL | leave empty |
| OAuth during installation, Device Flow, Redirect on update | **unticked** |
| Webhook: Active | **untick it** |
| Where can this GitHub App be installed? | **Any account**. matorclawson must be able to install the fork Apps on its own forks. An installation reaches only the repositories of whoever installs it. |

| App | Permissions (everything else No access) | Installed on, by whom | Key lives in |
|---|---|---|---|
| `mator-master`, `mator-steward`, `mator-principal` | Contents R/W, Metadata R, Commit statuses R, Checks R; steward also Workflows R/W | the forks POMAR-CC names, installed **by matorclawson** | each role's Mac user |
| `mator-architect` | as above, no Workflows | `matorclawson/zeoarchitect`, installed by matorclawson | `za-architect` |
| `zeo-architect` | Metadata R, Contents R, Pull requests R/W, Issues R/W, Checks R, Commit statuses R, Actions R | **All repositories** of zeroemployeeorg, rodriveracom and profrodai, installed by rodriveracom | `za-architect` |
| `zeo-architect-board` | Metadata R, Contents R/W | **only** `rodriveracom/zeoarchitect`, by rodriveracom | `za-architect` |
| `zeo-release` | Metadata R, Contents R/W | **only** zeocore, zeocreator, zero-employee and sovereign-agent, by rodriveracom | the release operator's Mac user (factory-ops when it exists) |
| `mator-merger` | as in the setup guide, A2 | golden repos, by rodriveracom, after ruling r9 | ZEO-RT's service user |

**Never give a fork App:** Pull requests, Administration, Actions, Secrets, or write on Commit statuses or Checks.

After each **Create GitHub App**:
- note the App ID and Client ID;
- **do not generate a key yet**, because keys come through ZEO-RT's importer on the seat's own machine user;
- send the IDs and installation IDs to POMAR-CC. None of these is secret.
