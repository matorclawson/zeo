#!/bin/bash
# pomar-host-setup-v1.sh (2026-09-23): turn this MacBook Pro into Pomar's development host (R-32d, charter rev 2 §4).
#
# Run it as the operator's ADMIN account (riverar), from the unpacked kit directory:
#   bash pomar-host-setup-v1.sh check            read-only; changes nothing, needs no sudo
#   bash pomar-host-setup-v1.sh apply [options]  makes the changes below, each with a readback
# Options for apply:
#   --managed-ok            continue even though the Mac is enrolled in MDM (only if YOU run that MDM)
#   --authorize-key FILE    also authorize one PUBLIC key for rodbot and for this admin account
#   --seat NAME             the GitHub seat the stream uses (default: matorclawson)
#
# What apply does:
#   1. runs mbp-prep-v1.sh apply: no sleep on AC or with the lid closed, SSH on, automatic macOS
#      upgrades off. It does not rename the host;
#   2. creates `rodbot` as a STANDARD user. It asks you for rodbot's password and gives it no FileVault token;
#   3. lets rodbot log in over SSH, and tries to turn on Screen Sharing;
#   4. installs the kit into /Users/rodbot/zeo (launcher, settings, charter and design docs, the
#      rodbot setup script and the first message), owned by rodbot;
#   5. installs the GitHub CLI with Homebrew, if brew exists and gh is missing.
#
# What it never does: read or print a private key, change FileVault, delete anything, reboot.
# Exit: 0 all OK; 1 a step FAILED (the other steps still ran); 2 stopped by a precondition; 64 usage.
set -u

KIT="$(cd "$(dirname "$0")" && pwd)"
MODE="${1:-check}"; [ $# -gt 0 ] && shift
MANAGED_OK=0; KEYFILE=""; SEAT="matorclawson"
while [ $# -gt 0 ]; do
  case "$1" in
    --managed-ok) MANAGED_OK=1; shift ;;
    --authorize-key) KEYFILE="${2:-}"; shift 2 ;;
    --seat) SEAT="${2:-}"; shift 2 ;;
    *) echo "unknown argument: $1" >&2; exit 64 ;;
  esac
done
case "$MODE" in check|apply) ;; *) echo "usage: $0 check | apply [--managed-ok] [--authorize-key FILE] [--seat NAME]" >&2; exit 64 ;; esac
case "$SEAT" in ""|*[!A-Za-z0-9._-]*) echo "--seat: letters, digits, dot, dash, underscore" >&2; exit 64 ;; esac
[ "$(uname -s)" = Darwin ] || { echo "macOS only" >&2; exit 64; }
[ "$(id -u)" -ne 0 ] || { echo "run as your admin user, not root (the script uses sudo itself)" >&2; exit 64; }

STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p /Users/Shared/zeo-prep 2>/dev/null
LOG="/Users/Shared/zeo-prep/pomar-host-setup-$MODE-$STAMP.log"
exec > >(tee -a "$LOG") 2>&1
echo "pomar-host-setup-v1 $MODE $STAMP user=$(id -un) kit=$KIT log=$LOG"

FAILS=0
step() { echo; echo "=== $* ==="; }
ok()   { echo "OK   $*"; }
bad()  { echo "FAIL $*"; FAILS=$((FAILS+1)); }
note() { echo "NOTE $*"; }
stop() { echo "STOP $*"; echo "RESULT $MODE STOPPED (log $LOG)"; exit 2; }

# ---------- checks (both modes) ----------
step "kit integrity"
if (cd "$KIT" && shasum -a 256 -c SHA256SUMS >/dev/null 2>&1); then ok "SHA256SUMS verified"; else bad "SHA256SUMS does not verify; re-copy the kit"; fi

step "macOS and hardware"
VER="$(sw_vers -productVersion)"; MAJ="${VER%%.*}"
echo "    macOS $VER ($(sw_vers -buildVersion)), $(uname -m), $(sysctl -n hw.memsize | awk '{printf "%.0f GB", $1/1073741824}'), host $(scutil --get LocalHostName 2>/dev/null)"
[ "$(uname -m)" = arm64 ] && ok "Apple silicon" || bad "not Apple silicon"
if [ "$MAJ" -ge 26 ] 2>/dev/null; then ok "macOS $MAJ (Containerization needs 26 or later)"; else bad "macOS $VER: upgrade to 26 before Pomar work"; fi

