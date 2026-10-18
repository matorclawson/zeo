> **SUPERSEDED, 2026-09-26: do not use this post.** At the operator's direction, runbook T is now ONE script: **runbook T v3**, [issuecomment-5842293420](https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5842293420). The text below is kept unchanged as the record.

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
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 -o ConnectTimeout=10 riverar@eng-uk-0006.local 'c=${SSH_CONNECTION%% *}; echo "$(date -u +%FT%TZ) way-in client=$c" >> /Users/Shared/zeo-prep/pomar-tsd-step0.log; case $c in 10.*) echo "LAN OK from $c";; *) echo "NOT OVER THE LAN ($c)";; esac'
```

If it asks "Are you sure you want to continue connecting", type `yes`. If it asks for a password, it's your MacBook password. **Expected:** `LAN OK from 10.136.146.105`. Anything else: stop and say `stuck at T step 0`.

### Steps D1–D5 · on your iMac: take the five scripts from the clipboard

For each: paste the **D** line and press Enter. It waits. Then click the **copy button** (top right) of the script block **right under it**. **Expected:** `OK <name> received and checked`.

**D1:**

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-build.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "e9652130e325805f498fae4f0489ac6c7f5cf1be9c49e931569a1223089802a8  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-build.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; if [ $ok = 1 ]; then echo "OK opT-build.sh received and checked"; else rm -f .clip; echo "NOT RECEIVED: say stuck at T step D1"; fi; }
```

```
#!/bin/bash
# POMAR runbook T, step A1: build tailscale and tailscaled v1.102.4 from a clean checkout.
# Runs on the MacBook as riverar, WITHOUT sudo. Elders' ruling on the tailscaled
# cutover, section 4 condition 5 (r14 condition 3). Everything is logged to
# /Users/Shared/zeo-prep/. The binaries land in ~/pomar-tsd/out with SHA256SUMS.
set -u
TAG=v1.102.4
WANT=3caf7d9e7dcaba589cfc58beda596929733e4fea
REPO=https://github.com/tailscale/tailscale.git
GO=/opt/homebrew/bin/go
TS=$(date -u +%Y%m%dT%H%M%SZ)
OUT=$HOME/pomar-tsd/out
LOG=/Users/Shared/zeo-prep/pomar-tsd-A1-build-$TS.log
FAILED=0
B=""
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
finish() {
    if [ -n "$B" ] && [ -d "$B" ]; then
        GOPATH=$B/gopath "$GO" clean -modcache >/dev/null 2>&1
        case "$B" in /private/var/tmp/pomar-tsd-build.*) rm -rf "$B" && say OK "removed $B" ;; esac
    fi
    say DONE "A1 build finished (failed=$FAILED). Log: $LOG"
    exit $FAILED
}
[ "$(id -un)" = riverar ] || { echo "FAIL run this as riverar, without sudo"; exit 1; }
[ "$(id -u)" != 0 ] || { echo "FAIL run this without sudo"; exit 1; }
say INFO "A1 start $TS on $(scutil --get LocalHostName); tag $TAG, expected commit $WANT"
[ -x "$GO" ] || { fail "Go is not at $GO"; finish; }
say INFO "go: $("$GO" version) at $(readlink -f "$GO")"
B=$(mktemp -d /private/var/tmp/pomar-tsd-build.XXXXXX) || { fail "mktemp failed"; finish; }
say INFO "build dir $B"
git clone -q --depth 1 --branch "$TAG" "$REPO" "$B/src" 2>&1 | tee -a "$LOG"
[ -d "$B/src/.git" ] || { fail "clone of $TAG failed"; finish; }
got=$(git -C "$B/src" rev-parse HEAD)
[ "$got" = "$WANT" ] && say OK "tag $TAG is commit $got" || { fail "tag $TAG is $got, expected $WANT"; finish; }
[ -z "$(git -C "$B/src" status --porcelain)" ] && say OK "clean checkout" || { fail "checkout not clean"; finish; }
cd "$B/src" || { fail "cd failed"; finish; }
export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOPATH=$B/gopath GOCACHE=$B/gocache
say INFO "go.mod: $(grep -m1 '^go ' go.mod)"
"$GO" mod download 2>&1 | tail -3 | tee -a "$LOG"
v=$("$GO" mod verify 2>&1 | tail -1)
[ "$v" = "all modules verified" ] && say OK "go mod verify: $v" || { fail "go mod verify: $v"; finish; }
mkdir -p "$OUT" && chmod 700 "$HOME/pomar-tsd" || { fail "cannot create $OUT"; finish; }
rm -f "$OUT/tailscaled" "$OUT/tailscale" "$OUT/SHA256SUMS"
for c in tailscaled tailscale; do
    "$GO" build -trimpath -o "$OUT/$c" "./cmd/$c" 2>&1 | tail -5 | tee -a "$LOG"
    [ -x "$OUT/$c" ] && say OK "built $c: $(file -b "$OUT/$c" | cut -c1-60)" || { fail "build of $c failed"; finish; }
done
(cd "$OUT" && shasum -a 256 tailscaled tailscale > SHA256SUMS)
while read -r h f; do say INFO "sha256 $h $f"; done < "$OUT/SHA256SUMS"
say INFO "version: $("$OUT/tailscale" version 2>&1 | head -1)"
finish
```

