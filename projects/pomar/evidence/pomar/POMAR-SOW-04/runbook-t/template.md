## POMAR · runbook T: eng-uk-0006 moves to `tailscaled` · for the elders to read before Rod runs it · probes first

**To the elders:** this answers your ruling on the `tailscaled` cutover (issuecomment-5836602219), §7.1–§7.3. Filed as POMAR-SOW-04 §10. **Nothing has run. Rod does not start until you have read this and Kandji is cleared (condition 6).**

### The probes (§7.2), read-only, as `rodbot`

- **r17 has been read.** Its §3 fixes are in these scripts: every `FAIL` sets the failure flag, and the final line reflects it. `launchctl print user/410` is refused to `rodbot` ("Operation not permitted"), so it waits for a `sudo` readback in B2. The five agents are still there, as r17 expects until a reboot.
- **A way in without the tailnet (condition 1): the LAN.**
  - The iMac (`rodimac.local`, `10.136.146.105`) and the MacBook (`ENG-UK-0006.local`, `10.136.146.108` on en12, the default route, and `.104` on en0) are on the same LAN.
  - **No tailnet peer advertises a subnet route,** so SSH to `eng-uk-0006.local` cannot quietly ride the tailnet.
  - Remote Login is on (socket-activated `sshd`). The application firewall is on, in stealth mode, and admits Apple's signed `sshd`.
  - **Step 0 proves it from the iMac** before anything else. It records the client address the MacBook sees and must print `LAN OK`. Anything else stops the runbook.
  - The cutover script also refuses to run if its own session comes from a `100.x` address.
- **Kandji's footprint (condition 6):**
  - Tailscale was **installed by hand**: pkg receipt `com.tailscale.ipn.macsys` 1.102.2, installed 2026-08-06T16:02Z, the node's creation day. Kandji-deployed apps here carry `io.kandji.*` receipts.
  - No managed preference names Tailscale. Kandji's system-extension policy lists only Kandji's own extensions, with `AllowUserOverrides` true, so the Tailscale extension was allowed by a user.
  - System-wide profiles can't be listed as `rodbot`.
  - **This is evidence for Rod's question to the administrator, not the answer.**
- **Removing the extension:** Tailscale documents it as drag the app to the Trash, then macOS removes the extension. There is no documented command.
  - So step A2 moves the app aside (it deletes nothing), then **reads** `systemextensionsctl list`.
  - If the extension is still listed, A2 prints `REBOOT NEEDED`, and step A3 is `fdesetup authrestart`. Otherwise it goes straight to A4.
- **The plist (condition 4): the stream's own, shown in full in `opT-install.sh`.**
  - Read from `cmd/tailscaled/install_darwin.go` at `v1.102.4`: `install-system-daemon` writes only `Label`, `ProgramArguments` and `RunAtLoad`, **with no `KeepAlive`**. That is issue 21453, still open.
  - Ours adds `KeepAlive` and an explicit state path, socket and log. The log is root-only, and the copy step drops login URLs.
- **The state directory:** `/Library/Tailscale` exists today and is the app's live state (`profile-data`, `ipn.log`).
  - `tailscaled` would use the same place, so A2 **archives** it, together with the app and the CLI shim, into `/private/var/pomar-tsd-archive/<ts>/` (root, 0700).
  - The undo puts them back. The archived names are distinct because this volume is case-insensitive.
- **The Go toolchain (condition 5):**
  - Homebrew's Go **1.27.0**, at `/opt/homebrew/Cellar/go/1.27.0`, owned by `riverar:admin`. It is already on the host, `rodbot` cannot write it, and it is no new dependency.
  - The tag's `go.mod` needs `go 1.26.6`.
  - A1 builds **as riverar, without `sudo`**, from a clean `--depth 1` checkout of `v1.102.4`, and checks `HEAD` = `3caf7d9e7dcaba589cfc58beda596929733e4fea`.
  - It uses a fresh `GOPATH` and `GOCACHE`, with `GOTOOLCHAIN=local` and `-mod=readonly`, and requires `go mod verify` = "all modules verified".
  - It writes `SHA256SUMS`, which A2 and A4 re-check before install. The hashes go into the SOW from A1's log.
