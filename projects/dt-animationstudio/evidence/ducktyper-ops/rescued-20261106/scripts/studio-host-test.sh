#!/bin/bash
# studio-host-test.sh -- disposable fake-HOME test of the Studio host installer. Run on ENG-UK as rodbot: ssh rodbot@100.125.183.112 bash -s < studio-host-test.sh
# sow: ducktyper-ops-SOW-1 / dt-animationstudio-SOW-01. Touches only /Users/rodbot/zeo/seat-gates/ducktyper-ops/studio-test (deleted at the end). No launchctl, no tailscale, no real home.
set -u
T=/Users/rodbot/zeo/seat-gates/ducktyper-ops/studio-test
WANT=04d3be27a7f7de86001429e99bf4e7ca510ec9fd2b8c3d2a2907b92d7738e387
[ "$(id -un)" = rodbot ] || { echo "RESULT: REFUSED not rodbot"; exit 2; }
L=$(sysctl -n vm.loadavg | tr -d '{}' | awk '{print $1}')
awk -v l="$L" 'BEGIN{exit !(l>=8)}' && { echo "RESULT: REFUSED load1 $L >= 8"; exit 3; }
rm -rf "$T"; mkdir -p "$T/home" || { echo "RESULT: REFUSED mkdir"; exit 2; }
cat > "$T/inst.sh" <<'INSTALLER_END'
#!/bin/bash
# studio-host-install.sh -- host prep for the dt-animationstudio Studio on ENG-UK (tailnet only, never Funnel).
# sow: ducktyper-ops-SOW-1 / dt-animationstudio-SOW-01
# Usage: studio-host-install.sh install | verify | undo
# Test: HOME=<fake home> STUDIO_TEST=1 studio-host-install.sh install   (no launchctl, no tailscale; fakes are only logged)
# Idempotent. Refuses on an unexpected existing state. Reads everything back. Undo removes only what install made.
set -u
umask 022
ROOT="${HOME}/zeo/studio-host"
MARK="${ROOT}/.studio-host-install-v1"
LABEL="ac.zeo.studio-host"
PLIST="${HOME}/Library/LaunchAgents/${LABEL}.plist"
SERVE_PORT=4410
REVIEW_PORT=4200
PUBLISH_PORT=4202
ORIGIN="https://eng-uk-0006.tail29b7b0.ts.net:${SERVE_PORT}"
TEST="${STUDIO_TEST:-0}"
TS=/Applications/Tailscale.app/Contents/MacOS/Tailscale
[ "$TEST" = 1 ] && TS="${TS_BIN:-$TS}"   # TS_BIN is honoured only in a test run
UIDN="$(id -u)"
die() { echo "REFUSE: $*" >&2; exit 2; }
say() { echo "studio-host: $*"; }
trap 'rc=$?; echo "RESULT: exit $rc"' EXIT   # one RESULT line on every exit
serve_has() { "$TS" serve status 2>&1 | grep -Eq ":${SERVE_PORT}([^0-9]|$)"; }

[ "$(id -un)" != root ] || die "do not run as root"
[ -n "${HOME:-}" ] && [ "$HOME" != / ] || die "bad HOME"
if [ "$TEST" != 1 ]; then
  [ "$HOME" = /Users/rodbot ] || die "real run needs HOME=/Users/rodbot (got $HOME); use STUDIO_TEST=1 with a fake HOME"
  [ "$(id -un)" = rodbot ] || die "real run must be user rodbot"
fi

