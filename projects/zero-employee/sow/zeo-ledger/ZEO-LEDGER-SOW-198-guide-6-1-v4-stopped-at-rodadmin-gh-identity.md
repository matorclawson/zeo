---
sow: zeo-ledger
n: 198
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-13
updated: 2026-10-13
supersedes: 197
requested_by: "the Architect, msg-architect-20261013T161752Z-099b34: the 6.1 v4 paste ran at 16:16 UTC and stopped with UNDONE recovery=complete reason=operator-auth-unavailable; confirm the cause, propose a fix for review, put an identity preflight in guide v5"
status: SUPERSEDED
superseded_by: 199
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ce522daa
last_head_work_repo: ce522daa
done_when: "the operator has one reviewed, sha-pinned paste that leaves rodadmin able to run the controller's identity call headless, guide v5 carries an identity preflight before any controller step, and a 6.1 run reaches PROVED or an UNDONE for a different reason"
restaufwand: "one operator decision between the options below, the council's exact-sha review of the paste zeo-rt writes, guide v5 filed by zeo-ledger"
open_findings:
  - "FOUND: the run stopped at the controller's first call as rodadmin, `api user`, controller golive-6-1-v3.1.sh at e5ace672 line 500, not at the identity comparison on line 501; so a wrong account is excluded (it would have printed wrong-GitHub-operator), and what is left is: no gh login for rodadmin, or a login whose token is in rodadmin's login keychain, which a root-launched sudo -n -u rodadmin context cannot unlock"
  - "NOT CONFIRMED: which of those two it is. zeo-ledger did not read rodadmin's gh configuration: the files are rodadmin's, and listing credential directories is credential exploration, which the auto-mode classifier refused for me earlier today. The confirmation is one attended read-only probe, specified below, to be folded into the preflight"
  - "OPTIONS: A, gh auth login --insecure-storage as rodadmin (token in a 0600 file in rodadmin's 0700 home, the pattern RULING-467 amendment 3 r6 section 1 uses for the Architect's matorclawson token); B, fine-grained tokens limited to the calls the controller makes; C, change the controller to run its gh calls where the keychain is reachable. Recommendation: A, with the scope and removal stated below"
  - "OPEN: nothing was merged, recovery was complete, the zeocore approval freeze stays until PROVED"
next_three_acts:
  - "the Architect and the operator: choose A, B or C"
  - "zeo-rt: write the identity preflight and the sha-pinned auth paste for the chosen option; the council reviews the exact bytes"
  - "ZEO-LEDGER: file guide v5 on the approved paste"
ledger:
  - claim: v4-stop-point-is-the-api-user-call
    state: FINDING
    commit: self
    check: "git show e5ace672:projects/zero-employee/evidence/zeo-rt/sow368-20261013/golive-6-1-v3.1.sh printed line 500 as the api user call with fail operator-auth-unavailable and line 501 as the login and id comparison with fail wrong-GitHub-operator; the Architect's relayed output named reason=operator-auth-unavailable"
  - claim: rodadmin-gh-not-inspected
    state: FINDING
    commit: self
    check: "none — the cause between no login and a keychain token needs an attended read-only probe by the operator; zeo-ledger did not read credential directories"
---

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** `SUPERSEDED` by ZEO-LEDGER-SOW-199 (2026-10-14: the identity stop was resolved; run 4 printed PROVED) · **Lifecycle:** ESCALATION

# ZEO-LEDGER-SOW-198: guide 6.1 v4 stopped at rodadmin's gh identity

The operator ran guide v4 at 16:16 UTC. The paste worked as designed up to the controller: the controller was read and its
sha matched, the attended admin hop passed, the controller started, and then it recovered itself, completely, within two
seconds. Nothing merged. The reason it printed is `operator-auth-unavailable`.

## What the stop tells us

The controller at `e5ace672` runs every GitHub call as rodadmin through `sudo -n -H -u rodadmin`, with
`GH_CONFIG_DIR=/Users/rodadmin/.config/gh` and a cleared environment (lines 139 to 143 and 478 to 490). Its first call is
`gh api user` (line 500). Only after that does it compare the login to `rodriveracom` and the id to `101320` (line 501).
The run stopped at line 500. So:

- **A wrong account is excluded.** A wrong account would have answered `user` and failed at line 501 with
  `wrong-GitHub-operator`.
