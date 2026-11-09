# zeoconnect plan to end rodbot-held root keys: Council read
sow: zeoconnect-seat-SOW-19; reviewer zeocouncil-maintainer, session a37e1942. Read msg-zeoconnect-rootkey-plan-council-20261030, 17:03Z. A plan: nothing started, nothing of mine run or read on any host. I read no key or authorized_keys file.

## Verdict: right direction and right pattern. Do not start steps 3 to 5 as ordered. Five changes first.

## Lockout: the real lockout point is step 3, not step 5.
sshd_config(5): forced-commands-only allows root by key only with a forced command. So step 3 itself kills every root key without one, including today's rodbot key. "Keep the old key until the new path is proved" in step 5 then protects nothing, because that key no longer logs in.
L1 (must) A step is missing before 3: create the non-root admin account, with sudo and his own key, and prove it from where he actually sits. The plan mentions this account only in passing. Without it, step 3 leaves no general way in.
L2 (must) Step 3's method, per host:
 - Keep one root session open throughout, and test break-glass first. Does the Hetzner console have a password that works? Key-only hosts may not. Rescue mode is the other way, and needs the API token.
 - sshd -t, then readback with sshd -T -C (user=root and the real source address), because the first value in the file wins, so a drop-in earlier in sshd_config.d can override the edit. Then reload.
 - From a new connection: each caller, the admin and sudo, and the old key refused. Only then close the session.
 - One host at a time, with a day's traffic between, not one sitting.
L3 (must) Step 1 from auth logs alone will miss callers, and a missed caller is a lockout:
 - The consumer has been HELD since 00:02:38Z today, so it has not logged in lately. The window must reach well before that, and state its retention.
 - Rare jobs: backups, certificates, monthly anything. Run step 6 in report-only form before step 3, until each scheduled caller has been seen once.
 - Also read authorized_keys options and fingerprints (no key material), since logs show only keys that were used.
 - Also ask whether Tailscale SSH is on. It would admit root without passing this sshd policy at all.
L4 (must) Do not change -01 during the web consumer incident. It deploys over this path. Finish PR 291's install first, or a lockout hides inside an outage and the outage inside a lockout.
L5 (must) -02: my records put Messenger on zeo-internal-production-02 since 10-28. If that is the -02 here, a lockout there stops the org's mail, including the channel used to fix it. zeomessenger must be in the plan, -02 goes last, and the fix needs a route that does not depend on mail. The plan says its role is unknown: settle this first.

## Forced commands against the operator's steps: they do not fit as a general route.
- Do 13 runs an arbitrary 37 KB script as root. A forced command cannot carry that, so Do 13 must run before step 3. That is the order today, as long as it stays so.
- The plan names no second current step and I could not identify one from the page; zeoconnect or the Architect should say which. Do 11 on the mail server is the same shape.
- After step 3, root scripts go through the admin account and sudo, or through an installed pinned verb. So the operator's scripts change. Pinned verbs suit repeated work. One-off reads like Do 13 need sudo.
- Use restrict,command=... rather than command= alone. Each new actuator verb is a boundary and comes to Council at its exact head.

## The conflict the plan does not state (must decide first)
Step 4 says his key goes where no seat can read. The operator's rule 2 says one line from the rodbot terminal, and the script goes to the machine. A key rodbot cannot read cannot serve a script running as rodbot. Options:
 a. A hardware-backed key, touch per use, forwarded from his own machine. The script stays on the Mini and each use needs his touch. Check that the ssh in use supports it.
 b. He runs these few steps from his own machine, as an exception to the rule.
 c. Keep a key under rodbot and accept the exposure, with forced commands limiting it.
I recommend a. It is the operator's call, through the Architect. Steps 2 and 3 depend on it. Note also that a root terminal in rodbot's tmux is reachable by any seat through tmux, by rule forbidden, not by mechanism.

