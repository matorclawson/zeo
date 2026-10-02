> **SUPERSEDED, 2026-09-26: do not use this post.** Its route stopped at the old extension (elders' note r21). Use **runbook T v3.2**: https://github.com/rodriveracom/org-zeroemployeeorg/issues/728#issuecomment-5842796274. The text below is kept unchanged as the record.

## POMAR · runbook T v3.1: one fix to v3 (the tag check) · for the elders to read, then for Rod

> **What happened to v3, and the one fix.** Rod ran v3 (issuecomment-5842293420) at 02:41Z, before your read. It **stopped safely at the build**, and **nothing on the MacBook changed**: the app and Tailscale were still running, and no archive or build directory was left (both read afterwards).
> - **The cause, my error:** `v1.102.4` is an **annotated tag**. `3caf7d9e…` is the **tag object**; it's what the running app reports as its commit, and what GitHub's refs API returned. The commit it points to is **`bbcd7d1fc2054b9189ebc1531acf74bd880ca0c8`**, confirmed from GitHub's git/tags API (`object.type: commit`). v3 compared the checked-out commit with the tag object.
> - **The fix in v3.1, and nothing else:** the build checks both. `refs/tags/v1.102.4` must be the tag object `3caf7d9e…` of type `tag`, and `v1.102.4^{commit}` and `HEAD` must be `bbcd7d1f…`. The commands were tested on a local annotated tag cloned the same way.
> - **Proven for real:** the whole `build` mode was run on this MacBook as `rodbot` (scratch output): clone, both checks, `go mod verify`, both builds (log in evidence `runbook-t-v3.1/`).
> - **The name is new** (`opT-v3.1.sh`), as your note requires for a changed script, and so is its hash. Everything else is v3's, byte for byte, apart from the name in its comments.

**To the elders:** at the operator's direction, this replaces v2 (issuecomment-5837733323), which you had not yet read.
- **The operator:** "it feels very daunting to run all this, this should be a single script that it is copied from the localhost to the remote, it then checks sha integrity, one runs it in the remote host and it does everything on its own".
- **So v3 is one script, `opT-v3.1.sh`** (sha256 `b05f8c80acb1fe86531cf90f9f307eacff777328c2162fbfc44ccc19f444a842`). It is run the same way every time. It works out where it is, does the next step, and says what's next. After a restart, Rod pastes the same line again.
- **The same file also holds** the iMac probe (`probe`), the no-login restart test (`restart-test`) and the undo (`undo`).
- **Every condition of your ruling and note is kept, in the script itself:**

| Your condition | Where in `opT-v3.1.sh` |
|---|---|
| the cutover only over the LAN or at the keyboard | step 2 refuses `100.x`/`fd7a:`, and now also accepts IPv6 link-local `fe80:` as LAN (step 0's lesson) |
| FileVault authrestart checked first (fix 2) | `fv_check` before the cutover and before every restart |
| build as riverar, clean tag, checked commit, `go mod verify`, `SHA256SUMS` (condition 5) | the `build` mode, run through `sudo -u riverar`; it refuses root |
| refuse rather than repeat (fix 1) | it stops if the app and `tailscaled` are both present, or if the app is back after an archive exists |
| nothing deleted | the app, `/Library/Tailscale` and the CLI shim are archived; the undo restores them |
| the extension's removal read, not guessed; no loop (fix 5) | step 3: a restart only if the extension is listed; **stuck** if it is still listed after a restart |
| `KeepAlive`; a bounded log (fix 6, the `logger` deviation) | the same plist as v2 |
| interactive login, no auth key (condition 2) | step 5 runs `tailscale up --accept-routes --timeout=15m` in Rod's terminal; the link is never logged |
| the console acts, owner, IPv4 refusal (§3) | the admin-page check loops until the name, address and key expiry are right, and says "don't pick another address" |
| a normal logout, the stream's `go` first (fix 3) | the logouts stay manual (Apple menu); `restart-test` refuses while anyone is at the screen |
| step R's paths (fix 4) | after a restart the script restarts the stream's tmux session itself, with full paths |
| the undo: Team ID read, safe twice, note after the console acts | the `undo` mode, from v2, unchanged in logic |
| readback: run count, direct or relay | printed at the end of every run, and read by the stream |

- **Tested:**
  - `bash -n`, no tabs, no non-ASCII;
  - **a sandbox walk of the whole switch** (`v3-sandbox-test.sh`, `.log`), eleven scenarios: builds first; the cutover refused from the tailnet; the cutover then the restart; asked again with no restart yet; **stuck** after a restart that left the extension; install, login, the admin clicks wrong then right; a re-run changes nothing; `restart-test` refused with someone at the screen, then restarts; the undo; the undo twice; a run after the undo stops;
  - **one bug caught and fixed:** with no keyboard input, the admin-page check would have spun, so both prompts now stop instead;
  - every line below was tested under `zsh -f` and `bash` with its real guard, and the copy button is checked from GitHub's rendering after posting;
  - **the root paths were not run on the host.** Your read is their review.

---

## Runbook T v3 · for Rod · only after the elders have read it

**What this does:** it switches the MacBook from the Tailscale app to Tailscale's background service, so it stays online even when nobody is logged in. It keeps the same name and address.

**How:** you paste **one line on your iMac**, click **one copy button**, and the script does the rest on the MacBook. It tells you when it needs something from you. **Every line here is pasted on your iMac.** You never type anything on the MacBook itself.

**Time:** about 30–45 minutes, mostly waiting. **You need:** this page open in a browser **on the iMac**, and your MacBook password.

### 1 · Start (on your iMac)

Paste this line and press Enter. It prints `NOW click the copy button…` and waits. Then click the **copy button** (two small squares, top right) of the **script block right under it**.

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-v3.1.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "b05f8c80acb1fe86531cf90f9f307eacff777328c2162fbfc44ccc19f444a842  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-v3.1.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; rm -f .clip; [ $ok = 1 ] && echo "OK script received and checked; sending it to the MacBook" || { echo "NOT RECEIVED: paste this line again"; false; }; } && ssh -4 -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'mkdir -p pomar-tsd && cat > pomar-tsd/opT-v3.1.sh' < opT-v3.1.sh && ssh -4 -t -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "b05f8c80acb1fe86531cf90f9f307eacff777328c2162fbfc44ccc19f444a842  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh "$SSH_CONNECTION"'
```

```
#!/bin/bash
# POMAR runbook T v3.1: move eng-uk-0006 from the Tailscale app to tailscaled, the
# background service that keeps the MacBook on the tailnet with nobody logged in.
# ONE script, run the SAME way every time; it works out where it is and does the next
# step, and says what comes next. Safe to run again at any point.
#
#   On the MacBook (from the iMac, over the LAN), as riverar with sudo:
#     sudo bash opT-v3.1.sh "$SSH_CONNECTION"   do the next step of the switch
#     sudo bash opT-v3.1.sh restart-test        the no-login restart, once the stream says go
#     sudo bash opT-v3.1.sh undo                back to the Tailscale app (only if asked)
#   On the iMac, no sudo:
#     bash opT-v3.1.sh probe [minutes]          watch the MacBook during the test
#
# It keeps every condition of the elders' ruling and note on runbook T: LAN-only
# cutover, FileVault authrestart checked first, nothing deleted (all archived under
# /private/var/pomar-tsd-archive), refuse rather than repeat, the extension's removal
# read rather than guessed, no restart loop, KeepAlive, output to the bounded system
# log, interactive login with no auth key, and an undo. Logs go to /Users/Shared/zeo-prep/.
set -u
TAG=v1.102.4
# v3.1: v1.102.4 is an annotated tag. 3caf7d9e is the TAG OBJECT (what the running app reports);
# the commit it points to is bbcd7d1f (read from GitHub's API). v3 compared HEAD with the tag
# object and stopped safely at the build. Both are checked now.
WANT_TAG=3caf7d9e7dcaba589cfc58beda596929733e4fea
WANT_COMMIT=bbcd7d1fc2054b9189ebc1531acf74bd880ca0c8
REPO=https://github.com/tailscale/tailscale.git
GO=/opt/homebrew/bin/go
OPUSER=riverar
HOSTNAME_WANT=ENG-UK-0006
NAME=eng-uk-0006.tail29b7b0.ts.net
ADDR=100.125.183.112
OUT=/Users/$OPUSER/pomar-tsd/out
BASE=/private/var/pomar-tsd-archive
PLIST=/Library/LaunchDaemons/com.tailscale.tailscaled.plist
LABEL=com.tailscale.tailscaled
SOCK=/var/run/tailscaled.socket
TSD=/usr/local/bin/tailscaled
TSC=/usr/local/bin/tailscale
PKGURL=https://pkgs.tailscale.com/stable/Tailscale-1.102.4-macos.pkg
TS=$(date -u +%Y%m%dT%H%M%SZ)
MODE=run
case "${1:-}" in probe|build|undo|restart-test) MODE=$1 ;; esac
FAILED=0
LOG=/Users/Shared/zeo-prep/pomar-tsd-v3-$MODE-$TS.log
say() { printf '%-5s %s\n' "$1" "$2" | tee -a "$LOG"; }
fail() { say FAIL "$1"; FAILED=1; }
stop() { say FAIL "$1"; say DONE "stopped here; nothing more was changed (failed=1). Log: $LOG"; exit 1; }
big() { printf '\n==> %s\n\n' "$1" | tee -a "$LOG"; }

# ---------------------------------------------------------------- iMac: the probe
if [ $MODE = probe ]; then
    [ "$(scutil --get LocalHostName)" != "$HOSTNAME_WANT" ] || { echo "The probe runs on the iMac, not the MacBook."; exit 1; }
    MIN=${2:-60}
    D=$HOME/pomar-tsd; mkdir -p "$D"; PLOG=$D/pomar-tsd-probe-$TS.log
    start=$(date +%s); last_n=$start; last_a=$start; max_n=0; max_a=0; wrong=0; tick=0
    summary() {
        now=$(date +%s)
        [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n))
        [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a))
        echo "SUMMARY $(date -u +%FT%TZ) ran $((now - start))s: longest gap by name ${max_n}s, by address ${max_a}s; name resolved elsewhere ${wrong} time(s)" | tee -a "$PLOG"
        scp -4 -q "$PLOG" "$OPUSER@eng-uk-0006.local:/Users/Shared/zeo-prep/" && echo "PROBE LOG SENT to the MacBook" || echo "Could not send the probe log: say stuck at T probe"
    }
    trap 'summary; exit 0' INT TERM
    echo "START $(date -u +%FT%TZ) probing $NAME and $ADDR every 5 s for up to $MIN minutes (Ctrl-C to stop)" | tee -a "$PLOG"
    end=$((start + MIN * 60))
    while [ "$(date +%s)" -lt $end ]; do
        now=$(date +%s); t=$(date -u +%FT%TZ)
        res=$(dscacheutil -q host -a name "$NAME" 2>/dev/null | awk '/^ip_address/ {print $2; exit}')
        if nc -z -G 3 "$NAME" 22 >/dev/null 2>&1; then n=ok; [ $((now - last_n)) -gt $max_n ] && max_n=$((now - last_n)); last_n=$now; else n=FAIL; fi
        if nc -z -G 3 "$ADDR" 22 >/dev/null 2>&1; then a=ok; [ $((now - last_a)) -gt $max_a ] && max_a=$((now - last_a)); last_a=$now; else a=FAIL; fi
        [ -z "$res" ] || [ "$res" = "$ADDR" ] || wrong=$((wrong + 1))
        echo "$t name=$n addr=$a resolves=${res:-none}" >> "$PLOG"
        tick=$((tick + 1))
        [ $((tick % 12)) = 1 ] && echo "$t name=$n addr=$a (still watching; Ctrl-C when the stream says so)"
        sleep 5
    done
    summary
    exit 0
