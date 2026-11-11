# Install the GitHub Apps: step by step (v3)

> This replaces v2. It adds two forks with seats (zeo-site and sovereign-agent), and the services App's one install.

**What you'll do:** install `mator-principal`, `mator-steward` and `mator-master` on the forks each one works on.

**Time:** about 10 minutes.

**You'll need:** the three Apps already created (click list v4), and a web browser.

**Still no keys.** You don't generate any private key today.

---

## Before you start

1. Sign in to GitHub as **matorclawson**.
   - Check: click your picture at the top right and read the name.
   - If it says **rodriveracom**, click **Sign out**, then sign in as **matorclawson**.
2. See which forks exist: open **https://github.com/matorclawson?tab=repositories&type=fork**.
   - Keep this tab open. Each fork below should be in that list.
   - If one isn't, skip it and tell POMAR-CC its name.

---

## App 1 of 3: `mator-principal` (the stream seats)

This App is for the seats that each work on one project: zeocreator, zeocore, zeoconnect, zeonewsroom, ZBS, ZEOAPP, Messenger, the POMAR Codex and POMAR-CC.

**Step 1.** Open **https://github.com/apps/mator-principal/installations/new**. If you named it `mator-principal-zeo`, use that name in the address instead.

**Step 2.** If GitHub asks where to install it, choose **matorclawson**.

**Step 3.** Choose **Only select repositories**. Never choose **All repositories**.

**Step 4.** Click **Select repositories**, then type and pick each of these, one by one:

| Fork | Seat |
|---|---|
| `matorclawson/pomar` | the POMAR Codex, POMAR-CC |
| `matorclawson/zeocreator` | zeocreator |
| `matorclawson/zeocore` | zeocore |
| `matorclawson/zeoconnect` | zeoconnect |
| `matorclawson/zeonewsroom` | zeonewsroom |
| `matorclawson/zeobroadcastingstudio` | ZBS |
| `matorclawson/zeobroadcastingstudio-assets` | ZBS |
| `matorclawson/zeoapp` | ZEOAPP |
| `matorclawson/zeomessenger` | Messenger |
| `matorclawson/zeo-site` | the zeroemployee seat: **only once this fork exists** |
| `matorclawson/sovereign-agent` | its seat: **only once this fork exists** |

**Step 5.** Check that the list shows **exactly** the forks you selected from the table: 9, plus `zeo-site` and `sovereign-agent` if those forks exist yet. Nothing else.

**Step 6.** Click **Install**.

**Step 7.** Copy the number at the end of the address you land on (`…/installations/<number>`). That is the **installation ID**.

---

## App 2 of 3: `mator-steward` (ZEO-RT)

**Step 1.** Open **https://github.com/apps/mator-steward/installations/new** (or `mator-steward-zeo`).

**Step 2.** Choose **matorclawson**, then **Only select repositories**.

**Step 3.** Select exactly this one:

| Fork | Seat |
|---|---|
| `matorclawson/zero-employee` | ZEO-RT (the runtime) |

**Step 4.** Check that the list shows **only this one**. Click **Install**, then copy the installation ID.

---

## App 3 of 3: `mator-master`: not yet

**Don't install `mator-master` today.**
- Now that the Architect holds matorclawson, no seat is the master seat. The elders are deciding whether master is needed at all.
- Its first use would be the scratch-fork proof, and those forks aren't named yet.

POMAR-CC will send its install step when that's settled.

---

## The services App, `zeo-services-read` (signed in as rodriveracom, not matorclawson)

Do this after you've made it with click list v6. Installing it grants nothing until its key exists, which comes much later.

1. Sign in as **rodriveracom**.
2. Open **https://github.com/apps/zeo-services-read/installations/new** (use `zeo-services-read-zeo` in the address if you used that name).
3. Choose **rodriveracom**, then **Only select repositories**. Never **All repositories**.
4. Select **only** `rodriveracom/profrod-site`.
5. Check that the list shows **only that one**, then click **Install**.
6. Copy the installation ID from the address (`…/installations/<number>`).

RasaHQ's `rasa-community` is **not** part of this list until RasaHQ's owner agrees. Then RasaHQ's owner installs it there, the same way.

---

## Never install a role App on

- **`matorclawson/org-zeroemployeeorg`** (the records fork). Records go through the Recorder, not through a seat's App.
- **Any repository on rodriveracom, or on an org.** Those are golden. (The services App above isn't a role App: it only reads, and it's meant for that one golden repository.)
- **DuckTyper's repositories (R-9), or RasaHQ's.**

---

## Check your work (2 minutes)

1. Open **https://github.com/settings/installations** (still signed in as **matorclawson**).
2. Click **Configure** next to each App, and check that its repository list matches the table above:
   - `mator-principal`: the 9 forks, plus `zeo-site` and `sovereign-agent` once they exist;
   - `mator-steward`: `zero-employee` only.
3. If one is wrong, fix the list there and click **Save**.

## Send this back to POMAR-CC

```
mator-principal: installation ID = ______  forks = ______
mator-steward:   installation ID = ______  forks = ______
zeo-services-read: installation ID = ______  repositories = ______
forks I couldn't find: ______
```

None of these is a secret.

---

## Not on this list, and why

| Repository | Why it's not here today |
|---|---|
| `zeoarchitect` | The Architect's own repository gets its own App, `mator-architect` (click list v5). It is installed on `matorclawson/zeoarchitect` in that App's own step. |
| `zeorecorder` | It's ZEO-LEDGER's source work. ZEO-LEDGER's App, `mator-ledger`, waits for the elders to rule on its re-scope. |
| `profrod-site`, for a role App on its fork | ProfRod's seat hasn't confirmed its role yet; that comes with the seat's own step. (The services App's read-only install on `rodriveracom/profrod-site` is separate, above.) |
| DuckTyper's repositories | Their own setup comes with the engine and studio split (R-9). |
| RasaHQ's repositories | RasaHQ's repositories aren't golden repositories under R-36. |
| `org-zeroemployeeorg` (the records fork) | Records go through the Recorder, not a seat's App. |
| `ducktyper-assets` | It waits for DuckTyper's own installation to be decided, together with its other repositories. |