step "management (MDM)"
ENR="$(profiles status -type enrollment 2>&1)"; echo "$ENR" | sed 's/^/    /'
MANAGED=0
echo "$ENR" | grep -qi 'MDM enrollment: Yes' && MANAGED=1
echo "$ENR" | grep -qi 'Enrolled via DEP: Yes' && MANAGED=1
if [ "$MANAGED" -eq 1 ]; then note "this Mac is MDM-managed: an organisation can push updates, restarts and policies to it"; else ok "not MDM-enrolled"; fi

step "FileVault and remote access"
fdesetup status | sed 's/^/    /'
nc -z -G 2 127.0.0.1 22   >/dev/null 2>&1 && ok "SSH listening"          || note "SSH not listening"
nc -z -G 2 127.0.0.1 5900 >/dev/null 2>&1 && ok "Screen Sharing listening" || note "Screen Sharing not listening"
TS=""; for t in /Applications/Tailscale.app/Contents/MacOS/Tailscale /opt/homebrew/bin/tailscale /usr/local/bin/tailscale; do [ -x "$t" ] && TS="$t" && break; done
if [ -n "$TS" ]; then echo "    tailscale: $TS"; "$TS" ip -4 2>/dev/null | sed 's/^/    tailscale ip: /'; else note "no tailscale CLI found"; fi
note "FileVault unlock after a reboot happens BEFORE Tailscale starts: it needs SSH on the local network, or someone at the machine"

step "accounts"
if id rodbot >/dev/null 2>&1; then
  dseditgroup -o checkmember -m rodbot admin >/dev/null 2>&1 && bad "rodbot exists but is an ADMIN; make it Standard" || ok "rodbot exists, standard"
else echo "    rodbot: not yet created"; fi

step "tools on this Mac"
BREW=""; for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && BREW="$b" && break; done
for t in git gh tmux go swift xcodebuild container claude docker colima; do
  p="$(PATH="$PATH:/opt/homebrew/bin:/usr/local/bin" command -v "$t" 2>/dev/null)"; echo "    $t: ${p:-absent}"
done
echo "    brew: ${BREW:-absent}"
xcode-select -p >/dev/null 2>&1 && ok "command line tools: $(xcode-select -p)" || note "command line tools absent (git needs them)"

if [ "$MODE" = check ]; then
  step "power, SSH, updates, keys (mbp-prep-v1 check)"
  bash "$KIT/mbp-prep-v1.sh" check >/dev/null 2>&1 && ok "mbp-prep-v1 check ran (its log is in /Users/Shared/zeo-prep/)" || note "mbp-prep-v1 check reported issues (see its log in /Users/Shared/zeo-prep/)"
  echo; [ "$FAILS" -eq 0 ] && { echo "RESULT check OK (log $LOG)"; exit 0; } || { echo "RESULT check FAILED steps=$FAILS (log $LOG)"; exit 1; }
fi

# ---------- apply ----------
[ "$FAILS" -eq 0 ] || stop "fix the FAIL lines above first; nothing was changed"
[ "$MANAGED" -eq 0 ] || [ "$MANAGED_OK" -eq 1 ] || stop "this Mac is MDM-managed. If it belongs to an employer, don't turn it into an agent host. If the MDM is yours, rerun with --managed-ok. Nothing was changed"

step "sudo"
sudo -v || stop "sudo refused; nothing was changed"

step "1. power, SSH, update policy (mbp-prep-v1 apply)"
bash "$KIT/mbp-prep-v1.sh" apply && ok "mbp-prep-v1 apply" || bad "mbp-prep-v1 apply reported a failure (its log is in /Users/Shared/zeo-prep/)"

step "2. the rodbot account"
if id rodbot >/dev/null 2>&1; then ok "rodbot already exists"
else
  echo "    Choose a password for rodbot (you'll use it for SSH and Screen Sharing)."
  if sudo sysadminctl -addUser rodbot -fullName "zeo agent (rodbot)" -shell /bin/zsh -password -; then ok "rodbot created"
  else bad "sysadminctl could not create rodbot; create it in System Settings > Users & Groups as a Standard user, then rerun"; fi