fi

# ---------------------------------------------------------------- MacBook: common checks
[ "$(scutil --get LocalHostName)" = "$HOSTNAME_WANT" ] || { echo "FAIL this runs on the MacBook ($HOSTNAME_WANT), not here"; exit 1; }

# ---------------------------------------------------------------- build (as riverar, never root)
if [ $MODE = build ]; then
    [ "$(id -un)" = "$OPUSER" ] && [ "$(id -u)" != 0 ] || { echo "FAIL the build runs as $OPUSER without root"; exit 1; }
    B=""
    finish_build() {
        if [ -n "$B" ] && [ -d "$B" ]; then
            GOPATH=$B/gopath "$GO" clean -modcache >/dev/null 2>&1
            case "$B" in /private/var/tmp/pomar-tsd-build.*) rm -rf "$B" ;; esac
        fi
        exit $FAILED
    }
    say INFO "build start: tag $TAG, expected tag object $WANT_TAG, commit $WANT_COMMIT; $("$GO" version 2>/dev/null) at $(readlink -f "$GO")"
    [ -x "$GO" ] || { fail "Go is not at $GO"; finish_build; }
    B=$(mktemp -d /private/var/tmp/pomar-tsd-build.XXXXXX) || { fail "mktemp failed"; finish_build; }
    git -c advice.detachedHead=false clone -q --depth 1 --branch "$TAG" "$REPO" "$B/src" 2>&1 | grep -v "is not a commit" | tee -a "$LOG"
    [ -d "$B/src/.git" ] || { fail "clone of $TAG failed"; finish_build; }
    gtag=$(git -C "$B/src" rev-parse "refs/tags/$TAG" 2>/dev/null)
    gtype=$(git -C "$B/src" cat-file -t "refs/tags/$TAG" 2>/dev/null)
    gcommit=$(git -C "$B/src" rev-parse "$TAG^{commit}" 2>/dev/null)
    ghead=$(git -C "$B/src" rev-parse HEAD)
    [ "$gtag" = "$WANT_TAG" ] && [ "$gtype" = tag ] && say OK "tag $TAG is the tag object $gtag" || { fail "tag $TAG is $gtag ($gtype), expected tag object $WANT_TAG"; finish_build; }
    [ "$gcommit" = "$WANT_COMMIT" ] && [ "$ghead" = "$WANT_COMMIT" ] && say OK "it points to commit $gcommit, which is checked out" || { fail "tag points to $gcommit, HEAD is $ghead, expected $WANT_COMMIT"; finish_build; }
    [ -z "$(git -C "$B/src" status --porcelain)" ] && say OK "clean checkout" || { fail "checkout not clean"; finish_build; }
    cd "$B/src" || { fail "cd failed"; finish_build; }
    export GOTOOLCHAIN=local GOFLAGS=-mod=readonly GOPATH=$B/gopath GOCACHE=$B/gocache
    "$GO" mod download 2>&1 | tail -3 | tee -a "$LOG"
    v=$("$GO" mod verify 2>&1 | tail -1)
    [ "$v" = "all modules verified" ] && say OK "go mod verify: $v" || { fail "go mod verify: $v"; finish_build; }
    mkdir -p "$OUT" && chmod 700 "$(dirname "$OUT")" || { fail "cannot create $OUT"; finish_build; }
    rm -f "$OUT/tailscaled" "$OUT/tailscale" "$OUT/SHA256SUMS"
    for c in tailscaled tailscale; do
        say INFO "building $c (a few minutes)"
        "$GO" build -trimpath -o "$OUT/$c" "./cmd/$c" 2>&1 | tail -5 | tee -a "$LOG"
        [ -x "$OUT/$c" ] && say OK "built $c" || { fail "build of $c failed"; finish_build; }
    done
    (cd "$OUT" && shasum -a 256 tailscaled tailscale > SHA256SUMS)
    while read -r h f; do say INFO "sha256 $h $f"; done < "$OUT/SHA256SUMS"
    finish_build
