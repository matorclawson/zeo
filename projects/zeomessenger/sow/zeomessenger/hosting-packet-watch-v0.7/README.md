# The independent alarm for the Messenger (watch packet v0.7, DRAFT for the council)

**For:** the operator (one paste on each of two Macs); the Architect for the alert channel. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 section 9b (coordinates ZEO-RT-SOW-707).
**Status: DRAFT for the council.**

## What changed since v0.6 (the council's verdict zc-zmsg-v07-2c4f-v1: one mechanical P2, the same in every packet; the erratum itself CLOSED)

- **The pin check no longer fails open if its own pipe is damaged.** Every block checked its script with `echo "<sha>  $d/NAME" | shasum -a 256 -c -`: if the operator's copy ever deleted that one `|`, the line became an `echo` that always succeeds and the rebuilt script ran UNVERIFIED (several run as root). The check is now **pipe-free and compares exact bytes**: `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]`, so ANY change to the line or to the file refuses. `tests/paste-test.sh` now asserts the check line has no pipe, runs each block under bash, zsh and an INTERACTIVE zsh, and carries its own mutations (a deleted `=` in the check line, a changed digit in a pinned sha256, a damaged marker, a deleted `&&` between two checks, an injected `||`): every one must be refused. It is pure shell and awk now (no python). If the Architect rules that a single `|` is also stripped, the pipes inside the scripts need a marker too; they already fail closed (the rebuilt hash would differ), and the council asked him.
- Code-side P3s from the same verdict, in the release branch (75186aa): the pin file is type-checked before it is read (a FIFO exits 6 instead of hanging every remote-mode call; a link is not followed); the runner clears its scratch variable after the signer removed the folder, so its exit trap never runs `rm -rf` inside a tree the signer owns.

## What changed since v0.5 (the council's ERRATUM to zc-zmsg-v05-1996-v1: the operator's copy strips "||")