render_plist() {
cat <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>Label</key><string>${LABEL}</string>
<key>WorkingDirectory</key><string>${ROOT}/app</string>
<key>ProgramArguments</key><array><string>/opt/homebrew/opt/node@24/bin/npm</string><string>exec</string><string>--workspace=@sa/studio-web</string><string>--</string><string>studio-web</string><string>--port=${REVIEW_PORT}</string></array>
<key>EnvironmentVariables</key><dict>
<key>STUDIO_WORK_ROOT</key><string>${ROOT}/work</string>
<key>STUDIO_PUBLISH_PORT</key><string>${PUBLISH_PORT}</string>
<key>STUDIO_REVIEW_ONLY</key><string>1</string>
<key>STUDIO_PUBLIC_ORIGIN</key><string>${ORIGIN}</string>
<key>PATH</key><string>/opt/homebrew/opt/node@24/bin:/usr/bin:/bin</string>
</dict>
<key>KeepAlive</key><true/><key>RunAtLoad</key><true/>
<key>StandardOutPath</key><string>${ROOT}/logs/out.log</string>
<key>StandardErrorPath</key><string>${ROOT}/logs/err.log</string>
</dict></plist>
P
}

render_backup() {
cat <<'B'
#!/bin/sh
# SQLite online backup of the Studio work store; keeps 14. Uses sqlite3 .backup, never cp of a live db.
R="$(cd "$(dirname "$0")/.." && pwd)"
D="$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$R/backup/$D" || exit 1
for f in "$R"/work/*.db "$R"/work/*.sqlite; do
  [ -f "$f" ] && /usr/bin/sqlite3 "$f" ".backup $R/backup/$D/$(basename "$f")"
done
[ -d "$R/work/revisions" ] && cp -R "$R/work/revisions" "$R/backup/$D/"
ls -1dt "$R"/backup/*/ | tail -n +15 | while read -r d; do rm -rf -- "$d"; done
B
}

sha() { shasum -a 256 | cut -d' ' -f1; }

verify() {
  local bad=0 d
  for d in app work artifacts logs backup bin; do [ -d "$ROOT/$d" ] || { say "MISSING dir $d"; bad=1; }; done
  [ -f "$MARK" ] || { say "MISSING marker"; bad=1; }
  [ "$(render_plist | sha)" = "$(sha < "$PLIST" 2>/dev/null)" ] || { say "PLIST differs or missing"; bad=1; }
  [ "$(render_backup | sha)" = "$(sha < "$ROOT/bin/backup.sh" 2>/dev/null)" ] || { say "backup.sh differs or missing"; bad=1; }
  [ -x "$ROOT/bin/backup.sh" ] || { say "backup.sh not executable"; bad=1; }
  [ "$(stat -f %Lp "$ROOT/work" 2>/dev/null)" = 700 ] || { say "work mode not 700"; bad=1; }
  /usr/bin/plutil -lint "$PLIST" >/dev/null 2>&1 || { say "plist fails plutil -lint"; bad=1; }
  if [ "$TEST" != 1 ]; then
    serve_has || { say "serve ${SERVE_PORT} not configured"; bad=1; }
    "$TS" serve status 2>&1 | grep -qi funnel && { say "FUNNEL appears in serve status"; bad=1; }
  fi
  [ $bad = 0 ] && say "verify OK" || say "verify FAILED"
  return $bad
}

do_install() {
  if [ -e "$ROOT" ]; then
    [ -f "$MARK" ] || die "$ROOT exists without our marker; not touching it"
    say "already installed; re-verifying only"; verify; exit $?
  fi
  [ ! -e "$PLIST" ] || die "$PLIST exists but $ROOT does not"
  if [ "$TEST" != 1 ]; then
    serve_has && die "serve port ${SERVE_PORT} already in use"
    lsof -nP -iTCP:${SERVE_PORT} -sTCP:LISTEN >/dev/null 2>&1 && die "port ${SERVE_PORT} listening"
    lsof -nP -iTCP:${REVIEW_PORT} -sTCP:LISTEN >/dev/null 2>&1 && die "port ${REVIEW_PORT} listening"
    lsof -nP -iTCP:${PUBLISH_PORT} -sTCP:LISTEN >/dev/null 2>&1 && die "port ${PUBLISH_PORT} listening"
  fi
  mkdir -p "${HOME}/zeo" "${HOME}/Library/LaunchAgents" || die mkdir
  mkdir "$ROOT" || die "mkdir root"
  date -u +%Y-%m-%dT%H:%M:%SZ > "$MARK"   # marker first, so undo works after a mid-install failure
  for d in app work artifacts logs backup bin; do mkdir "$ROOT/$d" || die "mkdir $d"; done
  chmod 700 "$ROOT/work"
  render_backup > "$ROOT/bin/backup.sh" && chmod 755 "$ROOT/bin/backup.sh"
  render_plist > "$PLIST"
  if [ "$TEST" = 1 ]; then
    say "TEST: would run: $TS serve --bg --https=${SERVE_PORT} http://127.0.0.1:${REVIEW_PORT}"
  else
    "$TS" serve --bg --https=${SERVE_PORT} "http://127.0.0.1:${REVIEW_PORT}" || { say "serve failed; run undo"; exit 3; }
  fi
  if [ -f "$ROOT/app/package.json" ] && [ "$TEST" != 1 ]; then
    launchctl bootstrap "gui/${UIDN}" "$PLIST" && say "agent loaded"
  else
    say "agent NOT loaded: app/ has no package.json yet (install of the pinned commit is a separate step)"
  fi
  verify
}