fi
if id rodbot >/dev/null 2>&1; then
  sudo createhomedir -c -u rodbot >/dev/null 2>&1
  [ -d /Users/rodbot ] && ok "home /Users/rodbot" || bad "no home directory for rodbot"
  dseditgroup -o checkmember -m rodbot admin >/dev/null 2>&1 && bad "rodbot is an admin; make it Standard" || ok "rodbot is standard"
fi

step "3. remote access for rodbot"
if dscl . -read /Groups/com.apple.access_ssh >/dev/null 2>&1; then
  sudo dseditgroup -o edit -a rodbot -t user com.apple.access_ssh && ok "rodbot added to the SSH access list" || bad "could not add rodbot to com.apple.access_ssh"
else ok "SSH is open to all local users (no access list)"; fi
if nc -z -G 2 127.0.0.1 5900 >/dev/null 2>&1; then ok "Screen Sharing already on"
else
  sudo launchctl enable system/com.apple.screensharing >/dev/null 2>&1
  sudo launchctl bootstrap system /System/Library/LaunchDaemons/com.apple.screensharing.plist >/dev/null 2>&1
  sleep 2
  nc -z -G 2 127.0.0.1 5900 >/dev/null 2>&1 && ok "Screen Sharing on" || note "Screen Sharing could not be turned on remotely; turn it on at the machine: System Settings > General > Sharing > Screen Sharing"
fi

if [ -n "$KEYFILE" ]; then
  step "optional: authorize one public key"
  bash "$KIT/mbp-prep-v1.sh" apply --authorize-key "$KEYFILE" --for rodbot >/dev/null && ok "key authorized for rodbot" || bad "authorizing the key for rodbot failed (see /Users/Shared/zeo-prep/)"
  bash "$KIT/mbp-prep-v1.sh" apply --authorize-key "$KEYFILE" --for "$(id -un)" >/dev/null && ok "key authorized for $(id -un)" || bad "authorizing the key for $(id -un) failed"
fi

step "4. the kit, installed for rodbot"
if id rodbot >/dev/null 2>&1; then
  R=/Users/rodbot/zeo
  sudo mkdir -p "$R/bin" "$R/code" "$R/tmp/pomar/inbox" "$R/pomar-data" "$R/setup"
  sudo install -m 755 "$KIT/zclaude-mbp-v1.sh" "$R/bin/zclaude"
  sudo install -m 755 "$KIT/pomar-rodbot-setup-v1.sh" "$R/bin/pomar-rodbot-setup-v1.sh"
  sudo install -m 644 "$KIT/pomar-settings.local.json" "$R/setup/pomar-settings.local.json"
  for f in POMAR-SOW-01-prototype-charter-rev2-2026-09-23.md RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md \
           ZEO-mac-host-design-review-r3-candidate-design-2026-09-22.md ZEO-mac-host-design-review-r3-addendum-effect-ledger-keying-2026-09-22.md \
           pomar-first-message-v1.md; do
    sudo install -m 644 "$KIT/$f" "$R/tmp/pomar/inbox/$f"
  done
  echo "$SEAT" | sudo tee "$R/setup/seat" >/dev/null
  sudo chown -R rodbot:staff "$R" && sudo chmod 700 "$R" "$R/pomar-data" && ok "installed under $R, owned by rodbot"
  sudo sh -c "cd '$R/tmp/pomar/inbox' && shasum -a 256 *" | sed 's/^/    /'
else bad "rodbot missing; kit not installed"; fi

step "5. GitHub CLI"
if PATH="$PATH:/opt/homebrew/bin:/usr/local/bin" command -v gh >/dev/null 2>&1; then ok "gh present: $(PATH="$PATH:/opt/homebrew/bin:/usr/local/bin" command -v gh)"
elif [ -n "$BREW" ]; then "$BREW" install gh && ok "gh installed with Homebrew" || bad "brew install gh failed"
else note "gh is missing and there is no Homebrew: install gh from https://cli.github.com (the .pkg) and rerun"; fi

echo
echo "NEXT, from your iMac:  ssh rodbot@<this Mac's address>   then:   bash ~/zeo/bin/pomar-rodbot-setup-v1.sh"
[ "$FAILS" -eq 0 ] && { echo "RESULT apply OK (log $LOG)"; exit 0; } || { echo "RESULT apply FAILED steps=$FAILS (log $LOG)"; exit 1; }