- **No "||" in anything you paste.** Your copy deletes "||" (the Architect's rule of 2026-10-16), which silently changes what a script does. Every script is now pasted with its "||" written as the marker `@OR@`, and the block rebuilds the real file with `sed "s/@OR@/$(printf '\174\174')/g"` (the bar is octal 174, so the block itself has no "||") BEFORE the sha256 check; the pin is on the REAL bytes, so a damaged marker or a stripped bar is refused with "does not match its pinned sha256; nothing was run". The scripts themselves are unchanged. `tests/paste-test.sh` asserts, for every fenced block of this README: zero "||", pure ASCII, no carriage return; an A/A test (the copy filter changes nothing, byte for byte); every block rebuilds and passes its own hash under bash AND zsh; and teeth (stripping "||" from the real scripts changes their sha256). Mutations: an injected "||" and a damaged marker both fail it.

## What changed since v0.4 (the council's verdict zc-zmsg-v04-cde7-v1)

- **The paste under the operator's zsh (P2; v0.3 and v0.4 had it).** The run line carried `# on matormini instead: ...`; in macOS Terminal's zsh (interactive, comments off) those words became arguments and WT1 failed with usage. There are now **two blocks, one per Mac, with no comment on any command line**.
- **`zmsg-alert` as root never falls back to `/tmp`** (world-writable, no hardlink protection on macOS: a planted file would be written as root); root falls back to `~/.local/state/zeo/zmsg-alerts.log` under root's own HOME. Tested.

## What changed since v0.3 (the Architect's AGREE to the alert route, ans_dfb8806bb8654523, and the council's P3)

- **`zmsg-alert`, the alert program (WT1 installs it and sets `ALERT_CMD` to it).** (a) EVERY alert is appended to a local file first (`/var/log/zmsg-alerts.log` as root, else `~/.local/state/zeo/zmsg-alerts.log`; if that cannot be written it falls back to `$TMPDIR/zmsg-alerts.UID.log`; only if both fail does it exit 1): the one that must never fail, and the only one that works when the messenger itself is down, which is the alert that matters most. The text is cut to 500 bytes and every control character becomes a space, so one alert is exactly one line and no text can forge another. (b) On a Mac, not as root, a notification (the text goes through the environment, never into the script). **(c) the p0 to the Architect through a registered service sender and (d) the zeoapp line are NOT built:** (c) needs a registered service sender and a rule for a p0 (the service-sender rules forbid one for any service sender), (d) needs zeoapp to say what it reads. Both are asked of the Architect.
- **Root alert command check:** `safe_for_root` now resolves the directory part's links first (`/tmp`, `/etc`, `/var` are root-owned links on macOS: their TARGETS are what must be root-only).
- **A `vault` check** exists (the weekly send to ENG-UK, `VAULT_STATE` newer than 9 days); BK5b of the backup packet adds it to `CHECKS`.

## What changed since v0.2 (the council's verdict, one P2 and the P3s)

- **P2 closed:** WT1 compared the host name case-sensitively and refused the real matormini (`Mac-mini`); now case-insensitive.
- **P3 closed:** an alert whose delivery FAILED is no longer marked as sent (it is retried on the next failing run, and a failed recovery alert is retried too); `https` without a PIN is a configuration error (a self-signed certificate can only be checked by its pin); running as root, the alert command must be a root-owned file in a path nobody else can write; a missing `SERVER-STATUS` is said in the log; the installer requires the PIN.
- **ENG-UK has no role here yet** (the README of v0.2 said each host alerts for itself; only the iMac and matormini have installers).

## What it is

`zmsg-watch` is a small READ-ONLY script that launchd runs every 60 seconds on a Mac. It does not use `zmsg` (the alarm must not depend on the thing it watches) and it holds no secret. Checks, chosen per host:

| Check | Where | Fails when |
|---|---|---|
| `health` | any host | `GET <server>/v1/health` (over the pinned TLS when a PIN is given) is not HTTP 200 with a body, or cannot connect |
| `runner` | matormini | the CD runner is on **HOLD**, or its last result was a FAILED / REFUSED |
| `backup` | matormini | the backup pull state is not OK, or the last good pull is older than 36 hours, or the SERVER's own last backup status (saved by the puller) says FAILED or is older than 30 hours |

**It alerts on the 3rd consecutive failure of a check** (a failure more than 5 minutes after the previous one starts the count again, so one dropped packet is never an alert), **once**, and **once more on recovery**. No reminders; a log line is written every run (`watch.log` in its state folder). Each host alerts for itself; no host depends on another.

**The alert** is the program named by `ALERT_CMD` in the config (an absolute path; it receives the text as `$1` and in `$ZMSG_ALERT_TEXT`; it is never run through a shell and the text is never put into a command line). With no `ALERT_CMD`, a Mac shows a local macOS notification (no network). That reaches the operator **only on the iMac**.

## OPEN: the channel for matormini and ENG-UK (the operator's choice, through the Architect)

Matormini and ENG-UK have no screen the operator watches. The SOW needs a route to the operator that does not depend on the VPS or on the tailnet host it runs on (a push service of his choice, or a mail route that does not go through this VPS). **I will not invent one and no credential goes anywhere but his Keychain or a named root-only file.** Until the Architect gives the channel, matormini's alerts reach only its log; WT1 prints that sentence on the screen. When he names it, a tiny root-owned program at an absolute path is installed and `ALERT_CMD=` set in `/usr/local/etc/zmsg-watch.conf`; WT1 keeps that line on re-run.

## WT1. Install and start (one paste per Mac)

**iMac (as yourself, no `sudo`):** `sh wt1-watch-install.sh imac SERVER_URL PIN`. **Matormini (`sudo`):** `sudo sh wt1-watch-install.sh matormini SERVER_URL PIN`. `SERVER_URL` is `https://TAILNET_NAME:7743`; `PIN` is the value CD2 printed (`sha256//...`). The script puts `zmsg-watch` (hash-checked) where only the owner can change it, writes a strict config, installs the launchd job (a LaunchAgent on the iMac, a LaunchDaemon on matormini) and starts it, runs the watch once and prints the result.


**On the iMac** (as yourself, no sudo):

```
d=$(mktemp -d)
cat > "$d/wt1-watch-install.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step WT1. Installs the independent alarm zmsg-watch on ONE Mac and starts it.
#   iMac (as yourself, no sudo):   sh wt1-watch-install.sh imac SERVER_URL PIN
#   matormini (as root, sudo):     sudo sh wt1-watch-install.sh matormini SERVER_URL PIN
# SERVER_URL looks like https://TAILNET_NAME:7743. PIN (sha256//...) is the TLS pin CD2 printed and is REQUIRED (the certificate is self-signed).
# What it does: puts zmsg-watch (hash-checked, embedded below) where only the owner can change it, writes a strict config, installs a launchd
# job that runs it every 60 seconds, and starts it. The watch is READ-ONLY and does not use zmsg. On the iMac the alert is a local macOS
# notification. On matormini the checks are health, runner and backup; THE OPERATOR MUST NAME THE ALERT CHANNEL (a push service or a mail
# route that does not go through the VPS) and the Architect then sets ALERT_CMD in the config; until then alerts reach only the log
# (the script says so). Safe to run twice.
STEP="wt1"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(uname -s)" != Darwin ]; then fail "this runs on a Mac"; fi
if [ "$#" -ne 3 ]; then fail "usage: sh wt1-watch-install.sh imac|matormini SERVER_URL PIN"; fi
role="$1"; url="$2"; pin="${3:-}"
case "$url" in https://*) ;; *) fail "SERVER_URL must start with https://";; esac
case "$url" in *[!A-Za-z0-9_./:-]*) fail "SERVER_URL has a character that is not allowed";; esac
case "$url" in */) fail "SERVER_URL must not end with a slash";; esac
[ -n "$pin" ] @OR@ fail "the PIN is required: the server's certificate is self-signed, so the health check can only be made over the pinned key (CD2 prints it)"
if [ -n "$pin" ]; then case "$pin" in sha256//*) ;; *) fail "PIN must look like sha256//BASE64";; esac; case "$pin" in *[!A-Za-z0-9+/=_-]*) fail "PIN has a character that is not allowed";; esac; fi
case "$role" in
  imac) if [ "$(id -u)" = 0 ]; then fail "on the iMac run this as yourself, without sudo"; fi
        bindir="$HOME/.local/libexec/zmsg-watch"; conf="$HOME/.config/zeo/zmsg-watch.conf"; plist="$HOME/Library/LaunchAgents/ac.zeo.zmsg-watch.plist"
        checks="health"; domain="gui/$(id -u)"; statedir="$HOME/.local/state/zeo/zmsg-watch";;
  matormini) if [ "$(id -u)" != 0 ]; then fail "on matormini run this with sudo"; fi
        if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
        bindir=/usr/local/libexec/zmsg-watch; conf=/usr/local/etc/zmsg-watch.conf; plist=/Library/LaunchDaemons/ac.zeo.zmsg-watch.plist
        checks="health,runner,backup"; domain=system; statedir=/private/var/db/zeo-service-users/zmsg-watch-state;;
  *) fail "the role must be imac or matormini";;
esac
w="$(mktemp -d)"

STAGE="the program"
cat > "$w/watch" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# zmsg-watch: the independent last-resort alarm for the Messenger (sow: ZEO-RT-SOW-707, SOW-26 section 9b). One short run per minute from launchd on
# each Mac host. It is READ-ONLY and does not use zmsg (the alert route must not depend on the thing it watches).
#   zmsg-watch [--config FILE]        default config: ${XDG_CONFIG_HOME:-$HOME/.config}/zeo/zmsg-watch.conf
# Checks (CHECKS= in the config, any of): health  runner  backup  vault
#   health   GET <SERVER_URL>/v1/health, over the pinned TLS when PIN is set; 200 and a non-empty body
#   runner   (matormini, root) the CD runner is not on HOLD and its last run did not FAIL
#   backup   (matormini, root) the pull state says OK and is newer than BACKUP_MAX_HOURS (default 36)
#   vault    (matormini) the weekly second copy on ENG-UK: VAULT_STATE says OK and is newer than VAULT_MAX_DAYS (default 9)
# A check ALERTS on its 3rd consecutive failure (a failure more than 5 minutes after the previous one starts the count again, so one dropped
# packet is never an alert) and ALERTS ONCE on recovery. No reminders: the log line is written every run.
# The alert is ZMSG_ALERT_CMD from the config: the PATH of an executable that gets the text as $1 and in $ZMSG_ALERT_TEXT; it is never run
# through a shell and the text is never interpolated into a command. Default on a Mac: a local notification (osascript, no network).
# Config: KEY=VALUE lines, never sourced. Keys: SERVER_URL PIN CHECKS ALERT_CMD RUNNER_STATE BACKUP_STATE BACKUP_MAX_HOURS VAULT_STATE VAULT_MAX_DAYS STATE_DIR LOG
set -u
LC_ALL=C; export LC_ALL
umask 077
conf=""
while [ $# -gt 0 ]; do case "$1" in --config) conf=${2:-}; shift 2;; *) echo "usage: zmsg-watch [--config FILE]" >&2; exit 2;; esac; done
[ -n "$conf" ] @OR@ conf="${XDG_CONFIG_HOME:-$HOME/.config}/zeo/zmsg-watch.conf"
SERVER_URL=""; PIN=""; CHECKS="health"; ALERT_CMD=""; RUNNER_STATE=/private/var/db/zeo-service-users/zmsg-cd-state
BACKUP_STATE=/Users/Shared/zeo-backups/zmsg/PULL-STATE; BACKUP_MAX_HOURS=36; VAULT_STATE=/Users/Shared/zeo-backups/zmsg/VAULT-STATE; VAULT_MAX_DAYS=9; STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/zeo/zmsg-watch"; LOG=""
[ -r "$conf" ] @OR@ { echo "zmsg-watch: no config at $conf" >&2; exit 2; }
while IFS= read -r line; do
  case "$line" in ""|"#"*) continue;; esac
  k="${line%%=*}"; v="${line#*=}"
  case "$k" in SERVER_URL|PIN|CHECKS|ALERT_CMD|RUNNER_STATE|BACKUP_STATE|BACKUP_MAX_HOURS|VAULT_STATE|VAULT_MAX_DAYS|STATE_DIR|LOG) ;; *) echo "zmsg-watch: unknown key '$k' in $conf" >&2; exit 2;; esac
  case "$v" in *[!A-Za-z0-9_./:@%+=,-]*) echo "zmsg-watch: the value of $k has a character that is not allowed" >&2; exit 2;; esac
  eval "$k=\$v"
done < "$conf"
[ -n "$LOG" ] @OR@ LOG="$STATE_DIR/watch.log"
if [[ ",$CHECKS," == *,health,* ]] && [[ "$SERVER_URL" == https://* ]] && [ -z "$PIN" ]; then
  echo "zmsg-watch: SERVER_URL is https and PIN is empty: the server's certificate is self-signed, so the health check needs the TLS pin (CD2 prints it)" >&2; exit 2
fi
mkdir -p "$STATE_DIR" @OR@ exit 2
case "$BACKUP_MAX_HOURS" in ""|*[!0-9]*) echo "zmsg-watch: BACKUP_MAX_HOURS must be a number" >&2; exit 2;; esac
now="${ZMSG_WATCH_NOW:-$(date +%s)}"
log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >> "$LOG"; }
# When this runs as root (matormini), the alert command runs as root too: it must be a root-owned file in a path chain nobody else can write.
safe_for_root() { # $1 absolute path
  local p=$1 m o
  [ -f "$p" ] && [ ! -L "$p" ] @OR@ return 1
  # resolve every link in the DIRECTORY part first (/tmp, /etc and /var are root-owned links on macOS: their targets are what must be checked)
  p=$(cd "$(dirname "$p")" 2>/dev/null && pwd -P)/$(basename "$p") @OR@ return 1
  while [ "$p" != "/" ] && [ -n "$p" ]; do
    o=$(stat -f %Su "$p" 2>/dev/null @OR@ stat -c %U "$p" 2>/dev/null); m=$(stat -f %Lp "$p" 2>/dev/null @OR@ stat -c %a "$p" 2>/dev/null)
    [ "$o" = root ] @OR@ return 1
    case "$m" in *[2367]?|*[2367]) return 1;; esac
    p=$(dirname "$p")
  done
  return 0
}
# returns 0 only when the alert was actually delivered (the caller keeps its state otherwise, so a failed delivery is retried on the next run)
alert() { # $1 text
  log "ALERT: $1"
  if [ -n "$ALERT_CMD" ]; then
    case "$ALERT_CMD" in /*) ;; *) log "ALERT_CMD must be an absolute path; no alert was sent"; return 1;; esac
    if [ "$(id -u)" = 0 ] && ! safe_for_root "$ALERT_CMD"; then log "running as root: ALERT_CMD must be a root-owned file in a path nobody else can write; no alert was sent"; return 1; fi
    if [ -x "$ALERT_CMD" ] && ZMSG_ALERT_TEXT="$1" "$ALERT_CMD" "$1" </dev/null >/dev/null 2>&1; then return 0; fi
    log "the alert command failed or is not executable"; return 1
  elif [ "$(uname -s)" = Darwin ]; then
    if ZMSG_ALERT_TEXT="$1" osascript -e 'display notification (system attribute "ZMSG_ALERT_TEXT") with title "Zeo Messenger"' </dev/null >/dev/null 2>&1; then return 0; fi
    log "the default notification failed"; return 1
  else
    log "no ALERT_CMD and not a Mac: the alert is only in this log"; return 1
  fi
}
# ---- the checks: each prints nothing and returns 0 (ok) or 1 (failed) with the reason in $why ----
why=""
check_health() {
  [ -n "$SERVER_URL" ] @OR@ { why="SERVER_URL is not set"; return 1; }
  local body code
  if [ -n "$PIN" ]; then
    body=$(curl -sS --max-time 8 --insecure --pinnedpubkey "$PIN" -w '\n%{http_code}' "$SERVER_URL/v1/health" 2>&1)
  else
    body=$(curl -sS --max-time 8 -w '\n%{http_code}' "$SERVER_URL/v1/health" 2>&1)
  fi
  code=$(printf '%s\n' "$body" | tail -n 1)
  [ "$code" = 200 ] @OR@ { why="health answered '$(printf '%s' "$code" | head -c 60)' from $SERVER_URL"; return 1; }
  [ "$(printf '%s\n' "$body" | sed '$d' | wc -c | tr -d ' ')" -gt 2 ] @OR@ { why="health answered 200 with an empty body"; return 1; }
  return 0
}
check_runner() {
  [ -d "$RUNNER_STATE" ] @OR@ { why="no runner state folder $RUNNER_STATE (is the runner installed?)"; return 1; }
  if [ -e "$RUNNER_STATE/HOLD" ]; then why="the CD runner is ON HOLD: $(head -c 200 "$RUNNER_STATE/HOLD")"; return 1; fi
  local last
  last=$(grep -E ' (DEPLOYED|FAILED|BUILD FAILED|SIGNING REFUSED|HOLD)' "$RUNNER_STATE/runs.log" 2>/dev/null | tail -n 1)
  case "$last" in *FAILED*|*REFUSED*) why="the CD runner's last result: $(printf '%s' "$last" | head -c 200)"; return 1;; esac
  return 0
}
check_backup() {
  [ -r "$BACKUP_STATE" ] @OR@ { why="no pull state at $BACKUP_STATE"; return 1; }
  local line ts epoch age
  line=$(tail -n 1 "$BACKUP_STATE")
  case "$line" in *" OK "*) ;; *) why="the backup pull state is not OK: $(printf '%s' "$line" | head -c 200)"; return 1;; esac
  ts=${line%% *}
  epoch=$(date -u -j -f '%Y-%m-%dT%H:%M:%SZ' "$ts" +%s 2>/dev/null @OR@ date -u -d "$ts" +%s 2>/dev/null) @OR@ { why="cannot read the time in the backup pull state"; return 1; }
  age=$(( (now - epoch) / 3600 ))
  [ "$age" -le "$BACKUP_MAX_HOURS" ] @OR@ { why="the last good backup pull is $age hours old (limit $BACKUP_MAX_HOURS)"; return 1; }
  # the SERVER's own account of its last backup run (the puller saves it): a failing or stalled job must not stay green behind an old good pull
  local sj res st se sa
  sj="$(dirname "$BACKUP_STATE")/SERVER-STATUS"
  if [ ! -r "$sj" ]; then log "note: no SERVER-STATUS file next to the pull state (the puller saves it after each run); the server's own backup status is not being checked"; fi
  if [ -r "$sj" ]; then
    res=$(sed -n 's/.*"result":"\([A-Z]*\)".*/\1/p' "$sj" | head -n 1)
    st=$(sed -n 's/.*"time":"\([0-9TZ]*\)".*/\1/p' "$sj" | head -n 1)
    [ "$res" = OK ] @OR@ { why="the server's last backup run did not say OK (result '$res')"; return 1; }
    se=$(date -u -j -f '%Y%m%dT%H%M%SZ' "$st" +%s 2>/dev/null @OR@ date -u -d "$(printf '%s' "$st" | sed 's/\(....\)\(..\)\(..\)T\(..\)\(..\)\(..\)Z/\1-\2-\3 \4:\5:\6/')" +%s 2>/dev/null) @OR@ { why="cannot read the time in the server's backup status"; return 1; }
    sa=$(( (now - se) / 3600 ))
    [ "$sa" -le 30 ] @OR@ { why="the server's last backup run is $sa hours old (limit 30): the nightly job is not running"; return 1; }
  fi
  return 0
}
check_vault() {
  [ -r "$VAULT_STATE" ] @OR@ { why="no vault state at $VAULT_STATE (the weekly send to ENG-UK has not run, or is not installed)"; return 1; }
  local line ts epoch age
  line=$(tail -n 1 "$VAULT_STATE")
  case "$line" in *" OK "*) ;; *) why="the vault state is not OK: $(printf '%s' "$line" | head -c 200)"; return 1;; esac
  ts=${line%% *}
  epoch=$(date -u -j -f '%Y-%m-%dT%H:%M:%SZ' "$ts" +%s 2>/dev/null @OR@ date -u -d "$ts" +%s 2>/dev/null) @OR@ { why="cannot read the time in the vault state"; return 1; }
  age=$(( (now - epoch) / 86400 ))
  [ "$age" -le "$VAULT_MAX_DAYS" ] @OR@ { why="the last good send to the ENG-UK vault is $age days old (limit $VAULT_MAX_DAYS)"; return 1; }
  return 0
}
rc_all=0
IFS=, read -r -a list <<< "$CHECKS"
for c in "${list[@]}"; do
  case "$c" in health|runner|backup|vault) ;; *) log "unknown check '$c' in CHECKS"; rc_all=2; continue;; esac
  sf="$STATE_DIR/$c.state"; fails=0; lastfail=0; alerted=0
  [ -r "$sf" ] && read -r fails lastfail alerted < "$sf"
  case "$fails$lastfail$alerted" in *[!0-9]*) fails=0; lastfail=0; alerted=0;; esac
  why=""
  if "check_$c"; then
    log "$c ok"
    if [ "$alerted" = 1 ]; then
      if alert "RECOVERED: the $c check passes again"; then printf '0 0 0\n' > "$sf"; else log "the recovery alert for $c was not delivered; will retry"; fi
    else
      printf '0 0 0\n' > "$sf"
    fi
  else
    log "$c FAILED: $why"
    rc_all=1
    if [ "$fails" -gt 0 ] && [ $((now - lastfail)) -gt 300 ]; then fails=0; alerted=0; fi
    fails=$((fails + 1))
    if [ "$fails" -ge 3 ] && [ "$alerted" = 0 ]; then if alert "the $c check has failed $fails times in a row: $why"; then alerted=1; fi; fi
    printf '%s %s %s\n' "$fails" "$now" "$alerted" > "$sf"
  fi
done
exit $rc_all
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/watch" | cut -c1-64)" = "a0f19282ea33d1e9ded492495275afde85546e2adf71dbf15cf6a2e9655f1d87" ] @OR@ fail "the zmsg-watch text was damaged in the paste"
cat > "$w/alert" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# zmsg-alert: the ALERT_CMD of zmsg-watch (sow: ZEO-RT-SOW-707; the Architect's AGREE, ans_dfb8806bb8654523: (a) always append locally, (b) the
# iMac notification, (c) a p0 through a registered service sender, (d) the zeoapp line). THIS FILE IS (a) AND (b). (c) and (d) are named
# dependencies, not built: (c) needs a registered service sender and a rule for a p0 (the service-sender rules forbid one), (d) needs zeoapp to
# say what it reads. A p0 through the messenger cannot be delivered while the messenger is down, which is the very alert that matters most, so (a)
# and (b) must carry that case on their own.
#   zmsg-alert TEXT        (the text is also in $ZMSG_ALERT_TEXT; the argument wins)
# (a) appends "UTC-time text" to ZMSG_ALERT_FILE (default: ~/.local/state/zeo/zmsg-alerts.log; /var/log/zmsg-alerts.log for root). THE ONE THAT MUST
#     NEVER FAIL: if that file cannot be written it falls back to ${TMPDIR:-/tmp}/zmsg-alerts.UID.log (root: ~/.local/state/zeo/zmsg-alerts.log under root's HOME, never /tmp), and only if both fail does it exit 1.
#     The text is cut to 500 bytes and every control character (a newline included) becomes a space, so one alert is exactly one line and no text
#     can forge another.
# (b) on a Mac, when not root (root has no login session): a notification through osascript, the text passed in the environment and never put in
#     the script. Its failure is logged on stderr and changes nothing: (a) already holds the alert.
# Exits: 0 the alert is in a file; 1 it could not be written anywhere; 2 no text.
set -u
LC_ALL=C; export LC_ALL
umask 077
text=${1:-${ZMSG_ALERT_TEXT:-}}
[ -n "$text" ] @OR@ { echo "zmsg-alert: no text" >&2; exit 2; }
text=$(printf '%s' "$text" | head -c 500 | tr '\001-\037\177' ' ')
uid=$(id -u)
if [ -n "${ZMSG_ALERT_FILE:-}" ]; then file=$ZMSG_ALERT_FILE
elif [ "$uid" = 0 ]; then file=/var/log/zmsg-alerts.log
else file="${XDG_STATE_HOME:-$HOME/.local/state}/zeo/zmsg-alerts.log"; fi
line="$(date -u +%Y-%m-%dT%H:%M:%SZ) $text"
wrote=0
mkdir -p "$(dirname "$file")" 2>/dev/null
if { [ ! -L "$file" ] && printf '%s\n' "$line" >> "$file"; } 2>/dev/null; then wrote=1
else
  # root never falls back to a shared folder (/tmp is world-writable and macOS has no hardlink protection: a planted file there would be written as root)
  if [ "$uid" = 0 ]; then fb="${HOME:-/var/root}/.local/state/zeo/zmsg-alerts.log"; mkdir -p "$(dirname "$fb")" 2>/dev/null; else fb="${TMPDIR:-/tmp}/zmsg-alerts.$uid.log"; fi
  if { [ ! -L "$fb" ] && printf '%s\n' "$line" >> "$fb"; } 2>/dev/null; then wrote=1; echo "zmsg-alert: $file could not be written; the alert is in $fb" >&2; fi
fi
if [ "$(uname -s)" = Darwin ] && [ "$uid" != 0 ]; then
  ZMSG_ALERT_TEXT=$text osascript -e 'display notification (system attribute "ZMSG_ALERT_TEXT") with title "Zeo Messenger"' </dev/null >/dev/null 2>&1 \
    @OR@ echo "zmsg-alert: the notification failed (the alert is in the file)" >&2
fi
[ "$wrote" = 1 ] @OR@ { echo "zmsg-alert: the alert could not be written anywhere: $text" >&2; exit 1; }
exit 0
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/alert" | cut -c1-64)" = "ea5370c9da5ddebbb0f57a3c2082a7ddaeb6b5280191a4ef7759c246027a1251" ] @OR@ fail "the zmsg-alert text was damaged in the paste"
mkdir -p "$bindir"; chmod 0755 "$bindir"
install -m 0755 "$w/watch" "$bindir/zmsg-watch"
install -m 0755 "$w/alert" "$bindir/zmsg-alert"
mkdir -p "$statedir" "$(dirname "$conf")" "$(dirname "$plist")"; chmod 0700 "$statedir"

STAGE="the config"
{
  echo "# written by WT1; read by zmsg-watch (never sourced)"
  echo "SERVER_URL=$url"
  if [ -n "$pin" ]; then echo "PIN=$pin"; fi
  echo "CHECKS=$checks"
  echo "STATE_DIR=$statedir"
  # the alert program is zmsg-alert (a local file that never fails, plus the macOS notification); an ALERT_CMD already in the config is kept
  if [ -f "$conf" ] && grep -q '^ALERT_CMD=' "$conf"; then grep '^ALERT_CMD=' "$conf"; else echo "ALERT_CMD=$bindir/zmsg-alert"; fi
} > "$w/conf"
install -m 0644 "$w/conf" "$conf"
echo "alert route: $(grep '^ALERT_CMD=' "$conf")"
echo "every alert is appended to a local file ($( [ "$role" = imac ] && echo "$HOME/.local/state/zeo/zmsg-alerts.log" @OR@ echo /var/log/zmsg-alerts.log )) and, on the iMac, shown as a notification. NOT YET BUILT: the p0 to the Architect through a registered service sender, and the zeoapp line."

STAGE="the launchd job"
cat > "$w/plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>ac.zeo.zmsg-watch</string>
  <key>ProgramArguments</key><array><string>$bindir/zmsg-watch</string><string>--config</string><string>$conf</string></array>
  <key>StartInterval</key><integer>60</integer>
  <key>RunAtLoad</key><true/>
  <key>StandardOutPath</key><string>$statedir/launchd.log</string>
  <key>StandardErrorPath</key><string>$statedir/launchd.log</string>
  <key>ThrottleInterval</key><integer>30</integer>
</dict>
</plist>
PLIST
plutil -lint "$w/plist" >/dev/null @OR@ fail "the plist is not valid"
install -m 0644 "$w/plist" "$plist"
if launchctl print "$domain/ac.zeo.zmsg-watch" >/dev/null 2>&1; then launchctl bootout "$domain/ac.zeo.zmsg-watch" @OR@ true; fi
launchctl bootstrap "$domain" "$plist" @OR@ fail "launchctl could not load $plist"
sleep 5

STAGE="readback"
rc=0; "$bindir/zmsg-watch" --config "$conf" @OR@ rc=$?
echo "first run exit: $rc (0 healthy, 1 a check failed, 2 config problem)"
tail -n 5 "$statedir/watch.log" 2>/dev/null @OR@ true
[ "$rc" != 2 ] @OR@ fail "the watch reports a configuration problem"
DONE=1
echo "RESULT: PASS zmsg-watch ($role) runs every 60 s with checks $checks against $url; first run exit $rc"
ZMSG_OUTER_EOF
for n in wt1-watch-install.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/wt1-watch-install.sh")" = "6d68909d7c37d4d9edc2454a205a8be142566e289d554e4c6b040642f974a90d  -" ]; then
  sh "$d/wt1-watch-install.sh" imac SERVER_URL PIN
else
  echo "RESULT: FAIL wt1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

**On matormini** (the same script, run with sudo; paste this block there instead):

```
d=$(mktemp -d)
cat > "$d/wt1-watch-install.sh.raw" <<'ZMSG_OUTER_EOF'
#!/bin/sh
# Step WT1. Installs the independent alarm zmsg-watch on ONE Mac and starts it.
#   iMac (as yourself, no sudo):   sh wt1-watch-install.sh imac SERVER_URL PIN
#   matormini (as root, sudo):     sudo sh wt1-watch-install.sh matormini SERVER_URL PIN
# SERVER_URL looks like https://TAILNET_NAME:7743. PIN (sha256//...) is the TLS pin CD2 printed and is REQUIRED (the certificate is self-signed).
# What it does: puts zmsg-watch (hash-checked, embedded below) where only the owner can change it, writes a strict config, installs a launchd
# job that runs it every 60 seconds, and starts it. The watch is READ-ONLY and does not use zmsg. On the iMac the alert is a local macOS
# notification. On matormini the checks are health, runner and backup; THE OPERATOR MUST NAME THE ALERT CHANNEL (a push service or a mail
# route that does not go through the VPS) and the Architect then sets ALERT_CMD in the config; until then alerts reach only the log
# (the script says so). Safe to run twice.
STEP="wt1"; STAGE="start"; DONE=0; REASON="not finished"; w=""
on_exit() { rc=$?; set +e; rm -rf "${w:-/nonexistent}"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (stage $STAGE, exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
STAGE="checks"
if [ "$(uname -s)" != Darwin ]; then fail "this runs on a Mac"; fi
if [ "$#" -ne 3 ]; then fail "usage: sh wt1-watch-install.sh imac|matormini SERVER_URL PIN"; fi
role="$1"; url="$2"; pin="${3:-}"
case "$url" in https://*) ;; *) fail "SERVER_URL must start with https://";; esac
case "$url" in *[!A-Za-z0-9_./:-]*) fail "SERVER_URL has a character that is not allowed";; esac
case "$url" in */) fail "SERVER_URL must not end with a slash";; esac
[ -n "$pin" ] @OR@ fail "the PIN is required: the server's certificate is self-signed, so the health check can only be made over the pinned key (CD2 prints it)"
if [ -n "$pin" ]; then case "$pin" in sha256//*) ;; *) fail "PIN must look like sha256//BASE64";; esac; case "$pin" in *[!A-Za-z0-9+/=_-]*) fail "PIN has a character that is not allowed";; esac; fi
case "$role" in
  imac) if [ "$(id -u)" = 0 ]; then fail "on the iMac run this as yourself, without sudo"; fi
        bindir="$HOME/.local/libexec/zmsg-watch"; conf="$HOME/.config/zeo/zmsg-watch.conf"; plist="$HOME/Library/LaunchAgents/ac.zeo.zmsg-watch.plist"
        checks="health"; domain="gui/$(id -u)"; statedir="$HOME/.local/state/zeo/zmsg-watch";;
  matormini) if [ "$(id -u)" != 0 ]; then fail "on matormini run this with sudo"; fi
        if [ "$(hostname -s | tr 'A-Z' 'a-z')" != "${EXPECT_HOSTSHORT:-mac-mini}" ]; then fail "this machine is $(hostname -s), not the Mac mini"; fi
        bindir=/usr/local/libexec/zmsg-watch; conf=/usr/local/etc/zmsg-watch.conf; plist=/Library/LaunchDaemons/ac.zeo.zmsg-watch.plist
        checks="health,runner,backup"; domain=system; statedir=/private/var/db/zeo-service-users/zmsg-watch-state;;
  *) fail "the role must be imac or matormini";;
