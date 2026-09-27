#!/bin/bash
# ZEO-RT drive fix, step D-4 final (SOW-55; r5 s.5.1; elders' ruling r9 s.5.6): give every file on AIPEMedia1 to
# rodbot:staff, except the volume's own system folders (one named list, SKIP). About 9.7 million files (D-0 v2: 9,713,192); two walks, budget 60 to 90 minutes (r11 s.2.5).
# - It runs in the background under nohup, so a dropped SSH session does not stop it. Its log is root-only:
#   /private/var/root/zeo-drivefix-d4.log. The elders give the one-line poll that reads it.
# - Started again while it runs, it only reports. Started again after a drop, it walks everything again; that is safe.
# - After the chown it walks the volume a SECOND time to find anything not rodbot:staff. Budget for both walks.
# - Changing owners changes every file's ctime, so the first `git status` in each repository is slow. Nothing in any
#   repository changes.
# No undo: the owners it replaces were unused while ownership was off (r5 s.5.1).
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line, after D-3.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-4 final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
AIPE=/Volumes/AIPEMedia1
SKIP=".Spotlight-V100 .fseventsd .Trashes .DocumentRevisions-V100 .TemporaryItems"
LOG=/private/var/root/zeo-drivefix-d4.log
PIDF=/private/var/root/zeo-drivefix-d4.pid
echo "  system folders left alone: $SKIP"
# EXCLUDED (note r11 s.2.2): user:command pairs of macOS's own system accounts only, full names, printed.
spotlight_on() { mdutil -s "$AIPE" 2>/dev/null | grep -q 'Indexing enabled'; }
excluded() { e="root:mds root:revisiond"; spotlight_on && e="$e _mds_stores:mds_stores _spotlight:mdworker_shared"; echo "$e"; }
counted() {
  lsof -nP +c 0 -F pcL +f -- "$1" 2>/dev/null | awk -v ex=" $(excluded) " '
    function out() { if (c != "" && index(ex, " " u ":" c " ") == 0) print u " " c; c = ""; u = "" }
    /^p/ { out() } /^c/ { c = substr($0, 2) } /^L/ { u = substr($0, 2) } END { out() }'
}
echo "  open-file gates exclude: $(excluded)"
if [ -s "$PIDF" ] && kill -0 "$(cat "$PIDF")" 2>/dev/null; then
  echo "== D-4 is already running (pid $(cat "$PIDF")). Its log so far:"; tail -n 5 "$LOG"; exit 0
fi
[ "$(diskutil info "$AIPE" | awk -F': *' '/Owners:/{print $2}')" = Enabled ] || { echo "STOP: ownership is not on; run D-3 first. Nothing changed."; exit 1; }
n=$(counted "$AIPE" | wc -l | tr -d ' ')
[ "$n" = 0 ] || { echo "STOP: $n processes have files open on $AIPE (count, user, command):"; counted "$AIPE" | sort | uniq -c; exit 1; }

prune=""; for s in $SKIP; do prune="$prune -path $AIPE/$s -o"; done; prune=${prune% -o}
umask 077
WORK='
echo "D-4 start $(date -u +%FT%TZ)   files on the volume: $(df -i "$AIPE" | awk "NR==2{print \$6}")"
chown -h rodbot:staff "$AIPE"; rc=$?
for e in "$AIPE"/* "$AIPE"/.[!.]* "$AIPE"/..?*; do
  [ -e "$e" ] || [ -L "$e" ] || continue
  case " $SKIP " in *" ${e##*/} "*) echo "skipped $e"; continue;; esac
  chown -R -h rodbot:staff "$e" || rc=1
done
echo "D-4 chown done $(date -u +%FT%TZ)   exit $rc; second walk: anything not rodbot:staff"
left=$(find -x "$AIPE" \( $PRUNE \) -prune -o \( ! -user rodbot -o ! -group staff \) -print 2>/dev/null | head -20)
echo "anything not rodbot:staff (first 20): ${left:-none}"
echo "D-4 end $(date -u +%FT%TZ)"
if [ $rc = 0 ] && [ -z "$left" ]; then echo "STEP D-4 OK"; else echo "STEP D-4 NOT OK"; fi
'
AIPE="$AIPE" SKIP="$SKIP" PRUNE="$prune" nohup /usr/bin/caffeinate -i /bin/bash -c "$WORK" > "$LOG" 2>&1 < /dev/null &
echo $! > "$PIDF"
sleep 2
echo "== D-4 started in the background, pid $(cat "$PIDF"), log $LOG"
echo "   Poll with the elders' one-line poll. It is done when the log's last line is STEP D-4 OK or STEP D-4 NOT OK."
head -n 3 "$LOG"