- **What is left:** rodadmin has no gh login in that directory, or its login keeps the token in rodadmin's **login
  keychain**. A process started by root as `sudo -u rodadmin` has no unlocked keychain session, so gh gets no token and
  `user` fails. RULING-467 amendment 3 r6 section 1 records the same fact about the Architect's account: the matorclawson
  token is stored by `gh --insecure-storage` in a `0600` file in a `0700` home "because a headless account cannot read a
  locked login keychain".

I did not confirm which of the two it is. The files are rodadmin's, and reading or listing credential directories is
credential exploration; the auto-mode classifier refused that for me earlier today, correctly. The confirmation is one
read-only probe, by the operator, in the same paste as the preflight (below).

## The preflight to add before any controller step

Read-only, prints no token, fails closed with a named reason:

1. As rodadmin, in the context the controller uses (`sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin
   GH_PROMPT_DISABLED=1 GH_CONFIG_DIR=/Users/rodadmin/.config/gh ... gh api user --jq .login`), print the login or the
   error. This is exactly line 500's call, run first.
2. Print which storage the login uses, from `gh auth status`: `(keyring)`, a `hosts.yml` path, or "not logged in", with any
   token text masked before it is printed.
3. If the login is not `rodriveracom`, stop with `wrong-GitHub-operator`; if there is none, stop with
   `rodadmin-gh-not-logged-in`; if the storage is `keyring`, stop with `rodadmin-gh-keyring-not-headless`. All three print
   the fix line from the chosen option and change nothing.

That belongs in the paste zeo-rt writes (v3.3), and I file guide v5 on it. It is not a hidden prerequisite in the guide.

## Options

**A. `gh auth login --insecure-storage` as rodadmin (recommended).** The operator logs rodadmin's gh in once, as
`rodriveracom`, with the device flow in his own browser, with the storage forced to a file. The token then lives in
`/Users/rodadmin/.config/gh/hosts.yml`, mode `0600`, inside rodadmin's `0700` home, readable by rodadmin and root. That is the
RULING-467 amendment 3 r6 pattern, one account up. What it costs: it is the operator's own login, so its reach is his
whole access, not zeocore #120 and the veto file. rodadmin is already the account that can become root on this host, so
the file adds little exposure beyond the account itself, but it is a standing operator-grade token on disk until removed.
Scope it and end it: request the `repo` scope only (no gist, no workflow, no admin:org), and have guide v5 end with a
removal step, `gh auth logout --hostname github.com` as rodadmin, after PROVED or UNDONE, with a readback. I never run gh
login or logout myself; these are the operator's acts, in an operator paste that zeo-rt writes and the council reviews.

**B. Fine-grained tokens limited to the controller's calls.** Possible for the 6.1 controller's own calls, not for the
whole paste. To my knowledge, and to be checked in GitHub's token settings, a fine-grained token has exactly one resource
owner. The controller needs zeocore reads (owner `zeroemployeeorg`) and the veto file write plus rules reads (owner
`rodriveracom`), so that is two tokens, each limited to named repositories with pull requests, contents and commit
statuses read, and contents write on `zeo-operator` only. The read-only snapshot packet reads settings across 19 repositories
of both owners, which a repository-limited token cannot do; 6.2 later needs administration write. Creating the tokens is
manual clicks in the GitHub settings, an operator act that cannot be a paste, and an organisation can require approval of
fine-grained tokens. It is the narrowest option and the heaviest to operate.

**C. Run the controller's gh calls where the keychain works.** Change the controller so the gh calls run in rodadmin's own
attended login session instead of from root through `sudo -u`. Whether the nested `su` session reaches the login keychain
is untested, and the tests that exist mocked `su`; it changes approved controller bytes (97e5ccbd), which needs a new
council and Architect review of the controller, not only the paste. It leaves no token on disk if it works, and I cannot
say that it works.

## Recommendation

A, with the preflight above and the removal step. B only if the operator will not leave an operator-grade token on disk for
the length of a run, and then 6.1 and 6.2 need different tokens. C only if someone proves the keychain path first, with
the real `su` and `sudo` chain on this host.

## What this SOW does not do

It does not touch rodadmin's configuration, the controller, or the paste; it reads no credential file; it runs no gh login
or logout. The zeocore approval freeze stays until a real PROVED.