esac
w="$(mktemp -d)"

STAGE="the program"
cat > "$w/watch" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# zmsg-watch: the independent last-resort alarm for the Messenger (sow: ZEO-RT-SOW-707, SOW-26 section 9b). One short run per minute from launchd on
# each Mac host. It is READ-ONLY and does not use zmsg (the alert route must not depend on the thing it watches).
#   zmsg-watch [--config FILE]        default config: ${XDG_CONFIG_HOME:-$HOME/.config}/zeo/zmsg-watch.conf
# Checks (CHECKS= in the config, any of): health  runner  backup  vault
#   health   GET <SERVER_URL>/v1/health, over the pinned TLS when PIN is set; 200 and a non-empty body
#   runner   (matormini, root) the CD runner is not on HOLD and its last run did not FAIL
#   backup   (matormini, root) the pull state says OK and is newer than BACKUP_MAX_HOURS (default 36)
#   vault    (matormini) the weekly second copy on ENG-UK: VAULT_STATE says OK and is newer than VAULT_MAX_DAYS (default 9)
# A check ALERTS on its 3rd consecutive failure (a failure more than 5 minutes after the previous one starts the count again, so one dropped
# packet is never an alert) and ALERTS ONCE on recovery. No reminders: the log line is written every run.
# The alert is ZMSG_ALERT_CMD from the config: the PATH of an executable that gets the text as $1 and in $ZMSG_ALERT_TEXT; it is never run
# through a shell and the text is never interpolated into a command. Default on a Mac: a local notification (osascript, no network).
# Config: KEY=VALUE lines, never sourced. Keys: SERVER_URL PIN CHECKS ALERT_CMD RUNNER_STATE BACKUP_STATE BACKUP_MAX_HOURS VAULT_STATE VAULT_MAX_DAYS STATE_DIR LOG
set -u
LC_ALL=C; export LC_ALL
umask 077
conf=""
while [ $# -gt 0 ]; do case "$1" in --config) conf=${2:-}; shift 2;; *) echo "usage: zmsg-watch [--config FILE]" >&2; exit 2;; esac; done
[ -n "$conf" ] @OR@ conf="${XDG_CONFIG_HOME:-$HOME/.config}/zeo/zmsg-watch.conf"
SERVER_URL=""; PIN=""; CHECKS="health"; ALERT_CMD=""; RUNNER_STATE=/private/var/db/zeo-service-users/zmsg-cd-state
BACKUP_STATE=/Users/Shared/zeo-backups/zmsg/PULL-STATE; BACKUP_MAX_HOURS=36; VAULT_STATE=/Users/Shared/zeo-backups/zmsg/VAULT-STATE; VAULT_MAX_DAYS=9; STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/zeo/zmsg-watch"; LOG=""
[ -r "$conf" ] @OR@ { echo "zmsg-watch: no config at $conf" >&2; exit 2; }
while IFS= read -r line; do
  case "$line" in ""|"#"*) continue;; esac
  k="${line%%=*}"; v="${line#*=}"
  case "$k" in SERVER_URL|PIN|CHECKS|ALERT_CMD|RUNNER_STATE|BACKUP_STATE|BACKUP_MAX_HOURS|VAULT_STATE|VAULT_MAX_DAYS|STATE_DIR|LOG) ;; *) echo "zmsg-watch: unknown key '$k' in $conf" >&2; exit 2;; esac
  case "$v" in *[!A-Za-z0-9_./:@%+=,-]*) echo "zmsg-watch: the value of $k has a character that is not allowed" >&2; exit 2;; esac
  eval "$k=\$v"
