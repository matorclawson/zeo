# Role Apps: the operator's click list, v3 (POMAR-CC SOW 25)

This replaces v2 (SOW 23), after **the operator's decision 5** (2026-10-10):
- the seat Apps are owned by **the operator's own account**, as **public** Apps;
- they are installed on the architect account's forks;
- their keys go only into ZEOconnect's custody.

**The Architect's setup guide, Part A1, is the document to follow.** This file matches it as far as POMAR-CC can see; POMAR-CC can't read the guide. If the two differ, follow the guide and tell POMAR-CC.

## Create each App (three times)

1. Sign in as **your own account**.
2. Open `https://github.com/settings/apps/new`.

| Field | Enter |
|---|---|
| GitHub App name | `mator-master`, then `mator-steward`, then `mator-principal`. If a name is taken, add `-zeo` and report the name you used. |
| Description | `R-36c role App for the <role> role. Installed only on the architect account's forks.` |
| Homepage URL | your own account's profile address |
| Callback URL | leave empty |
| Request user authorization (OAuth) during installation | **unticked** |
| Enable Device Flow | **unticked** |
| Setup URL | leave empty |
| Redirect on update | **unticked** |
| Webhook: Active | **untick it** |
| Where can this GitHub App be installed? | **Any account** (decision 5: public) |

**Repository permissions.** Set these. Everything else stays **No access**, including every Organization and Account permission.

| Permission | `mator-master` | `mator-steward` | `mator-principal` |
|---|---|---|---|
| Contents | Read and write | Read and write | Read and write |
| Metadata | Read-only | Read-only | Read-only |
| Commit statuses | Read-only | Read-only | Read-only |
| Checks | Read-only | Read-only | Read-only |
| Workflows | No access | **Read and write** | No access |

**Never give a role App:** Pull requests, Administration, Actions, Secrets, or write access to Commit statuses or Checks.

Click **Create GitHub App**, then note the **App ID**, the **Client ID** and the **slug** (`https://github.com/apps/<slug>`).

**Generate no private key.** Each key is made only through ZEOconnect's key intake, into its custody, when that intake exists. It is never written to a file you keep, and never sent anywhere.

## Install each App (later, once the forks exist)

1. Sign in as **the architect account**.
2. Open `https://github.com/apps/<slug>/installations/new`.
3. Choose the architect account, then **Only select repositories**. Select only the forks named for that App; never "All repositories".
4. Note the number at the end of the address (`…/settings/installations/<number>`). That is the **installation ID**.

Never install a role App on your own account, on an org, or on any golden repository.

## Send back, by Messenger to POMAR-CC

For each App, send:
- its name, slug, App ID and Client ID;
- after installing: the installation ID and the repositories selected.

None of these is a secret.