fi

[ "$(id -u)" = 0 ] || { echo "FAIL run it with sudo, exactly as the runbook shows"; exit 1; }

app_present() { [ -d /Applications/Tailscale.app ]; }
tsd_present() { [ -e "$TSD" ] || [ -e "$PLIST" ]; }
ext_line() { systemextensionsctl list 2>/dev/null | grep io.tailscale; }
ext_state() { ext_line | sed 's/.*\(\[[^]]*\]\).*/\1/' | tr '\n' ' '; }
archive() { A=""; for d in "$BASE"/20*; do [ -f "$d/cutover-epoch" ] && A=$d; done; echo "$A"; }
boot_epoch() { sysctl -n kern.boottime | sed -n 's/^{ sec = \([0-9]*\),.*/\1/p'; }
build_ok() { (cd "$OUT" 2>/dev/null && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1); }
tsjson() { "$TSC" status --json 2>/dev/null; }
fv_check() {
    ar=$(fdesetup supportsauthrestart 2>&1)
    fvu=$(fdesetup list 2>&1 | cut -d, -f1 | tr '\n' ' ')
    say INFO "FileVault: supportsauthrestart=$ar; users: $fvu"
    [ "$ar" = true ] || stop "FileVault authrestart is not supported, so a restart would stop at the unlock screen"
    echo " $fvu " | grep -q " $OPUSER " || stop "$OPUSER is not a FileVault user, so authrestart cannot be used"
    say OK "the MacBook can restart without stopping at the unlock screen"
}
restart_now() { # reason
    big "$1"
    echo "The MacBook will restart now. It asks for YOUR MacBook password. This window then closes."
    echo "Wait 3 minutes, then paste the RUN-AGAIN line from the runbook. The script carries on from here."
    printf 'Press Enter to restart (or Ctrl-C to stop): '; read -r _ || stop "no keyboard input, so no restart: run it again from the runbook line"
    say INFO "authrestart requested: $1"
    fdesetup authrestart
    exit 0
}
ensure_stream() { # after a restart, bring the stream's tmux session back
    if ! sudo -u rodbot /opt/homebrew/bin/tmux has-session -t pomar 2>/dev/null; then
        sudo -u rodbot -i /opt/homebrew/bin/tmux new-session -d -s pomar "/Users/rodbot/zeo/bin/zclaude pomar /Users/rodbot/zeo/code/pomar matorclawson --continue" \
            && say OK "the stream's session was started again (tmux pomar)" || say INFO "could not start the stream's session; the runbook's STREAM line does it"
    fi
}
copy_log() { # tailscaled's output from the unified log, without login links
    /usr/bin/log show --last 6h --style compact --predicate 'process == "logger"' 2>/dev/null | grep -v 'login.tailscale.com/a/' > "/Users/Shared/zeo-prep/pomar-tsd-tailscaled-$TS.log"
    chown "$OPUSER" "/Users/Shared/zeo-prep/pomar-tsd-tailscaled-$TS.log" 2>/dev/null
}

