#!/bin/bash
# ZEO-RT drive fix, step D-1b final (elders' ruling r9 s.5.5): ONLY if the operator chose at 21:00 to end rodbot's tmux
# server rather than `cd ~` in each pane. rodbot runs ONE tmux server (socket /private/tmp/tmux-501/default) holding
# every seat's session; the other tmux processes D-0 v2 counted are its attached clients, and they end with it. After the seats pause, their panes still sit in repositories on
# AIPEMedia1, and D-3 would stop. This ends every tmux server rodbot runs, after a typed confirmation. Nothing on
# disk changes; the seats resume from their HELD SOWs, not from their panes.
# Run on matormini, logged in as rodadmin (ssh rodadmin@mac-mini), with the elders' run line, BEFORE D-1.
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = Mac-mini ] || { echo "STOP: this is not matormini (Mac-mini)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
[ "${SUDO_USER:-}" = rodadmin ] || { echo "STOP: run it as rodadmin with sudo, not ${SUDO_USER:-unknown}"; exit 1; }
cd /
echo "D-1b final   host: $(scutil --get LocalHostName)   run by: $SUDO_USER   $(date -u +%FT%TZ)"
AIPE=/Volumes/AIPEMedia1
TD=/private/tmp/tmux-501
asR() { ( cd /private/tmp && sudo -u rodbot -H /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin HOME=/Users/rodbot "$@" ); }
[ "$(pgrep -u rodbot -x claude | wc -l | tr -d ' ')" = 0 ] || { echo "STOP: Claude seats still run as rodbot; pause them first. Nothing changed."; exit 1; }
echo "  rodbot's tmux processes (one server and its clients): $(pgrep -u rodbot -x tmux | wc -l | tr -d ' ')   server sockets: $(ls "$TD" 2>/dev/null | tr '\n' ' ')"
read -r -p "End every tmux server rodbot runs? Type end: " A </dev/tty; [ "$A" = end ] || { echo "STOP: nothing changed."; exit 1; }
for s in $(ls "$TD" 2>/dev/null); do
  [ -S "$TD/$s" ] || continue
  asR /opt/homebrew/bin/tmux -S "$TD/$s" kill-server >/dev/null 2>&1 && echo "== ended tmux server $s" || echo "== tmux server $s: not running"
done
echo "--- readback"
echo "  rodbot's tmux processes now: $(pgrep -u rodbot -x tmux | wc -l | tr -d ' ')"
echo "  rodbot's working folders on $AIPE (by command):"
lsof -nP -a -u rodbot -d cwd +f -- "$AIPE" 2>/dev/null | awk 'NR>1{print $1}' | sort | uniq -c | sed 's/^/    /'
[ "$(pgrep -u rodbot -x tmux | wc -l | tr -d ' ')" = 0 ] && echo "STEP D-1b OK" || echo "STEP D-1b NOT OK"
