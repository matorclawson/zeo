# Role Apps: the operator's click list, v2 (POMAR-CC SOW 23)

This replaces v1 (SOW 19). Since v1:
- the plan check is gone (the operator's decision, 2026-10-09: nothing is upgraded);
- `mator-sparring` is dropped;
- `mator-ledger` waits for the elders.

**You create three Apps now. You generate no keys yet.**

## Before you start

Sign in to GitHub as **the architect account**.

## Create each App (three times)

Open `https://github.com/settings/apps/new` and fill in the form:

| Field | Enter |
|---|---|
| GitHub App name | `mator-master`, then `mator-steward`, then `mator-principal`. If a name is taken, add `-zeo` and tell POMAR-CC the name you used. |
| Description | `R-36c role App for the <role> role. Private; installed only on the architect account's forks.` |
| Homepage URL | the architect account's profile address, `https://github.com/<architect account>` |
| Callback URL | leave empty |
| Expire user authorization tokens | leave as it is |
| Request user authorization (OAuth) during installation | **unticked** |
| Enable Device Flow | **unticked** |
| Setup URL | leave empty |
| Redirect on update | **unticked** |
| Webhook: Active | **untick it** |
| Where can this GitHub App be installed? | **Only on this account** |

**Repository permissions.** Set these. Everything else stays **No access**, including every Organization and Account permission.

| Permission | `mator-master` | `mator-steward` | `mator-principal` |
|---|---|---|---|
| Contents | Read and write | Read and write | Read and write |
| Metadata | Read-only | Read-only | Read-only |
| Commit statuses | Read-only | Read-only | Read-only |
| Checks | Read-only | Read-only | Read-only |
| Workflows | No access | **Read and write** | No access |

**Never give a role App:** Pull requests, Administration, Actions, Secrets, or write access to Commit statuses or Checks.

Click **Create GitHub App**. Then:
1. Note the **App ID** and **Client ID** (under About).
2. Open **Install App**, choose the architect account, then **Only select repositories**.
   - Select only the forks POMAR-CC names for that App. Never choose "All repositories".
   - For `mator-master`'s first proof, that's the two scratch forks the Architect makes.
   - If they don't exist yet, create the App now and install it later.
3. After installing, note the number at the end of the address (`…/settings/installations/<number>`). That is the **installation ID**.

## Send back, by Messenger to POMAR-CC

For each App, send:
- its name and slug (`https://github.com/apps/<slug>`);
- the App ID and Client ID;
- the installation ID and the repositories selected.

None of these is a secret. **Never send a key.**

## Keys: not yet

Each key is generated later, on its own machine. You'll run one line there that imports it through ZEO-RT's reviewed importer, then deletes the downloaded file. POMAR-CC sends that line when the importer is ready.

| App | Key machine (proposed) |
|---|---|
| `mator-master` | the Mac mini first; the MacBook later, with a key of its own |
| `mator-steward` | the Mac mini |
| `mator-principal` | the MacBook, and the Mac mini if a principal stream runs there |

## If something goes wrong

- **A wrong permission:** fix it under the App's **Permissions & events**.
- **The wrong repository:** **Settings → Applications → Installed GitHub Apps → Configure**.
- **To stop an App:** **Suspend** its installation (the same page).