done < "$conf"
[ -n "$LOG" ] @OR@ LOG="$STATE_DIR/watch.log"
if [[ ",$CHECKS," == *,health,* ]] && [[ "$SERVER_URL" == https://* ]] && [ -z "$PIN" ]; then
  echo "zmsg-watch: SERVER_URL is https and PIN is empty: the server's certificate is self-signed, so the health check needs the TLS pin (CD2 prints it)" >&2; exit 2
fi
mkdir -p "$STATE_DIR" @OR@ exit 2
case "$BACKUP_MAX_HOURS" in ""|*[!0-9]*) echo "zmsg-watch: BACKUP_MAX_HOURS must be a number" >&2; exit 2;; esac
now="${ZMSG_WATCH_NOW:-$(date +%s)}"
log() { printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >> "$LOG"; }
# When this runs as root (matormini), the alert command runs as root too: it must be a root-owned file in a path chain nobody else can write.
safe_for_root() { # $1 absolute path
  local p=$1 m o
  [ -f "$p" ] && [ ! -L "$p" ] @OR@ return 1
  # resolve every link in the DIRECTORY part first (/tmp, /etc and /var are root-owned links on macOS: their targets are what must be checked)
  p=$(cd "$(dirname "$p")" 2>/dev/null && pwd -P)/$(basename "$p") @OR@ return 1
  while [ "$p" != "/" ] && [ -n "$p" ]; do
    o=$(stat -f %Su "$p" 2>/dev/null @OR@ stat -c %U "$p" 2>/dev/null); m=$(stat -f %Lp "$p" 2>/dev/null @OR@ stat -c %a "$p" 2>/dev/null)
    [ "$o" = root ] @OR@ return 1
    case "$m" in *[2367]?|*[2367]) return 1;; esac
    p=$(dirname "$p")
  done
  return 0
}
# returns 0 only when the alert was actually delivered (the caller keeps its state otherwise, so a failed delivery is retried on the next run)
alert() { # $1 text
  log "ALERT: $1"
  if [ -n "$ALERT_CMD" ]; then
    case "$ALERT_CMD" in /*) ;; *) log "ALERT_CMD must be an absolute path; no alert was sent"; return 1;; esac
    if [ "$(id -u)" = 0 ] && ! safe_for_root "$ALERT_CMD"; then log "running as root: ALERT_CMD must be a root-owned file in a path nobody else can write; no alert was sent"; return 1; fi
    if [ -x "$ALERT_CMD" ] && ZMSG_ALERT_TEXT="$1" "$ALERT_CMD" "$1" </dev/null >/dev/null 2>&1; then return 0; fi
    log "the alert command failed or is not executable"; return 1
  elif [ "$(uname -s)" = Darwin ]; then
    if ZMSG_ALERT_TEXT="$1" osascript -e 'display notification (system attribute "ZMSG_ALERT_TEXT") with title "Zeo Messenger"' </dev/null >/dev/null 2>&1; then return 0; fi
    log "the default notification failed"; return 1
  else
    log "no ALERT_CMD and not a Mac: the alert is only in this log"; return 1
  fi
}
# ---- the checks: each prints nothing and returns 0 (ok) or 1 (failed) with the reason in $why ----
why=""
check_health() {
  [ -n "$SERVER_URL" ] @OR@ { why="SERVER_URL is not set"; return 1; }
  local body code
  if [ -n "$PIN" ]; then
    body=$(curl -sS --max-time 8 --insecure --pinnedpubkey "$PIN" -w '\n%{http_code}' "$SERVER_URL/v1/health" 2>&1)
  else
    body=$(curl -sS --max-time 8 -w '\n%{http_code}' "$SERVER_URL/v1/health" 2>&1)
  fi
  code=$(printf '%s\n' "$body" | tail -n 1)
  [ "$code" = 200 ] @OR@ { why="health answered '$(printf '%s' "$code" | head -c 60)' from $SERVER_URL"; return 1; }
  [ "$(printf '%s\n' "$body" | sed '$d' | wc -c | tr -d ' ')" -gt 2 ] @OR@ { why="health answered 200 with an empty body"; return 1; }
  return 0
}
check_runner() {
  [ -d "$RUNNER_STATE" ] @OR@ { why="no runner state folder $RUNNER_STATE (is the runner installed?)"; return 1; }
  if [ -e "$RUNNER_STATE/HOLD" ]; then why="the CD runner is ON HOLD: $(head -c 200 "$RUNNER_STATE/HOLD")"; return 1; fi
  local last
  last=$(grep -E ' (DEPLOYED|FAILED|BUILD FAILED|SIGNING REFUSED|HOLD)' "$RUNNER_STATE/runs.log" 2>/dev/null | tail -n 1)
  case "$last" in *FAILED*|*REFUSED*) why="the CD runner's last result: $(printf '%s' "$last" | head -c 200)"; return 1;; esac
  return 0
}
check_backup() {
  [ -r "$BACKUP_STATE" ] @OR@ { why="no pull state at $BACKUP_STATE"; return 1; }
  local line ts epoch age
  line=$(tail -n 1 "$BACKUP_STATE")
  case "$line" in *" OK "*) ;; *) why="the backup pull state is not OK: $(printf '%s' "$line" | head -c 200)"; return 1;; esac
  ts=${line%% *}
  epoch=$(date -u -j -f '%Y-%m-%dT%H:%M:%SZ' "$ts" +%s 2>/dev/null @OR@ date -u -d "$ts" +%s 2>/dev/null) @OR@ { why="cannot read the time in the backup pull state"; return 1; }
  age=$(( (now - epoch) / 3600 ))
  [ "$age" -le "$BACKUP_MAX_HOURS" ] @OR@ { why="the last good backup pull is $age hours old (limit $BACKUP_MAX_HOURS)"; return 1; }
  # the SERVER's own account of its last backup run (the puller saves it): a failing or stalled job must not stay green behind an old good pull
  local sj res st se sa
  sj="$(dirname "$BACKUP_STATE")/SERVER-STATUS"
  if [ ! -r "$sj" ]; then log "note: no SERVER-STATUS file next to the pull state (the puller saves it after each run); the server's own backup status is not being checked"; fi
  if [ -r "$sj" ]; then
    res=$(sed -n 's/.*"result":"\([A-Z]*\)".*/\1/p' "$sj" | head -n 1)
    st=$(sed -n 's/.*"time":"\([0-9TZ]*\)".*/\1/p' "$sj" | head -n 1)
    [ "$res" = OK ] @OR@ { why="the server's last backup run did not say OK (result '$res')"; return 1; }
    se=$(date -u -j -f '%Y%m%dT%H%M%SZ' "$st" +%s 2>/dev/null @OR@ date -u -d "$(printf '%s' "$st" | sed 's/\(....\)\(..\)\(..\)T\(..\)\(..\)\(..\)Z/\1-\2-\3 \4:\5:\6/')" +%s 2>/dev/null) @OR@ { why="cannot read the time in the server's backup status"; return 1; }
    sa=$(( (now - se) / 3600 ))
    [ "$sa" -le 30 ] @OR@ { why="the server's last backup run is $sa hours old (limit 30): the nightly job is not running"; return 1; }
  fi
  return 0
}
check_vault() {
  [ -r "$VAULT_STATE" ] @OR@ { why="no vault state at $VAULT_STATE (the weekly send to ENG-UK has not run, or is not installed)"; return 1; }
  local line ts epoch age
  line=$(tail -n 1 "$VAULT_STATE")
  case "$line" in *" OK "*) ;; *) why="the vault state is not OK: $(printf '%s' "$line" | head -c 200)"; return 1;; esac
  ts=${line%% *}
  epoch=$(date -u -j -f '%Y-%m-%dT%H:%M:%SZ' "$ts" +%s 2>/dev/null @OR@ date -u -d "$ts" +%s 2>/dev/null) @OR@ { why="cannot read the time in the vault state"; return 1; }
  age=$(( (now - epoch) / 86400 ))
  [ "$age" -le "$VAULT_MAX_DAYS" ] @OR@ { why="the last good send to the ENG-UK vault is $age days old (limit $VAULT_MAX_DAYS)"; return 1; }
  return 0
}
rc_all=0
IFS=, read -r -a list <<< "$CHECKS"
for c in "${list[@]}"; do
  case "$c" in health|runner|backup|vault) ;; *) log "unknown check '$c' in CHECKS"; rc_all=2; continue;; esac
  sf="$STATE_DIR/$c.state"; fails=0; lastfail=0; alerted=0
  [ -r "$sf" ] && read -r fails lastfail alerted < "$sf"
  case "$fails$lastfail$alerted" in *[!0-9]*) fails=0; lastfail=0; alerted=0;; esac
  why=""
  if "check_$c"; then
    log "$c ok"
    if [ "$alerted" = 1 ]; then
      if alert "RECOVERED: the $c check passes again"; then printf '0 0 0\n' > "$sf"; else log "the recovery alert for $c was not delivered; will retry"; fi
    else
      printf '0 0 0\n' > "$sf"
    fi
  else
    log "$c FAILED: $why"
    rc_all=1
    if [ "$fails" -gt 0 ] && [ $((now - lastfail)) -gt 300 ]; then fails=0; alerted=0; fi
    fails=$((fails + 1))
    if [ "$fails" -ge 3 ] && [ "$alerted" = 0 ]; then if alert "the $c check has failed $fails times in a row: $why"; then alerted=1; fi; fi
    printf '%s %s %s\n' "$fails" "$now" "$alerted" > "$sf"
  fi
