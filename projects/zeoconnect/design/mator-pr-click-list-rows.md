# The PR-only App, `mator-pr`: click-list and install rows for POMAR-CC

**Status:** PROPOSED, 2026-10-12, for POMAR-CC to add to the next click list and install list.

**Asked by:** the operator's choice of option A for contract 1.4.1, verbatim, relayed by the Architect (`msg-architect-20261012T002905Z-21d355`): "ok, let's do A". It answers `1.4.1-prs-under-the-identity-ruling-draft-1.md`, org `83e1dc45`, sha256 `17234a1f…`.
- `mator-pr` is the fourth identity that reaches gold, limited to opening and editing PRs.
- Its key goes straight into the holder.
- zeo-ledger folds it into the permissions ruling as r7.

The rows use click list v5's form, so POMAR-CC can paste them in. **No key now.**

---

## Part A. Make the App

Use v5's "same form for all" steps 1 to 7: signed in as **rodriveracom**, no OAuth, no device flow, webhook unticked, **Any account**, and **no private key**.

## App: `mator-pr`

**Description:** `Opens and edits pull requests from matorclawson's forks into the golden repositories. Can't push, merge, review or approve.`

| Permission | Set to |
|---|---|
| Pull requests | **Read and write** |
| Metadata | Read-only |

Leave **everything else** at **No access**. That includes Contents, Checks, Commit statuses, Actions, Workflows, Issues, Administration, Secrets, and every Organization and Account permission.

- **Why exactly these two:** opening a PR from `matorclawson/<repo>:<branch>` into the golden repository needs `pull_requests: write` on gold. Merging needs `contents: write`, which this App never gets, so it can't change code.
- The Broker refuses at every mint any `mator-pr` installation whose permissions aren't exactly these two (1.4.1 §7).
- If the name is taken, use `mator-pr-zeo`, and write down that you did.
- **Write down** its **App ID**, **Client ID** and **slug**.
- **Don't click "Generate a private key".**

### The check

| | mator-pr |
|---|---|
| Pull requests | Read and write |
| Metadata | Read-only |
| Anything else | No access |

---

## Part B. Install it on the golden repositories

The golden repositories are the parents of matorclawson's forks, as read from GitHub on 2026-10-12. They sit on **three accounts**, so there are three installations, each with **Only select repositories**, never All:

| Account | Install as | Repositories |
|---|---|---|
| **rodriveracom** | rodriveracom | `zeoconnect`, `zeonewsroom`, `zeobroadcastingstudio`, `zeobroadcastingstudio-assets`, `zeoapp`, `zeomessenger`, `zeo-site`, `zero-employee` |
| **zeroemployeeorg** (organisation) | an owner of zeroemployeeorg | `pomar`, `zeocreator`, `zeocore` |
| **profrodai** | an owner of profrodai | `sovereign-agent` |

For each account:
1. Open `https://github.com/apps/mator-pr/installations/new`, using the `-zeo` name if you used it.
2. Choose the account.
3. Choose **Only select repositories**, and pick exactly the repositories in its row.
4. Click **Install**.
5. **Write down the installation ID**, the number at the end of the address: `…/installations/<number>`.

Install only on repositories whose forks are in a role. Add more later by an explicit owner act.

---

## Part C. Enrolment (later, and in order)

1. **1.4.1** is cleared and frozen.
2. **1.4.0 §8 holds,** and the proof stages are done: the recording double, then the throwaway test App, then the real keys.
3. **The owner generates `mator-pr`'s private key straight into the holder** by the reviewed key procedure. It is never downloaded to a Mac. The owner enrols it in WEB with the App ID and the three installation ids.
4. **The owner pins, per role,** `mator-pr`'s gold installation id and the golden repository's numeric id (1.4.1 §2.3).

---

## Send back to POMAR-CC

```
mator-pr
  name used:   mator-pr   (or -zeo)
  App ID:
  Client ID:
  slug:
  permissions checked (Pull requests RW, Metadata R, rest No access): yes / no
  installation ID, rodriveracom:
  installation ID, zeroemployeeorg:
  installation ID, profrodai:
```

No key and no secret goes in this message.
