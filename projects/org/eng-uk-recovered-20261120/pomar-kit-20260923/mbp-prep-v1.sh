#!/bin/bash
# mbp-prep-v1.sh (2026-09-23): prepare the MacBook Pro as Pomar's dedicated host.
#   Authority: R-32d. Host operations follow design review r3 section 1.9.
#
# Run it in Terminal on the MacBook Pro, from the operator's ADMIN account.
#
# Modes:
#   ./mbp-prep-v1.sh check
#       Read-only inventory. Changes nothing, needs no sudo.
#   ./mbp-prep-v1.sh apply [--hostname NAME] [--authorize-key PUBKEY_FILE --for USER]
#       Makes these changes, each followed by a readback:
#         - power: never sleep on AC or with the lid closed; wake on network; restart after a power failure;
#         - Remote Login (SSH) on;
#         - automatic macOS upgrades off (security data updates stay on);
#         - optional: the host names;
#         - optional: one PUBLIC key appended to USER's authorized_keys.
#
# What it never does:
#   - read or print a private key;
#   - create users or change FileVault;
#   - change the sshd configuration or the firewall;
#   - delete anything.
#
# Exit codes: 0 all steps OK; 1 at least one step FAILED (the others still ran); 64 usage error.
set -u

MODE="${1:-check}"; [ $# -gt 0 ] && shift
NEWHOST=""; KEYFILE=""; KEYUSER=""
while [ $# -gt 0 ]; do
  case "$1" in
    --hostname) NEWHOST="${2:-}"; shift 2 ;;
    --authorize-key) KEYFILE="${2:-}"; shift 2 ;;
    --for) KEYUSER="${2:-}"; shift 2 ;;
    *) echo "unknown argument: $1" >&2; exit 64 ;;
  esac
done
case "$MODE" in check|apply) ;; *) echo "usage: $0 check | apply [--hostname NAME] [--authorize-key FILE --for USER]" >&2; exit 64 ;; esac
if [ -n "$KEYFILE" ] && [ -z "$KEYUSER" ]; then echo "--authorize-key needs --for USER" >&2; exit 64; fi
if [ -n "$NEWHOST" ]; then
  case "$NEWHOST" in *[!A-Za-z0-9-]*|"") echo "--hostname: letters, digits and dashes only" >&2; exit 64 ;; esac
fi
if [ "$(uname -s)" != "Darwin" ]; then echo "this script is for macOS" >&2; exit 64; fi

STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
LOGDIR="/Users/Shared/zeo-prep"
mkdir -p "$LOGDIR" 2>/dev/null || LOGDIR="$HOME"
LOG="$LOGDIR/mbp-prep-$MODE-$STAMP.log"
exec > >(tee -a "$LOG") 2>&1
echo "mbp-prep-v1 $MODE $STAMP log=$LOG user=$(id -un)"

FAILS=0
step() { echo; echo "=== $* ==="; }
ok()   { echo "OK   $*"; }
bad()  { echo "FAIL $*"; FAILS=$((FAILS+1)); }
show() { echo "\$ $*"; "$@" 2>&1 | sed 's/^/    /'; }

inventory() {
  step "host"
  show date -u
  show sw_vers
  show uname -m
  show sysctl -n machdep.cpu.brand_string hw.memsize hw.ncpu
  for k in ComputerName LocalHostName HostName; do echo "    $k: $(scutil --get "$k" 2>/dev/null || echo '(not set)')"; done

  step "accounts"
  echo "    local users (uid >= 500):"
  dscl . list /Users UniqueID 2>/dev/null | awk '$2>=500 {print "      " $1 " uid=" $2}'
  echo "    admin group: $(dscl . -read /Groups/admin GroupMembership 2>/dev/null | cut -d: -f2)"
  if id rodbot >/dev/null 2>&1; then
    if dseditgroup -o checkmember -m rodbot admin >/dev/null 2>&1; then echo "    rodbot: exists, ADMIN (expected: standard)"; else echo "    rodbot: exists, standard"; fi
  else echo "    rodbot: MISSING (create it in System Settings > Users & Groups, as a Standard user)"; fi

  step "FileVault and security"
  show fdesetup status
  show /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate

  step "power"
  show pmset -g custom

  step "SSH / Remote Login"
  if nc -z -G 2 127.0.0.1 22 >/dev/null 2>&1; then echo "    port 22: listening"; else echo "    port 22: not listening (Remote Login off)"; fi
  if [ -d /etc/ssh/sshd_config.d ]; then show ls -l /etc/ssh/sshd_config.d; fi

  step "network"
  show networksetup -listallhardwareports
  dev="$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')"
  echo "    default route interface: ${dev:-none}  address: $( [ -n "$dev" ] && ipconfig getifaddr "$dev" 2>/dev/null)"

  step "software update policy"
  show defaults read /Library/Preferences/com.apple.SoftwareUpdate

  step "this account's SSH material (fingerprints and names only)"
  if [ -d "$HOME/.ssh" ]; then
    for f in "$HOME"/.ssh/*.pub; do [ -e "$f" ] && echo "    pub: $(ssh-keygen -lf "$f" 2>&1)  [$f]"; done
    [ -f "$HOME/.ssh/authorized_keys" ] && { echo "    authorized_keys:"; ssh-keygen -lf "$HOME/.ssh/authorized_keys" 2>&1 | sed 's/^/      /'; }
    echo "    other files in ~/.ssh (names only):"
    for f in "$HOME"/.ssh/*; do case "$f" in *.pub|*/authorized_keys) ;; *) [ -e "$f" ] && echo "      $(basename "$f")" ;; esac; done
  else echo "    no ~/.ssh"; fi

  step "disk"
  show df -h /System/Volumes/Data

  step "tools and other virtualization already here"
  for t in git gh go swift xcodebuild container claude docker colima limactl tmux; do
    p="$(command -v "$t" 2>/dev/null)"; echo "    $t: ${p:-absent}"
  done
  ls /Applications 2>/dev/null | grep -i -E 'docker|orbstack|utm|parallels|vmware|virtualbox' | sed 's/^/    app: /'
}