**D2:**

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-cutover-v2.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "d889167271d06fecfe046245c546c6a756e81bdce195f34d04de844ebaeea83f  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-cutover-v2.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; if [ $ok = 1 ]; then echo "OK opT-cutover-v2.sh received and checked"; else rm -f .clip; echo "NOT RECEIVED: say stuck at T step D2"; fi; }
```

```
#!/bin/bash
# POMAR runbook T, step A2 (v2): take the Tailscale app out of service, keeping every piece.
# Runs on the MacBook with sudo, over the LAN (never over the tailnet) or at its keyboard.
# Argument 1: the caller's $SSH_CONNECTION (empty at the keyboard).
# Nothing is deleted: the app, /Library/Tailscale and the CLI shim are moved into
# /private/var/pomar-tsd-archive/<ts>/ (root, 0700), where the undo takes them back.
# v2 (elders' note on runbook T, 2.1, 2.2, 2.5, 3): refuses to run twice or after A4;
# checks FileVault's authrestart first; records the app's Team ID, the time and the
# extension's state, for A4 and the undo.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
ARCH=$BASE/$TS
OUT=/Users/riverar/pomar-tsd/out
LOG=/Users/Shared/zeo-prep/pomar-tsd-A2-cutover-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
stop() { say FAIL "$1"; say DONE "A2 cutover stopped, nothing changed (failed=1). Log: $LOG"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "A2 v2 start $TS on $(scutil --get LocalHostName)"
# 0. Refuse to run twice, or after A4.
[ -e /usr/local/bin/tailscaled ] && stop "/usr/local/bin/tailscaled exists: A4 has run; A2 must not run again"
[ -e /Library/LaunchDaemons/com.tailscale.tailscaled.plist ] && stop "the tailscaled LaunchDaemon exists: A4 has run; A2 must not run again"
[ -d /Applications/Tailscale.app ] || stop "/Applications/Tailscale.app is absent: A2 has already run, or the app was removed another way"
for d in "$BASE"/20*; do
    [ -d "$d" ] && [ -n "$(ls -A "$d" 2>/dev/null)" ] && stop "a non-empty archive already exists ($d): A2 has already run"
done
say OK "first run: app present, no tailscaled, no earlier archive"
# 1. The session must not ride the tailnet.
client=${1:-}
client=${client%% *}
case "$client" in
    "") say INFO "no SSH connection given: at the MacBook's keyboard" ;;
    100.*|fd7a:*) stop "this session comes over the tailnet ($client); it would be cut. Use the LAN (step 0)" ;;
    10.*|192.168.*|172.*) say OK "session comes over the LAN from $client" ;;
    *) stop "unrecognised client address $client" ;;
