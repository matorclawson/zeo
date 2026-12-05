#!/bin/bash
# zeo seats v4 (elders' note r31). Replaces zeo-seats-up-v1..v3 for running seats. Run as rodbot on matormini,
# or from the iMac as:  ssh -t rodbot@mac-mini bash zeo-seats-v4.sh <command>
#
# Why v4: v1 set each pane's @zeo_seat to the gh seat folder name (matorclawson). The shell hook knows pane seats
# by role name (master), so it found none, marked the pane inactive, and switched git's network off
# (GIT_SSH_COMMAND=/usr/bin/false, GIT_ALLOW_PROTOCOL=file) for every program started in it. The elders' error.
# The environment of a running program cannot be changed, so each affected Claude is closed and resumed with
# --continue in a pane whose seat is right.
#
#   probe                read only: the pane seats this host knows, the shell hook's lines, pane seats set by hand
#                        in shell history, and each seat session's pane seat and program
#   pause                ask every seat whose pane seat is wrong to reach a resting point and answer RESEAT-READY
#   reseat               for each seat that answered RESEAT-READY: /exit, set the right pane seat, new login shell,
#                        check that the shell now has the seat and git on, then resume Claude with --continue
#   reseat-one NAME SEAT the same for one session with a pane seat named by the operator (DuckTyper, after probe)
#   resume               tell each reseated seat that git is back, and about its inbox and outbox folders
#   tell NAME|all FILE.. copy files into a seat's inbox folder (never overwriting), then tell the seat in its pane
#   collect [all]        write a tar of the seats' new outbox files to standard output, for the elders
#
# It kills nothing: Claude is asked to exit with /exit, and a seat that has not answered RESEAT-READY is left alone.
# It deletes nothing, and never overwrites a file in an inbox.
set -u
Z=/Volumes/ZeoWork/bin/zclaude
B=/Volumes/AIPEMedia1/code
BOX=/Volumes/ZeoWork/tmp
SEATCONF=$HOME/.config/zeo-tmux-seats
MASTER_ACCOUNT=matorclawson
# session | folder | gh seat (zclaude's third argument) | pane seat (tmux @zeo_seat, what the shell hook reads)
SEATS="zeort|$B/zeroemployeeorg/zero-employee|matorclawson|master
ducktyper|$B/zeroemployeeorg/ducktyper||
zbs|$B/zeroemployeeorg/zeobroacastingstudio-zbs|matorclawson|master
zeo-ledger|$B/zeroemployeeorg/org-ledger|matorclawson|master
profrod|$B/profrodai/profrod-site-profrod|matorclawson|master
zeoapp|$B/zeroemployeeorg/zeoapp-zeoapp|master|master"
PAUSE='Operator (elders note r31): your git cannot reach GitHub because the launcher that restarted you put the wrong seat on your tmux pane. That was the elders error, not a freeze, so do not work around it. This session will be closed with /exit and resumed with --continue in a correctly seated pane. Get to a resting point now: let running commands and background agents finish, or stop them and write down where they stopped; commit locally by explicit path; record your next act in your SOW. Then answer with one line: the words RESEAT and READY joined by a hyphen.'
# shellcheck disable=SC2016 # typed into the pane's shell, which expands it there
CHECK='printf "seat-check:%s:%s:%s\n" "${ZEO_TMUX_SEAT:-none}" "${ZEO_TMUX_ACCOUNT:-none}" "$( { [ "${GIT_SSH_COMMAND:-}" = /usr/bin/false ] || [ "${GIT_ALLOW_PROTOCOL:-}" = file ]; } && echo off || echo on)"'

say() { echo "$*" >&2; }
[ "$(id -un)" = rodbot ] || { say "STOP: run this as rodbot on matormini (you are $(id -un))"; exit 1; }
command -v tmux >/dev/null || { say "STOP: tmux is not on PATH"; exit 1; }

opt()    { tmux show-options -pqv -t "=$1:" "$2" 2>/dev/null; }
pcmd()   { tmux display-message -p -t "=$1:" '#{pane_current_command}' 2>/dev/null; }
is_claude() {
  local c; c=$(pcmd "$1")
  [ "$c" = claude ] || { printf %s "$c" | grep -Eq '^[0-9]+(\.[0-9]+)+$' && [ -e "$HOME/.local/share/claude/versions/$c" ]; }
}
is_shell() { case "$(pcmd "$1")" in zsh|-zsh|bash|-bash|sh) return 0;; *) return 1;; esac; }
type_line() { tmux send-keys -t "=$1:" -l "$2"; sleep 1; tmux send-keys -t "=$1:" Enter; }
tail_text() { tmux capture-pane -p -J -t "=$1:" -S "-$2" 2>/dev/null; }
row()    { printf '%s\n' "$SEATS" | awk -F'|' -v n="$1" '$1==n'; }
boxes()  { mkdir -p "$BOX/$1/inbox" "$BOX/$1/outbox" && chmod 700 "$BOX/$1" "$BOX/$1/inbox" "$BOX/$1/outbox"; }

