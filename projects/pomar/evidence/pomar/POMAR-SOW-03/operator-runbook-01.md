## POMAR · OPERATOR RUNBOOK 1 · copy-paste blocks for Rod

Rod: everything the stream needs from you is below, as blocks you copy and paste. **You don't need to read or edit anything.**

- Each block checks where it is running before it does anything.
- Each block stops on its own if something is wrong, changes nothing unsafe, and says what to do.
- Each block writes its own log to `/Users/Shared/zeo-prep/`, which the stream reads. **You don't need to paste any output back.**
- Blocks are safe to run twice: a block that has already done its job just confirms it.
- When you have finished, say **`ops done`** in the chat, or **`stuck at N`** with the block number.

**Order:** run 0 to 5 whenever you like, from anywhere, while the stream keeps working. Block 7 (the reboot) goes **last**, and **only when you are on the same network as the MacBook** (home or office LAN), with its charger plugged in. Block 6 is a one-line reply.

How to connect for blocks 0–5: from your iMac, SSH into the MacBook **as `riverar`** (your admin account), the way you usually do. Every block below runs in that SSH session unless it says "on your iMac".

---

### Block 0 · Preflight (30 s, changes nothing)

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op0-preflight.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op0-preflight-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op0 start $TS user=$(id -un) host=$(scutil --get LocalHostName)"
[ "$(id -un)" = riverar ] || { say FAIL "You are logged in as $(id -un). Log in as riverar and paste this block again. Nothing was changed."; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { say FAIL "This is not the MacBook (ENG-UK-0006). Nothing was changed."; exit 1; }
id -Gn | tr ' ' '\n' | grep -qx admin && say OK "riverar is an admin" || say FAIL "riverar is not in the admin group"
say INFO "sudo check: type your riverar password if asked"
sudo -v && say OK "sudo works" || say FAIL "sudo did not work; blocks 1, 2, 4 and 7 need it"
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
say INFO "network: default interface ${IF:-none}, LAN address $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null || echo none)"
pmset -g batt | head -2
say DONE "op0 finished. Log: $LOG. Next: block 1."
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op0-preflight.sh
```

**If it prints `FAIL`**, fix what that line says (usually: log in as `riverar`) and paste the block again.

---

### Block 1 · Install Apple's `container` 1.4.1 and pin Go (2–4 min)

This installs the approved `container` 1.4.1 from Apple's signed package, after checking the signature, and pins Go so a `brew upgrade` can't move it. It does **not** start `container`; the stream does that.

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op1-container-go.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op1-container-go-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op1 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
B=/opt/homebrew/bin/brew
# --- container 1.4.1 ---
if command -v container >/dev/null 2>&1; then
  V=$(container --version 2>&1); say INFO "container already installed: $V"
  case "$V" in *1.4.1*) say OK "container 1.4.1 is already here; skipping the install";;
    *) say FAIL "A different container version is installed ($V). Do not change it. Say 'stuck at 1' in the chat."; exit 1;; esac
else
  PKG=/tmp/container-1.4.1-installer-signed.pkg
  if ! curl -fL --retry 3 --retry-delay 5 -o "$PKG" https://github.com/apple/container/releases/download/1.4.1/container-1.4.1-installer-signed.pkg; then
    say FAIL "Download failed (network). Wait a minute and paste this block again."; exit 1; fi
  say INFO "package sha256 $(shasum -a 256 "$PKG" | cut -d' ' -f1)"
  SIG=$(pkgutil --check-signature "$PKG" 2>&1); printf '%s\n' "$SIG"
  if printf '%s' "$SIG" | grep -q "Status: signed" && printf '%s' "$SIG" | grep -q "Apple Inc"; then say OK "signed by Apple"
  else say FAIL "The package is not signed by Apple. NOT installing. Say 'stuck at 1' in the chat."; exit 1; fi
  say INFO "installing: type your riverar password if asked"
  if sudo installer -pkg "$PKG" -target /; then say OK "installed"
  else say FAIL "The installer failed. Paste this block once more; if it fails again, say 'stuck at 1'."; exit 1; fi
fi
V=$(/usr/local/bin/container --version 2>&1 || container --version 2>&1); say INFO "readback: $V"
case "$V" in *1.4.1*) say OK "container 1.4.1 confirmed";; *) say FAIL "container readback unexpected: $V";; esac
# --- pin Go 1.27.0 ---
[ -x "$B" ] || { say FAIL "Homebrew not found at $B. Say 'stuck at 1'."; exit 1; }
GV=$($B list --versions go 2>&1); say INFO "brew go: $GV"
case "$GV" in "go 1.27.0") say OK "Go is 1.27.0";;
  *) say FAIL "Go is not 1.27.0 ($GV). Do NOT upgrade or pin. Say 'stuck at 1'."; exit 1;; esac
if $B list --pinned 2>/dev/null | grep -qx go; then say OK "Go is already pinned"
elif $B pin go; then say OK "Go pinned"
else say FAIL "'brew pin go' failed; the error is above. Say 'stuck at 1'."; fi
say INFO "pinned formulae: $($B list --pinned | tr '\n' ' ')"
say NOTE "Do NOT run 'container system start'. The stream does that itself."
say DONE "op1 finished. Log: $LOG. Next: block 2."
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op1-container-go.sh
```

**Recovery:**
- A `FAIL` on the download: paste the block again later.
- A `FAIL` on the signature or version: stop and say `stuck at 1`. Nothing was installed.
- Do not try to uninstall anything yourself.

---

### Block 2 · Retire the unnamed SSH key on `rodbot` (1 min)

The charter says a key whose purpose nobody can name is retired. `rodbot` has two authorized keys: your iMac key (`SHA256:G/GAj+8L…`, kept) and a key with no comment (`SHA256:JAZpLUqi…`, removed).

**If you know what the `JAZp` key is for, don't run this.** Reply in the chat with its purpose instead.

The block backs the file up first, refuses to proceed if your iMac key is missing, and prints the exact restore command.

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op2-retire-key.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op2-retire-key-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op2 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
AK=/Users/rodbot/.ssh/authorized_keys
KEEP='SHA256:G/GAj+8LDMIryY4zjPVReAv1JjLZq3qKmibqI+K9z0U'
DROP='SHA256:JAZpLUqics9Ffa+lFQ+CXBlQNA3dY71vOJfHiLOQOnE'
say INFO "type your riverar password if asked"
sudo test -f "$AK" || { say FAIL "$AK not found. Nothing was changed. Say 'stuck at 2'."; exit 1; }
say INFO "fingerprints before:"; sudo ssh-keygen -lf "$AK"
sudo ssh-keygen -lf "$AK" | grep -q "$KEEP" || { say FAIL "Your iMac key is not in the file. Changing nothing. Say 'stuck at 2'."; exit 1; }
if ! sudo ssh-keygen -lf "$AK" | grep -q "$DROP"; then
  say OK "The JAZp key is already gone; nothing to do"
else
  BK="$AK.bak-$TS"; sudo cp -p "$AK" "$BK" && say OK "backup saved: $BK"
  TMP=$(mktemp)
  sudo cat "$AK" | while IFS= read -r line; do
    fp=$(ssh-keygen -lf /dev/stdin <<<"$line" 2>/dev/null | awk '{print $2}')
    [ "$fp" = "$DROP" ] && continue
    printf '%s\n' "$line"
  done > "$TMP"
  if ssh-keygen -lf "$TMP" | grep -q "$KEEP" && ! ssh-keygen -lf "$TMP" | grep -q "$DROP"; then
    sudo install -m 600 -o rodbot -g staff "$TMP" "$AK" && say OK "JAZp key removed; your iMac key kept"
  else
    say FAIL "The new file did not check out. The original is untouched. Say 'stuck at 2'."
  fi
  rm -f "$TMP"
  say NOTE "IF you can no longer SSH in as rodbot, restore with (as riverar): sudo cp -p '$BK' '$AK'"
fi
say INFO "fingerprints after:"; sudo ssh-keygen -lf "$AK"
say INFO "file names in /Users/rodbot/.ssh (names only):"; sudo ls -la /Users/rodbot/.ssh | awk 'NR>1{print $1, $3, $NF}'
say DONE "op2 finished. Log: $LOG. Next: test rodbot SSH from your iMac (below), then block 3."
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op2-retire-key.sh
```

Then, **on your iMac** (a new terminal window), check that `rodbot` still accepts your key:

```bash
ssh -o BatchMode=yes -o ConnectTimeout=10 rodbot@ENG-UK-0006 true && echo "rodbot SSH OK" || echo "rodbot SSH FAILED: use the restore line that block 2 printed (NOTE line), then say 'stuck at 2'"
```

If `ENG-UK-0006` doesn't resolve from your iMac, use the name or address you normally SSH to.

---

### Block 3 · Keep Docker Desktop from starting at login (1 min)

This leaves Docker Desktop installed, as ruled, and only stops it starting at login. It doesn't open Docker, which would start it.

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op3-docker-login.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op3-docker-login-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op3 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
if pgrep -f -i "Docker.app|com.docker" >/dev/null; then say NOTE "Docker Desktop is RUNNING. Quit it from its menu-bar whale icon (Quit Docker Desktop), then paste this block again."
else say OK "Docker Desktop is not running"; fi
MANUAL=0
LI=$(osascript -e 'tell application "System Events" to get the name of every login item' 2>&1)
say INFO "login items: $LI"
case "$LI" in *rror*|*uthoriz*|*-1743*|*-600*|*-10827*) say NOTE "This SSH session can't read login items"; MANUAL=1;; esac
if [ $MANUAL = 0 ]; then
  if printf '%s' "$LI" | grep -qi docker; then
    osascript -e 'tell application "System Events" to delete login item "Docker"' >/dev/null 2>&1 && say OK "Docker login item removed" || MANUAL=1
  else say OK "Docker is not a login item"; fi
fi
S="$HOME/Library/Group Containers/group.com.docker/settings-store.json"
if [ -f "$S" ]; then
  AS=$(plutil -extract AutoStart raw "$S" 2>/dev/null || echo unknown); say INFO "Docker's own 'start at sign-in' setting: $AS"
  if [ "$AS" = true ]; then
    cp -p "$S" "$S.bak-$TS"
    if plutil -replace AutoStart -bool NO "$S" && plutil -lint "$S" >/dev/null && [ "$(plutil -extract AutoStart raw "$S")" = false ]; then
      say OK "Docker's 'start at sign-in' turned off (backup: $S.bak-$TS)"
    else cp -p "$S.bak-$TS" "$S"; say NOTE "Could not change Docker's setting; restored the original"; MANUAL=1; fi
  fi
else say INFO "no Docker settings file (fine)"; fi
if [ $MANUAL = 1 ]; then
  say NOTE "MANUAL STEP (only if a NOTE above says so): on the MacBook's screen, or through Screen Sharing as riverar, open System Settings > General > Login Items & Extensions, and remove Docker from 'Open at Login'. Do NOT open Docker itself."
fi
say DONE "op3 finished. Log: $LOG. Next: block 4."
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op3-docker-login.sh
```

---

### Block 4 · Restart after power loss (30 s)

This sets `autorestart` and reads it back. On some MacBooks the setting doesn't exist; the block then records that, which is an acceptable answer.

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op4-autorestart.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op4-autorestart-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op4 start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
say INFO "type your riverar password if asked"
sudo pmset -a autorestart 1 && say OK "pmset accepted autorestart 1" || say NOTE "pmset rejected autorestart"
if pmset -g | grep -qi autorestart; then say OK "readback: $(pmset -g | grep -i autorestart | tr -s ' ')"
else say NOTE "pmset does not list autorestart on this Mac: the setting is not supported here (recorded; acceptable)"; fi
say INFO "sleep settings: $(pmset -g | grep -E '^ (sleep|SleepDisabled)' | tr -s ' ' | tr '\n' ';')"
say DONE "op4 finished. Log: $LOG. Next: block 5 (optional) or block 6."
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op4-autorestart.sh
```

---

### Block 5 · DHCP reservation (optional, 5 min, done on your router)

This block only prints the MacBook's wired address details into its log. Then, in your router's admin page, reserve that address for that hardware (MAC) address. Router pages differ; look for "DHCP reservation", "static lease" or "address reservation".

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op5-dhcp-info.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op5-dhcp-info-$TS.log
exec > >(tee -a "$LOG") 2>&1
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
GW=$(route -n get default 2>/dev/null | awk '/gateway:/{print $2}')
echo "interface: ${IF:-none}"
echo "MAC (hardware) address: $(ifconfig "${IF:-en0}" 2>/dev/null | awk '/ether/{print $2}')"
echo "current address: $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null)"
echo "router admin page: http://${GW:-unknown}"
echo "DONE op5. Log: $LOG"
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op5-dhcp-info.sh
```

Afterwards, reply in the chat with **`DHCP: reserved`** or **`DHCP: declined`**. Declining is fine: the reboot test works without a reservation.

---

### Block 6 · Name the second, non-Go CI repo (a one-line reply)

The charter wants one non-Go job next to `zero-employee`, and not DuckTyper. These are the active non-Go repos of the org that the seat can see. **None of them has a Woodpecker pipeline today**, so for that job there would be no Woodpecker timing to compare against.

| Repo | Language |
|---|---|
| `zeroemployeeorg/zeocore` | Python |
| `rodriveracom/zeoconnect` | Python |
| `rodriveracom/zeobroadcastingstudio` | TypeScript |

Reply in the chat with **`second repo: <name>`**, or **`second repo: later`**. Pomar only reads that repo, at a pinned `main` commit. For a private repo, the seat must be able to read it; the stream will check.

---

### Block 7 · The reboot test (LAST; about 15 min; needs you on the MacBook's LAN)

**Before you start:**
- You are on the same network as the MacBook.
- Its charger is plugged in.
- You have finished blocks 0–5.

**This reboot ends the stream's session; that's expected.** Block 7g brings it back where it left off.

**7a · On the MacBook as `riverar`:** record the "before" state, then reboot. It asks you to type REBOOT.

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op7a-pre-reboot.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op7a-pre-reboot-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op7a start $TS user=$(id -un)"
[ "$(id -un)" = riverar ] || { say FAIL "Run this as riverar. Nothing was changed."; exit 1; }
pmset -g batt | grep -q "AC Power" && say OK "on AC power" || { say FAIL "Not on AC power. Plug the charger in and paste again."; exit 1; }
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
say INFO "LAN address: $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null) (interface ${IF:-none}); if ENG-UK-0006.local does not resolve later, use this address"
say INFO "booted: $(sysctl -n kern.boottime)"
pgrep -fl "pomar-host helper|pomar manager" && say NOTE "Pomar processes are running (listed above); the reboot stops them, which is fine" || say OK "no Pomar VM processes running"
say INFO "time of reboot command: $(date -u +%FT%TZ)"
read -r -p "Type REBOOT and press Enter to restart the MacBook now (anything else cancels): " A
if [ "$A" = REBOOT ]; then say INFO "rebooting at $(date -u +%FT%TZ)"; sudo shutdown -r now
else say INFO "cancelled; nothing changed"; fi
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op7a-pre-reboot.sh
```

Your SSH session drops, as expected. Go straight to 7b.

**7b · On your iMac:** wait for the MacBook to come up to its FileVault stage. This prints `READY` when it can be unlocked, and times each stage into a file on your iMac.

```bash
T=~/pomar-reboot-times.txt; echo "reboot-issued $(date -u +%FT%TZ)" >> "$T"; H=ENG-UK-0006.local; n=0; until nc -z -G 3 "$H" 22 2>/dev/null; do n=$((n+1)); [ $n -eq 120 ] && { echo "NOT READY after 10 minutes: go to the MacBook and look at its screen (see fallback below)"; break; }; sleep 5; done; nc -z -G 3 "$H" 22 2>/dev/null && { echo "ssh-port-open $(date -u +%FT%TZ)" >> "$T"; echo "READY: now do 7c"; }
```

**7c · On your iMac:** unlock FileVault over SSH. It asks for **riverar's password**. After you type it, the connection closes, **which is expected**. If you get a normal shell prompt instead, the Mac was already unlocked: type `exit`, and the line still records the time.

```bash
ssh -o PreferredAuthentications=keyboard-interactive,password riverar@ENG-UK-0006.local; echo "unlock-sent $(date -u +%FT%TZ)" >> ~/pomar-reboot-times.txt; echo "Now do 7d"
```

**7d · On your iMac:** wait for macOS to finish starting, then copy the times file to the MacBook. This prints `BACK` when done.

```bash
T=~/pomar-reboot-times.txt; H=ENG-UK-0006.local; n=0; until ssh -o BatchMode=yes -o ConnectTimeout=5 riverar@"$H" true 2>/dev/null; do n=$((n+1)); [ $n -eq 120 ] && { echo "NOT BACK after 10 minutes: see fallback below"; break; }; sleep 5; done; ssh -o BatchMode=yes -o ConnectTimeout=5 riverar@"$H" true 2>/dev/null && { echo "ssh-back $(date -u +%FT%TZ)" >> "$T"; scp -q "$T" riverar@"$H":/Users/Shared/zeo-prep/pomar-op7-imac-times.txt && echo "BACK: times copied; now do 7e"; }
```

**7e · On your iMac:** log `rodbot` in through Screen Sharing, so its session starts. This opens Screen Sharing. Log in as **rodbot** with rodbot's password, wait until its desktop appears, then close the Screen Sharing window. Don't log out. Then paste the second line.

```bash
open vnc://ENG-UK-0006.local
```

```bash
T=~/pomar-reboot-times.txt; echo "rodbot-desktop $(date -u +%FT%TZ)" >> "$T"; scp -q "$T" riverar@ENG-UK-0006.local:/Users/Shared/zeo-prep/pomar-op7-imac-times.txt && echo "times copied; now do 7f"
```

**7f · On the MacBook as `riverar`** (SSH in again): record the "after" state.

```bash
mkdir -p /Users/Shared/zeo-prep/ops && cat > /Users/Shared/zeo-prep/ops/op7f-post-reboot.sh <<'POMAR_EOF'
#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op7f-post-reboot-$TS.log
exec > >(tee -a "$LOG") 2>&1
say(){ printf '%-5s %s\n' "$1" "$2"; }
say INFO "op7f start $TS user=$(id -un)"
say INFO "booted: $(sysctl -n kern.boottime)"; uptime
say INFO "stage times from the iMac:"; cat /Users/Shared/zeo-prep/pomar-op7-imac-times.txt 2>/dev/null || say NOTE "no times file (fine; say so)"
say INFO "FileVault: $(fdesetup status)"
say INFO "sleep: $(pmset -g | grep -E '^ (sleep|SleepDisabled|autorestart)' | tr -s ' ' | tr '\n' ';')"
netstat -an -p tcp | grep -qE '[.:]22 .*LISTEN' && say OK "SSH listening" || say FAIL "SSH not listening"
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}'); say INFO "network: ${IF:-none} $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null)"
TSB=/Applications/Tailscale.app/Contents/MacOS/Tailscale
[ -x "$TSB" ] && say INFO "Tailscale: $("$TSB" status 2>&1 | head -1)"
say INFO "sessions:"; who
who | grep -q "^rodbot .*console" && say OK "rodbot has a desktop session" || say NOTE "rodbot has no desktop session yet (redo 7e)"
say INFO "macOS: $(sw_vers -productVersion) $(sw_vers -buildVersion)"
say DONE "op7f finished. Log: $LOG. Next: 7g."
POMAR_EOF
bash /Users/Shared/zeo-prep/ops/op7f-post-reboot.sh
```

**7g · Relaunch the stream where it left off:** SSH in as **`rodbot`** from your iMac, the way you launched it originally, then paste this.

```bash
PATH=/opt/homebrew/bin:$PATH ~/zeo/bin/zclaude pomar ~/zeo/code/pomar matorclawson --continue
```

If it says `already has a live session`, the old session is still running: reply to it instead.

**Fallbacks for block 7**
- **7b says `NOT READY`,** or `ENG-UK-0006.local` never answers: replace `ENG-UK-0006.local` in 7b–7f with the LAN address that 7a printed. If that fails too, go to the MacBook. On its screen, type **riverar's** password at the login window, which unlocks FileVault the manual way, and reply `unlocked at the machine`. Then continue from 7d.
- **7c rejects the password** three times: unlock at the machine, as above.
- **7d says `NOT BACK`:** look at the MacBook's screen. If it shows the desktop or a login window, SSH may need a minute more, so paste 7d again. If it shows anything else, say `stuck at 7d`.
- **Tailscale** may not come back until someone logs in at the desktop. Block 7f records whether it did. That's a finding, not a failure.

---

**Not needed from you, done by the stream:**
- **The `gh auth status` readback (r2 item 3)** was read without `gh auth`, from the API's response headers. The seat token has scopes `gist, read:org, repo`. That goes to the elders separately (next comment).
- **Xcode:** not needed.

**Please don't:** install Command Line Tools updates while P-B through P-D run, even if macOS offers them.