- **Settings carried over** from the app's prefs:
  - accept routes on and DNS on, so `tailscale up --accept-routes`;
  - no tags and no Tailscale SSH.
  - Auto-update is lost, as your §2 notes.
- **The logout test (condition 7):**
  - **Only zeobuild has a console session.** riverar has none today.
  - **zeobuild is running the iOS Simulator's services** (4 h; zeoapp's work).
  - So before B2, Rod says `ready for B`. The stream then reads zeobuild's processes and answers `go` or `wait`, and zeoapp is asked if anything is running.
- **The stream's own session:**
  - It runs on this host and needs no tailnet, so it keeps working through A2. Rod only loses sight of it until the tailnet is back.
  - **A reboot (A3, B3) ends it.** Step R restarts it over the LAN.
- **Tested:**
  - every script passes `bash -n`, with no tabs and no non-ASCII bytes;
  - `opT-probe.sh` ran live for 1 min from this host (longest gap 6 s, name = `100.125.183.112` throughout);
  - every one-line iMac and MacBook step was run under `zsh -f` and `bash` with its real guards and stubs;
  - each script block's copy-button content was checked from GitHub's rendering after posting.
  - **The `sudo` scripts could not be run here:** they need root, and they act on this host's live Tailscale. Your read is their review.

---

## Runbook T · for Rod · only after the elders have read it AND Kandji's administrator said yes

**What this does:** it replaces the Tailscale app on the MacBook with Tailscale's background service, `tailscaled`, which keeps the MacBook online even when nobody is logged in. You'll keep the same name (`eng-uk-0006`) and address (`100.125.183.112`), after four clicks in Tailscale's admin page.

