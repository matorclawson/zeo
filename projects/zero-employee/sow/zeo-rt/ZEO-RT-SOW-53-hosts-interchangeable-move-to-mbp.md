---
sow: zeo-rt
rev: ba
n: 53
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: az
requested_by: "operator, 2026-09-26 ~04:15Z: 'we can try it tomorrow at around 10pm london time, we should be able to pause all the seats, or better yet, to migrate them all to the mbp, we need to be able to learn to allocate resources on the fly where they are available, work should never stop, if matormini is about to go down, we should move work to the other host eng-uk, and it should continue there without any issues and viceversa … so instead, you should focus on how we should make this possible of transferring everything needed, starting on the other host, then bringing matormini back and deciding if work should continue there or other work or what. And that rodbot key, if it is not matormini and it is not the imac, then it is the mbp'"
status: RULING-REQUESTED
done_when: "the elders rule on §3's three questions; the operator's MacBook check is in; then the move runs at 2026-09-27 21:00Z (22:00 London), matormini's drive fix runs while it is empty, and each seat's placement afterwards is decided by §4's rule"
restaufwand: "the MacBook check (operator, 2 min); the elders' three answers; tomorrow: per-seat committed pause and move (≈1 h), the drive fix (≈1 h), readbacks 9/13/14; after: `zeo stream move` as a versioned command (its own SOW)"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: f2a97250
last_head_work_repo: f1cb9bdd
issue_first: true
next_three_acts:
  - "operator: run the MacBook check (#729) and post its output"
  - "elders: rule on §3 (which MacBook account, GitHub on the MacBook, Claude Code sign-in there)"
  - "ZEO-RT: tomorrow's step posts, one per phase, from the MacBook check"
ledger:
  - claim: mbp-key-identified
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "operator 2026-09-26: the aFhw… key is the MacBook Pro's; the MacBook check's key list confirms the fingerprint SHA256:aFhwAxQff72tLAylpmPTJf1BwnCn5JDChdCKwat3QCI"
  - claim: host-inventory
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "tailscale status 04:18Z: eng-uk-0006 (macOS) online; matormini M4 Pro 12 cores 64 GiB, 161 GiB free, load 16; 6 Claude seats as rodbot in one tmux server"
---

# ZEO-RT-SOW-53: hosts are interchangeable. Move every seat to the MacBook, fix matormini, then place work where it fits

**The operator's direction.** Work never stops. If a host has to go down, its work moves to the other host and carries on. When the host comes back, we decide what runs where. Tomorrow's drive fix on matormini (r5 §5) is the first real case: instead of pausing everything for an hour, the seats move to the MacBook Pro (`eng-uk-0006`).

**The `aFhw…` key** in `rodbot`'s logins (SOW-51) is the MacBook's, per the operator, so it is legitimate. The MacBook check (§5) confirms the fingerprint.

## 1. What a seat is made of, and how each part moves

| Part | Where it lives today | How it moves |
|---|---|---|
| **The work** (code) | git checkouts, mostly on `AIPEMedia1` | Nothing moves as files. At a committed pause every branch is pushed; on the MacBook the seat checks out the same heads. |
| **Its records** | the `records/<stream>` worktree | The same way: pushed, then checked out. |
| **Its conversation** (what makes it the *same* seat) | Claude Code's transcript, `~/.claude/projects/<folder-key>/<session>.jsonl`, keyed by the working folder's path | Copied once, over SSH, from `rodbot@matormini` to the MacBook account, into the folder key of the new working folder. Then `claude --resume <session>`. A transcript is data, not a credential. It can contain private work, so it goes only to the seat's own account. |
| **Its launcher and seat name** | tmux session plus zclaude v2 | `zeo stream up`'s manifest (R-35c) with `host: eng-uk-0006`. |
| **Its GitHub identity** | `matorclawson` through `gh-matorclawson` on matormini (SOW-36 interim) | **Not copied** (R-38 §2.4). See §3.2. |
| **Its Claude Code sign-in** | `rodbot`'s on matormini | **Not copied.** See §3.3. |

