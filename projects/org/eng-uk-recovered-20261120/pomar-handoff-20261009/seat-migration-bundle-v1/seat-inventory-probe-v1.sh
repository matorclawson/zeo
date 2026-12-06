#!/bin/bash
# seat-inventory-probe-v1.sh (2026-10-08, external adviser r51): read-only inventory of how the
# naked Claude seats run on matormini today, for POMAR-CC's migration design.
#
# Run once, as rodbot on matormini, from Terminal or Screen Sharing:
#   bash seat-inventory-probe-v1.sh > ~/seat-inventory-$(date -u +%Y%m%dT%H%M%SZ).txt 2>&1
# then hand the output file to POMAR-CC.
#
# It changes nothing: no fetch, no tmux changes, no writes outside its own stdout.
# It prints no credential: file NAMES under ~/.config only, never their contents; conversation
# folder names, counts and dates only, never transcript contents; ~/.zshrc lines that mention zeo
# only, with any line mentioning a token, secret, password or key dropped.
set -u
export GIT_PAGER=cat PAGER=cat LC_ALL=C
B=/Volumes/AIPEMedia1/code
SEAT_DIRS="$B/zeroemployeeorg/zeobroacastingstudio-zbs
$B/zeroemployeeorg/zeocore
$B/zeroemployeeorg/zeoconnect
$B/zeroemployeeorg/org-ledger
$B/zeroemployeeorg/zeocreator
$B/zeroemployeeorg/zeonewsroom
$B/zeroemployeeorg/zeoapp-zeoapp
$B/zeroemployeeorg/ducktyper
$B/zeroemployeeorg/zero-employee
$B/profrodai/profrod-site-profrod
$B/rasahq/rasa-community
$HOME/code/zeroemployeeorg/zeocore"

h() { printf '\n=== [%s] %s ===\n' "$1" "$2"; }

h 1 "host and user"
date -u; id -un; scutil --get LocalHostName 2>&1; sw_vers -productVersion 2>&1
df -h /Volumes/AIPEMedia1 /Volumes/ZeoWork / 2>&1

h 2 "tmux sessions and panes (session, pane, command, folder, @zeo_seat)"
if ! command -v tmux >/dev/null; then echo "tmux not on PATH"
elif ! tmux list-sessions >/dev/null 2>&1; then echo "no tmux server running"
else
  tmux list-sessions -F '#{session_name}  created=#{t:session_created}  attached=#{session_attached}  windows=#{session_windows}'
  echo "--"
  tmux list-panes -a -F '#{session_name}|#{pane_id}|#{pane_current_command}|#{pane_current_path}' |
  while IFS='|' read -r s p c d; do
    seat=$(tmux show-options -p -t "$p" -v @zeo_seat 2>/dev/null)
    printf '%-16s %-6s %-12s seat=%-10s %s\n' "$s" "$p" "$c" "${seat:-none}" "$d"
  done
fi

h 3 "running Claude and Codex processes, with their working folders"
ps -axo pid=,comm= | while read -r pid comm; do
  b=${comm##*/}
  case "$b" in
    claude|codex|codex-*) ;;
    *) printf %s "$b" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || continue ;;
  esac
  cwd=$(lsof -a -p "$pid" -d cwd -Fn 2>/dev/null | sed -n 's/^n//p')
  printf 'pid=%-7s %-10s cwd=%s\n' "$pid" "$b" "${cwd:-unknown}"
done

h 4 "Claude conversation folders (name, transcripts, newest)"
if [ -d "$HOME/.claude/projects" ]; then
  for d in "$HOME"/.claude/projects/*/; do
    [ -d "$d" ] || continue
    n=$(ls "$d" 2>/dev/null | grep -c '\.jsonl$')
    newest=$(ls -t "$d" 2>/dev/null | grep '\.jsonl$' | head -1)
    when=""; [ -n "$newest" ] && when=$(stat -f '%Sm' -t '%Y-%m-%dT%H:%M' "$d$newest" 2>/dev/null)
    printf '%-4s %-17s %s\n' "$n" "${when:--}" "$(basename "$d")"
  done | sort -k2 -r
else echo "no ~/.claude/projects"; fi

h 5 "seat folders: remote, branch, ahead/behind upstream (no fetch), dirty files, worktrees"
while read -r d; do
  [ -n "$d" ] || continue
  echo "-- $d"
  if ! git -C "$d" rev-parse --git-dir >/dev/null 2>&1; then echo "   not a git checkout (or missing)"; continue; fi
  echo "   remote:   $(git -C "$d" remote get-url origin 2>&1)"
  echo "   branch:   $(git -C "$d" rev-parse --abbrev-ref HEAD 2>&1) at $(git -C "$d" rev-parse --short HEAD 2>&1)"
  ab=$(git -C "$d" rev-list --left-right --count '@{u}...HEAD' 2>/dev/null)
  if [ -n "$ab" ]; then echo "   upstream: behind ${ab%%[[:space:]]*}, ahead ${ab##*[[:space:]]}"; else echo "   upstream: none"; fi
  echo "   dirty:    $(git -C "$d" status --porcelain 2>/dev/null | wc -l | tr -d ' ') files"
  git -C "$d" worktree list 2>&1 | sed 's/^/   wt: /'
done <<< "$SEAT_DIRS"

h 6 "the launcher"
Z=/Volumes/ZeoWork/bin/zclaude
if [ -f "$Z" ]; then shasum -a 256 "$Z"; wc -l < "$Z"; grep -n '^#' "$Z"; else echo "no $Z"; fi
ls -la /Volumes/ZeoWork/bin/ 2>&1

h 7 "seat identity plumbing (names and zeo lines only)"
ls "$HOME/.config" 2>/dev/null | grep -i -E '^gh|seat|zeo' || echo "nothing named gh, seat or zeo in ~/.config"
ls "$HOME/.config/zeo-tmux-seats" 2>&1
grep -n -i 'zeo' "$HOME/.zshrc" 2>/dev/null | grep -v -i -E 'token|secret|passw|key' || echo "no zeo lines in ~/.zshrc"
command -v zeo >/dev/null && { zeo seat --help 2>&1 | head -30; } || echo "no zeo binary on PATH"

h 8 "tools"
for t in claude codex tmux git gh go; do printf '%-7s %s\n' "$t" "$(command -v "$t" 2>/dev/null || echo absent)"; done
claude --version 2>&1 | head -1

echo; echo "=== PROBE DONE ==="
