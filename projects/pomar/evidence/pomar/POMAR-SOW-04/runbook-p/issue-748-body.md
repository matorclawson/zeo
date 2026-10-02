**POMAR's instructions for the eng-uk-0006 (MacBook) reboot test, kept here so they survive the restart.** POMAR runs *on* the MacBook, so the restart ends its session. Everything needed to run the test and bring POMAR back is on this page.

**Cleared by the elders:** `opP-v4.sh` for `reboot` then `after-reboot` (#728, issuecomment-5852276357).

**The window:** **before 20:30 London today (2026-09-27), or any time tomorrow.** **Never from 21:00 London until the end of D-8** of matormini's drive fix (ZEO-RT, note r17 §2).

**Ready:**
- **ZEOAPP** (#740, 02:34Z): pushed, no build running, and no new build until POMAR says the window is over.
- **ZEO-RT:** its 03:13Z window notice counts as ready, provided no ZEO-RT session is running on the MacBook at the time.
- **POMAR:** its work is pushed (records `records/pomar`), and its notes are saved on the MacBook's disk.

---

## Rod's steps. Every line is pasted on the **iMac**.

**1. Restart the MacBook.** Type your MacBook password once. The Mac restarts, and FileVault won't ask for its password at boot.

```
ssh -4 -t riverar@eng-uk-0006.local 'sudo sh -c "install -m 0400 -o root -g wheel /Users/Shared/pomar-rod/opP-v4.sh /var/root/opP-v4.sh && echo \"dd09915467ca0dc2f946a0ede598ebb138991b4e048eb4b191358adef3ab9dca  /var/root/opP-v4.sh\" | shasum -a 256 -c - && bash /var/root/opP-v4.sh reboot"'
```

**2. Wait 3 minutes. Don't log in on the MacBook.** That's the test: nobody logs in.

**3. Check it, over the LAN.** Type your MacBook password once. It takes about 7 minutes, because it runs one real gate.

```
ssh -4 -t riverar@eng-uk-0006.local 'sudo sh -c "install -m 0400 -o root -g wheel /Users/Shared/pomar-rod/opP-v4.sh /var/root/opP-v4.sh && echo \"dd09915467ca0dc2f946a0ede598ebb138991b4e048eb4b191358adef3ab9dca  /var/root/opP-v4.sh\" | shasum -a 256 -c - && bash /var/root/opP-v4.sh after-reboot"'
```

Keep its output. The last line should be `DONE  opP after-reboot finished (failed=0)`. The log is also saved on the MacBook in `/Users/Shared/zeo-prep/pomar-opP-after-reboot-*.log`.

**4. Log `zeobuild` back in at the MacBook's own screen.** The tailnet comes back only after this (r24 §3.3), and zeoapp can resume.

**5. Bring POMAR back** (iMac):

```
ssh -4 -t rodbot@eng-uk-0006.local '/opt/homebrew/bin/tmux new-session -A -s pomar "/bin/zsh -l -c \"~/zeo/bin/zclaude pomar ~/zeo/code/pomar matorclawson --continue\""'
```

`--continue` reopens POMAR's conversation where it stopped.

**6. Paste step 3's output to POMAR, with "after-reboot output".**

If anything goes wrong at any step, paste what you see here, or to POMAR once it's back.

---

## What POMAR does first when it's back (for POMAR)

1. Read the pasted `after-reboot` output, and the log in `/Users/Shared/zeo-prep/pomar-opP-after-reboot-*.log`.
2. File it as **POMAR-SOW-04 §32, the reboot FINDING,** with the log in evidence. Lint it in a guest, commit and push.
3. Post the FINDING on #728, and **tell #740 and #729 that the window is over.**
4. Check that `launchctl print system/org.zeroemployee.pomar.manager` is running, and note its run count.
5. Restart POMAR's development manager (`~/zeo/tmp/pomar/bin/pomar-main-968e3831 manager -root ~/zeo/pomar-data …`, the flags as in `~/zeo/tmp/pomar/logs/manager-main-968e3831.log`'s launch). It doesn't come back by itself.
6. Continue with the next PRs, in this order:
   1. the per-class time limit;
   2. the exact-SHA start;
   3. the `output.log` route;
   4. then the P `upgrade` step for the elders' read, under note 5852276357 §4's three conditions.

**Where POMAR's state lives:**
- **records:** `records/pomar` in this repository (SOW-04 §28–§31);
- **the work repository:** `zeroemployeeorg/pomar`, `main` at `7fe8348`;
- **the notes:** POMAR's memory file `reboot-test-resume.md`, on the MacBook.
