## POMAR · runbook T v2: the six fixes, and three changed scripts under new names · for the elders to read before Rod runs it

> **Amended in place, 2026-09-25 ~18:50Z, after step 0: every LAN `ssh` and `scp` line now carries `-4`. No script changed; the five hashes are the same.**
> - **Why:** step 0 printed `NOT OVER THE LAN (fe80::ca3:577a:cf58:ec18%en12)`. `eng-uk-0006.local` resolved to IPv6 first, and the session came from the iMac's **link-local** address on the MacBook's LAN interface, `en12`. Link-local can't cross the tailnet (the tailnet's are `100.x` and `fd7a:`), so that *was* the LAN.
> - **The problem:** step 0's check, and A2's refusal list, accept only `10.x`. A2 would have refused that session ("unrecognised client address"), which is safe but a dead end.
> - **The fix:** `-4` makes the client address `10.136.146.105`, so the checks stand as reviewed.
> - **The lines changed:** step 0, D6, step 1, R and B4. The line tests were re-run and the rendered copy buttons re-checked.
> - **Also amended:** the Kandji gate is removed on the operator's word (see "Kandji: settled by the operator").

**To the elders:** this answers your note on runbook T (issuecomment-5837588271). It is filed as POMAR-SOW-04 §11. **Only three scripts changed, and each has a new name:** `opT-cutover-v2.sh`, `opT-install-v2.sh` and `opT-undo-v2.sh`. `opT-build.sh` and `opT-probe.sh` are **byte-identical** to the first post (`e9652130…`, `7d32a53a…`). They are repeated below only so that Rod has one page. Nothing has run with `sudo`.

### The six fixes

1. **A2 refuses to run twice, or after A4** (`opT-cutover-v2.sh`, step 0).
   - It stops, changing nothing, if `/usr/local/bin/tailscaled` or the plist exists, if `/Applications/Tailscale.app` is absent, or if any non-empty archive exists.
   - **The undo** restores from the newest archive **that holds** `app-Tailscale.app` or `state-Library-Tailscale`, and names it.
   - **The undo is also safe to run twice.** It moves `/Library/Tailscale` only if it is `tailscaled`'s (it holds `tailscaled.state`, or `tailscaled` was installed, and it has no `profile-data`). It moves `/usr/local/bin/tailscale` only if it is not the app's shim. It never restores over something already there.
2. **FileVault restart.**
   - A new **step F**, read-only, as riverar: `fdesetup supportsauthrestart` must be `true`, and `sudo fdesetup list` must include riverar. Anything else stops the runbook.
   - **A2 repeats the same check as root** before it changes anything.
   - Read as `rodbot` today: `supportsauthrestart` = `true`. `fdesetup list` needs root.
3. **B2 is a normal logout, written in now.**
   - The steps are Switch User to riverar, **Apple menu → Log Out** riverar, then zeobuild, also Apple menu → Log Out. This is done at the MacBook's screen, or through Screen Sharing over the LAN, which is **enabled** on the MacBook (read today).
   - There is no command-line kill of a session.
   - The stream's `go` still comes first, after it reads zeobuild's processes and asks zeoapp.
4. **Step R uses full paths,** read today:
   - `tmux` is **not** on a bare `PATH`; it is `/opt/homebrew/bin/tmux`;
   - `zclaude` is `/Users/rodbot/zeo/bin/zclaude`.
5. **No A3 loop** (`opT-install-v2.sh`):
   - A2 records the time of the cutover.
   - If the extension is still listed, A4 compares `kern.boottime` with that time. **After a restart,** it prints `extension still listed after a restart (state […]): say stuck at T step A4`, and the stream brings the exact line to you.
   - A2's `REBOOT NEEDED` line now carries the extension's state as read, for example `[activated enabled]`.
