#!/bin/bash
# zeo seats up v3 (elders note r29; from v2, sha256 74410346...): say also recognises Claude Code native builds, whose pane shows the version (e.g. 2.1.283).
# Each seat gets its own tmux session and is resumed with --continue, launched exactly as the operator's shell history
# shows it was started (launcher /Volumes/ZeoWork/bin/zclaude <name> <dir> [gh-seat]; zeoapp as zeoapp-up-v1 started it).
#   bash zeo-seats-up-v1.sh up     start every seat that is not already running; a running one is left alone
#   bash zeo-seats-up-v1.sh say    send the resume message to every seat pane that is running Claude, and to no other pane
#   bash zeo-seats-up-v1.sh list   show the seat sessions and what each pane runs
# Run as rodbot on matormini. It starts only the six named sessions. It stops, kills and deletes nothing.
set -u
Z=/Volumes/ZeoWork/bin/zclaude
B=/Volumes/AIPEMedia1/code
SEATS="zeort|$B/zeroemployeeorg/zero-employee|matorclawson
ducktyper|$B/zeroemployeeorg/ducktyper|
zbs|$B/zeroemployeeorg/zeobroacastingstudio-zbs|matorclawson
zeo-ledger|$B/zeroemployeeorg/org-ledger|matorclawson
profrod|$B/profrodai/profrod-site-profrod|matorclawson
zeoapp|$B/zeroemployeeorg/zeoapp-zeoapp|master"
MSG='Operator: matormini restarted at about 11:28 London today (2026-09-27) and ended this session; it is resumed with --continue. What changed while you were down: the drive fix is done (every file on AIPEMedia1 is rodbot:staff, the volume tops are closed, zeo-gateway and zeo-runtime are locked out, rodbot can write in all 111 repos). Woodpecker is gone: its encrypted image was not recovered, so matormini runs no CI and deploys stay frozen. Merges resume today under the elders merge bridge (R-41): no required check; before the operator merges a PR, its stream brings it up to date with main, runs make verify on that exact head in a clean worktree, and posts the head SHA, the exit code, the duration and the last lines of output on the PR; one merge at a time; after each merge the stream runs make verify on the new main and reports it, and a red main means the next merge is the fix. CI and every VM move to the MacBook under Pomar (SOW-63, sooner); matormini is for development only. ZEO-RT: your keep-green switch-on stopped before lifting its freeze at 04:37Z; the operator finished it at 15:19Z, then the drive fix froze deploys again; after your restart SOW, the SOW-63 fast path is your first priority. First act for every seat: file a SOW rev recording the restart, your state, and anything you had in flight or unpushed, with a resting status.'
say() { echo "$*"; }
[ "$(id -un)" = rodbot ] || { say "STOP: run this as rodbot on matormini (you are $(id -un))"; exit 1; }
command -v tmux >/dev/null || { say "STOP: tmux is not on PATH"; exit 1; }

case "${1:-}" in
up)
  [ -x "$Z" ] || { say "STOP: the launcher $Z is missing or not executable. Nothing started."; exit 1; }
  while IFS='|' read -r name dir seat; do
    if tmux has-session -t "=$name" 2>/dev/null; then say "  $name: already running, left alone"; continue; fi
    [ -d "$dir" ] || { say "  $name: SKIPPED, no folder $dir"; continue; }
    if [ -n "$seat" ] && [ ! -d "$HOME/.config/gh-$seat" ]; then say "  $name: SKIPPED, no gh seat folder ~/.config/gh-$seat"; continue; fi
    tmux new-session -d -s "$name" -c "$dir"
    if [ -n "$seat" ]; then tmux set-option -p -t "=$name:" @zeo_seat "$seat"; tmux respawn-pane -k -t "=$name:"; fi
    sleep 2
    tmux send-keys -t "=$name:" "$Z $name $dir${seat:+ $seat} --continue" Enter
    say "  $name: started in $dir${seat:+ (gh seat $seat)}, resuming with --continue"
  done <<< "$SEATS"
  say "Done. Look at them with: tmux attach   (Control-b then s picks a seat; Control-b then d leaves them running)"
  say "When each shows its resumed conversation, run: bash $0 say"
  ;;
say)
  n=0
  while IFS='|' read -r name dir seat; do
    if ! tmux has-session -t "=$name" 2>/dev/null; then say "  $name: not running, skipped"; continue; fi
    cmd=$(tmux display-message -p -t "=$name:" '#{pane_current_command}')
    if [ "$cmd" = claude ] || { printf %s "$cmd" | grep -Eq '^[0-9]+(\.[0-9]+)+$' && [ -e "$HOME/.local/share/claude/versions/$cmd" ]; }; then
      tmux send-keys -t "=$name:" -l "$MSG"; sleep 1; tmux send-keys -t "=$name:" Enter
      say "  $name: message sent"; n=$((n+1))
    else say "  $name: skipped, its pane runs $cmd, not claude"; fi
  done <<< "$SEATS"
  say "messages sent: $n"
  ;;
list)
  tmux list-panes -a -F '#{session_name}   #{pane_current_command}   #{pane_current_path}' 2>&1 ;;
*) say "Use: bash $0 up | say | list"; exit 1 ;;
esac