# reseat_one NAME DIR GHSEAT PANESEAT
reseat_one() {
  local name=$1 dir=$2 gh=$3 want=$4 got acct i
  tmux has-session -t "=$name" 2>/dev/null || { say "  $name: not running, skipped"; return 1; }
  [ -f "$SEATCONF/ssh-$want.conf" ] || { say "  $name: SKIPPED, this host has no pane seat '$want' ($SEATCONF/ssh-$want.conf)"; return 1; }
  if [ "$(opt "$name" @zeo_reseated)" = 1 ]; then say "  $name: already reseated, left alone"; return 0; fi
  if is_claude "$name"; then
    tail_text "$name" 80 | grep -qF 'RESEAT-READY' || { say "  $name: not ready yet (no RESEAT-READY in its pane), left alone; run reseat again when it shows"; return 1; }
    type_line "$name" /exit
    for i in $(seq 1 30); do is_claude "$name" || break; sleep 1; done
    if is_claude "$name"; then say "  $name: Claude did not exit within 30 s, left alone; look at the pane"; return 1; fi
  fi
  is_shell "$name" || { say "  $name: its pane runs $(pcmd "$name"), not a shell, left alone"; return 1; }
  tmux set-option -p -t "=$name:" @zeo_reseat_started 1
  tmux set-option -p -t "=$name:" @zeo_seat "$want"
  type_line "$name" 'exec zsh -l'; sleep 5
  type_line "$name" "$CHECK"
  got=""
  for i in $(seq 1 40); do
    got=$(tail_text "$name" 30 | grep -Eo 'seat-check:[A-Za-z0-9_.-]+:[A-Za-z0-9_.-]+:(on|off)' | tail -1)
    [ -n "$got" ] && break
    [ "$i" = 20 ] && type_line "$name" "$CHECK"
    sleep 1
  done
  # pass only when: the seat is the one set, the account is named (not none), git is on; master must be matorclawson
  acct=${got#"seat-check:$want:"}; acct=${acct%:on}
  if [ -z "$got" ] || [ "${got#"seat-check:$want:"}" = "$got" ] || [ "${got%:on}" = "$got" ] || [ -z "$acct" ] || [ "$acct" = none ] \
     || { [ "$want" = master ] && [ "$acct" != "$MASTER_ACCOUNT" ]; }; then
    say "  $name: STOP for this seat. After the new shell the pane reads '${got:-nothing}', expected seat $want, a named account${MASTER_ACCOUNT:+ ($MASTER_ACCOUNT for master)} and git on. Claude was NOT started. Send this line to the elders."
    return 1
  fi
  type_line "$name" "$Z $name $dir${gh:+ $gh} --continue"
  tmux set-option -p -t "=$name:" @zeo_reseated 1
  say "  $name: reseated ($got), Claude resuming with --continue"
}

case "${1:-}" in
probe)
  say "== pane seats this host knows (from $SEATCONF/ssh-*.conf, names only)"
  for f in "$SEATCONF"/ssh-*.conf; do [ -f "$f" ] && { b=${f##*/ssh-}; say "  ${b%.conf}"; }; done
  say "== gh seat folders"
  for d in "$HOME"/.config/gh-*; do [ -d "$d" ] && say "  ${d##*/}"; done
  say "== the shell hook: lines naming the pane seat"
  grep -n -E 'zeo_seat|zeo seat|ZEO_TMUX' "$HOME/.zshrc" "$HOME/.zprofile" "$HOME/.zshenv" 2>/dev/null | grep -v -i -E 'token|secret|passw' | sed 's/^/  /' >&2
  say "== pane seats set by hand, from shell history (count, value)"
  grep -a -h -o '@zeo_seat [A-Za-z0-9_.-]*' "$HOME/.zsh_history" "$HOME/.bash_history" 2>/dev/null | sort | uniq -c | sed 's/^/  /' >&2
  say "== seat sessions: pane seat now / reseated / program"
  while IFS='|' read -r name _ _ want; do
    if tmux has-session -t "=$name" 2>/dev/null; then
      say "  $name: @zeo_seat='$(opt "$name" @zeo_seat)' (should be '${want:-?}') reseated='$(opt "$name" @zeo_reseated)' runs $(pcmd "$name")"
    else say "  $name: not running"; fi
  done <<< "$SEATS"
  ;;
pause)
  n=0
  while IFS='|' read -r name _ _ want; do
    tmux has-session -t "=$name" 2>/dev/null || { say "  $name: not running, skipped"; continue; }
    if [ "$(opt "$name" @zeo_reseat_started)" = 1 ]; then say "  $name: reseat already started, not paused"; continue; fi
    if [ -n "$want" ] && [ "$(opt "$name" @zeo_seat)" = "$want" ]; then say "  $name: pane seat already '$want', not paused"; continue; fi
    if is_claude "$name"; then type_line "$name" "$PAUSE"; say "  $name: pause message sent"; n=$((n+1))
    else say "  $name: skipped, its pane runs $(pcmd "$name"), not claude"; fi
  done <<< "$SEATS"
  say "pause messages sent: $n. When a seat shows RESEAT-READY, run: bash $0 reseat   (it only touches seats that show it)"
  ;;
reseat)
  while IFS='|' read -r name dir gh want; do
    if [ -z "$want" ]; then say "  $name: its pane seat is not known to this script. Read 'probe', then: bash $0 reseat-one $name <seat>"; continue; fi
    if [ "$(opt "$name" @zeo_seat)" = "$want" ] && [ "$(opt "$name" @zeo_reseat_started)" != 1 ]; then
      say "  $name: pane seat already '$want', left alone"; continue
    fi
    reseat_one "$name" "$dir" "$gh" "$want" || true
  done <<< "$SEATS"
  say "When each reseated seat shows its resumed conversation, run: bash $0 resume"
  ;;
