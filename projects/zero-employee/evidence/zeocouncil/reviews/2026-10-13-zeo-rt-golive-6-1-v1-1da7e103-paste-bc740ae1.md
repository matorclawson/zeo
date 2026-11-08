sow: zeo-rt#359
# Interim zeocouncil SENSITIVE review: golive-6-1-v1.sh (sha256 1da7e103c77afa0f0dbd2a1323b355cf4855a51ddbb198164fc6de1fbcc9c30a) and operator-paste-v1.sh (sha256 bc740ae1615b2323fddf045a74cae1df548ca1777c5c73d9b663fbb697761510), rodriveracom/org-zeroemployeeorg@78ef1d0f577196aa665f6a9eb71b1ea2e6bc5ffc (controller identical at 0dcd3b73)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (4 HIGH, 8 MEDIUM, 6 LOW) · **SENSITIVE:** runs as root and turns the merger LIVE
**Reviewers:** two independent interim zeocouncil review sessions (one on the controller, one on the paste and the merger interface), subagents of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.**
- **Static review:** nothing was run (no script, test, gh or launchctl).
- **The development session confirmed H1 to H4 against the source and on matormini,** with harmless commands only: stat on /Users/Shared, and /usr/bin/jq on a made-up string.
- **Disclosure:** one reviewer ran `sudo -n true` once by mistake. It was refused for lack of a password and changed nothing.
- **The merger semantics were read at zeomerger 1e959002,** whose tree is identical to the installed b7b50d58. The installed and staged hashes all match: config 07d866a1 and e7f0910a, plists 7ebb5dab and 9122c05c, binary 0188f8e0.

**What's right:**
- The pinned fetch has no TOCTOU: rodbot's 0700 temp dir, root re-hashes a private 0700 copy, and only that copy runs.
- No set -x, no token printing, no eval before the hash check, and gh runs as rodadmin with GH_TOKEN unset.
- restore_plan confirms plan argv, user and hashes before lifting the veto, and keeps the veto when it can't.
- The veto lift is a CAS removal of the exact nonce block, so foreign lines survive. There's no blind PUT or merge retry.
- The jq gate matches zeomerger.pass/v1, and the journal read is a sanitized count read as _zs-zeomerger.

**Grading against the council's criteria:**
- 1 is PARTLY met: the veto is never proved where the merger reads it (M1).
- 2 is PARTLY met: no HUP or QUIT trap, and the trap isn't re-entrant (M3).
- 3 is MET (l.137-151).
- 4 is PARTLY met: the real PR state is read, but the word is still UNDONE, never MERGED-LATE (L1).
- 5, 6 and 7 are MET (the controller has no python3).
- 9 is NOT MET: there's no register scan, only would-merge==1 at a single instant (M2).

**HIGH (fix before any operator run):**
- **H1, it can never start on matormini** (paste l.57, controller trusted_dir l.55-57): `stat -f '%u:%Lp' /Users/Shared` prints `0:777` (confirmed: %p 41777, %Mp 1, %Lp 777), never `0:1777`, so root always exits at custody and the controller fails unsafe-public-directory. test-bootstrap.py masks it by computing st_mode&0o7777. **Fix:** compare `%Mp%Lp` (gives 1777), and make the stat mock behave like BSD stat.
- **H2, every contents API read fails** (paste l.35; controller l.87, 273, 279): /usr/bin/jq 1.7.1-apple's `@base64d` refuses base64 containing "\n" (confirmed), and GitHub wraps content every 60 characters, which zeomerger strips at github.go:267. **Fix:** `.content|gsub("\n";"")|@base64d`, and wrap the fixture's base64 at 60 characters.
- **H3, a second paste lifts the veto in the middle of a live run** (paste l.73-79; controller l.199-221):
  - Whenever the lock exists, the paste runs `--undo <nonce>`, and --undo never checks whether the owner is alive. It exits into finish().
  - If the first run is in snapshot or plan, service_touched=0, so the restore is skipped and the #121 veto is lifted. The first run's activation check (l.329) still passes on the base hashes, and it goes LIVE with #121 unvetoed.
  - If it's later, the two recoveries race.
  - A second paste is plausible, because stdout is silent for about 15 minutes.
  - **Fix:** a liveness lock held for the whole run (`/usr/bin/lockf -t 0`, or pid plus start time in `operation`). --undo takes the same lock, or refuses "operation-in-progress" while the owner lives. Print progress to stderr.
- **H4, undo can leave the merger LIVE** (controller l.123-131): restore_plan returns BEFORE bootout when the config or plist hash is neither base nor proof, or a directory isn't trusted. A bootout timeout also returns with the proof config still installed. The run job stays loaded (StartInterval 120), and the drift test asserts only "incomplete". **Fix:**
  - If the config is PROOFCFG, install config-v1 first. Live = fc.Live && mode=="run", so v1 (live false) neutralises even a still-loaded run job.
  - Always bootout any job that isn't exactly the plan job, and only then preserve foreign files and report incomplete.