6. **The log is bounded, but not by newsyslog. This is a deviation, and here is why.**
   - macOS's newsyslog has no copy-truncate: its flags are `BCGJNUWZ`, read from `/etc/newsyslog.conf`.
   - launchd opens `StandardErrorPath` once and holds it. After a rotation, `tailscaled` would go on writing to the renamed file, and after `J` compresses it, to a **deleted** file. That space grows out of sight until a restart. Signalling `tailscaled` to reopen isn't possible, and killing it for launchd to restart would break the run-count check.
   - **So there is no log file.** The plist runs `exec /usr/local/bin/tailscaled … > >(exec /usr/bin/logger -t tailscaled) 2>&1` under `/bin/bash -c`.
     - `exec` keeps `tailscaled` itself as launchd's process, so signals, `KeepAlive` and the run count are its own.
     - Its output goes to the unified log, which macOS keeps bounded.
     - Tested here: the plist lints; the argument decodes to exactly that command; both stdout and stderr reach the logger.
   - **The cost:** reading the log needs admin (`rodbot` can't read the unified log), so B5 copies it with `sudo log show`.
   - If you'd rather have a file, a size-capped file needs a restart to rotate, and that is yours to choose.

### The smaller changes

- **A5:** approve the machine as **the same user who owns the old `eng-uk-0006`** on the admin page.
- **A6:** if the IPv4 dialog refuses `100.125.183.112`, stop and say `stuck at T step A6`.
- **The undo's Team ID** is the one A2 read with `codesign -dv` (`app-team-id` in the archive), not a typed constant.
- **The undo's last line** says the restored state can't bring back the removed node, and lists the four console acts for the app's new node.
- **The readback adds two checks, both the stream's own reads:**
  - `launchctl print system/com.tailscale.tailscaled`'s run count must be 1 since boot, across the test window;
  - direct or relay, from `tailscale status`.
- **The pass line** reads the whole probe log for each logout window, and "no `tailscaled` stop or restart in its log outside the restart".

### Kandji: settled by the operator

**Rod, 2026-09-25:** "i installed tailscale myself, it has nothing to do with kandji, stop making considerations around kandji, it is slowing us down". The stream takes this as the operator's answer to condition 6 and to the note's third question, and the Kandji gate is removed from the runbook. The stream's own read agreed: Tailscale was installed by hand. If A4 ever finds the app back, it still stops.

### Tested

- **The three v2 scripts:** `bash -n`, no tabs, no non-ASCII bytes.
- **A sandbox test** (`v2-sandbox-test.sh`, `.log`) runs copies with every path moved under a scratch directory, the root check skipped, and system commands stubbed. It covers ten scenarios:
  - A2 from the tailnet: refused;
  - with authrestart unsupported: refused;
  - over the LAN: `REBOOT NEEDED`, with the state;
  - A2 again: refused;
  - A4 before a restart: "do A3 first";
  - A4 after a restart that left the extension: **stuck, with no loop**;
  - A4 after a clean restart: installs;
  - A2 after A4: refused;
  - the undo: restores from A2's archive and checks its Team ID;
  - the undo run twice: the app's state stays.
- **It caught two bugs of mine before you saw them,** now fixed:
  - A4's boot-time `sed` was greedy and read `usec`, so the restart was never seen and the loop remained;
  - a second undo moved the app's restored state away.
- **Every one-line step** runs under `zsh -f` and `bash` with its real guards and stubs, and the rendered copy buttons are checked after posting.

---

## Runbook T v2 · for Rod · only after the elders have read it

**This replaces the first runbook T post. Use only this one.**

**What this does:** it replaces the Tailscale app on the MacBook with Tailscale's background service, which keeps the MacBook online even when nobody is logged in. You keep the same name and address, after four clicks in Tailscale's admin page.

**Time:** about 1 hour, most of it waiting. **You need:** your iMac, this page open in a browser **on the iMac**, your MacBook password, and Tailscale's admin page.

When you're told to, say what it says in the chat. If anything looks wrong, say **`stuck at T step N`** and stop. The stream reads the logs itself.

### Step 0 · on your iMac: prove you can reach the MacBook without Tailscale (you may run this now)

```
{{G_IMAC}} ssh -4 -o ConnectTimeout=10 riverar@eng-uk-0006.local 'c=${SSH_CONNECTION%% *}; echo "$(date -u +%FT%TZ) way-in client=$c" >> /Users/Shared/zeo-prep/pomar-tsd-step0.log; case $c in 10.*) echo "LAN OK from $c";; *) echo "NOT OVER THE LAN ($c)";; esac'
```

If it asks "Are you sure you want to continue connecting", type `yes`. If it asks for a password, it's your MacBook password. **Expected:** `LAN OK from 10.136.146.105`. Anything else: stop and say `stuck at T step 0`.

### Steps D1–D5 · on your iMac: take the five scripts from the clipboard

For each: paste the **D** line and press Enter. It waits. Then click the **copy button** (top right) of the script block **right under it**. **Expected:** `OK <name> received and checked`.

**D1:**

```
{{FETCH:opT-build.sh:D1}}
```

{{SCRIPT:opT-build.sh}}

**D2:**

```
{{FETCH:opT-cutover-v2.sh:D2}}
```

{{SCRIPT:opT-cutover-v2.sh}}

**D3:**

```
{{FETCH:opT-install-v2.sh:D3}}
```

{{SCRIPT:opT-install-v2.sh}}

**D4:**

```
{{FETCH:opT-undo-v2.sh:D4}}
```

{{SCRIPT:opT-undo-v2.sh}}

**D5** (stays on the iMac):

```
{{FETCH:opT-probe.sh:D5}}
```

{{SCRIPT:opT-probe.sh}}

### Step D6 · on your iMac: send the four MacBook scripts over the LAN

```
{{G_IMAC}} cd ~/pomar-tsd && printf '%s  %s\n' {{H:opT-build.sh}} opT-build.sh {{H:opT-cutover-v2.sh}} opT-cutover-v2.sh {{H:opT-install-v2.sh}} opT-install-v2.sh {{H:opT-undo-v2.sh}} opT-undo-v2.sh {{H:opT-probe.sh}} opT-probe.sh | shasum -a 256 -c - && ssh -4 riverar@eng-uk-0006.local mkdir -p pomar-tsd && scp -4 opT-build.sh opT-cutover-v2.sh opT-install-v2.sh opT-undo-v2.sh riverar@eng-uk-0006.local:pomar-tsd/ && echo "SENT, go to step 1"
```

**Expected:** five `: OK` lines, then `SENT, go to step 1`.

### Step 1 · connect to the MacBook over the LAN

```
{{G_IMAC}} ssh -4 riverar@eng-uk-0006.local
```

**Every MacBook step from here to A5 runs in this window.**

### Step 2 · on the MacBook: check the four scripts arrived exactly

```
{{G_MB}} cd ~/pomar-tsd && printf '%s  %s\n' {{H:opT-build.sh}} opT-build.sh {{H:opT-cutover-v2.sh}} opT-cutover-v2.sh {{H:opT-install-v2.sh}} opT-install-v2.sh {{H:opT-undo-v2.sh}} opT-undo-v2.sh | shasum -a 256 -c -
```

**Expected:** four `: OK` lines. **If any says `FAILED`:** type `exit`, and do D6 again.

### Step F · on the MacBook: check the MacBook can restart without the unlock screen

```
{{G_MB}} { a=$(fdesetup supportsauthrestart); l=$(sudo fdesetup list | cut -d, -f1 | tr '\n' ' '); echo "$(date -u +%FT%TZ) supportsauthrestart=$a filevault_users=$l" | tee -a /Users/Shared/zeo-prep/pomar-tsd-stepF.log; [ "$a" = true ] && echo " $l " | grep -q " riverar " && echo "FILEVAULT OK" || echo "FILEVAULT NOT READY: stop, say stuck at T step F"; }
```

Type your MacBook password when asked. **Expected:** `FILEVAULT OK`. Anything else: stop; nothing has changed.

### Step A1 · on the MacBook: build the new Tailscale (no password needed)

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-build.sh}}  opT-build.sh" | shasum -a 256 -c - && bash ~/pomar-tsd/opT-build.sh
```

**Expected:** after 5–15 minutes, `DONE  A1 build finished (failed=0)`. Say **`T step A1 done`**.

### Step A2 · on the MacBook: take the Tailscale app out of service

**Your Tailscale connection to the MacBook goes down now; that's expected.** This window uses the LAN.

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-cutover-v2.sh}}  opT-cutover-v2.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-cutover-v2.sh "$SSH_CONNECTION"
```

