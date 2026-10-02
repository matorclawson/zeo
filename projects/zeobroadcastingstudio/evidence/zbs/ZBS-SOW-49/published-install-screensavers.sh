#!/bin/zsh
# Installs the studio screensavers on the Mac that shows them (the MacBook in the set). Run on that Mac:
#   curl -fsSL https://<studio-mac>.<tailnet>.ts.net:<port>/downloads/install-screensavers.sh | zsh
#   curl -fsSL https://<studio-mac>.<tailnet>.ts.net:<port>/downloads/install-screensavers.sh | zsh -s logs   (diagnostics)
#   … | zsh -s wallpaper [rasa|profrod]   the matching desktop wallpapers: kept in ~/Pictures/Studio Wallpapers (nothing here
#                                          ever deletes that folder) and set on every desktop
# It reads latest.json, downloads exactly that build (its name carries the build stamp), checks its sha256, refuses
# anything not notarized or not the native version, stops every screensaver host process (so no older saver stays loaded
# in memory), replaces our savers, confirms the installed build, and opens Screen Saver settings. No SSH, no keys.
set -euo pipefail
BASE="${ZBS_DOWNLOADS:-https://mac-mini.tail29b7b0.ts.net:4397/downloads}"
say() { print -P "%F{cyan}==>%f $*"; }
fail() { print -P "%F{red}✗ $*%f"; exit 1; }
DEST=~/Library/"Screen Savers"
SYSTEM="/Library/Screen Savers"
ours() { [[ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$1/Contents/Info.plist" 2>/dev/null)" == ai.zeroemployee.studio.saver.* ]]; }
stamp() { /usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$1/Contents/Info.plist" 2>/dev/null || print "?"; }

if [[ "${1:-}" == logs ]]; then
  say "Installed for this user ($DEST):"
  for s in "$DEST"/*.saver(N); do ours "$s" && print "   $(basename "$s"): build $(stamp "$s")"; done
  say "Installed for all users ($SYSTEM):"
  found=0; for s in "$SYSTEM"/*.saver(N); do ours "$s" && { print "   $(basename "$s"): build $(stamp "$s")  <- an older copy here takes over; the install removes it"; found=1; }; done; (( found )) || print "   none of ours"

  say "Screen saver processes:"; pgrep -fl -i 'screensaver|wallpaper' | sed 's/^/   /' || print "   none"
  say "What the studio screensaver logged in the last 20 minutes:"
  /usr/bin/log show --last 20m --style compact --predicate 'subsystem == "ai.zeroemployee.studio.saver"' 2>&1 | tail -30 \
    || print "   (reading the system log needs an administrator account on this Mac)"
  say "What the screensaver host logged about loading screensavers in the last 20 minutes:"
  /usr/bin/log show --last 20m --style compact --predicate 'process == "legacyScreenSaver" AND (eventMessage CONTAINS[c] "saver" OR eventMessage CONTAINS[c] "bundle" OR eventMessage CONTAINS[c] "load" OR messageType == error OR messageType == fault)' 2>&1 | tail -30 || true
  print "   Also: System Settings > Screen Saver shows a small preview; its corner says the build and the scene."
  exit 0
fi

fetch() {   # downloads exactly the latest build into $T and checks it
say "Reading the latest build"
T=$(mktemp -d)
curl -fsSL "$BASE/latest.json" -o "$T/latest.json" || fail "could not reach $BASE (is the studio Mac on and on the tailnet?)"
FILE=$(plutil -extract file raw -o - "$T/latest.json"); BUILD=$(plutil -extract build raw -o - "$T/latest.json"); SHA=$(plutil -extract sha256 raw -o - "$T/latest.json")
print "   build $BUILD ($FILE)"

say "Downloading and checking it"
curl -fsSL "$BASE/$FILE" -o "$T/$FILE" || fail "could not download $FILE"
[[ "$(shasum -a 256 "$T/$FILE" | cut -d' ' -f1)" == "$SHA" ]] || fail "the download does not match build $BUILD (checksum differs); try again"
ditto -x -k "$T/$FILE" "$T"
for s in "$T"/studio-screensavers/*.saver; do
  spctl --assess --type install "$s" 2>/dev/null || fail "$(basename "$s") is not notarized by Apple: run make screensaver-release on the studio Mac"
  [[ -f "$s/Contents/Resources/scene-1.png" ]] || fail "$(basename "$s") is the old web version"
  [[ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$s/Contents/Info.plist")" == "$BUILD" ]] || fail "$(basename "$s") is not build $BUILD"
  print "   $(basename "$s"): build $BUILD, notarized, native"
done
}

if [[ "${1:-}" == wallpaper ]]; then
  SHOW="${2:-rasa}"; [[ "$SHOW" == rasa || "$SHOW" == profrod ]] || fail "wallpaper rasa or wallpaper profrod"
  fetch
  WP=~/Pictures/"Studio Wallpapers"
  say "Keeping the wallpapers in $WP"
  mkdir -p "$WP"; cp -R "$T"/studio-screensavers/rasa-photos "$T"/studio-screensavers/profrod-photos "$WP"/; rm -rf "$T"
  PIC="$WP/$SHOW-photos/$SHOW-1.png"
  say "Setting $(basename "$PIC") on every desktop (macOS may ask to let Terminal control System Events: click OK)"
  osascript -e "tell application \"System Events\" to tell every desktop to set picture to POSIX file \"$PIC\"" \
    || fail "macOS did not allow it: System Settings > Wallpaper > Add Folder… > $WP, then pick a picture"
  say "Done. More pictures (every scene of both shows) are in $WP; System Settings > Wallpaper > Add Folder… lists them."
  open "x-apple.systempreferences:com.apple.Wallpaper-Settings.extension" 2>/dev/null || true
  exit 0
fi

fetch

say "Stopping Settings and every screensaver host process (so nothing old stays loaded)"
killall "System Settings" 2>/dev/null || true
pkill -f legacyScreenSaver 2>/dev/null || true
pkill -f ScreenSaverEngine 2>/dev/null || true
pkill -x WallpaperAgent 2>/dev/null || true
sleep 1

say "Removing older copies installed for all users (asks for an administrator's password if there are any)"
old=(); for s in "$SYSTEM"/*.saver(N); do ours "$s" && old+=("$s"); done
if (( ${#old} )); then
  print "   found: ${old[*]:t}"
  sudo rm -rf "${old[@]}" || fail "could not remove the older copies in $SYSTEM: they need an administrator's password. Ask the admin of this Mac, or in Finder open $SYSTEM (Go > Go to Folder) and drag 'Rasa x Prof Rod.saver' and 'Prof Rod.saver' to the Trash, then run this line again."
  print "   removed"
else print "   none"; fi

say "Replacing the screensavers"
mkdir -p "$DEST"
for s in "$DEST"/*.saver(N); do
  [[ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$s/Contents/Info.plist" 2>/dev/null)" == ai.zeroemployee.studio.saver.* ]] && rm -rf "$s"
done
cp -R "$T"/studio-screensavers/*.saver "$DEST"/
rm -rf "$T"
for s in "$DEST"/"Rasa x Prof Rod.saver" "$DEST"/"Prof Rod.saver"; do
  [[ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$s/Contents/Info.plist")" == "$BUILD" ]] || fail "$(basename "$s") did not install as build $BUILD"
done
print "   installed build $BUILD"

say "Done. In the window that opens, pick 'Rasa x Prof Rod' (or 'Prof Rod') and click Preview."
print "   If it still goes dark, run the same line with ' -s logs' at the end and send what it prints."
open "x-apple.systempreferences:com.apple.ScreenSaver-Settings.extension" 2>/dev/null || open -b com.apple.systempreferences