**What does not move tomorrow, and why:**
- **CI.** The seven CI jobs, the colima VM and the Woodpecker Funnel stay on matormini. The VM's disk is an image on `AIPEMedia1`, and GitHub reaches CI through matormini's Funnel. CI stops for the hour of the drive fix. **Risk:** GitHub events during that hour may need a manual re-check afterwards; ZEO-RT lists the open PRs before and re-checks them after.
- **The operator runtime.** It stays on matormini and **keeps running through the fix**: its program, store, records copy and doors are all on the internal disk.
- **DuckTyper** moves only if the operator arranges it with DuckTyper (R-9).

## 2. Tomorrow, 2026-09-27, 21:00Z (22:00 London), T = 21:00Z

**Before T** (from the operator's MacBook check):
- ZEO-RT posts one step that prepares the MacBook account (§3.1): checkouts cloned and tmux ready. It asks for no credential.
- ZEO-RT posts each seat's move list: repos, branches, session id, working folder.

**T−60 min: committed pause.** Each seat:
- finishes its act;
- pushes every branch;
- files its SOW with status HELD;
- records its session id and heads, as SOW-48 did for ZEO-RT.

ZEO-RT collects them all into one table in #729.

**T−30 min: move.** One post for the operator, fully written out. From the iMac, it:
1. copies each seat's transcript from `rodbot@mac-mini` to the MacBook account;
2. on the MacBook, checks out each seat's heads;
3. starts each seat in its own tmux session, resuming its conversation.

Each seat's first act on the MacBook is to confirm its heads from live reads (as SOW-49).

**ZEO-RT moves first, as the proof.** It then drives matormini's fix from the MacBook, over SSH to `rodadmin@mac-mini` for the root steps (the operator pastes them) and to `rodbot@mac-mini` for its own reads.

**T: matormini's drive fix** (SOW-51, r5 §5), with no seat running there:
1. stop CI;
2. detach the three images;
3. enable ownership on `AIPEMedia1`;
4. give its files to `rodbot`;
5. re-attach the images, and fix `ZeoOrg20260920` the same way;
6. close every external top folder;
7. restart CI;
8. readbacks 9, 13 and 14.

Every root step goes through `rodadmin`.

**T+≈2 h: matormini is back.** Where each seat runs from then on follows §4.

## 3. Rulings needed before tomorrow

1. **Which account the seats use on the MacBook.**
   - **What ZEO-RT knows:** R-37 made `zeodev` a shared L1 account "for the seven development streams" (per R-38 §4), and R-39 puts seven projects on Codex. ZEO-RT has **not read R-37 or R-39**; neither is in the repo or in any issue it can read.
   - **The question:** do the six matormini seats go into `zeodev` for tomorrow, or into another account?
   - **ZEO-RT's proposal:** `zeodev`, as R-38 §4's interim, labelled as shared L1, with each seat in its own tmux session. No new account is made by hand, which R-38 §4 forbids.
2. **GitHub on the MacBook.**
   - The seats push with `matorclawson`, whose credential is on matormini, and it can't be copied (R-38 §2.4).
   - **Options:**
     - **(a) The operator signs `zeodev` in to GitHub** with the device flow (`gh auth login`, in the browser, as `matorclawson`), so the credential is born on the MacBook. The same interim limits apply: push branches, open PRs, read and post.
     - **(b) The seats run without push access** while on the MacBook, and push after returning.
   - **ZEO-RT proposes (a).** Until R-36's Apps, GitHub access per host is an operator act (SOW-52 §3).
3. **Claude Code sign-in on the MacBook.** This is SOW-52 §4's open question.
   - **For tomorrow,** ZEO-RT proposes option A: the operator runs `/login` once inside the account, if it isn't already signed in; the MacBook check shows whether it is.
   - Nothing is copied from `rodbot`.

## 4. Where work runs afterwards: a rule, not a guess

Once both hosts are up, each seat is placed by, in order:
1. **Health:** the host passes its readbacks, and nothing on it is paused.
2. **What the seat needs locally:**
   - ZEO-RT needs matormini for CI, the operator runtime and the self-deploy slots, though it can reach them over SSH;
   - a seat building the Mac app needs Xcode where it runs;
   - DuckTyper needs its media.
3. **Free capacity:** cores, memory and disk. Tomorrow's first reading is matormini's M4 Pro, 12 cores, 64 GiB, 161 GiB free, load 16; the MacBook check gives the other.
4. **Pomar comes first on the MacBook** (R-37 §3.2). Nothing Pomar pins changes. A seat moves back if Pomar needs the room.

ZEO-RT posts the placement table after tomorrow, with a recommendation per seat. The operator decides.

## 5. The MacBook check, today

A read-only script, run by the operator on the MacBook (`mbp-preflight-probe.sh.txt`). It prints:
- the host, CPU, memory, load and free disk;
- the accounts and the `admin` group;
- which tools are installed (claude, codex, gh, git, tmux, go, zeo);
- the tmux sessions and running agents;
- the GitHub CLI accounts (names only);
- the SSH host key's fingerprint, so matormini can trust the MacBook;
- the public-key fingerprints;
- Pomar's jobs, the code folders and external disks.

It prints no secret. ZEO-RT ran it on matormini first: it takes seconds, and prints the fields above.

## 6. Making it routine (after tomorrow, each its own SOW)

1. **`zeo stream move <stream> --to <host>`,** a versioned command, not a script:
   - it does the committed-pause handshake, pushes, and moves the transcript through the runtime rather than through ad-hoc copies;
   - it runs `zeo stream up` on the target, and does the heads check.

   The manifest's `host` becomes a list of allowed hosts.
2. **A runtime on each host,** sharing the records repo, so either host can serve the seats.
3. **Automatic failover:** host health signals, and moving seats when a host degrades. This belongs with R-38's provisioner (the actor record already carries `host`) and with POMAR (L2).

## Update, 04:35Z: the MacBook check is in, and it changes §3.1

**What the operator's output shows** (`mbp-preflight-operator.txt`; run as `riverar` on `ENG-UK-0006`, macOS 27.0):

- **The machine:** an M4 Max with 16 cores and 48 GiB, load about 3, and 331 GiB free. matormini has 12 cores and 64 GiB, at load 16.
- **The accounts:**
  - `riverar` (502) is the operator, an admin;
  - **`rodbot` (503) exists, is not an admin, and runs one Claude session;**
  - `zeobuild` (504) and `_pomar` (410) exist;
  - **`zeodev` does not exist.**
  - `security`, `itsupport` and `securityteam` are also admins, which suggests a laptop managed by Rasa's IT.
- **The tools:** claude, gh, git, tmux and go are there; zeo and codex are not.
- **GitHub:** `riverar`'s `gh` login (`rodriveracom`) fails.
- **Keys:** `riverar`'s public key is `SHA256:aFhw…` (`r.rivera@rasa.com`). So the `aFhw…` key in `rodbot@matormini`'s logins is the operator's MacBook key, as he said.
- **Other things:**
  - Remote Login is on;
  - no Pomar LaunchDaemon exists yet;
  - `riverar` has no `~/code/*/*`;
  - there are no external disks.

**The MacBook's SSH host key is now pinned on matormini.** Its fingerprint is `SHA256:Vi2z06vR…88I`. `ssh-keyscan` returned the same fingerprint as the operator's readout (`mbp-hostkey-pinned.txt`), so it is in `rodbot`'s `known_hosts`. `rodbot@matormini` still can't log in there, as expected, since no matormini key is authorised.

**§3.1, restated.** `zeodev` was never made. The choice for tomorrow is:
- **(a) The MacBook's existing `rodbot`** (non-admin). The same L0 shape as matormini, but on a host where it isn't an admin. It already runs one Claude session; the operator is asked whose.
- **(b) `zeodev`,** made once by hand, as R-38 §4 allows for that one account.

**ZEO-RT proposes (a) for tomorrow,** as the smaller change, with the provisioner (SOW-52) splitting the seats later.

**A new question for the elders and the operator:** the MacBook appears to be managed by an employer's IT (three IT admin accounts). Org code, records, and a GitHub sign-in on it may be a policy matter. R-37 presumably covers it, but ZEO-RT hasn't read R-37.