# ---------------------------------------------------------------- undo
if [ $MODE = undo ]; then
    say INFO "undo start $TS"
    SRC=""
    for d in "$BASE"/20*; do { [ -e "$d/app-Tailscale.app" ] || [ -e "$d/state-Library-Tailscale" ]; } && SRC=$d; done
    [ -n "$SRC" ] && say INFO "restoring from $SRC" || say INFO "no archive holding the app or its state: the signed package is installed instead"
    TEAM=W5364U7YZB
    [ -n "$SRC" ] && [ -s "$SRC/app-team-id" ] && TEAM=$(cat "$SRC/app-team-id") && say INFO "Team ID read at the cutover: $TEAM"
    OUTA=$BASE/undo-$TS; mkdir -p "$OUTA" && chmod 700 "$OUTA"
    WAS=no; tsd_present && WAS=yes
    launchctl bootout system/$LABEL >/dev/null 2>&1 && say OK "tailscaled stopped" || say INFO "tailscaled was not loaded"
    for pair in "$PLIST tsd-plist" "$TSD tsd-tailscaled"; do
        p=${pair% *}; n=${pair#* }
        [ -e "$p" ] && { mv "$p" "$OUTA/$n" && say OK "moved $p aside" || fail "could not move $p"; }
    done
    if [ -e "$TSC" ] && ! grep -q "Tailscale.app/Contents/MacOS" "$TSC" 2>/dev/null; then
        mv "$TSC" "$OUTA/tsd-cli" && say OK "moved tailscaled's CLI aside" || fail "could not move $TSC"
    fi
    if [ -e /Library/Tailscale ] && { [ -e /Library/Tailscale/tailscaled.state ] || [ $WAS = yes ]; } && [ ! -e /Library/Tailscale/profile-data ]; then
        mv /Library/Tailscale "$OUTA/tsd-state-Library-Tailscale" && say OK "moved tailscaled's state aside" || fail "could not move /Library/Tailscale"
    fi
    if [ -n "$SRC" ]; then
        [ -e "$SRC/state-Library-Tailscale" ] && { [ -e /Library/Tailscale ] && fail "/Library/Tailscale still present; not restoring over it" || { mv "$SRC/state-Library-Tailscale" /Library/Tailscale && say OK "restored the app's state"; }; }
        [ -e "$SRC/cli-shim" ] && { [ -e "$TSC" ] && say INFO "a CLI is already in place" || { mv "$SRC/cli-shim" "$TSC" && say OK "restored the app's CLI"; }; }
        if [ -d "$SRC/app-Tailscale.app" ] && ! app_present; then
            if codesign --verify --deep --strict "$SRC/app-Tailscale.app" 2>/dev/null && codesign -dv "$SRC/app-Tailscale.app" 2>&1 | grep -q "^TeamIdentifier=$TEAM$"; then
                mv "$SRC/app-Tailscale.app" /Applications/Tailscale.app && say OK "restored Tailscale.app (signature and Team ID $TEAM checked)"
            else
                fail "the archived app fails its signature or Team ID check; installing the package instead"
            fi
        fi
    fi
    if ! app_present; then
        P=$OUTA/Tailscale.pkg
        curl -fsSL -o "$P" "$PKGURL" && say OK "downloaded Tailscale's package" || fail "download failed"
        if [ -s "$P" ] && pkgutil --check-signature "$P" | grep -q "($TEAM)"; then
            installer -pkg "$P" -target / 2>&1 | tail -1 | tee -a "$LOG"
            app_present && say OK "installed Tailscale's signed package" || fail "package install failed"
        else
            fail "package missing or not signed by Team ID $TEAM; not installed"
        fi
    fi
    big "Undo done. Now, at the MacBook's screen: open Tailscale from Applications, allow its system extension if asked, and log in."
    say NEXT "if the admin-page clicks had been done: remove the machine tailscaled registered; rename the app's new machine eng-uk-0006, set its IPv4 to $ADDR, disable key expiry"
    say DONE "undo finished (failed=$FAILED). Log: $LOG"
    exit $FAILED
fi

# ---------------------------------------------------------------- restart-test (step B)
if [ $MODE = restart-test ]; then
    say INFO "restart-test start $TS"
    tsd_present || stop "tailscaled is not installed yet: finish the switch first"
    j=$(tsjson)
    [ "$(echo "$j" | /usr/bin/jq -r .BackendState)" = Running ] || stop "tailscaled is not running and logged in"
    echo "$j" | /usr/bin/jq -r '.Self.TailscaleIPs[]' | grep -qx "$ADDR" || stop "the address is not $ADDR yet"
    who=$(stat -f %Su /dev/console)
    [ "$who" = root ] || stop "someone is still logged in at the MacBook's screen ($who): log them out first (Apple menu, Log Out)"
    say OK "nobody is logged in at the screen; tailscaled is up at $ADDR"
    fv_check
    say INFO "runs since boot before the test: $(launchctl print system/$LABEL 2>/dev/null | sed -n 's/^[[:space:]]*runs = //p')"
    copy_log
    restart_now "The no-login restart test: after it, do NOT log in at the MacBook. Watch the probe window on the iMac."
fi

# ---------------------------------------------------------------- run: the next step of the switch
say INFO "run start $TS; this script does the next step, and is safe to run again"
ensure_stream
A=$(archive)

# Anything unexpected: stop and say so.
if app_present && tsd_present; then stop "both the Tailscale app and tailscaled are present: say stuck at T"; fi
if app_present && [ -n "$A" ]; then stop "the Tailscale app is back although the switch has started ($A): say stuck at T"; fi

# Step 1: build (as riverar), unless an intact build is already there.
if app_present && ! build_ok; then
    big "Step 1 of 5: building Tailscale's background service from its source (5 to 15 minutes, no action needed)"
    sudo -u "$OPUSER" -H /bin/bash "$0" build || stop "the build failed: say stuck at T build"
    build_ok || stop "the build left no intact binaries: say stuck at T build"
    say OK "build done"
fi

# Step 2: the cutover (only over the LAN or at the keyboard).
if app_present; then
    big "Step 2 of 5: taking the Tailscale app out of service (nothing is deleted; all is archived)"
    client=${1:-}; client=${client%% *}
    case "$client" in
        "") say INFO "no SSH connection given: at the MacBook's keyboard" ;;
        100.*|fd7a:*) stop "this session comes over Tailscale ($client); it would be cut. Use the runbook's LAN line" ;;
        10.*|192.168.*|172.*|fe80:*) say OK "this session comes over the LAN from $client" ;;
        *) stop "unrecognised client address $client" ;;
    esac
    fv_check
    for d in "$BASE"/20*; do [ -d "$d" ] && [ -n "$(ls -A "$d" 2>/dev/null)" ] && stop "an archive already exists ($d): say stuck at T"; done
    team=$(codesign -dv /Applications/Tailscale.app 2>&1 | sed -n 's/^TeamIdentifier=//p')
    [ -n "$team" ] || stop "could not read the app's TeamIdentifier"
    ARCH=$BASE/$TS
    mkdir -p "$ARCH" && chmod 700 "$BASE" "$ARCH" || stop "cannot create $ARCH"
    echo "$team" > "$ARCH/app-team-id"; date +%s > "$ARCH/cutover-epoch"
    say OK "archive $ARCH; the app's Team ID $team; extension before: $(ext_state)"
    scutil --nc stop Tailscale >/dev/null 2>&1 && say OK "Tailscale connection stopped" || say INFO "Tailscale connection was not up"
    pkill -x Tailscale >/dev/null 2>&1 && say OK "Tailscale app quit" || say INFO "Tailscale app was not running"
    sleep 5
    for pair in "/Applications/Tailscale.app app-Tailscale.app" "/Library/Tailscale state-Library-Tailscale" "$TSC cli-shim"; do
        p=${pair% *}; n=${pair#* }
        if [ -e "$p" ]; then mv "$p" "$ARCH/$n" && say OK "archived $p" || fail "could not move $p"; else say INFO "$p absent"; fi
    done
    [ $FAILED = 0 ] || stop "the cutover could not archive everything: say stuck at T"
    sleep 10
    A=$ARCH
fi

# Step 3: the old extension must be gone; a restart may be needed (read, not guessed; never a loop).
if [ -n "$(ext_line)" ]; then
    st=$(ext_state); boot=$(boot_epoch); cut=$(cat "$A/cutover-epoch" 2>/dev/null)
    case "$boot" in ''|*[!0-9]*) stop "could not read the boot time: say stuck at T" ;; esac
    [ -n "$cut" ] || stop "no cutover time recorded: say stuck at T"
    [ "$boot" -gt "$cut" ] && stop "the old Tailscale extension is still listed after a restart (state $st): say stuck at T"
    fv_check
    restart_now "Step 3 of 5: the old Tailscale extension (state $st) goes away with one restart"