do_undo() {
  [ -f "$MARK" ] || die "no marker at $MARK; nothing of ours to undo"
  # data safety first: refuse before changing anything if user data exists
  for d in work artifacts backup; do
    if [ -n "$(ls -A "$ROOT/$d" 2>/dev/null)" ]; then die "$ROOT/$d is not empty; nothing changed (back up and remove by hand)"; fi
  done
  [ "$TEST" = 1 ] || { launchctl bootout "gui/${UIDN}/${LABEL}" 2>/dev/null || true; "$TS" serve --https=${SERVE_PORT} off 2>/dev/null || true; }
  rm -f -- "$PLIST"
  rm -rf -- "$ROOT/app" "$ROOT/logs" "$ROOT/bin"
  for d in work artifacts backup; do [ -d "$ROOT/$d" ] && { rmdir "$ROOT/$d" || die "$ROOT/$d not empty after check"; }; done   # idempotent on a second undo
  say "undo: files removed, marker kept until the read-back passes"
  local bad=0
  if [ "$TEST" != 1 ]; then
    serve_has && { say "read-back: serve still lists :${SERVE_PORT}"; bad=1; }
    launchctl print "gui/${UIDN}/${LABEL}" >/dev/null 2>&1 && { say "read-back: agent still loaded"; bad=1; }
  fi
  [ $bad = 0 ] || { say "undo read-back FAILED; marker kept so undo can be run again"; exit 4; }
  rm -f -- "$MARK"; rmdir "$ROOT" || die "root not empty after undo"
  [ ! -e "$ROOT" ] && [ ! -e "$PLIST" ] || { say "read-back: files remain"; exit 4; }
  say "undo complete; read-back OK"
}

case "${1:-}" in
  install) do_install ;;
  verify) verify ;;
  undo) do_undo ;;
  *) echo "usage: $0 install|verify|undo" >&2; exit 64 ;;
esac
INSTALLER_END
GOT=$(shasum -a 256 "$T/inst.sh" | cut -c1-64)
echo "installer sha256 $GOT"
[ "$GOT" = "$WANT" ] || { echo "RESULT: REFUSED installer sha mismatch (want $WANT)"; rm -rf "$T"; exit 2; }
WANTX="0 0 0 0 2"; GOTX=""
for m in install verify install undo undo; do
  echo "== $m"
  HOME="$T/home" STUDIO_TEST=1 nice -n 10 bash "$T/inst.sh" "$m" </dev/null
  rc=$?; echo "== $m exit $rc"; GOTX="$GOTX $rc"
done
echo "== tree left after the last undo"
find "$T/home" | head -20
cd /
rm -rf "$T"
if [ "${GOTX# }" = "$WANTX" ]; then echo "RESULT: TEST PASS (exits $WANTX)"; else echo "RESULT: TEST FAIL (exits${GOTX}; want $WANTX)"; fi