done
exit $rc_all
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/watch" | cut -c1-64)" = "a0f19282ea33d1e9ded492495275afde85546e2adf71dbf15cf6a2e9655f1d87" ] @OR@ fail "the zmsg-watch text was damaged in the paste"
cat > "$w/alert" <<'ZMSG_PACKET_EOF'
#!/bin/bash
# zmsg-alert: the ALERT_CMD of zmsg-watch (sow: ZEO-RT-SOW-707; the Architect's AGREE, ans_dfb8806bb8654523: (a) always append locally, (b) the
# iMac notification, (c) a p0 through a registered service sender, (d) the zeoapp line). THIS FILE IS (a) AND (b). (c) and (d) are named
# dependencies, not built: (c) needs a registered service sender and a rule for a p0 (the service-sender rules forbid one), (d) needs zeoapp to
# say what it reads. A p0 through the messenger cannot be delivered while the messenger is down, which is the very alert that matters most, so (a)
# and (b) must carry that case on their own.
#   zmsg-alert TEXT        (the text is also in $ZMSG_ALERT_TEXT; the argument wins)
# (a) appends "UTC-time text" to ZMSG_ALERT_FILE (default: ~/.local/state/zeo/zmsg-alerts.log; /var/log/zmsg-alerts.log for root). THE ONE THAT MUST
#     NEVER FAIL: if that file cannot be written it falls back to ${TMPDIR:-/tmp}/zmsg-alerts.UID.log (root: ~/.local/state/zeo/zmsg-alerts.log under root's HOME, never /tmp), and only if both fail does it exit 1.
#     The text is cut to 500 bytes and every control character (a newline included) becomes a space, so one alert is exactly one line and no text
#     can forge another.
# (b) on a Mac, when not root (root has no login session): a notification through osascript, the text passed in the environment and never put in
#     the script. Its failure is logged on stderr and changes nothing: (a) already holds the alert.
# Exits: 0 the alert is in a file; 1 it could not be written anywhere; 2 no text.
set -u
LC_ALL=C; export LC_ALL
umask 077
text=${1:-${ZMSG_ALERT_TEXT:-}}
[ -n "$text" ] @OR@ { echo "zmsg-alert: no text" >&2; exit 2; }
text=$(printf '%s' "$text" | head -c 500 | tr '\001-\037\177' ' ')
uid=$(id -u)
if [ -n "${ZMSG_ALERT_FILE:-}" ]; then file=$ZMSG_ALERT_FILE
elif [ "$uid" = 0 ]; then file=/var/log/zmsg-alerts.log
else file="${XDG_STATE_HOME:-$HOME/.local/state}/zeo/zmsg-alerts.log"; fi
line="$(date -u +%Y-%m-%dT%H:%M:%SZ) $text"
wrote=0
mkdir -p "$(dirname "$file")" 2>/dev/null
if { [ ! -L "$file" ] && printf '%s\n' "$line" >> "$file"; } 2>/dev/null; then wrote=1
else
  # root never falls back to a shared folder (/tmp is world-writable and macOS has no hardlink protection: a planted file there would be written as root)
  if [ "$uid" = 0 ]; then fb="${HOME:-/var/root}/.local/state/zeo/zmsg-alerts.log"; mkdir -p "$(dirname "$fb")" 2>/dev/null; else fb="${TMPDIR:-/tmp}/zmsg-alerts.$uid.log"; fi
  if { [ ! -L "$fb" ] && printf '%s\n' "$line" >> "$fb"; } 2>/dev/null; then wrote=1; echo "zmsg-alert: $file could not be written; the alert is in $fb" >&2; fi
