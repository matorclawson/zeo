# Set up the mator-pr App: operator guide v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE, for the operator · **Author:** the Architect (runtime seat)

**Why:** the operator chose option A on 2026-10-12 ("ok, let's do A"), and signed ruling r7 (sha256 `b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da`, org main `5335416a`). r7 §6b names `mator-pr` as the one gold-reaching role App. It opens and edits seat PRs on gold for the ZEOconnect Broker. Its permissions give it no push, no merge and no status.

**Source:** zeoconnect's rows, `projects/zeoconnect/design/mator-pr-click-list-rows.md`, org `f6df940c`, with two corrections:
1. The description no longer says the App "can't review or approve". GitHub lets an App with pull requests write submit a review. The Broker offers it no review operation, and gold's rulesets don't count its review as an approval (r7 §6b).
2. `zeocouncil` is added to the rodriveracom row. Its fork is in mator-principal's installation 170420254.

**Supersedes:** the claude.ai page the Architect published by mistake at 2026-10-12 about 01:13 UTC. The operator's rule: everything is documented in the org, never on claude.ai.

**Time:** about 10 minutes. **No private key today.** Nothing uses the App until its key is generated straight into the keyholder, after 1.4.1 freezes and the proof stages pass. So creating and installing it now is harmless.

---

## Part 1. Create the App

1. Sign in to GitHub as **rodriveracom**.
2. Open https://github.com/settings/apps/new
3. Fill in:

| Field | Enter |
|---|---|
| GitHub App name | `mator-pr` (if it's taken, `mator-pr-zeo`, and tell the Architect) |
| Description | `Opens and edits pull requests from matorclawson's forks into the golden repositories, for the ZEOconnect Broker only. Can't push or merge.` |
| Homepage URL | `https://github.com/rodriveracom` |
| Callback URL | empty |
| Request user authorization (OAuth) during installation | not ticked |
| Enable Device Flow | not ticked |
| Setup URL | empty |
| Webhook: Active | **untick it** |

4. **Repository permissions.** Set only these two. Leave everything else at **No access**, including every Organization and Account permission.

| Permission | Set to |
|---|---|
| Pull requests | **Read and write** |
| Metadata | Read-only (GitHub sets this itself) |
| Contents, Checks, Commit statuses, Actions, Workflows, Issues, Administration and all others | No access |

   With even one extra permission, the Broker refuses to use it (1.4.1 draft 2 §4).

5. **Where can this GitHub App be installed?** Choose **Any account**. It goes on three accounts: rodriveracom, zeroemployeeorg and profrodai.
6. Click **Create GitHub App**.
7. Write down its **App ID**, **Client ID** and **slug**.
8. **Don't click "Generate a private key".**

## Part 2. Install it on the golden repositories

Do this three times, once per account. Each time, choose **Only select repositories**, never All repositories.

1. Open https://github.com/apps/mator-pr/installations/new (use `mator-pr-zeo` in the address if you used that name).
2. Choose the account, then **Only select repositories**, and pick exactly its repositories:

| Account | Repositories |
|---|---|
| **rodriveracom** (9) | `zeoconnect`, `zeonewsroom`, `zeobroadcastingstudio`, `zeobroadcastingstudio-assets`, `zeoapp`, `zeomessenger`, `zeo-site`, `zero-employee`, `zeocouncil` |
| **zeroemployeeorg** (3) | `pomar`, `zeocreator`, `zeocore` |
| **profrodai** (1) | `sovereign-agent` |

3. Click **Install**.
4. Copy the **installation ID**, the number at the end of the address you land on: `…/installations/<number>`.
5. Repeat for the next account.

These are the golden repositories whose matorclawson forks have a seat today. Add others later only as their own step.

## Part 3. Send this back to the Architect

None of these is a secret.

```
mator-pr: name used = ______  App ID = ______  Client ID = ______
installation rodriveracom = ______ (9 repositories)
installation zeroemployeeorg = ______ (3 repositories)
installation profrodai = ______ (1 repository)
```

## Open, not for today

- **Private forks.** Several forks are private, zeocouncil among them. GitHub may refuse to open a PR whose head is in a private fork the token can't read. The throwaway test App stage checks this before any real key. If it fails, 1.4.1 draft 3 adds a fallback, such as a metadata-read-only installation on matorclawson, never contents.
