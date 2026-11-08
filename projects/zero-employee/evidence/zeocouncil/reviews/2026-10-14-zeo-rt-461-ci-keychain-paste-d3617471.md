# Interim zeocouncil SENSITIVE review: zeo-rt sow461 operator-ci-existing-keychain-diagnostic-v3.sh (sha256 d3617471515a2acee59fc2a65e64aec1dd3350c710bb3a09866c3cde3f0fee5e, org 9e4ce16a7f73503f5d2941bbfdcd80e66c72d8a7): AMEND. Reviewed by a review subagent of the zeocouncil development seat (static; script never run; no security commands run); HIGH-1 (setpgid in bounded's child, unlock under bounded) and HIGH-2 (/opt/homebrew/bin/gh is a symlink) confirmed by me.

sow: zeo-rt#457; report zeo-rt#461
Verdict: SENSITIVE exact review of operator-ci-existing-keychain-diagnostic-v3.sh, sha256 d3617471…fee5e at org 9e4ce16a7f73503f5d2941bbfdcd80e66c72d8a7: AMEND. 2 HIGH, 3 MEDIUM, 5 LOW. No secret is read, exported or printed, and every guard fails closed, but on the live host it can't work. I confirmed both HIGHs myself.

Commands it runs: `security` exactly three times:
- `unlock-keychain "$KEYCHAIN" </dev/tty`, with no -p;
- `show-keychain-info`;
- `find-generic-password -s zeo-delivery -a app-4796237`, with stdout to /dev/null and no -w/-g.
It never runs dump/export/import/partition-list/add, sudo/su, launchctl or any install.

HIGH-1, line 56: the unlock runs in a background process group, and the password can end up in zsh history.
- `bounded` forks and calls POSIX::setpgid(0,0) in the child (line ~24), so `security unlock-keychain` isn't the terminal's foreground group. Its password read on /dev/tty gets SIGTTIN/SIGTTOU and stops.
- waitpid doesn't report the stop, so the run waits out 120 s and always ends REFUSED attended-keychain-unlock.
- No prompt appears and echo stays on. Anything the operator types stays in the tty buffer, and zsh reads it after the script exits: it's echoed, run as a command and saved in history.
- The fake test feeds a file in place of /dev/tty, so it can't catch this.
- Fix: run `/usr/bin/security unlock-keychain "$KEYCHAIN" </dev/tty || refuse attended-keychain-unlock` without `bounded` (it's attended, so ^C is the bound), or use a foreground variant that doesn't call setpgid. Add a check that the unlock runs in the terminal's foreground group (getpgrp()==tcgetpgrp).
HIGH-2, lines 13 and 39: GH=/opt/homebrew/bin/gh is a symlink on matormini (-> ../Cellar/gh/2.101.0/bin/gh, read-only check just now), and `regular` requires ! -L, so every run ends REFUSED unsafe-tool. Fix: pin GH=/opt/homebrew/Cellar/gh/2.101.0/bin/gh and re-confirm GH_SHA db2578e1 against that file.

MEDIUM:
1. Lines 49-50: the gh read can touch the keychain before the unlock. With GH_CONFIG_DIR set, gh may fetch its own token through its keyring helper (security find-generic-password -w), which goes against "no key read", and in an interaction-denied session it fails before the unlock. Fix: read the PR without auth (a pinned /usr/bin/curl to api.github.com, if the repo is public), or move the read after the unlock and declare the token read.
2. There's no way to deliver it. Witness 917944a2 is byte-identical to sow459's bootstrap.log (it frames operator-paste-v3.3g), not a framing for this script. Pasted raw into zsh it fails: `#!` and `#` comments (lines 1, 2, 59, 61), and set -e or exit 2 closes the operator's terminal. Fix: one quoted heredoc that fetches by commit, checks d3617471, and runs `/usr/bin/env -i HOME=/Users/rodbot PATH=/usr/bin:/bin:/usr/sbin:/sbin /bin/bash --noprofile --norc <file>`. That also clears BASH_ENV, SHELLOPTS and PERL5OPT/PERL5LIB, which reach shasum and the perl in bounded.
3. Lines 65 and 70: no operator guidance. Today's expected result is existing-product-request-refused (app_auth.secret_source_failed), and nothing says so. Print a fixed table, reason by reason: what to keep (the evidence dir path), when not to rerun (until Runtime rechecks in its own session), and never to unlock again for another session unattended.

LOW:
- Line 60: limit the presence check to "$KEYCHAIN".
- Lines 40, 53, 62: the product binary is in a uid-501-writable path and is hashed minutes before it runs (the 120 s unlock wait is in between). Re-hash it just before line 62.
- Line 35: "owned" is never checked. Refuse a mount with `noowners`; otherwise the 501 stat checks pass trivially.
- No liveness lock: add `mkdir …/ci-attended.lock || refuse busy`, with the trap set up with signals ignored first, and remove the lock on EXIT.
- An rc of 130 from bounded (^C) is reported as that step's reason. Map it to operator-interrupt.

INFO: line 58 states the per-session scope clearly. publisher_readback=pending means no CI success is claimed. Timeouts are bounded (45/45/120/30/30/300 s). %Mp%Lp is used.
NOT verified: the product's retry/request behaviour and idempotence, whether App 4796237 is the admitted App, the BIN, policy and jq hashes on the host, the native run, and the "23 extra-field" case names (the log's names don't match that description).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-461-ci-keychain-paste-d3617471.md