fi
say OK "no old Tailscale extension listed"

# Step 4: install and start tailscaled.
if ! tsd_present; then
    big "Step 4 of 5: installing Tailscale's background service"
    build_ok || stop "the build is missing or changed: say stuck at T"
    install -o root -g wheel -m 0755 "$OUT/tailscaled" "$TSD" && install -o root -g wheel -m 0755 "$OUT/tailscale" "$TSC" || stop "install failed"
    say OK "installed: $(shasum -a 256 "$TSD" "$TSC" | awk '{printf "%s %s; ", $1, $2}')"
    mkdir -p /Library/Tailscale && chown root:wheel /Library/Tailscale && chmod 700 /Library/Tailscale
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
    plutil -lint "$PLIST" | grep -q ": OK$" && say OK "service definition written and valid" || stop "plist lint failed"
    launchctl bootstrap system "$PLIST" && say OK "service started" || stop "launchctl bootstrap failed"
fi
launchctl print system/$LABEL >/dev/null 2>&1 || { launchctl bootstrap system "$PLIST" && say OK "service started again"; }
for i in $(seq 1 30); do [ -S "$SOCK" ] && break; sleep 1; done
[ -S "$SOCK" ] || stop "the service did not come up: say stuck at T"

# Step 5: log in (interactive; you approve it in the browser).
state=$(tsjson | /usr/bin/jq -r .BackendState)
if [ "$state" != Running ]; then
    big "Step 5 of 5: log the MacBook in. A link appears below: hold Cmd and double-click it, log in as the same user who owns the old eng-uk-0006, and approve the machine."
    # In the foreground, so the link shows here and it waits for the approval; the link is never logged.
    "$TSC" up --accept-routes --timeout=15m
    [ "$(tsjson | /usr/bin/jq -r .BackendState)" = Running ] || stop "not logged in after 15 minutes: run this again to get a new link"
    say OK "logged in"