fi
if [ "$(uname -s)" = Darwin ] && [ "$uid" != 0 ]; then
  ZMSG_ALERT_TEXT=$text osascript -e 'display notification (system attribute "ZMSG_ALERT_TEXT") with title "Zeo Messenger"' </dev/null >/dev/null 2>&1 \
    @OR@ echo "zmsg-alert: the notification failed (the alert is in the file)" >&2
fi
[ "$wrote" = 1 ] @OR@ { echo "zmsg-alert: the alert could not be written anywhere: $text" >&2; exit 1; }
exit 0
ZMSG_PACKET_EOF
[ "$(shasum -a 256 "$w/alert" | cut -c1-64)" = "ea5370c9da5ddebbb0f57a3c2082a7ddaeb6b5280191a4ef7759c246027a1251" ] @OR@ fail "the zmsg-alert text was damaged in the paste"
mkdir -p "$bindir"; chmod 0755 "$bindir"
install -m 0755 "$w/watch" "$bindir/zmsg-watch"
install -m 0755 "$w/alert" "$bindir/zmsg-alert"
mkdir -p "$statedir" "$(dirname "$conf")" "$(dirname "$plist")"; chmod 0700 "$statedir"

STAGE="the config"
{
  echo "# written by WT1; read by zmsg-watch (never sourced)"
  echo "SERVER_URL=$url"
  if [ -n "$pin" ]; then echo "PIN=$pin"; fi
  echo "CHECKS=$checks"
  echo "STATE_DIR=$statedir"
  # the alert program is zmsg-alert (a local file that never fails, plus the macOS notification); an ALERT_CMD already in the config is kept
  if [ -f "$conf" ] && grep -q '^ALERT_CMD=' "$conf"; then grep '^ALERT_CMD=' "$conf"; else echo "ALERT_CMD=$bindir/zmsg-alert"; fi
} > "$w/conf"
install -m 0644 "$w/conf" "$conf"
echo "alert route: $(grep '^ALERT_CMD=' "$conf")"
echo "every alert is appended to a local file ($( [ "$role" = imac ] && echo "$HOME/.local/state/zeo/zmsg-alerts.log" @OR@ echo /var/log/zmsg-alerts.log )) and, on the iMac, shown as a notification. NOT YET BUILT: the p0 to the Architect through a registered service sender, and the zeoapp line."