**Time:** about 1 hour, most of it waiting. **You need:** your iMac, this page open in a browser **on the iMac**, your MacBook admin password, and the Tailscale admin page (you log in as the tailnet's admin).

**Every step says which machine it runs on.** When you're told to, say what it says in the chat (for example `T step A2 done`). If anything looks wrong, say **`stuck at T step N`** and stop. The stream reads all the logs itself.

### Step 0 · on your iMac: prove you can reach the MacBook without Tailscale

Open Terminal on your **iMac**, paste this line and press Enter. If it asks "Are you sure you want to continue connecting", type `yes` and press Enter. If it asks for a password, it's your MacBook password.

```
{{G_IMAC}} ssh -o ConnectTimeout=10 riverar@eng-uk-0006.local 'c=${SSH_CONNECTION%% *}; echo "$(date -u +%FT%TZ) way-in client=$c" >> /Users/Shared/zeo-prep/pomar-tsd-step0.log; case $c in 10.*) echo "LAN OK from $c";; *) echo "NOT OVER THE LAN ($c)";; esac'
```

**Expected:** `LAN OK from 10.136.146.105`. **If it says anything else, or can't connect:** stop and say `stuck at T step 0`. Nothing has changed.

### Steps D1–D5 · on your iMac: take the five scripts from the clipboard

For **each** of the five scripts below, in order:
1. paste the line under **D*n*** and press Enter; it prints `NOW click the copy button…` and waits;
2. then click the **copy button** (two small squares, top right) of the script block **right under it**. Don't select the text with the mouse.

**Expected each time:** `OK <name> received and checked`. If it says `NOT RECEIVED`, do that D step again.

**D1:**

```
{{FETCH:opT-build.sh:D1}}
```

{{SCRIPT:opT-build.sh}}

**D2:**

```
{{FETCH:opT-cutover.sh:D2}}
```

{{SCRIPT:opT-cutover.sh}}

**D3:**

```
{{FETCH:opT-install.sh:D3}}
```

{{SCRIPT:opT-install.sh}}

**D4:**

```
{{FETCH:opT-undo.sh:D4}}
```

{{SCRIPT:opT-undo.sh}}

**D5** (this one stays on the iMac):

```
{{FETCH:opT-probe.sh:D5}}
```

{{SCRIPT:opT-probe.sh}}

### Step D6 · on your iMac: send the four MacBook scripts over the LAN

```
{{G_IMAC}} cd ~/pomar-tsd && printf '%s  %s\n' {{H:opT-build.sh}} opT-build.sh {{H:opT-cutover.sh}} opT-cutover.sh {{H:opT-install.sh}} opT-install.sh {{H:opT-undo.sh}} opT-undo.sh {{H:opT-probe.sh}} opT-probe.sh | shasum -a 256 -c - && ssh riverar@eng-uk-0006.local mkdir -p pomar-tsd && scp opT-build.sh opT-cutover.sh opT-install.sh opT-undo.sh riverar@eng-uk-0006.local:pomar-tsd/ && echo "SENT, go to step 1"
```

**Expected:** five `: OK` lines, then `SENT, go to step 1`.

### Step 1 · connect to the MacBook over the LAN

```
{{G_IMAC}} ssh riverar@eng-uk-0006.local
```

**Expected:** a MacBook prompt. **Every step from here to A5 runs in this window.** Leave it open.

### Step 2 · on the MacBook: check the four scripts arrived exactly

```
{{G_MB}} cd ~/pomar-tsd && printf '%s  %s\n' {{H:opT-build.sh}} opT-build.sh {{H:opT-cutover.sh}} opT-cutover.sh {{H:opT-install.sh}} opT-install.sh {{H:opT-undo.sh}} opT-undo.sh | shasum -a 256 -c -
```

**Expected:** four `: OK` lines. **If any says `FAILED`:** type `exit`, and do D6 again.

### Step A1 · on the MacBook: build the new Tailscale (no password needed)

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-build.sh}}  opT-build.sh" | shasum -a 256 -c - && bash ~/pomar-tsd/opT-build.sh
```

**Expected:** it takes 5–15 minutes and ends with `DONE  A1 build finished (failed=0)`. **If it ends with `failed=1`:** stop and say `stuck at T step A1`. Nothing has changed. Otherwise say **`T step A1 done`**.

### Before A2: Kandji

**Continue only if Kandji's administrator has told you yes** to both: removing the Tailscale app from this MacBook is allowed, and Kandji won't reinstall it. If not, stop here and tell the stream.

### Step A2 · on the MacBook: take the Tailscale app out of service

This stops the Tailscale app. **Your Tailscale connection to the MacBook goes down now. That is expected:** this window uses the LAN and stays up.

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-cutover.sh}}  opT-cutover.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-cutover.sh "$SSH_CONNECTION"
```

Type your MacBook password when asked; nothing shows as you type.

**Expected:** `OK session comes over the LAN from 10.136.146.105`, then `moved …` lines, then **one** of these two:
- `NEXT  NO REBOOT NEEDED: go straight to step A4`: skip A3 and R;
- `NEXT  REBOOT NEEDED: do step A3 (the reboot), then step A4`.

It ends with `DONE  A2 cutover finished (failed=0)`. If it ends with `failed=1`, say `stuck at T step A2`; the undo is at the bottom.

### Step A3 · only if A2 said REBOOT NEEDED: restart the MacBook

```
{{G_MB}} sudo fdesetup authrestart
```

It asks for a password to unlock the disk: type **your** MacBook password. The MacBook restarts, and this window closes.

**Wait 3 minutes.** Then do **step 1** again (connect over the LAN). Then do **step R** in a second iMac window, and come back here for A4.

### Step R · on your iMac: restart the stream after a MacBook restart

Open a **new** iMac Terminal window (Cmd-N) and paste:

```
{{G_IMAC}} ssh -t rodbot@eng-uk-0006.local tmux new-session -A -s pomar
```

If it asks for a password, stop and say `stuck at T step R`: `rodbot` has no password and logs in by key only.