esac
# 2. A restart must not stop at the FileVault unlock screen.
ar=$(fdesetup supportsauthrestart 2>&1)
fvu=$(fdesetup list 2>&1 | cut -d, -f1 | tr '\n' ' ')
say INFO "fdesetup supportsauthrestart=$ar; FileVault users: $fvu"
[ "$ar" = true ] || stop "FileVault authrestart is not supported"
echo " $fvu " | grep -q " riverar " || stop "riverar is not a FileVault user, so authrestart cannot be used"
say OK "authrestart supported, riverar is a FileVault user"
# 3. The new binaries must already be built and intact.
(cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) || stop "no intact build in $OUT: run step A1 first"
say OK "built binaries present and intact"
# 4. Record what the undo will check against.
team=$(codesign -dv /Applications/Tailscale.app 2>&1 | sed -n 's/^TeamIdentifier=//p')
[ -n "$team" ] || stop "could not read the app's TeamIdentifier"
mkdir -p "$ARCH" && chmod 700 "$BASE" "$ARCH" || stop "cannot create $ARCH"
echo "$team" > "$ARCH/app-team-id"
date +%s > "$ARCH/cutover-epoch"
say OK "archive $ARCH; the app's TeamIdentifier=$team"
say INFO "before: extension $(systemextensionsctl list 2>/dev/null | grep io.tailscale | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' '); VPN configurations: $(scutil --nc list | grep -c io.tailscale)"
# 5. Stop the tunnel and the app.
scutil --nc stop Tailscale >/dev/null 2>&1 && say OK "VPN stop requested" || say INFO "VPN stop: not connected or not found"
pkill -x Tailscale >/dev/null 2>&1 && say OK "Tailscale app stopped" || say INFO "Tailscale app was not running"
sleep 5
# 6. Move the app, the state directory and the CLI shim into the archive.
# Explicit names: this volume is case-insensitive, so "Tailscale" and "tailscale" collide.
for pair in "/Applications/Tailscale.app app-Tailscale.app" "/Library/Tailscale state-Library-Tailscale" "/usr/local/bin/tailscale cli-shim"; do
    p=${pair% *}
    n=${pair#* }
    if [ -e "$p" ]; then
        mv "$p" "$ARCH/$n" && say OK "moved $p to $ARCH/$n" || fail "could not move $p"
    else
        say INFO "$p absent"
    fi
done
sleep 10
# 7. Read, don't guess, whether the extension needs a restart to go.
ext=$(systemextensionsctl list 2>/dev/null | grep io.tailscale)
if [ -n "$ext" ]; then
    st=$(echo "$ext" | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' ')
    say INFO "extension still listed, state $st"
    say NEXT "REBOOT NEEDED (extension state $st): do step A3 (the restart), then step A4"
    echo "reboot-needed $st" > "$ARCH/next"
else
    say OK "no Tailscale system extension listed"
    say NEXT "NO REBOOT NEEDED: go straight to step A4"
    echo "install" > "$ARCH/next"
fi
say DONE "A2 cutover finished (failed=$FAILED). Log: $LOG"
exit $FAILED
```

**D3:**

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-install-v2.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "16bbfae701a2a1155ea8da057dabe84cff4dc519da546ab6d47116d259633a66  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-install-v2.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; if [ $ok = 1 ]; then echo "OK opT-install-v2.sh received and checked"; else rm -f .clip; echo "NOT RECEIVED: say stuck at T step D3"; fi; }
```

```
#!/bin/bash
# POMAR runbook T, step A4 (v2): install tailscaled as a root LaunchDaemon with KeepAlive.
# Runs on the MacBook with sudo, over the LAN or at its keyboard, after step A2 (and A3
# if A2 said a restart was needed). Refuses if the app or its extension is still there.
# v2 (elders' note on runbook T, 2.5, 2.6):
#  - if the extension is still listed after a restart, it stops for the elders, with no loop;
#  - tailscaled's output goes to the system log through logger, which macOS keeps bounded,
#    instead of a file: newsyslog cannot rotate a file launchd holds open (no copy-truncate).
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
OUT=/Users/riverar/pomar-tsd/out
PLIST=/Library/LaunchDaemons/com.tailscale.tailscaled.plist
LABEL=com.tailscale.tailscaled
SOCK=/var/run/tailscaled.socket
LOG=/Users/Shared/zeo-prep/pomar-tsd-A4-install-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
stop() { say FAIL "$1"; say DONE "A4 install stopped (failed=1). Log: $LOG"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "A4 v2 start $TS on $(scutil --get LocalHostName)"
A=""
for d in "$BASE"/20*; do [ -f "$d/cutover-epoch" ] && A=$d; done
[ -n "$A" ] || stop "no archive from step A2 found: run A2 first"
say INFO "step A2's archive: $A"
[ -e /Applications/Tailscale.app ] && stop "Tailscale.app is back in /Applications (reinstalled by MDM?): say stuck at T step A4"
say OK "no Tailscale.app"
ext=$(systemextensionsctl list 2>/dev/null | grep io.tailscale)
if [ -n "$ext" ]; then
    st=$(echo "$ext" | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' ')
    boot=$(sysctl -n kern.boottime | sed -n 's/^{ sec = \([0-9]*\),.*/\1/p')
    case "$boot" in ''|*[!0-9]*) stop "could not read the boot time: say stuck at T step A4" ;; esac
    cut=$(cat "$A/cutover-epoch")
    if [ "$boot" -gt "$cut" ]; then
        stop "extension still listed after a restart (state $st; boot $boot > cutover $cut): say stuck at T step A4"
    fi
    stop "extension still listed (state $st) and no restart since A2: do step A3 first"
fi
say OK "no Tailscale system extension listed"
(cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1) || stop "no intact build in $OUT, or it changed since step A1"
say OK "binaries match step A1's SHA256SUMS"
install -o root -g wheel -m 0755 "$OUT/tailscaled" /usr/local/bin/tailscaled && install -o root -g wheel -m 0755 "$OUT/tailscale" /usr/local/bin/tailscale && say OK "installed /usr/local/bin/tailscaled and tailscale, root:wheel 0755" || stop "install failed"
say INFO "sha256: $(shasum -a 256 /usr/local/bin/tailscaled /usr/local/bin/tailscale | awk '{printf "%s %s; ", $1, $2}')"
mkdir -p /Library/Tailscale && chown root:wheel /Library/Tailscale && chmod 700 /Library/Tailscale && say OK "state dir /Library/Tailscale root 0700"
cat > "$PLIST" <<'PLIST_END'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.tailscale.tailscaled</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>-c</string>
        <string>exec /usr/local/bin/tailscaled --state=/Library/Tailscale/tailscaled.state --socket=/var/run/tailscaled.socket &gt; &gt;(exec /usr/bin/logger -t tailscaled) 2&gt;&amp;1</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
</dict>
</plist>
PLIST_END
chown root:wheel "$PLIST" && chmod 644 "$PLIST"
plutil -lint "$PLIST" | tee -a "$LOG" | grep -q ": OK$" && say OK "plist written and lints OK" || stop "plist lint failed"
launchctl bootout system/$LABEL >/dev/null 2>&1
launchctl bootstrap system "$PLIST" && say OK "daemon loaded" || stop "launchctl bootstrap failed"
for i in $(seq 1 30); do [ -S "$SOCK" ] && break; sleep 1; done
[ -S "$SOCK" ] && say OK "socket $SOCK up after ${i}s" || fail "no socket after 30s"
say INFO "main process: $(launchctl print system/$LABEL 2>/dev/null | grep -E '^\s*(pid|runs) =' | tr -s ' \n' ' ')"
say INFO "state: $(/usr/local/bin/tailscale status 2>&1 | head -1)"
say NEXT "step A5: log in with sudo tailscale up"
say DONE "A4 install finished (failed=$FAILED). Log: $LOG"
exit $FAILED
```

**D4:**

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-undo-v2.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "3c4f7dc34c41bef2f74ad253e77bde55db60f2434ec4ae0a6fe3c41b11d60e3d  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-undo-v2.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; if [ $ok = 1 ]; then echo "OK opT-undo-v2.sh received and checked"; else rm -f .clip; echo "NOT RECEIVED: say stuck at T step D4"; fi; }
```

```
#!/bin/bash
# POMAR runbook T, undo (v2): return eng-uk-0006 to the Tailscale app.
# Runs on the MacBook with sudo, over the LAN or at its keyboard. Only Rod runs it.
# It stops and archives tailscaled, then puts back what step A2 archived: the app,
# /Library/Tailscale and the CLI shim. If the archived app is missing, or fails its
# check, it installs Tailscale's signed package instead. Nothing is deleted.
# v2 (elders' note on runbook T, 2.1, 3): restores from the newest archive that holds
# the app or its state, and names it; checks the Team ID A2 read, not a typed constant;
# says what the undo cannot bring back after the console acts.
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ)
BASE=/private/var/pomar-tsd-archive
PKGURL=https://pkgs.tailscale.com/stable/Tailscale-1.102.4-macos.pkg
LOG=/Users/Shared/zeo-prep/pomar-tsd-undo-$TS.log
FAILED=0
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo (as shown in the runbook)"; exit 1; }
say INFO "undo v2 start $TS on $(scutil --get LocalHostName)"
SRC=""
for d in "$BASE"/20*; do
    { [ -e "$d/app-Tailscale.app" ] || [ -e "$d/state-Library-Tailscale" ]; } && SRC=$d
