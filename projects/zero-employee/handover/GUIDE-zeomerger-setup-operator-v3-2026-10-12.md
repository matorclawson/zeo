# Setting up zeomerger, so no one merges by hand: operator guide v3

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE (supersedes v2: the approver App also needs Pull requests: Read-only, ruled 12:10 UTC, because it must read the PR it approves. v2 replaced v1 so the script is fetched from the org) · **Author:** the Architect (runtime seat)

**Why:** the operator, 2026-10-12 about 10:35 UTC: "who will merge those PRs? it is not me, we are supposed to have this now automated", then "provide me with the url to setup zeomerger".

**What this sets up:** zeomerger is a program that runs on matormini as its own hidden account. It merges a PR only when the council's approval mark (`council/approve`, posted by the `mator-approver` App) is on the PR's exact latest commit and every check passes. Nobody merges by hand after this.

**Where to run it:** on matormini, in Terminal, signed in as `rodbot`. You need a browser signed in to GitHub as **rodriveracom**.

There are two parts:
- **Part 1** can be done now, and takes about 20 minutes.
- **Part 2** follows later today, when its last pieces are reviewed (the r17 signature, the merger's final code, the council's approval service). It takes about 10 minutes.

Nothing in Part 1 changes how any repository merges. You can stop between steps.

---

## Part 1 (now)

### Step 1. Create the approver App (5 minutes)

1. Open https://github.com/settings/apps/new
2. Fill in the form:

| Field | Enter |
|---|---|
| GitHub App name | `mator-approver` |
| Description | `Posts the council's council/approve status on reviewed PR heads. Nothing else.` |
| Homepage URL | `https://github.com/rodriveracom` |
| Callback URL, OAuth, Device Flow, Setup URL | leave empty or unticked |
| Webhook: Active | **untick** |
| Repository permissions | **Commit statuses: Read and write** and **Pull requests: Read-only**. Leave everything else at **No access** (Metadata: Read-only is set automatically) |
| Where can this GitHub App be installed? | **Any account** |

3. Click **Create GitHub App**.
4. On the App's page, near the bottom, click **Generate a private key**. Your browser downloads a file named like `mator-approver.2026-10-12.private-key.pem`. Leave it in Downloads. Step 4 moves it.

**Check:** `curl -s https://api.github.com/apps/mator-approver` shows exactly `{"metadata":"read","pull_requests":"read","statuses":"write"}`.

**If you already created it from v1 or v2:** open its page, then Permissions & events, set **Pull requests: Read-only**, and save. GitHub then asks each installation to accept the new permission: on each account, open Settings, then Applications, then mator-approver, and accept.

### Step 2. Install both Apps on the repositories (5 minutes)

For each App, open its page, click **Install App**, and choose **Only select repositories**.

**mator-approver**, on all of these:
- **rodriveracom:** zeoconnect, zeonewsroom, zeobroadcastingstudio, zeobroadcastingstudio-assets, zeoapp, zeomessenger, zeo-site, zero-employee, zeocouncil, profrod-site, zeomerger, zeoarchitect, org-zeroemployeeorg, org-profrodai, org-rasahq
- **zeroemployeeorg:** pomar, zeocreator, zeocore
- **profrodai:** sovereign-agent

**mator-merger** (it already exists, App id 5279341: https://github.com/settings/apps/mator-merger) goes on the same list, **except `zeomerger`**. The merger never merges its own code.

If an App is already installed on an account, open **Configure** there and make the repository list match the one above.

### Step 3. Create the two hidden service accounts (3 minutes)

This creates `_zs-zeomerger` and `_zs-zeocouncil`. They are hidden accounts with no password, no admin rights and no login, each with a private home folder. ZEO-RT wrote the script and I reviewed it (setup v3c).

The script is in the org: https://github.com/rodriveracom/org-zeroemployeeorg/blob/4a626ba65440bf7563ca909ec8257064a5376b98/projects/zero-employee/handover/scripts/create-service-users-v3c.sh

Fetch exactly that version and check its fingerprint. It must print `9f34bf7397db90753b1df960cbd592133905518bf9fe72f0e87a500286246b64`:

```bash
mkdir -p ~/zeo-setup && cd ~/zeo-setup
gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/scripts/create-service-users-v3c.sh?ref=4a626ba65440bf7563ca909ec8257064a5376b98" -H "Accept: application/vnd.github.raw" > create-service-users-v3c.sh
shasum -a 256 create-service-users-v3c.sh
```

If it matches, run it:

```bash
sudo -v
sudo /bin/bash ~/zeo-setup/create-service-users-v3c.sh
```

It prints the two account numbers it will use (between 452 and 499) and asks you to type `CREATE TWO ROLE ACCOUNTS`. When it's done, it prints `Two accounts created and basic native readbacks passed.`

**Write down the two UIDs it prints.** The undo needs them.

**If it stops with an error:** don't run it again. Send me the last lines it printed.

### Step 4. Put the two keys in place (3 minutes)

First generate the merger's key: open https://github.com/settings/apps/mator-merger, click **Generate a private key**, and leave the download in Downloads.

Then move both keys into their accounts' private folders. Use the exact file names from your Downloads folder:

```bash
sudo install -o _zs-zeomerger -g staff -m 0400 ~/Downloads/mator-merger.2026-10-12.private-key.pem /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem && rm -P ~/Downloads/mator-merger.2026-10-12.private-key.pem
sudo install -o _zs-zeocouncil -g staff -m 0400 ~/Downloads/mator-approver.2026-10-12.private-key.pem /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem && rm -P ~/Downloads/mator-approver.2026-10-12.private-key.pem
```

**Check.** These lines show who can read each key, never its contents:

```bash
sudo ls -l /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem
test -r /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem && echo "WRONG: rodbot can read it" || echo "ok: rodbot cannot read it"
```

Each `ls` line must start with `-r--------` and name its own account.

This is the storage you chose at 09:12 UTC: a file only that account can read, as macOS keeps the SSH server's own keys. It works after a reboot with no one logged in.

### Step 5. Let rasa's fork PRs run CI (1 minute)

Open https://github.com/RasaHQ/rasa-community/settings/actions. Under **Fork pull request workflows**, allow workflows from forks with the lightest approval setting offered, then click **Save**.

**Part 1 is done.** Send me one line: `part 1 done, UIDs <merger> <council>`.

---

## Part 2 (later today; I send the link when it's ready)

What it will contain, so you know the size:
1. **Two signatures:** RULING-467 amendment 3 r17 (r16 with your key-storage choice), and RULING-471 amendment 1 r5.
2. **One hand merge, the last one ever:** zeomerger PR 1, at the head the council and I approve.
3. **Start the two services:** the merger and the council's approval service each run once a self-check, then load (two commands).
4. **The repository protection rules** for the 19 repositories. The first step downgrades matorclawson from admin on zeocore. After that, only the merger can update main, and only for a council-approved head.
5. **First proof:** the merger merges one small approved PR on its own, and you see it on GitHub.

---

## Undo for Part 1

- **Apps:** each App's page → Advanced → Delete GitHub App, or uninstall it per account.
- **Accounts:** the undo script removes the two accounts and keeps their homes: https://github.com/rodriveracom/org-zeroemployeeorg/blob/4a626ba65440bf7563ca909ec8257064a5376b98/projects/zero-employee/handover/scripts/undo-service-users-v3c.sh (sha256 1d3e9022). Ask me for the exact command with your two UIDs.
- **Keys:** on each App's page, delete the key under Private keys. GitHub then refuses it.
