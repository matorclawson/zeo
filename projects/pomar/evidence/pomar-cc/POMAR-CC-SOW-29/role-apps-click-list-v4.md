# Make the three GitHub Apps: step by step (v4)

**What you'll make:** three GitHub Apps, named `mator-master`, `mator-steward` and `mator-principal`.

**Time:** about 15 minutes.

**You'll need:** a web browser, and your notes app open to copy numbers into.

**Today you only create the Apps.** You don't install them, and you don't make any keys. Both of those come later, and you'll get separate steps for them.

> This replaces every earlier click list (v1, v2, v3). If anything here seems to disagree with another document, stop and ask POMAR-CC.

---

## Before you start

1. Open github.com.
2. Check that you're signed in as **rodriveracom** (your own account). Your picture is at the top right. Click it and read the name.
   - If it says **matorclawson**, click **Sign out**, then sign in as **rodriveracom**.

---

## App 1 of 3: `mator-master`

**Step 1. Open the form.** Go to this address: **https://github.com/settings/apps/new**

You'll see a page titled **Register new GitHub App**.

**Step 2. Fill in the top of the form:**

| Box | Type exactly |
|---|---|
| **GitHub App name** | `mator-master` |
| **Description** | `Role App for the master role. Installed only on matorclawson's forks.` |
| **Homepage URL** | `https://github.com/rodriveracom` |

If GitHub says the name is taken, type `mator-master-zeo` instead and write down that you did.

**Step 3. The "Identifying and authorizing users" section:**
- **Callback URL:** leave it empty.
- **Expire user authorization tokens:** leave it as it is.
- **Request user authorization (OAuth) during installation:** make sure it is **NOT ticked**.
- **Enable Device Flow:** make sure it is **NOT ticked**.

**Step 4. The "Post installation" section:**
- **Setup URL:** leave it empty.
- **Redirect on update:** make sure it is **NOT ticked**.

**Step 5. The "Webhook" section:** **untick** the box called **Active**. The webhook boxes under it disappear, and that's correct.

**Step 6. Permissions.** Scroll to **Permissions**, then click **Repository permissions** to open the list. Change **only these four**:

| In the list, find | Set it to |
|---|---|
| **Checks** | **Read-only** |
| **Commit statuses** | **Read-only** |
| **Contents** | **Read and write** |
| **Metadata** | **Read-only** (it may already be set, and greyed out; that's fine) |

Leave **everything else** in the list at **No access**. Don't open **Organization permissions** or **Account permissions**; leave them all at **No access**.

**Step 7. Events:** there is nothing to tick. (With the webhook off, GitHub may not even show this section.)

**Step 8. "Where can this GitHub App be installed?"** Choose **Any account**.
- Why: the Apps are yours, but they get installed on matorclawson's forks.

**Step 9.** Click the green **Create GitHub App** button at the bottom.

**Step 10. Copy three things** from the page you land on, into your notes:
- **App ID**: a number near the top;
- **Client ID**: starts with `Iv`;
- **Public link**: looks like `https://github.com/apps/mator-master`.

**Step 11. Don't generate a key.** You'll see a section called **Private keys** with a button **Generate a private key**. **Don't click it.** Keys come later.

App 1 is done.

---

## App 2 of 3: `mator-steward`

Do **Steps 1 to 11** again, with exactly two differences:
- **Step 2:** the name is `mator-steward`, and the description is `Role App for the steward role. Installed only on matorclawson's forks.`
- **Step 6:** set the same four permissions, **plus one more:** **Workflows**: **Read and write**.
  - That's 5 changes in total: Checks Read-only, Commit statuses Read-only, Contents Read and write, Metadata Read-only, Workflows Read and write.

---

## App 3 of 3: `mator-principal`

Do **Steps 1 to 11** again, with one difference:
- **Step 2:** the name is `mator-principal`, and the description is `Role App for the principal role. Installed only on matorclawson's forks.`
- **Step 6:** the same four permissions as App 1 (**no** Workflows).

---

## Check your work (2 minutes)

Go to **https://github.com/settings/apps**. You should see your three Apps listed.

For **each one**, click it, then click **Permissions & events** on the left, and check:

| | mator-master | mator-steward | mator-principal |
|---|---|---|---|
| Contents | Read and write | Read and write | Read and write |
| Metadata | Read-only | Read-only | Read-only |
| Commit statuses | Read-only | Read-only | Read-only |
| Checks | Read-only | Read-only | Read-only |
| Workflows | No access | **Read and write** | No access |
| Anything else | No access | No access | No access |

If one is wrong, change it on that page and click **Save changes** at the bottom.

**Never give any of these Apps** Pull requests, Administration, Actions, Secrets, or **write** access to Checks or Commit statuses.

---

## Send this back to POMAR-CC

Copy, fill in, and send it to POMAR-CC by Messenger, or paste it into the conversation:

```
mator-master:    name used = ______  App ID = ______  Client ID = ______  link = ______
mator-steward:   name used = ______  App ID = ______  Client ID = ______  link = ______
mator-principal: name used = ______  App ID = ______  Client ID = ______  link = ______
```

None of these is a secret.

---

## Later, not today

1. **Installing** each App, signed in as **matorclawson**, on its forks only, once the forks exist. You'll get its own short list.
2. **Keys.** Only you make them, and only when POMAR-CC sends the key step. Where a key is kept is still being settled: ZEOconnect, or the seat's own Mac user.

**Never paste a key anywhere**: not in Messenger, not in a chat, not in a file you share.

**If something goes wrong:** nothing can use these Apps until they're installed and have a key, so a mistake today is harmless. Fix it on the App's **Permissions & events** page, or delete the App (bottom of its **General** page) and make it again.
