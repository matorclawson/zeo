#!/bin/bash
# ZEO-RT zeodev setup, step Z-3a: READ ONLY. It changes nothing on the MacBook.
# It reads what Z-3 must be written from (R-39 s.3.5: a launcher is written from a probe, never from memory):
#   Pomar's launcher (/Users/rodbot/zeo/bin/zclaude): its sha256 and its full text (a script, no secrets expected);
#   the tools zeodev would use, and whether zeodev can run them; the data volume's fill (Pomar's 85% floor);
#   the MacBook's network share points (names only), for the operator.
#   Run on the MacBook, as riverar with sudo:   sudo bash zd3a-probe.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
cd /
echo "host: $(scutil --get LocalHostName)   $(date -u +%FT%TZ)"
Z=/Users/rodbot/zeo/bin/zclaude
echo "== Pomar's launcher: $(stat -f '%N %Su:%Sg %Lp %z bytes' $Z 2>&1)"
if [ -f $Z ]; then echo "   sha256 $(shasum -a 256 $Z | cut -d' ' -f1)"; echo "----- begin $Z"; cat $Z; echo "----- end $Z"; fi
echo "== other zclaude/zcodex files: $(ls -1 /Users/rodbot/zeo/bin/ 2>/dev/null | tr '\n' ' ')"
echo "== tools, and whether zeodev may run them:"
for t in /opt/homebrew/bin/claude /opt/homebrew/bin/gh /opt/homebrew/bin/tmux /opt/homebrew/bin/go /usr/bin/git /usr/bin/make; do
  r=$(readlink -f $t 2>/dev/null); if (cd /private/tmp && sudo -u zeodev /bin/test -x "$t") ; then x=yes; else x=NO; fi
  printf '   %-26s -> %-60s zeodev can run: %s\n' "$t" "${r:-missing}" "$x"
done
echo "   /opt/homebrew owner: $(stat -f '%Su:%Sg %Lp' /opt/homebrew)"
echo "== data volume: $(df -h /System/Volumes/Data | tail -1 | awk '{print $5" used, "$4" free of "$2}')   (Pomar's floor: below 85%)"
echo "== network share points on this Mac (names and folders only):"
sharing -l 2>/dev/null | awk '/^name:/{sub(/^name:[ \t]*/,""); n=$0} /^path:/{sub(/^path:[ \t]*/,""); print "   " n "  ->  " $0}'
echo "== File Sharing (smbd): $(launchctl print system/com.apple.smbd >/dev/null 2>&1 && echo loaded || echo not loaded)"
echo "Z-3A PROBE DONE"