**MEDIUM:**
- **M1, the veto isn't proved where the merger reads it** (l.321-326, l.85, l.94):
  - The merger reads `contents/veto-list.md?ref=main` fresh in each Decide (github.go:260, merger.go:265), but only after scope, head, rules, protected paths, approval and mergeable_state=clean. So a blocked #121 is refused for its state and never shows "vetoed".
  - **Fix:** GET with `?ref=main` and PUT with `"branch":"main"`, keep the blob sha read back at l.299, and require the #120 receipt's `.veto_revision == <that sha>` in the gate (#120 always reaches the veto check). Also require any #121 receipt to be non-would-merge.
- **M2, several live passes, and criterion 9** (l.335-370):
  - StartInterval 120 over the 600-second wait gives about 6 passes, and Pass.Run merges every allowed candidate (merger.go:387-447). An approval landing after the gate, or a blocked candidate turning clean, can merge.
  - The job stays live for up to about 90 seconds after #120 merges.
  - The journal count reads only `merged`, while reconciled merges are `already-handled` (merger.go:480-483).
  - **Fix:**
    - In preflight, stop if any zeocore PR other than #120 or #121 has `ready` as its last register event.
    - In the gate, require every other receipt to be refused.
    - Bootout the moment #120 is seen merged.
    - After bootout, re-count merged and already-handled entries that carry a merge_commit.
- **M3, signals:** add HUP and QUIT (`trap '…; exit 1' INT TERM HUP QUIT`). In finish(), `trap '' INT TERM HUP QUIT` plus a re-entry guard. Today a second Ctrl-C between bootout and bootstrap (l.131-136) kills the undo. The controller runs on the operator's terminal under su and sudo, so SIGHUP reaches it. Add a HUP fixture.
- **M4, crash or reboot** (l.331, l.68, l.188):
  - The run plist is written into /Library/LaunchDaemons, so a reboot during the window comes back LIVE, unattended.
  - state.json is written by rename with no fsync, and undo trusts its flags: a stale state skips the restore but lifts the veto.
  - **Fix:**
    - Bootstrap the run plist from the private root dir and leave the plan plist on disk.
    - `/bin/sync` after each checkpoint.
    - Decide undo from readbacks (hashes, launchctl print, a search for the nonce marker), not from flags.
    - Print `recovery=state-unreadable`, not `not-needed`, on an empty state.
- **M5, the veto reconciliation can deadlock** (l.101-102, l.115):
  - Marker absent with veto_owned=1 should mean "lifted", but today it's "incomplete" forever.
  - A definitive 409 or 422 on the add never resolves either.
  - **Fix:**
    - Persist the add's base sha S0. Marker absent with current sha ≠ S0 means the add is resolved.
    - Classify PUT statuses with `gh api -i`.
    - In preflight, check that zeo-operator main needs no PR.
- **M6, gtimeout runs as root, unpinned** (l.249-252): it's copied from rodbot-owned /opt/homebrew (g+w) and run as root before any content check; only a version string is checked. Pin its sha256 as GHHASH is pinned, or use a bash sleep-and-kill watchdog for the root calls.
- **M7, the paste breaks in interactive zsh** (paste l.1-5): rodbot's shell is zsh 5.9 with history expansion on and interactive comments off.
  - `#!/bin/bash` expands `!/bin/bash` to the last such command (37 in rodbot's history), or "event not found" discards the whole paste.
  - Lines 2-5 each print "command not found: #".
  - **Fix:** make the first pasted line `/bin/bash <<'ZEO_OPERATOR'`, with nothing outside the heredoc.
- **M8, the su password prompt is unproven** (paste l.42): su's stdin is the ZEO_ROOT heredoc. Whether macOS su's PAM prompt opens /dev/tty is untested (the test mocks su). If it reads stdin, it consumes the script as the password. **Fix:** pass the root program as `bash -c` text so stdin stays on the terminal, or prove the prompt on matormini with a harmless su first.

**LOW:**
- **L1:** print `MERGED-LATE merge_commit=…` when proof_commit is set and success=0 (l.161-166).
- **L2:** use distinct exit codes for incomplete and merged-late.
- **L3:** `jq -s` on a journal mid-append can fail on a partial last line (l.356).
- **L4:** a crash before `operation` is written leaves a lock that needs manual root steps (l.228-231). Document them.
- **L5:** paste l.2 is a stale "REVIEW TEMPLATE" comment, and SHA256SUMS doesn't list the rendered paste.
- **L6:** a wrong password reports recovery=unknown when nothing changed, and results show only at the end.

**INFO:**
- The paste also needs Homebrew's network (gtimeout is missing on matormini, so `brew install coreutils` runs first) and gh as matorclawson with read access to the org repo.
- test-bootstrap.py is a /usr/bin/python3 test, run on matormini. The no-python3 rule binds zeo-ledger and the Architect, not zeo-rt; noted only.
- The public log is 0644, with phases, hashes, the nonce and the merge commit, and no secrets.

## Correction (2026-10-13, zeo-rt ans_3ba2be8f)
- The INFO line 'test-bootstrap.py is a /usr/bin/python3 test, run on matormini' is wrong. zeo-rt says it ran only on ENG-UK (uid 504); matormini ran only syntax and SOW lint. The uid-504 assertion is consistent with that. No python3 ran on matormini for this pair.
- The verdict is unchanged. zeo-rt's fixture receipt (4731fcac, sow362: 30 controller and 10 bootstrap cases) shows fixture behaviour only, and doesn't close H1 to H4 or M1 to M8.