fi

# The admin-page clicks, checked until they are right.
while :; do
    j=$(tsjson)
    dns=$(echo "$j" | /usr/bin/jq -r .Self.DNSName)
    ip=$(echo "$j" | /usr/bin/jq -r '.Self.TailscaleIPs[0]')
    exp=$(echo "$j" | /usr/bin/jq -r '.Self.KeyExpiry // "off"')
    okn=no; oki=no; oke=no
    [ "$dns" = "$NAME." ] && okn=yes
    [ "$ip" = "$ADDR" ] && oki=yes
    [ "$exp" = off ] && oke=yes
    say INFO "now: name $dns, address $ip, key expiry $exp"
    [ $okn$oki$oke = yesyesyes ] && break
    big "Four clicks in Tailscale's admin page (https://login.tailscale.com/admin/machines):"
    echo "  1. the OLD eng-uk-0006 (offline): ... menu > Remove"
    echo "  2. this new machine ($dns): ... > Edit machine name > turn off Auto-generate > eng-uk-0006 > Save   [$okn]"
    echo "  3. this new machine: ... > Edit machine IPv4 > $ADDR > Save   [$oki]"
    echo "     If it refuses that address, do NOT pick another: press Ctrl-C and say stuck at T admin"
    echo "  4. this new machine: ... > Disable key expiry   [$oke]"
    printf 'When done, press Enter to check again: '; read -r _ || stop "no keyboard input: run it again from the runbook line"
