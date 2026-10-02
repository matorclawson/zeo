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