STAGE="the launchd job"
cat > "$w/plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>ac.zeo.zmsg-watch</string>
  <key>ProgramArguments</key><array><string>$bindir/zmsg-watch</string><string>--config</string><string>$conf</string></array>
  <key>StartInterval</key><integer>60</integer>
  <key>RunAtLoad</key><true/>
  <key>StandardOutPath</key><string>$statedir/launchd.log</string>
  <key>StandardErrorPath</key><string>$statedir/launchd.log</string>
  <key>ThrottleInterval</key><integer>30</integer>
</dict>
</plist>
PLIST
plutil -lint "$w/plist" >/dev/null @OR@ fail "the plist is not valid"
install -m 0644 "$w/plist" "$plist"
if launchctl print "$domain/ac.zeo.zmsg-watch" >/dev/null 2>&1; then launchctl bootout "$domain/ac.zeo.zmsg-watch" @OR@ true; fi
launchctl bootstrap "$domain" "$plist" @OR@ fail "launchctl could not load $plist"
sleep 5

STAGE="readback"
rc=0; "$bindir/zmsg-watch" --config "$conf" @OR@ rc=$?
echo "first run exit: $rc (0 healthy, 1 a check failed, 2 config problem)"
tail -n 5 "$statedir/watch.log" 2>/dev/null @OR@ true
[ "$rc" != 2 ] @OR@ fail "the watch reports a configuration problem"
DONE=1
echo "RESULT: PASS zmsg-watch ($role) runs every 60 s with checks $checks against $url; first run exit $rc"
ZMSG_OUTER_EOF
for n in wt1-watch-install.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/wt1-watch-install.sh")" = "6d68909d7c37d4d9edc2454a205a8be142566e289d554e4c6b040642f974a90d  -" ]; then
  sudo sh "$d/wt1-watch-install.sh" matormini SERVER_URL PIN
else
  echo "RESULT: FAIL wt1: a pasted script does not match its pinned sha256; nothing was run"
fi
```

## What is NOT done (honest)

- Not run on the real hosts, and **the server does not exist yet**, so `health` has never answered for real. The route `/v1/health` is the one move3 reads; its body is only required to be non-empty.
- **No alert channel for matormini or ENG-UK yet** (above). ENG-UK has no installer here at all (it is a separate Mac; the same script would work with role `imac`-style paths, but I have not tested on it).
- `zmsg-watch` is a new tool in the repository and is not yet in the release machinery (`make stage`); this packet installs it by hash. Adding it to the release is an owner-only change I will propose separately.
- Tests: `tests/watch-v1.sh` in the code repository (23 cases, 11 mutations: 10 killed, 1 equivalent), `tests/wt-test.sh` here (11, sandbox with stubs for launchctl and curl).

## Pinned scripts

`SHA256SUMS` beside this file; `shasum -a 256 -c SHA256SUMS` must say OK for every line. The block prints its own expected hash and refuses to run on a mismatch.