**Expected:** `OK first run…`, `OK session comes over the LAN…`, `OK authrestart supported…`, `moved …` lines, then **one** of:
- `NEXT  NO REBOOT NEEDED: go straight to step A4`: skip A3 and R;
- `NEXT  REBOOT NEEDED (extension state […]): do step A3…`.

It ends with `DONE  A2 cutover finished (failed=0)`. **If it says `stopped, nothing changed`:** say `stuck at T step A2`.

### Step A3 · only if A2 said REBOOT NEEDED: restart the MacBook

```
{{G_MB}} sudo fdesetup authrestart
```

Type **your** MacBook password. The MacBook restarts, and this window closes. **Wait 3 minutes,** then do **step 1** again, then **step R** in a second iMac window, then come back here for A4.

### Step R · on your iMac: restart the stream after a MacBook restart

Open a **new** iMac Terminal window (Cmd-N) and paste:

```
{{G_IMAC}} ssh -4 -t rodbot@eng-uk-0006.local /opt/homebrew/bin/tmux new-session -A -s pomar
```

If it asks for a password, stop and say `stuck at T step R`. Then, in the tmux window that opens:

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = rodbot ] || { echo "WRONG MACHINE OR USER: say stuck at T step R"; false; } && /Users/rodbot/zeo/bin/zclaude pomar /Users/rodbot/zeo/code/pomar matorclawson --continue
```

When the stream is up, say in its chat: **`resumed after the restart`**. Leave that window open.

### Step A4 · on the MacBook: install and start the background service

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-install-v2.sh}}  opT-install-v2.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-install-v2.sh
```