done
[ -n "$SRC" ] && say INFO "restoring from $SRC (the newest archive holding the app or its state)" || say INFO "no archive holding the app or its state: the package is installed instead"
TEAM=W5364U7YZB
[ -n "$SRC" ] && [ -s "$SRC/app-team-id" ] && TEAM=$(cat "$SRC/app-team-id") && say INFO "Team ID read by A2: $TEAM"
OUTA=$BASE/undo-$TS
mkdir -p "$OUTA" && chmod 700 "$OUTA"
# 1. Stop tailscaled and move ONLY its pieces aside (safe to run twice: the app's own
#    state and CLI shim are recognised and left alone).
TSD=no
{ [ -e /usr/local/bin/tailscaled ] || [ -e /Library/LaunchDaemons/com.tailscale.tailscaled.plist ]; } && TSD=yes
say INFO "tailscaled installed at start: $TSD"
launchctl bootout system/com.tailscale.tailscaled >/dev/null 2>&1 && say OK "tailscaled stopped" || say INFO "tailscaled was not loaded"
# Explicit names: this volume is case-insensitive, so "Tailscale" and "tailscale" collide.
for pair in "/Library/LaunchDaemons/com.tailscale.tailscaled.plist tsd-plist" "/usr/local/bin/tailscaled tsd-tailscaled"; do
    p=${pair% *}
    n=${pair#* }
    [ -e "$p" ] && { mv "$p" "$OUTA/$n" && say OK "moved $p to $OUTA/$n" || fail "could not move $p"; }
done
if [ -e /usr/local/bin/tailscale ]; then
    if grep -q "Tailscale.app/Contents/MacOS" /usr/local/bin/tailscale 2>/dev/null; then
        say INFO "/usr/local/bin/tailscale is the app's CLI shim: left alone"
    else
        mv /usr/local/bin/tailscale "$OUTA/tsd-cli" && say OK "moved /usr/local/bin/tailscale to $OUTA/tsd-cli" || fail "could not move /usr/local/bin/tailscale"
    fi
fi
if [ -e /Library/Tailscale ]; then
    if { [ -e /Library/Tailscale/tailscaled.state ] || [ $TSD = yes ]; } && [ ! -e /Library/Tailscale/profile-data ]; then
        mv /Library/Tailscale "$OUTA/tsd-state-Library-Tailscale" && say OK "moved tailscaled's /Library/Tailscale to $OUTA/tsd-state-Library-Tailscale" || fail "could not move /Library/Tailscale"
    else
        say INFO "/Library/Tailscale is not tailscaled's (no tailscaled.state, or the app's profile-data): left alone"
    fi
fi
# 2. Put back what step A2 archived, never over something already there.
if [ -n "$SRC" ]; then
    if [ -e "$SRC/state-Library-Tailscale" ]; then
        [ -e /Library/Tailscale ] && fail "/Library/Tailscale is still present; not restoring over it" || { mv "$SRC/state-Library-Tailscale" /Library/Tailscale && say OK "restored /Library/Tailscale" || fail "could not restore /Library/Tailscale"; }
    fi
    if [ -e "$SRC/cli-shim" ]; then
        [ -e /usr/local/bin/tailscale ] && say INFO "a CLI is already at /usr/local/bin/tailscale; the shim stays in the archive" || { mv "$SRC/cli-shim" /usr/local/bin/tailscale && say OK "restored the CLI shim" || fail "could not restore the CLI shim"; }
    fi
    if [ -d "$SRC/app-Tailscale.app" ] && [ -e /Applications/Tailscale.app ]; then
        say INFO "/Applications/Tailscale.app is already present; the archived app stays in the archive"
    elif [ -d "$SRC/app-Tailscale.app" ]; then
        if codesign --verify --deep --strict "$SRC/app-Tailscale.app" 2>/dev/null && codesign -dv "$SRC/app-Tailscale.app" 2>&1 | grep -q "^TeamIdentifier=$TEAM$"; then
            mv "$SRC/app-Tailscale.app" /Applications/Tailscale.app && say OK "restored /Applications/Tailscale.app (signature and Team ID $TEAM checked)" || fail "could not restore the app"
        else
            fail "the archived app fails its signature or Team ID check; installing the package instead"
        fi
    fi
fi
# 3. No app back? Install Tailscale's signed package.
if [ ! -d /Applications/Tailscale.app ]; then
    P=$OUTA/Tailscale.pkg
    curl -fsSL -o "$P" "$PKGURL" && say OK "downloaded $PKGURL" || fail "download failed"
    if [ -s "$P" ] && pkgutil --check-signature "$P" | grep -q "($TEAM)"; then
        installer -pkg "$P" -target / 2>&1 | tail -1 | tee -a "$LOG"
        [ -d /Applications/Tailscale.app ] && say OK "installed the signed package" || fail "package install failed"
    else
        fail "package missing or not signed by Team ID $TEAM; not installed"
    fi
fi
say NEXT "at the MacBook's screen (or Screen Sharing over the LAN): open Tailscale from Applications, allow its system extension in System Settings if asked, and log in."
say NEXT "if step A6 had run: the old node was removed, and the restored state belonged to it, so the app registers as a NEW node. In the admin page: remove the node tailscaled registered; then, for the app's new node, rename it eng-uk-0006, set its IPv4 to 100.125.183.112, and disable key expiry."
say DONE "undo finished (failed=$FAILED). Log: $LOG"
exit $FAILED
```

**D5** (stays on the iMac):

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-probe.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "7d32a53adfd741bbde1bfdab2c57d074e3989c7598d2e041900bdc44a2e29692  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-probe.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; if [ $ok = 1 ]; then echo "OK opT-probe.sh received and checked"; else rm -f .clip; echo "NOT RECEIVED: say stuck at T step D5"; fi; }
```

```
#!/bin/bash
# POMAR runbook T, step B: probe eng-uk-0006 from the iMac, by its MagicDNS name and by
# its address, every 5 s, for up to $1 minutes (default 60). Stop it early with Ctrl-C.
# Runs on the iMac, no sudo. The log goes to ~/pomar-tsd/ and is sent on afterwards.
set -u
NAME=eng-uk-0006.tail29b7b0.ts.net
ADDR=100.125.183.112
MIN=${1:-60}
TS=$(date -u +%Y%m%dT%H%M%SZ)
D=$HOME/pomar-tsd
mkdir -p "$D"
LOG=$D/pomar-tsd-probe-$TS.log
start=$(date +%s)
last_n=$start
last_a=$start
max_n=0
max_a=0
wrong=0
summary() {
    now=$(date +%s)
    [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n))
    [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a))
    echo "SUMMARY $(date -u +%FT%TZ) ran $((now - start))s: longest gap by name ${max_n}s, by address ${max_a}s; name resolved elsewhere ${wrong} time(s)" | tee -a "$LOG"
    echo "Log: $LOG"
}
trap 'summary; exit 0' INT TERM
echo "START $(date -u +%FT%TZ) probing $NAME and $ADDR every 5 s for up to $MIN minutes" | tee -a "$LOG"
end=$((start + MIN * 60))
tick=0
while [ "$(date +%s)" -lt $end ]; do
    now=$(date +%s)
    t=$(date -u +%FT%TZ)
    res=$(dscacheutil -q host -a name "$NAME" 2>/dev/null | awk '/^ip_address/ {print $2; exit}')
    if nc -z -G 3 "$NAME" 22 >/dev/null 2>&1; then n=ok; [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n)); last_n=$now; else n=FAIL; fi
    if nc -z -G 3 "$ADDR" 22 >/dev/null 2>&1; then a=ok; [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a)); last_a=$now; else a=FAIL; fi
    [ -z "$res" ] || [ "$res" = "$ADDR" ] || wrong=$((wrong + 1))
    echo "$t name=$n addr=$a resolves=${res:-none}" >> "$LOG"
    tick=$((tick + 1))
    [ $((tick % 12)) = 1 ] && echo "$t name=$n addr=$a resolves=${res:-none} (still probing; Ctrl-C to stop)"
    sleep 5
done
summary
```

### Step D6 · on your iMac: send the four MacBook scripts over the LAN

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && cd ~/pomar-tsd && printf '%s  %s\n' e9652130e325805f498fae4f0489ac6c7f5cf1be9c49e931569a1223089802a8 opT-build.sh d889167271d06fecfe046245c546c6a756e81bdce195f34d04de844ebaeea83f opT-cutover-v2.sh 16bbfae701a2a1155ea8da057dabe84cff4dc519da546ab6d47116d259633a66 opT-install-v2.sh 3c4f7dc34c41bef2f74ad253e77bde55db60f2434ec4ae0a6fe3c41b11d60e3d opT-undo-v2.sh 7d32a53adfd741bbde1bfdab2c57d074e3989c7598d2e041900bdc44a2e29692 opT-probe.sh | shasum -a 256 -c - && ssh -4 riverar@eng-uk-0006.local mkdir -p pomar-tsd && scp -4 opT-build.sh opT-cutover-v2.sh opT-install-v2.sh opT-undo-v2.sh riverar@eng-uk-0006.local:pomar-tsd/ && echo "SENT, go to step 1"
```

**Expected:** five `: OK` lines, then `SENT, go to step 1`.

### Step 1 · connect to the MacBook over the LAN

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 riverar@eng-uk-0006.local
```

**Every MacBook step from here to A5 runs in this window.**

### Step 2 · on the MacBook: check the four scripts arrived exactly

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && cd ~/pomar-tsd && printf '%s  %s\n' e9652130e325805f498fae4f0489ac6c7f5cf1be9c49e931569a1223089802a8 opT-build.sh d889167271d06fecfe046245c546c6a756e81bdce195f34d04de844ebaeea83f opT-cutover-v2.sh 16bbfae701a2a1155ea8da057dabe84cff4dc519da546ab6d47116d259633a66 opT-install-v2.sh 3c4f7dc34c41bef2f74ad253e77bde55db60f2434ec4ae0a6fe3c41b11d60e3d opT-undo-v2.sh | shasum -a 256 -c -
```

**Expected:** four `: OK` lines. **If any says `FAILED`:** type `exit`, and do D6 again.

### Step F · on the MacBook: check the MacBook can restart without the unlock screen

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && { a=$(fdesetup supportsauthrestart); l=$(sudo fdesetup list | cut -d, -f1 | tr '\n' ' '); echo "$(date -u +%FT%TZ) supportsauthrestart=$a filevault_users=$l" | tee -a /Users/Shared/zeo-prep/pomar-tsd-stepF.log; [ "$a" = true ] && echo " $l " | grep -q " riverar " && echo "FILEVAULT OK" || echo "FILEVAULT NOT READY: stop, say stuck at T step F"; }
```

Type your MacBook password when asked. **Expected:** `FILEVAULT OK`. Anything else: stop; nothing has changed.

### Step A1 · on the MacBook: build the new Tailscale (no password needed)

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && cd ~/pomar-tsd && echo "e9652130e325805f498fae4f0489ac6c7f5cf1be9c49e931569a1223089802a8  opT-build.sh" | shasum -a 256 -c - && bash ~/pomar-tsd/opT-build.sh
```

**Expected:** after 5–15 minutes, `DONE  A1 build finished (failed=0)`. Say **`T step A1 done`**.

### Step A2 · on the MacBook: take the Tailscale app out of service

**Your Tailscale connection to the MacBook goes down now; that's expected.** This window uses the LAN.

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && cd ~/pomar-tsd && echo "d889167271d06fecfe046245c546c6a756e81bdce195f34d04de844ebaeea83f  opT-cutover-v2.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-cutover-v2.sh "$SSH_CONNECTION"
```

**Expected:** `OK first run…`, `OK session comes over the LAN…`, `OK authrestart supported…`, `moved …` lines, then **one** of:
- `NEXT  NO REBOOT NEEDED: go straight to step A4`: skip A3 and R;
- `NEXT  REBOOT NEEDED (extension state […]): do step A3…`.

It ends with `DONE  A2 cutover finished (failed=0)`. **If it says `stopped, nothing changed`:** say `stuck at T step A2`.

### Step A3 · only if A2 said REBOOT NEEDED: restart the MacBook

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && sudo fdesetup authrestart
```

Type **your** MacBook password. The MacBook restarts, and this window closes. **Wait 3 minutes,** then do **step 1** again, then **step R** in a second iMac window, then come back here for A4.

### Step R · on your iMac: restart the stream after a MacBook restart

Open a **new** iMac Terminal window (Cmd-N) and paste:

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 -t rodbot@eng-uk-0006.local /opt/homebrew/bin/tmux new-session -A -s pomar
```

If it asks for a password, stop and say `stuck at T step R`. Then, in the tmux window that opens:

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = rodbot ] || { echo "WRONG MACHINE OR USER: say stuck at T step R"; false; } && /Users/rodbot/zeo/bin/zclaude pomar /Users/rodbot/zeo/code/pomar matorclawson --continue
```

When the stream is up, say in its chat: **`resumed after the restart`**. Leave that window open.

### Step A4 · on the MacBook: install and start the background service

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && cd ~/pomar-tsd && echo "16bbfae701a2a1155ea8da057dabe84cff4dc519da546ab6d47116d259633a66  opT-install-v2.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-install-v2.sh
```

