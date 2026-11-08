# GitHub Apps: the operator's click list, v3 (draft for POMAR-CC SOW 23)

**Created:** 2026-10-11 · **Status:** DRAFT, for POMAR-CC to file beside v2 · **Author:** the Architect, under the operator's ruling of 2026-10-11

This replaces v2. Since v2:
- **The operator ruled who owns which App, 2026-10-11: "split by what it touches".**
  - Apps that work only in forks are owned by **matorclawson** and installable only there, so they cannot write to a golden repo.
  - Apps that must reach golden repos are owned by **rodriveracom** and installed only on the repos they need.
- **The fork model this serves**, in the operator's words: "we want to have the golden repos, then each project does its own fork and they can work there freely without requiring any prs or branch protections".
  - Golden repos live in the orgs, with a protected main; only the merger merges.
  - Each project works in its fork under matorclawson, with no protection and no PRs needed there.
  - The only way into golden is a PR from a fork.
- **New Apps:** `mator-architect` (a role App), and three rodriveracom Apps: `zeo-architect`, `zeo-architect-board` and `zeo-release` (the last from the PyPI guide). The merger is listed for later.

## Part A: role Apps, owned by matorclawson (forks only)

Sign in to GitHub as **matorclawson**. Open `https://github.com/settings/apps/new`, once per App.

| Field | Enter |
|---|---|
| GitHub App name | `mator-master`, `mator-steward`, `mator-principal`, `mator-architect`. If a name is taken, add `-zeo` and tell POMAR-CC. |
| Description | `R-36c role App for the <role> role. Private; installed only on matorclawson's forks.` |
| Homepage URL | `https://github.com/matorclawson` |
| Callback URL, Setup URL | leave empty |
| Request user authorization (OAuth) during installation, Enable Device Flow, Redirect on update | **unticked** |
| Webhook: Active | **untick it** |
| Where can this GitHub App be installed? | **Only on this account** |

Repository permissions (everything else **No access**, including every Organization and Account permission):

| Permission | `mator-master` | `mator-steward` | `mator-principal` | `mator-architect` |
|---|---|---|---|---|
| Contents | Read and write | Read and write | Read and write | Read and write |
| Metadata | Read-only | Read-only | Read-only | Read-only |
| Commit statuses | Read-only | Read-only | Read-only | Read-only |
| Checks | Read-only | Read-only | Read-only | Read-only |
| Workflows | No access | **Read and write** | No access | No access |

**Never give a role App:** Pull requests, Administration, Actions, Secrets, or write access to Commit statuses or Checks.

**Install:** **Only select repositories**, naming only the forks POMAR-CC names for that App. `mator-architect` gets `matorclawson/zeoarchitect`, once that fork exists.

## Part B: Apps that reach golden repos, owned by rodriveracom

Sign in as **rodriveracom**. Open `https://github.com/settings/apps/new`. Use the same form as Part A, except: Homepage URL `https://zeroemployee.org`, and **Where can this GitHub App be installed?** set to **Any account**. That only lets you install it on your other accounts; it is not listed publicly.

| App | Permissions (all else No access) | Install on | Why |
|---|---|---|---|
| `zeo-architect` | Metadata R · Contents R · Pull requests R/W · Issues R/W · Checks R · Commit statuses R · Actions R | **All repositories** of zeroemployeeorg, rodriveracom and profrodai (and ducktyper-ai when it exists) | Reads every repo for the org overview, comments on and opens PRs. **No Contents write, so it can never push or merge.** |
| `zeo-architect-board` | Metadata R · Contents R/W | **Only** `rodriveracom/zeoarchitect` | Publishes the operator's ready page to that repo's `board` branch |
| `zeo-release` | Metadata R · Contents R/W | **Only** the four PyPI repos: zeocore, zeocreator, zero-employee, sovereign-agent | Creates version tags only; the tag ruleset lets nothing else create `v*` (see the PyPI guide) |
| *(later)* the merger | decided when the merger is chartered | golden repos | the only identity that merges |

For each App, after **Create GitHub App**:
1. Note the **App ID** and **Client ID** (under About).
2. Open **Install App** and install it as the table says. Note each **installation ID**, the number at the end of `…/settings/installations/<number>`.

## Send back, by Messenger to POMAR-CC (and the Architect for zeo-architect)

For each App: its name and slug, App ID, Client ID, the installation IDs and the repositories selected. None of these is a secret. **Never send a key.**

## Keys

Each key is generated on the machine that uses it and imported through ZEO-RT's reviewed importer; POMAR-CC sends the one line when the importer is ready. Until then, the PyPI guide's Keychain step (`security add-generic-password`, then delete the download) is the interim for `zeo-release`, and the same applies to `zeo-architect` and `zeo-architect-board` on the Mac mini.

| App | Key machine |
|---|---|
| `mator-master` | the Mac mini first; the MacBook later, with its own key |
| `mator-steward`, `mator-architect`, `zeo-architect`, `zeo-architect-board`, `zeo-release` | the Mac mini |
| `mator-principal` | the MacBook, and the Mac mini if a principal stream runs there |

## If something goes wrong

- **A wrong permission:** fix it under the App's **Permissions & events**.
- **The wrong repository:** **Settings → Applications → Installed GitHub Apps → Configure**.
- **To stop an App:** **Suspend** its installation (same page).