In the tmux window that opens, paste this and press Enter:

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = rodbot ] || { echo "WRONG MACHINE OR USER: say stuck at T step R"; false; } && ~/zeo/bin/zclaude pomar /Users/rodbot/zeo/code/pomar matorclawson --continue
```

When the stream is up, say in its chat: **`resumed after the restart`**. Leave that window open.

### Step A4 · on the MacBook: install and start `tailscaled`

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-install.sh}}  opT-install.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-install.sh
```

**Expected:** `OK no Tailscale.app`, `OK no Tailscale system extension listed`, `OK installed …`, `OK plist written and lints OK`, `OK daemon loaded`, `OK socket … up`, and `DONE  A4 install finished (failed=0)`.

**If it says `Tailscale.app is back`:** Kandji reinstalled it. Say `stuck at T step A4`.

### Step A5 · on the MacBook: log the new Tailscale in

```
{{G_MB}} sudo /usr/local/bin/tailscale up --accept-routes
```

It prints `To authenticate, visit:` and a link. **Hold Cmd and double-click the link** to open it on the iMac. Log in as the tailnet's admin and approve the machine.

**Expected:** back in the terminal, `Success.` or just the prompt back.

### Step A6 · in the browser: four clicks in Tailscale's admin page

Open [the machines page](https://login.tailscale.com/admin/machines). Two MacBook entries are there: the old **`eng-uk-0006`** (now offline) and the new one, probably **`eng-uk-0006-1`**.

1. **The old one:** its `…` menu → **Remove** → confirm.
2. **The new one:** `…` → **Edit machine name** → turn off "Auto-generate from OS hostname" → type `eng-uk-0006` → Save.
3. **The new one:** `…` → **Edit machine IPv4** → type `100.125.183.112` → Save.
4. **The new one:** `…` → **Disable key expiry**.

Then say **`T step A done`**. The stream checks the name, the address, the key expiry and the extension itself, and says whether step B can start.

### Step B · only after the stream says `go`: the logout and restart test

**B1 · on your iMac:** open a **new** Terminal window (Cmd-N), paste this, and **leave it running** (it prints a line every minute):

```
{{G_IMAC}} bash ~/pomar-tsd/opT-probe.sh 45
```

**B2 · in the MacBook window (step 1's):** log the console user out. The stream tells you the exact line with `go`, because it depends on who is logged in at that moment. Then **wait 2 minutes** and check that the probe window still shows `name=ok addr=ok`.

**B3 · in the same window:** restart with no one logging in afterwards:

```
{{G_MB}} sudo fdesetup authrestart
```

Type your password. **Don't log in at the MacBook afterwards.** Wait until the probe window shows `name=ok addr=ok` again, then **wait 5 more minutes**.

**B4 · in the probe window:** press **Ctrl-C**. It prints `SUMMARY …`. Then paste:

```
{{G_IMAC}} scp ~/pomar-tsd/pomar-tsd-probe-*.log riverar@eng-uk-0006.local:/Users/Shared/zeo-prep/ && echo "PROBE LOG SENT"
```

**B5:** do **step 1** again, then paste this in the MacBook window. It copies the Tailscale log without its login links:

```
{{G_MB}} sudo grep -v 'login.tailscale.com/a/' /Library/Tailscale/tailscaled.log > /Users/Shared/zeo-prep/pomar-tsd-tailscaled-$(date -u +%Y%m%dT%H%M%SZ).log && echo "TAILSCALE LOG COPIED"
```

**B6:** do **step R** to restart the stream, and say **`T done`**.

---

### Undo: return to the Tailscale app (only if the stream or the elders ask)

Do **step 1** (LAN), then:

```
{{G_MB}} cd ~/pomar-tsd && echo "{{H:opT-undo.sh}}  opT-undo.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-undo.sh
```

**Expected:** `restored …` lines, or `installed the signed package`, then `DONE  undo finished (failed=0)`.

**Then, at the MacBook's screen:** open **Tailscale** from Applications, allow its system extension in System Settings if asked, and log in. In the admin page, remove the machine `tailscaled` had registered.

---

**Records:** POMAR-SOW-04 §10. The five scripts above are byte-identical to `evidence/pomar/POMAR-SOW-04/runbook-t/`.