**Expected:** `OK no Tailscale.app`, `OK no Tailscale system extension listed`, `OK installed …`, `OK plist written and lints OK`, `OK daemon loaded`, `OK socket … up`, and `DONE  A4 install finished (failed=0)`.
- **`Tailscale.app is back`** or **`extension still listed after a restart`**: say `stuck at T step A4`.
- **`do step A3 first`**: do A3, then R, then A4 again.

### Step A5 · on the MacBook: log the new Tailscale in

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && sudo /usr/local/bin/tailscale up --accept-routes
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
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && bash ~/pomar-tsd/opT-probe.sh 60
```

**B2 · the logouts, done normally,** at the MacBook's screen. If you're not at the MacBook, use Screen Sharing over the LAN by pasting this on the iMac:

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && open vnc://eng-uk-0006.local
```

1. **Switch to riverar:** click the user name in the MacBook's menu bar → **riverar** → your password.
2. **Log riverar out:** Apple menu → **Log Out riverar…** → **Log Out**. **Wait 2 minutes.** The probe window should still show `name=ok addr=ok`.
3. **Log zeobuild out:** at the login window choose **zeobuild** → its password → Apple menu → **Log Out zeobuild…** → **Log Out**. **Wait 2 minutes;** the probe should still show `name=ok addr=ok`.

