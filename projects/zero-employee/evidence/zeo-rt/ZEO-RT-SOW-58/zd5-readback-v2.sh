#!/bin/bash
# ZEO-RT zeodev setup, step Z-5 v2: R-37 amendment 1 s.3.9's readbacks, run AS zeodev (no sudo), after Z-3 and Z-4.
# v2 (elders' ruling r9 s.3): each other account's folder reads absent, denied or READABLE. A folder that does not
# exist yet proves nothing (it is reported, not passed); only "denied" passes. R-37 s.3.9's socket check belongs to
# POMAR's runbook P, and no second stream starts in zeodev until P has passed it.
# Reads only. Every check tests an exit status. Run on the MacBook, logged in as zeodev:
#   bash /Users/Shared/zd5-readback.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -un)" = zeodev ] || { echo "STOP: run this as zeodev (ssh zeodev@...), not $(id -un)"; exit 1; }
cd "$HOME"
b=""; say() { printf '  %-58s %s\n' "$1" "$2"; }
if /usr/bin/sudo -n true >/dev/null 2>&1; then say "sudo -n true:" "SUCCEEDS (FAIL)"; b="$b sudo"; else say "sudo -n true:" "fails (PASS)"; fi
for p in /Users/rodbot /Users/zeobuild /Users/riverar /private/var/pomar; do
  if [ ! -e "$p" ]; then say "list $p:" "absent (NOT PROVEN)"
  elif /bin/ls "$p" >/dev/null 2>&1; then say "list $p:" "READABLE (FAIL)"; b="$b reads-$p"
  else say "list $p:" "denied (PASS)"; fi
done
g=$(id -Gn | tr ' ' '\n' | grep -i -E 'pomar|admin|staff|wheel' | tr '\n' ' ')
if [ -z "$g" ]; then say "groups pomar/admin/staff/wheel:" "none (PASS)"; else say "groups pomar/admin/staff/wheel:" "$g(FAIL)"; b="$b groups"; fi
SD=$HOME/.config/zeo-seats/matorclawson-rodriveracom
login=$(GH_CONFIG_DIR=$SD gh api user --jq .login 2>/dev/null)
if [ "$login" = matorclawson ]; then say "the seat's gh api user:" "matorclawson (PASS)"; else say "the seat's gh api user:" "${login:-none} (FAIL)"; b="$b gh"; fi
if tmux -L zd5-check new-session -d -s check 'sleep 5' >/dev/null 2>&1 && tmux -L zd5-check has-session -t check >/dev/null 2>&1; then say "tmux starts:" "yes (PASS)"; else say "tmux starts:" "NO (FAIL)"; b="$b tmux"; fi
tmux -L zd5-check kill-server >/dev/null 2>&1
v=$(perl -e 'alarm 20; exec @ARGV' claude --version </dev/null 2>/dev/null | head -1)
if [ -n "$v" ]; then say "claude starts (claude --version):" "$v (PASS)"; else say "claude starts (claude --version):" "no answer in 20 s (FAIL)"; b="$b claude"; fi
if [ -f "$HOME/.claude/.credentials.json" ]; then say "Claude sign-in stored in:" "~/.claude/.credentials.json, $(stat -f '%Su %Lp' $HOME/.claude/.credentials.json)"; else say "Claude sign-in file:" "none found (see Z-4)"; fi
if /usr/local/bin/zclaude-mbp x /private/tmp s >/dev/null 2>&1; then say "launcher refuses a non-git folder:" "NO (FAIL)"; b="$b launcher"; else say "launcher refuses a non-git folder:" "yes (PASS)"; fi
for r in zero-employee org-zeo-rt; do say "checkout $r:" "$(git -C $HOME/code/zeroemployeeorg/$r rev-parse --abbrev-ref HEAD 2>/dev/null) $(git -C $HOME/code/zeroemployeeorg/$r rev-parse --short HEAD 2>/dev/null)"; done
say "data volume:" "$(df -h /System/Volumes/Data | tail -1 | awk '{print $5}') used"
[ -z "$b" ] && echo "STEP Z-5 OK" || echo "STEP Z-5 NOT OK:$b"