done
say OK "name $NAME, address $ADDR, key expiry off"
say INFO "service runs since boot: $(launchctl print system/$LABEL 2>/dev/null | sed -n 's/^[[:space:]]*runs = //p'); peers: $(tsjson | /usr/bin/jq -r '[.Peer[] | select(.Online) | "\(.HostName)=\(if .CurAddr != "" then "direct" else "relay" end)"] | join(" ")')"
say INFO "old extension: $( [ -n "$(ext_line)" ] && echo "STILL LISTED" || echo none ); Tailscale.app: $(app_present && echo PRESENT || echo none)"
copy_log
big "The switch is done. Tell the stream: T switch done. It checks everything and tells you when the logout-and-restart test can start."
say DONE "run finished (failed=$FAILED). Log: $LOG"
exit $FAILED
```

**What happens next:**
- **Passwords:** if it asks for a password, it's your MacBook password, typed once or twice. Nothing shows as you type.
- **`opT-v3.1.sh: OK`** means the script arrived exactly.
- **Then it works on its own:** it builds (5–15 minutes), then takes the old Tailscale app out of service. Your Tailscale connection to the MacBook drops for a while; that's expected, because this window uses your home network.
- **If it says the MacBook will restart:** press Enter and type your MacBook password. Wait **3 minutes**, then paste **line 2** below.
- **When it shows a link:** hold **Cmd** and double-click the link, log in to Tailscale as the owner of the old `eng-uk-0006`, and approve.
- **When it shows "Four clicks in Tailscale's admin page":** do them in the browser, then press Enter. It checks, and tells you if one is missing. If the address `100.125.183.112` is refused, **press Ctrl-C and tell the stream**. Don't pick another address.
- **It ends with `The switch is done`.** Then tell the stream: **`T switch done`**.
- **If it ever says `stuck`:** tell the stream exactly what it says. Nothing is lost.

### 2 · Run again (on your iMac): after a restart, or whenever the script or the stream says so

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "b05f8c80acb1fe86531cf90f9f307eacff777328c2162fbfc44ccc19f444a842  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh "$SSH_CONNECTION"'
```

