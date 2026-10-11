# Make the other five GitHub Apps: step by step (v5)

**This adds five Apps to v4. It changes nothing about the three you made with v4.**

**Time:** about 20 minutes.

**For every App below, generate no key and install nothing.** Each one's install and key step comes later, on its own list.

---

## The same form for all five

1. Sign in as **rodriveracom**.
2. Open **https://github.com/settings/apps/new**.
3. Fill in the form the same way for every App:

| Field | Enter |
|---|---|
| GitHub App name | the name in the App's heading below (add `-zeo` if it's taken, and write down that you did) |
| Description | the text given for the App |
| Homepage URL | `https://github.com/rodriveracom` |
| Callback URL | empty |
| Request user authorization (OAuth) during installation | **not ticked** |
| Enable Device Flow | **not ticked** |
| Setup URL | empty |
| Redirect on update | **not ticked** |
| Webhook: Active | **untick it** |
| Where can this GitHub App be installed? | **Any account** |

4. In **Repository permissions**, set only what the App's table says. Leave everything else at **No access**, including every Organization and Account permission.
5. Click **Create GitHub App**.
6. Write down its **App ID**, **Client ID** and **slug**.
7. **Don't click "Generate a private key".**

---

## App 1: `mator-architect`

**Description:** `Role App for the Architect's own repository. Installed only on matorclawson/zeoarchitect.`

| Permission | Set to |
|---|---|
| Contents | Read and write |
| Metadata | Read-only |
| Commit statuses | Read-only |
| Checks | Read-only |

Later, it's installed by matorclawson on `matorclawson/zeoarchitect` only. Its key goes to the Architect's own Mac user.

## App 2: `zeo-architect`

**Description:** `The Architect's reviewer App: reads code, writes pull request reviews and issues, never pushes or merges.`

| Permission | Set to |
|---|---|
| Contents | **Read-only** (so it can never push or merge) |
| Metadata | Read-only |
| Pull requests | Read and write |
| Issues | Read and write |
| Checks | Read-only |
| Commit statuses | Read-only |
| Actions | Read-only |

Later, it's installed by rodriveracom on the repositories of zeroemployeeorg, rodriveracom and profrodai. Its key goes to the Architect's own Mac user.

## App 3: `zeo-architect-board`

**Description:** `Publishes the Architect's board branch in rodriveracom/zeoarchitect only.`

| Permission | Set to |
|---|---|
| Contents | Read and write |
| Metadata | Read-only |

Later, it's installed by rodriveracom on `rodriveracom/zeoarchitect` only. Its key goes to the Architect's own Mac user.

## App 4: `zeo-release`

**Description:** `Creates release tags only; a tag ruleset lets only this App create v* tags.`

| Permission | Set to |
|---|---|
| Contents | Read and write |
| Metadata | Read-only |

Later, it's installed by rodriveracom on `zeocore`, `zeocreator`, `zero-employee` and `sovereign-agent` only. The details are in the PyPI runbook, `projects/zero-employee/design/RUNBOOK-pypi-release-delegation-2026-10-11.md`. Its key goes to the release operator's Mac user.

## App 5: `mator-merger`

**Description:** `Merges a pull request only after the Architect's approval receipt and GitHub's rules.`

The permissions are copied from the Architect's operator setup guide v1, section A2:

| Permission | Set to |
|---|---|
| Contents | Read and write (merging needs it) |
| Metadata | Read-only |
| Pull requests | **Read-only** |
| Commit statuses | **Read-only**, so it can never fake an approval |
| Checks | Read-only |
| Administration | **Read-only**, to read the branch rules |

> **One open point, so you know:** the Architect's summary says no App gets Administration, but its guide gives this App Administration **Read-only**. That's read access only, never write. POMAR-CC has asked the Architect to confirm. If it says no, set Administration to **No access** instead.

**No installation and no key until ruling r9 is signed.** Later, it's installed by rodriveracom on the golden repositories. Its key goes to ZEO-RT's service user.

---

## Never, on any of these five

Administration **write**, Secrets, Workflows, Pull requests or Issues **write** (except `zeo-architect`), or Commit statuses or Checks **write**.

## Send this back to POMAR-CC

```
mator-architect:     name used = ______  App ID = ______  Client ID = ______
zeo-architect:       name used = ______  App ID = ______  Client ID = ______
zeo-architect-board: name used = ______  App ID = ______  Client ID = ______
zeo-release:         name used = ______  App ID = ______  Client ID = ______
mator-merger:        name used = ______  App ID = ______  Client ID = ______
```

None of these is a secret.