apply_changes() {
  step "sudo"
  sudo -v || { bad "sudo refused; nothing applied"; return; }

  step "power: never sleep on AC or with the lid closed; wake on network; restart after power loss"
  sudo pmset -c sleep 0 disksleep 0 displaysleep 15 powernap 0 womp 1 tcpkeepalive 1 && ok "pmset -c" || bad "pmset -c"
  sudo pmset -a disablesleep 1 && ok "pmset disablesleep 1 (keep it plugged in; it will not sleep with the lid closed)" || bad "pmset disablesleep"
  sudo pmset -a autorestart 1 >/dev/null 2>&1 && ok "pmset autorestart 1" || echo "NOTE autorestart not supported on this model (not a failure)"
  show pmset -g custom
  if pmset -g | grep -Eq '^ *sleep +0' ; then ok "readback: system sleep 0"; else bad "readback: system sleep is not 0"; fi

  step "Remote Login (SSH)"
  if sudo systemsetup -setremotelogin on >/dev/null 2>&1; then ok "systemsetup -setremotelogin on"; else
    echo "NOTE systemsetup was refused (Terminal usually needs Full Disk Access for it)."
    echo "     Turn it on by hand: System Settings > General > Sharing > Remote Login."
  fi
  sleep 2
  if nc -z -G 2 127.0.0.1 22 >/dev/null 2>&1; then ok "readback: port 22 listening"; else bad "readback: port 22 not listening"; fi

  step "software updates: no automatic macOS upgrades; security data updates stay on"
  P=/Library/Preferences/com.apple.SoftwareUpdate
  sudo defaults write "$P" AutomaticallyInstallMacOSUpdates -bool false &&
  sudo defaults write "$P" CriticalUpdateInstall -bool true &&
  sudo defaults write "$P" ConfigDataInstall -bool true && ok "defaults written" || bad "defaults write"
  v="$(defaults read "$P" AutomaticallyInstallMacOSUpdates 2>/dev/null)"
  [ "$v" = "0" ] && ok "readback: AutomaticallyInstallMacOSUpdates=0" || bad "readback: AutomaticallyInstallMacOSUpdates=$v"

  if [ -n "$NEWHOST" ]; then
    step "host names -> $NEWHOST"
    sudo scutil --set ComputerName "$NEWHOST" && sudo scutil --set LocalHostName "$NEWHOST" && sudo scutil --set HostName "$NEWHOST" && ok "scutil set" || bad "scutil set"
    [ "$(scutil --get LocalHostName 2>/dev/null)" = "$NEWHOST" ] && ok "readback: reachable as $NEWHOST.local" || bad "readback: LocalHostName"
  fi

  if [ -n "$KEYFILE" ]; then
    step "authorize one public key for $KEYUSER"
    if [ ! -f "$KEYFILE" ]; then bad "no such file: $KEYFILE"
    elif grep -q 'PRIVATE KEY' "$KEYFILE"; then bad "$KEYFILE is a PRIVATE key; refusing and not printing it"
    elif [ "$(grep -c . "$KEYFILE")" -ne 1 ] || ! FP="$(ssh-keygen -lf "$KEYFILE" 2>/dev/null)"; then bad "$KEYFILE is not exactly one public key"
    elif ! id "$KEYUSER" >/dev/null 2>&1; then bad "no such user: $KEYUSER"
    else
      H="$(dscl . -read "/Users/$KEYUSER" NFSHomeDirectory | awk '{print $2}')"
      G="$(id -gn "$KEYUSER")"
      AK="$H/.ssh/authorized_keys"
      sudo mkdir -p "$H/.ssh" && sudo touch "$AK"
      FPONLY="$(echo "$FP" | awk '{print $2}')"
      if sudo ssh-keygen -lf "$AK" 2>/dev/null | awk '{print $2}' | grep -qx "$FPONLY"; then ok "already authorized: $FP"
      else
        # make sure the existing file ends in a newline, so the new key never joins the last line
        if sudo test -s "$AK" && [ "$(sudo tail -c1 "$AK" | od -An -c | tr -d ' ')" != '\n' ]; then echo | sudo tee -a "$AK" >/dev/null; fi
        awk 'NF' "$KEYFILE" | sudo tee -a "$AK" >/dev/null && ok "appended: $FP" || bad "append failed"
      fi
      sudo chown -R "$KEYUSER:$G" "$H/.ssh" && sudo chmod 700 "$H/.ssh" && sudo chmod 600 "$AK" && ok "owner and modes" || bad "owner and modes"
      echo "    authorized_keys for $KEYUSER now:"; sudo ssh-keygen -lf "$AK" 2>&1 | sed 's/^/      /'
    fi
  fi
}

inventory
if [ "$MODE" = apply ]; then apply_changes; step "inventory after apply"; inventory; fi

echo
if [ "$FAILS" -eq 0 ]; then echo "RESULT $MODE OK (log $LOG)"; exit 0; else echo "RESULT $MODE FAILED steps=$FAILS (log $LOG)"; exit 1; fi