It carries on from where it stopped.

### 3 · Talk to the stream after a MacBook restart (on your iMac)

The script restarts the stream by itself after a restart. This line opens its window:

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 -t rodbot@eng-uk-0006.local /opt/homebrew/bin/tmux new-session -A -s pomar
```

### 4 · The test: only after the stream says `go`

1. **On your iMac, in a new Terminal window (Cmd-N),** start the watcher and leave it running:

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && bash ~/pomar-tsd/opT-v3.1.sh probe 60
```

2. **At the MacBook's screen, or with Screen Sharing** (Finder → Go → Connect to Server → `vnc://eng-uk-0006.local`):
   1. switch to **riverar** (the user name in the menu bar), then Apple menu → **Log Out**. Wait 2 minutes.
   2. log in as **zeobuild**, then Apple menu → **Log Out**. Wait 2 minutes.

   The watcher should keep showing `name=ok addr=ok`.
3. **On your iMac,** restart the MacBook with nobody logged in:

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "b05f8c80acb1fe86531cf90f9f307eacff777328c2162fbfc44ccc19f444a842  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh restart-test'
```

   Press Enter and type your password. **Don't log in at the MacBook afterwards.**
4. When the watcher shows `name=ok addr=ok` again, **wait 5 minutes**, then press **Ctrl-C** in the watcher. It sends its log to the MacBook by itself.
5. Use **line 3** to open the stream, and say **`T done`**.

### Undo (only if the stream or the elders ask)

```
[ "$(scutil --get LocalHostName)" != ENG-UK-0006 ] || { echo "You are on the MacBook: type exit first"; false; } && ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "b05f8c80acb1fe86531cf90f9f307eacff777328c2162fbfc44ccc19f444a842  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh undo'
```

---

**Records:** POMAR-SOW-04 §14. The script above is byte-identical to `evidence/pomar/POMAR-SOW-04/runbook-t-v3.1/opT-v3.1.sh`.