reseat-one)
  [ $# -eq 3 ] || { say "Use: bash $0 reseat-one NAME SEAT"; exit 1; }
  r=$(row "$2"); [ -n "$r" ] || { say "STOP: no seat session named $2 in this script"; exit 1; }
  IFS='|' read -r name dir gh _ <<< "$r"
  reseat_one "$name" "$dir" "$gh" "$3"
  ;;
resume)
  n=0
  while IFS='|' read -r name _ _ _; do
    [ "$(opt "$name" @zeo_reseated)" = 1 ] || continue
    [ "$(opt "$name" @zeo_resumed)" = 1 ] && { say "  $name: already told"; continue; }
    is_claude "$name" || { say "  $name: its pane runs $(pcmd "$name"), not claude yet; run resume again in a moment"; continue; }
    boxes "$name" || { say "  $name: could not create $BOX/$name/inbox and outbox"; continue; }
    type_line "$name" "Operator (elders note r31): you are resumed in a correctly seated pane and git reaches GitHub again; confirm with one git fetch, then continue from your SOW and push what you committed while blocked, one branch at a time. From now on the operator and the elders reach you through $BOX/$name/inbox, and you answer them by writing a markdown file in $BOX/$name/outbox, never on a GitHub issue. PR evidence under R-41 stays on the PR, and SOWs stay on your records branch."
    tmux set-option -p -t "=$name:" @zeo_resumed 1; say "  $name: told"; n=$((n+1))
  done <<< "$SEATS"
  say "told: $n"
  ;;
tell)
  [ $# -ge 3 ] || { say "Use: bash $0 tell NAME|all FILE..."; exit 1; }
  who=$2; shift 2
  for f in "$@"; do [ -f "$f" ] || { say "STOP: no file $f. Nothing copied."; exit 1; }; done
  if [ "$who" = all ]; then names=$(printf '%s\n' "$SEATS" | cut -d'|' -f1); else
    [ -n "$(row "$who")" ] || { say "STOP: no seat session named $who"; exit 1; }; names=$who; fi
  for name in $names; do
    boxes "$name" || { say "  $name: could not create its folders"; continue; }
    list=""
    for f in "$@"; do
      b=${f##*/}; dst=$BOX/$name/inbox/$b; s=$(shasum -a 256 "$f" | cut -d' ' -f1)
      if [ -e "$dst" ]; then
        if [ "$(shasum -a 256 "$dst" | cut -d' ' -f1)" = "$s" ]; then say "  $name: $b already in its inbox, not told again"; continue; else
          say "  $name: STOP for this file, a different $b is already in its inbox; give the new one a new name"; continue; fi
      elif ! { cp "$f" "$dst" && chmod 600 "$dst"; }; then say "  $name: copy of $b failed"; continue; fi
      list="$list $b (sha256 ${s:0:12}…);"
    done
    [ -n "$list" ] || continue
    if tmux has-session -t "=$name" 2>/dev/null && is_claude "$name"; then
      type_line "$name" "Operator: new in your inbox $BOX/$name/inbox:$list check each sha256, read it in full, and act on it. Answer by writing a markdown file in $BOX/$name/outbox, not on a GitHub issue."
      say "  $name: copied and told"
    else say "  $name: copied; its pane is not running Claude, so it was not told"; fi
  done
  ;;
collect)
  # Standard output is the tar and nothing else. Each seat's outbox/.collected lists the sha256 of what was taken.
  # If the tar did not arrive, run "collect all" to take everything again.
  files=()
  for d in "$BOX"/*/outbox; do
    [ -d "$d" ] || continue
    touch "$d/.collected"
    for f in "$d"/*.md; do
      [ -f "$f" ] || continue
      s=$(shasum -a 256 "$f" | cut -d' ' -f1)
      if [ "${2:-}" = all ] || ! grep -qx "$s" "$d/.collected"; then files+=("${f#"$BOX"/}"); echo "$s" >> "$d/.collected"; fi
    done
  done
  [ "${#files[@]}" -gt 0 ] || { say "nothing new in any outbox"; exit 0; }
  say "collected ${#files[@]} files:"; printf '  %s\n' "${files[@]}" >&2
  tar -C "$BOX" -cf - "${files[@]}"
  ;;
*) say "Use: bash $0 probe | pause | reseat | reseat-one NAME SEAT | resume | tell NAME|all FILE... | collect [all]"; exit 1 ;;
esac