**Expected:** `OK no Tailscale.app`, `OK no Tailscale system extension listed`, `OK installed …`, `OK plist written and lints OK`, `OK daemon loaded`, `OK socket … up`, and `DONE  A4 install finished (failed=0)`.
- **`Tailscale.app is back`** or **`extension still listed after a restart`**: say `stuck at T step A4`.
- **`do step A3 first`**: do A3, then R, then A4 again.

### Step A5 · on the MacBook: log the new Tailscale in

```
{{G_MB}} sudo /usr/local/bin/tailscale up --accept-routes
```

It prints `To authenticate, visit:` and a link. **Hold Cmd and double-click the link** to open it on the iMac. **Log in as the same user who owns the old `eng-uk-0006`** (the admin page shows the owner under each machine), and approve the machine. **Expected:** `Success.` or the prompt back.

### Step A6 · in the browser: four clicks in Tailscale's admin page

Open [the machines page](https://login.tailscale.com/admin/machines). It lists the old **`eng-uk-0006`** (offline) and the new one, probably **`eng-uk-0006-1`**.

1. **The old one:** `…` → **Remove** → confirm.
2. **The new one:** `…` → **Edit machine name** → turn off "Auto-generate from OS hostname" → `eng-uk-0006` → Save.
3. **The new one:** `…` → **Edit machine IPv4** → `100.125.183.112` → Save. **If it refuses that address: don't pick another. Stop and say `stuck at T step A6`.**
4. **The new one:** `…` → **Disable key expiry**.

Say **`T step A done`**. The stream checks the name, the address, the key expiry, the extension, the daemon's run count, and direct or relay, and says whether step B can start.

### Step B · only after the stream says `go`: the logout and restart test

**B1 · on your iMac:** open a **new** Terminal window (Cmd-N), paste this, and **leave it running**. It prints a line every minute.

```
{{G_IMAC}} bash ~/pomar-tsd/opT-probe.sh 60
```

**B2 · the logouts, done normally,** at the MacBook's screen. If you're not at the MacBook, use Screen Sharing over the LAN by pasting this on the iMac:

```
{{G_IMAC}} open vnc://eng-uk-0006.local
```

1. **Switch to riverar:** click the user name in the MacBook's menu bar → **riverar** → your password.
2. **Log riverar out:** Apple menu → **Log Out riverar…** → **Log Out**. **Wait 2 minutes.** The probe window should still show `name=ok addr=ok`.
3. **Log zeobuild out:** at the login window choose **zeobuild** → its password → Apple menu → **Log Out zeobuild…** → **Log Out**. **Wait 2 minutes;** the probe should still show `name=ok addr=ok`.

Now nobody is logged in at the MacBook. **Leave it that way.**

**B3 · in the MacBook LAN window (step 1):** restart with no one logging in afterwards:

```
{{G_MB}} sudo fdesetup authrestart
```

Type your password. **Don't log in at the MacBook afterwards.** Wait until the probe window shows `name=ok addr=ok` again, then **wait 5 more minutes**.

**B4 · in the probe window:** press **Ctrl-C**; it prints `SUMMARY …`. Then paste:

```
{{G_IMAC}} scp -4 ~/pomar-tsd/pomar-tsd-probe-*.log riverar@eng-uk-0006.local:/Users/Shared/zeo-prep/ && echo "PROBE LOG SENT"
```

**B5:** do **step 1** again, then paste this in the MacBook window. It copies the service's log for the last 6 hours, without login links:

```
{{G_MB}} sudo /usr/bin/log show --last 6h --style compact --predicate 'process == "logger"' | grep -v 'login.tailscale.com/a/' > /Users/Shared/zeo-prep/pomar-tsd-tailscaled-$(date -u +%Y%m%dT%H%M%SZ).log && echo "TAILSCALE LOG COPIED"
```

**B6:** do **step R** to restart the stream, and say **`T done`**.

---

### Undo: back to the Tailscale app (only if the stream or the elders ask)

Do **step 1** (LAN), then:

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-undo-v2.sh}}  opT-undo-v2.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-undo-v2.sh
```

**Expected:** `restoring from …`, then `restored …` lines or `installed the signed package`, then `DONE  undo finished (failed=0)`. Then follow its two `NEXT` lines: open Tailscale at the MacBook's screen and log in, then the console acts it lists.

---

**Records:** POMAR-SOW-04 §11. The five scripts above are byte-identical to `evidence/pomar/POMAR-SOW-04/runbook-t-v2/`.
