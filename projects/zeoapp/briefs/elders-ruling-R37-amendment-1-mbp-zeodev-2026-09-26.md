---
genre: ruling
title: "R-37 amendment 1: eng-uk-0006 becomes a development host for seven projects, under a new account `zeodev`"
answers: "the operator's direction of 2026-09-25: matormini runs hot while the MacBook Pro is mostly idle; develop zeoconnect, zeocore, rasa-community, rasa-community-resources, sovereign-agent, zeonewsroom and zeocreator on the MacBook Pro"
supersedes: "RULING-NNN-mbp-development-host-R37-2026-09-25.md (sha256 bcb8ec0e…fefc), in full"
anchors:
  - RULING-NNN-every-actor-its-own-boundary-R38-2026-09-25.md
  - POMAR-SOW-01 rev 3 (charter) §3b, §4
  - ZEO-pomar-elders-review-r2-sow-02-host-recon-2026-09-23.md §1.1
  - ZEO-pomar-elders-ruling-r14-sow-03-design-02-signing-identity-2026-09-25.md
  - ZEO-pomar-elders-ruling-r19-sow-04-tailscaled-cutover-2026-09-25.md
  - RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md
created: 2026-09-25
updated: 2026-09-25
status: ACTIVE
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **Supersedes:** R-37, in full · **To:** the operator, POMAR, ZEO-RT, and every stream that will run on the MacBook Pro

# R-37 amendment 1: the MacBook Pro as a development host

**What changed from R-37:**

- §1 records the operator's statement on the Rasa repositories.
- §3 condition 7 is rewritten: the Rasa repositories are reached as `matorclawson`, and their records live in `rodriveracom/org-rasahq`.
- §2 and §4 label `zeodev` as the shared interim account R-38 §4 describes.

Everything else is unchanged, and the text below is complete.

## 1. What the operator decided

- **The seven projects move to the MacBook Pro** (`eng-uk-0006`) for development: zeoconnect, zeocore, rasa-community, rasa-community-resources, sovereign-agent, zeonewsroom and zeocreator. matormini keeps the runtime, CI, DuckTyper and the other streams.
- **They run under a new standard account, `zeodev`.** The operator chose it over `rodbot` and `zeobuild`.
- **`matorclawson` is approved to work on the Rasa repositories.** The operator stated this on 2026-09-25. The Rasa org's records repository is `rodriveracom/org-rasahq`.
- **The device approval covers them.** The operator confirmed on 2026-09-25 that the approval recorded in the elders' review r2 §1.1 (Pomar on this Kandji-managed device) extends to developing these seven projects on it.

## 2. One account per purpose on the MacBook Pro

| Account | Purpose | Never |
|---|---|---|
| `riverar` | the operator (admin) | runs a stream |
| `rodbot` | the POMAR stream only | hosts another stream |
| `_pomar` | Pomar's daemon, key and mirrors (r14) | is reached by a stream except through its socket |
| `zeobuild` | zeoapp's native builds | hosts a development stream |
| `zeodev` | the seven development streams, as a shared interim account (R-38 §4) | reaches Pomar's socket or another account's files |

**Why a separate account.** Today showed that an account is the only real wall between streams. As `rodbot`, the seven streams could have read Pomar's GitHub token and files, and started or stopped Pomar's jobs through its socket.

## 3. Conditions

1. **The account.** `zeodev` is a Standard account:
   - not an admin, and no `sudo`;
   - no password anyone can log in with;
   - reached by SSH only, with the operator's iMac key, as `rodbot` is (charter §3b);
   - not in the group that opens Pomar's socket (r14 condition 4).
2. **Pomar comes first on its own host.**
   - Pomar's measurement and soak windows (P-D), its cutovers (r19) and its reboot tests take priority. Pomar announces them, and the development streams pause heavy builds during them.
   - Nothing Pomar pins may change: the Command Line Tools stay frozen through P-D, and Homebrew packages Pomar relies on, Go among them, are not upgraded.
   - Every toolchain the seven streams need is installed by the operator, with a readback that Pomar's pins did not move. Installing with Homebrew is an operator act, because `zeodev` cannot write `/opt/homebrew`.
3. **Disk.** The internal disk is shared.
   - The setup reads its fill first. The development checkouts must keep the disk below Pomar's 85% floor for the shared internal disk (charter, R-34).
   - Each stream reports its footprint in its first SOW.
4. **One active location** (CLAUDE.md §10). A project with a stream on matormini moves only at a committed pause, with everything pushed, the way ZEO-RT and DuckTyper moved into tmux today. It never runs on both machines.
5. **tmux from the first launch.** Every stream on the MacBook runs in tmux, started by zclaude-mbp v2 (the launcher Pomar already uses), installed for `zeodev`.
6. **GitHub access, until R-36's role Apps exist.**
   - `matorclawson` fine-grained tokens: one per repository owner, scoped to exactly the repositories that stream works on, with contents and pull requests write and no administration. Each sits in its own seat folder under `zeodev`.
   - Creating and signing in each token is the operator's act, and no stream runs `gh auth`.
   - Streams never merge (R-36f).
7. **The Rasa repositories.** rasa-community and rasa-community-resources are worked on as `matorclawson`, which the operator states is approved to work on Rasa's repositories.
   - **The token.** It is a fine-grained token scoped to exactly those repositories, under condition 6, made by the operator.
   - **Where the repositories live.** The probe reads each one's owner. If Rasa's organisation does not allow fine-grained tokens, the operator decides the access that stays narrowest, and the setup records it.
   - **Where the records go.** The two streams file their SOWs in `rodriveracom/org-rasahq`, the Rasa org's records repository (R-35a), on `records/<stream>` branches.
   - **R-36 does not cover them.** They are not the operator's golden repositories, so no fork, mirror or gold ruleset is created for them (ruling r1 on SOW-37). Their own rules govern their code.
8. **Charters.** No charter, no stream (R-32a).
   - A project that already has a stream moves with its charter.
   - A project without one gets a charter first, and its repo gets its zeo entry (R-35b).
9. **Readbacks, as `zeodev`, before the first stream starts:**
   - `sudo -n true` fails;
   - `zeodev` cannot read `rodbot`'s or `zeobuild`'s home, or Pomar's data root;
   - `zeodev` cannot connect to Pomar's socket;
   - each seat's `gh api user` answers `matorclawson`;
   - `tmux` and `claude` start.

## 4. The order

1. **Two read-only probes.**
   - **matormini:** where the seven projects are checked out, their owners, their branches, what is uncommitted or unpushed, and which have a session running.
   - **The MacBook:** its accounts, disk, memory, toolchains, Homebrew pins, and who SSH admits.
2. **The elders write the setup runbook from those facts.** It labels `zeodev` as R-38's shared interim account, made by hand once. It covers the account, the key, Claude Code's sign-in, the launcher, the seat folders and the readbacks. Each step stands alone, in r16 form, with a readback and an undo.
3. **Charters,** for the projects that need one.
4. **The streams, one at a time,** lightest first. Each one is moved or launched, and checked, before the next starts.

**Nothing is created on the MacBook before its runbook step is posted.**
