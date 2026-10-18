# The read-only services App: click-list rows for POMAR-CC

**Status:** PROPOSED, 2026-10-11, for POMAR-CC to add to the successor of click list v5 (`projects/pomar/evidence/pomar-cc/POMAR-CC-SOW-31/role-apps-click-list-v5.md`) and to the next install list.

**Asked by:** the Architect (`msg-architect-architect-zeoconnect-services-app-newsroom-first-20261011-v1`), on the operator's choice of 2026-10-11 that the first product to get its own service user is the **Newsroom intake**. The App is the one proposed in contract 1.4 draft 12 §2.4, and stated in draft 18 §2.4, which RT, zeocore, zeonewsroom and the Architect have cleared.

The rows below use v5's form and wording, so POMAR-CC can paste them in. Part C (enrolment) is for later. It waits on ZEO-RT's principal for the intake and on 1.4 §8.

---

## Part A. Make the App (a click-list v5 row)

Use v5's "same form for all" steps 1 to 7: signed in as **rodriveracom**, no OAuth, no device flow, webhook unticked, **Any account**, and **no private key**.

## App: `zeo-services-read`

**Description:** `Read-only App for ZEO services (first: the Newsroom intake). Reads pull requests, commits and checks on named masthead repositories. Never writes.`

| Permission | Set to |
|---|---|
| Contents | **Read-only** |
| Metadata | Read-only |
| Pull requests | **Read-only** |
| Checks | Read-only |
| Commit statuses | Read-only |

Leave **everything else** at **No access**: every other repository permission, and every Organization and Account permission.

- **Never give this App write access to anything,** and never Administration, Actions, Secrets, Workflows or Issues. The Broker refuses at every mint any App for a read role that has a write permission (draft 18 §2.4). An App with even one write permission would therefore be unusable, not just unsafe.
- If the name is taken, use `zeo-services-read-zeo`, and write down that you did.
- **Write down** its **App ID**, **Client ID** and **slug**.
- **Don't click "Generate a private key".**

**Later:** rodriveracom installs it on the named masthead repositories only (Part B). Its key goes straight into the holder: ZEO-RT's protected service principal, where ZEOconnect's released code uses it (Part C). It never goes to a Mac user.

### The check, for v5's "check your work" table

| | zeo-services-read |
|---|---|
| Contents | Read-only |
| Metadata | Read-only |
| Pull requests | Read-only |
| Checks | Read-only |
| Commit statuses | Read-only |
| Anything else | No access |

---

## Part B. Install it (rows for the next install list)

Install it only when POMAR-CC's install list says so. It isn't needed before the intake's principal exists, but installing it early grants nothing, because no key exists yet.

1. Sign in as **rodriveracom**. The first masthead repository is owned by rodriveracom.
2. Open `https://github.com/apps/zeo-services-read/installations/new`, using the `-zeo` name if you used it.
3. Choose **rodriveracom**.
4. Choose **Only select repositories**. **Never All repositories.**
5. Select **only**:

| Repository | Masthead | When |
|---|---|---|
| `rodriveracom/profrod-site` | profrod.ai | now: first, per the operator |
| *(rasa.community's site repository, exact name to be confirmed)* | rasa.community | second, once its owner names the repository. If it's on another account, that account's owner installs it there the same way. |

6. Check that the list shows exactly those, then click **Install**.
7. **Write down** the **installation ID**: the number at the end of the address after you install, `…/installations/<number>`. Write down one per account.

**Adding a masthead later** is an explicit owner act. Add the repository to this installation, and the owner adds it to the intake's read role in WEB (draft 18 §2.4, which zeonewsroom accepted as D1).

---

## Part C. Enrol it (later, after ZEO-RT's principal and 1.4 §8)

This is not for now. It is listed so the order is clear:
1. **ZEO-RT** gives the Newsroom intake its own service user, and the owner adopts its `os_binding` in WEB (draft 18 §2.5).
2. **1.4 §8 holds:** the Broker runs from a protected release as ZEO-RT's service principal, and the proof stages are done: the recording double (zeoconnect #72), then the test App, then real keys.
3. **The owner generates the App's private key straight into the holder,** by the reviewed key procedure: never downloaded to a Mac or pasted anywhere. The owner enrols it in WEB with the App ID, and with the installation ID per account from Part B.
4. **The owner writes the intake's read role in WEB:** `kind: read`, `github_app: zeo-services-read`, the repositories with their numeric ids and installation ids pinned, and operations from `github.contents.read`, `github.pr.read`, `github.checks.read`, `github.pr.list` and `github.ref.read`.
5. **The owner adds the intake's principal to the door's `may_act_for`.**

From then on, the intake reads through `zeo` and the door. Every token is minted per call, for one repository, read-only, and never leaves the holder.

---

## Send back to POMAR-CC

```
zeo-services-read
  name used:        zeo-services-read   (or -zeo)
  App ID:
  Client ID:
  slug:
  permissions checked (5 read-only, rest No access): yes / no
  installed on rodriveracom/profrod-site: yes / not yet
  installation ID (rodriveracom):
```

No key and no secret goes in this message.
