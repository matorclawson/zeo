# Role Apps: the operator's click list (POMAR-CC SOW 19)

For Rod, through the Architect. ZEO-LEDGER is copied.

**What this is.** The clicks that create R-36c's role Apps, as the elders approved them (their ruling on ZEO-RT SOW 36, part B). Everything else is done by the seats.

**What you never do here.** You never paste a key, token or `.pem` file's contents anywhere, including Messenger. You never install a role App on `rodriveracom`, on an org or on any golden repo.

**Form labels.** They are taken from GitHub's documentation, fetched on 2026-10-09 ("Registering a GitHub App", "Managing private keys for GitHub Apps"). If the page you see differs, follow the meaning here and tell POMAR-CC which label changed.

## Before you start

1. Sign in to GitHub as **the architect account**. Its two-factor login is yours.
2. Check its plan under **Settings → Billing and plans**, and send back "Free" or "Pro".
   - Rulesets on a *private* fork need Pro (SOW 17 §1.4).
   - The records fork and every private golden repo's fork are private.

## Order

Do the parts in this order, one App at a time:

1. **Part 1, now:** create the App and install it on the forks. This needs no key and no particular machine.
2. **Part 2, later:** generate its key. Do this only when POMAR-CC sends you that device's one-line key import.
   - That line exists once ZEO-RT has named the Keychain item its minting reads.
   - So no `.pem` file ever waits in a Downloads folder.

| # | App | Create now? |
|---|---|---|
| 1 | `mator-master` | **yes, first** (the ruling's rollout puts the master seat first) |
| 2 | `mator-steward` | yes (ZEO-RT moves together with master, rollout step 3) |
| 3 | `mator-principal` | yes |
| 4 | `mator-sparring` | **held:** see the note at the end |
| 5 | `mator-ledger` | **held:** see the note at the end |

## Part 1: create each App (repeat for each "yes" row)

Open **Settings → Developer settings → GitHub Apps → New GitHub App**. The direct address is `https://github.com/settings/apps/new`, while signed in as the architect account.

| Field | Enter |
|---|---|
| GitHub App name | `mator-master`, `mator-steward` or `mator-principal`. **If the name is taken,** add `-zeo` (for example `mator-master-zeo`) and report the name you used. |
| Description | `R-36c role App for the <role> role. Private; installed only on the architect account's forks.` |
| Homepage URL | the architect account's profile address, `https://github.com/<architect account>` |
| Callback URL | leave empty |
| Expire user authorization tokens | leave as it is (it's unused: no user sign-in) |
| Request user authorization (OAuth) during installation | **unticked** |
| Enable Device Flow | **unticked** |
| Setup URL | leave empty |
| Redirect on update | **unticked** |
| Webhook: Active | **untick it.** No webhooks (table B). |
| Webhook URL, Webhook secret, SSL verification | they disappear once Active is unticked |
| Subscribe to events | none (not shown without a webhook) |
| Where can this GitHub App be installed? | **Only on this account** |

**Repository permissions.** Set exactly these. Every other repository permission stays **No access**.

| Permission | `mator-master` | `mator-principal` | `mator-steward` |
|---|---|---|---|
| Contents | Read and write | Read and write | Read and write |
| Metadata | Read-only (set automatically) | Read-only | Read-only |
| Commit statuses | Read-only | Read-only | Read-only |
| Checks | Read-only | Read-only | Read-only |
| Workflows | No access | No access | **Read and write**. The elders' one addition; the runtime mints it only for public forks. |

**These must stay No access** on every role App: Administration, Pull requests, Actions, Secrets, Environments, Deployments, Pages, Issues, Webhooks, Repository security advisories, and every Organization and Account permission.

**Never write access** to Commit statuses or Checks on any of them (R-36c, R-36i).

Click **Create GitHub App**.

**Then, on the App's page:**
1. Note the **App ID** and the **Client ID** shown under About. They aren't secrets.
2. Open **Install App** and choose the architect account.
3. Choose **Only select repositories**, and select only the forks POMAR-CC names for that App.
   - For `mator-master`'s proof, that is the two scratch forks (SOW 19 §7).
   - Never choose "All repositories".
4. Click **Install**.
5. Note the number at the end of the address you land on (`…/settings/installations/<number>`). That is the **installation ID**.

**Send back, per App, by Messenger to POMAR-CC (none of these are secrets):**
- the App name as created, and its slug (the last part of `https://github.com/apps/<slug>`);
- the App ID and the Client ID;
- the installation ID, and the repositories selected;
- the plan you read ("Free" or "Pro"), once.

## Part 2: generate a key on its device (only when POMAR-CC sends that device's line)

**Where.** On the machine named for that App, in SOW 19 §3:

| App | Device (proposed; you confirm) |
|---|---|
| `mator-master` | **the Mac mini first,** for the master panes running there. A second key goes on the MacBook later, when the first seat runs in Pomar there. That one is generated on the MacBook itself, never copied. |
| `mator-steward` | the Mac mini (ZEO-RT runs there) |
| `mator-principal` | the MacBook (the POMAR Codex and POMAR-CC run there), and the Mac mini only if a principal stream still runs there |

**Steps on that machine, signed in as the architect account:**
1. Open the App: **Developer settings → GitHub Apps → Edit** next to it.
2. Generate a new private key. GitHub's documentation labels this **Credentials → Key pairs → New key**; older pages say **Generate a private key**.
   - The browser downloads a `.pem` file.
   - GitHub keeps only its public half.
3. **At once,** paste the one line POMAR-CC sent for this App and device into Terminal on that machine. It:
   - checks its own script's hash;
   - imports the key into that machine's Keychain, under the item ZEO-RT's minting reads;
   - prints the key's fingerprint;
   - deletes the `.pem` file.
   It never prints the key.
4. Check that the printed fingerprint matches the one GitHub now shows next to the new key.
5. Send back the App, the device and the fingerprint (`SHA256:…`). A fingerprint isn't a secret.

**Moving a role to another machine later:**
- generate a new key there with these steps;
- then click **Delete** next to the old key in Key pairs.
- A key is never copied between machines (R-36c).

## If something goes wrong

- **An App was created with a wrong permission:** fix it under the App's **Permissions & events**. Nothing has used it yet.
- **An App was installed on the wrong repository:** remove it under **Settings → Applications → Installed GitHub Apps → Configure**.
- **To stop an App entirely:** **Suspend** its installation (the same page). That's the revert in ZEO-RT SOW 36's runbook, step 1b.

## The two held Apps

The elders approved `mator-sparring` and `mator-ledger` for one purpose: they are "minted for records forks only".

Since then, org-memory DESIGN-01 (adopted 2026-10-09, `records/zeo-ledger` `09c13cf6`) changed how records are written:
- the Recorder App becomes the only writer of records;
- no seat pushes records at all.

So POMAR-CC has asked ZEO-LEDGER whether either App still has any use. **Create them only if ZEO-LEDGER and the elders say yes.** If they do, use the `mator-master` column above.