Now nobody is logged in at the MacBook. **Leave it that way.**

**B3 · in the MacBook LAN window (step 1):** restart with no one logging in afterwards:

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && sudo fdesetup authrestart
```

Type your password. **Don't log in at the MacBook afterwards.** Wait until the probe window shows `name=ok addr=ok` again, then **wait 5 more minutes**.

**B4 · in the probe window:** press **Ctrl-C**; it prints `SUMMARY …`. Then paste:

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && scp -4 ~/pomar-tsd/pomar-tsd-probe-*.log riverar@eng-uk-0006.local:/Users/Shared/zeo-prep/ && echo "PROBE LOG SENT"
```

**B5:** do **step 1** again, then paste this in the MacBook window. It copies the service's log for the last 6 hours, without login links:

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && sudo /usr/bin/log show --last 6h --style compact --predicate 'process == "logger"' | grep -v 'login.tailscale.com/a/' > /Users/Shared/zeo-prep/pomar-tsd-tailscaled-$(date -u +%Y%m%dT%H%M%SZ).log && echo "TAILSCALE LOG COPIED"
```

**B6:** do **step R** to restart the stream, and say **`T done`**.

---

### Undo: back to the Tailscale app (only if the stream or the elders ask)

Do **step 1** (LAN), then:

```
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] && [ "$(id -un)" = riverar ] || { echo "WRONG MACHINE OR USER: type exit and start again at step 1"; false; } && cd ~/pomar-tsd && echo "3c4f7dc34c41bef2f74ad253e77bde55db60f2434ec4ae0a6fe3c41b11d60e3d  opT-undo-v2.sh" | shasum -a 256 -c - && sudo bash ~/pomar-tsd/opT-undo-v2.sh
```

**Expected:** `restoring from …`, then `restored …` lines or `installed the signed package`, then `DONE  undo finished (failed=0)`. Then follow its two `NEXT` lines: open Tailscale at the MacBook's screen and log in, then the console acts it lists.

---

**Records:** POMAR-SOW-04 §11. The five scripts above are byte-identical to `evidence/pomar/POMAR-SOW-04/runbook-t-v2/`.
