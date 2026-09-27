#!/bin/bash
# ZEO-RT zeodev setup, undo for Z-3. Moves ZEO-RT's seat folder and checkouts, and the launcher copy, to a
# root-only archive (nothing is deleted). The operator also revokes the token on GitHub (as matorclawson:
# Settings > Developer settings > Personal access tokens > Tokens (classic) > zeodev-mbp-interim > Delete).
#   Run on the MacBook, as riverar with sudo:   sudo bash zd3-undo.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
cd /
if pgrep -U zeodev >/dev/null 2>&1; then echo "STOP: processes are running as zeodev:"; ps -o pid,command -U zeodev | head; exit 1; fi
A=/Users/Shared/zeodev-archive/z3-$(date -u +%Y%m%dT%H%M%SZ); mkdir -p $A && chown root:wheel /Users/Shared/zeodev-archive $A && chmod 700 /Users/Shared/zeodev-archive $A
for p in /Users/zeodev/.config/zeo-seats/matorclawson-rodriveracom /Users/zeodev/code/zeroemployeeorg /usr/local/bin/zclaude-mbp; do
  [ -e $p ] && mv $p $A/ && echo "== moved $p to $A" || echo "== no $p"; done
echo "--- readback"; ls -l $A