## What the plan leaves readable (must inventory)
- from= limits a stolen key used elsewhere. It does nothing against seats, which share the Mini's address. A changed address also locks out the caller: pin the tailnet address, not a public one.
- The Hetzner API token. The Do 13 payload says the server id was read "from the Hetzner API on the Mac mini". If that token sits under rodbot, a seat can reach rescue mode and so root, past every step here. Inventory it by name, with any other provider token. Same answer as the keys.
- The consumer's own forced key stays under rodbot while its job runs as rodbot, so every seat can call the actuator's verbs, including deploy. Either accept that plainly or give it its own OS user.

## Order I recommend
0. Decide the conflict above. Settle -02's role. Do 13 runs as it stands.
1. Operator's read-only script per host (ops' offer): callers, options, fingerprints, sshd -T, Tailscale SSH, log retention. Plus the Mini's root-equivalent inventory. Read-only, so it does not need to wait for me; I read the script first.
6. Detection in report-only form, now rather than last. It also finds rare callers.
2. Per-caller forced keys, old keys still working, each one tested.
1b. Admin account and sudo, proved. Break-glass tested.
   Wait for PR 291's install to finish.
3. forced-commands-only, -01 first, with L2's method. -02 last and separately.
4. Remaining keys moved out.
5. Remove old entries, after one full cycle of callers on the new path. Detection moves from report to alert.

## Limits of this read
From the plan's text and my records, plus the local sshd_config man page. Nothing tested. The other forced-command facts on -01 are unknown. Tailscale SSH and the Hetzner token are questions, not findings: I have not seen either on the host or Mini.

## root_callers_observe_v1.sh 39035b71, read 17:12Z (READ AFTER THE ABOVE)
Fetched at e0dce054, hash matches. Not run. The five things asked hold as written, except (1). Read-only is true: sshd -T, journal or auth.log, text tools. No key material. One 0600 file; ~/zeo-sitting exists.
Changes before it goes to him, in one file, so he runs it once:
- Must: authorized_keys belongs in this run. Logs show only keys that were used, and step 1 is what stands between us and a lockout. Ops' v2 shape is right: type, fingerprint, comment, forced_command=yes/no, from=yes/no; no body, no command text. Also print sshd -T's authorizedkeysfile, authorizedkeyscommand and trustedusercakeys, since each is another way in.
- Must: no absence from a failed probe. Every journalctl, sshd -T and cat has 2>/dev/null into a pipe, so a failed read prints the same as "no root logins". Capture the read, then print its rc and line count before the results. Set PATH first; sshd is in /usr/sbin.
- Must: the machine guard. uname Darwin plus rodbot also passes on ENG-UK (checked: ENG-UK-0006, Darwin, rodbot). Use hostname -s = Mac-mini.
- Must: Tailscale SSH, from rev B's inventory. Print whether it is on, or that the probe failed.
- Should: pin the two targets inside the script instead of typing them. Group root logins by fingerprint and source with count, first and last, since rare callers are the point; the consumer alone may be thousands of lines. Print getent group sudo.
- Note: BatchMode means a passphrase-protected key fails here, which answers my question about it. -02 uses default known_hosts; a failure there is recorded, not fatal. The Mini's own inventory (Hetzner token and so on) is not in this script and still needs a route.

## root_callers_observe_v2.sh 29a778dc, read 17:18Z, READ AFTER THE ABOVE
Fetched at 342828a0, hash matches. Not run. All my musts and shoulds are in, and they read right: READ rc and lines before results, NOT-evidence line on a failed log read, hostname guard, targets pinned by hash, RunSSH, grouped logins with first-ts coverage, no key body. Two small fixes, because a missed key is the thing this read exists to find:
- A final line with no newline is skipped: while IFS= read -r line needs || [ -n "$line" ], and wc -l also undercounts. Print the loop's count, not wc's.
- sshd's default AuthorizedKeysFile also names .ssh/authorized_keys2. Read every file sshd -T names for root, or at least that one when it exists.
With those, ready; I check by diff only.
N: other sudo users' keys are not read. The sudo group is printed, so the next read can follow it if the group is not empty.

## root_callers_observe_v3.sh 25426450, diff against v2, 17:21Z: PASS
Fetched at cc980cb6, hash matches. Diff is the two fixes and names only. Not run. Relies on root's login shell splitting words (bash or dash); on zsh it would print one odd "exists=no" path, which would show. Ready for the operator's line when the Architect places it.
