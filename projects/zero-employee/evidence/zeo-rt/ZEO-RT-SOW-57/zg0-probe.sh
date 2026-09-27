#!/bin/bash
# ZEO-RT, note r8 s.1: READ-ONLY probe of zgh on the MacBook, before any change. It changes nothing.
# It reads rodbot's zgh, hook and remote check (sha256), its setup files (repository names only), how the
# hook is registered in rodbot's Claude settings, whether a managed-settings file exists, and who owns the
# folders the root-owned copies would go in. Run on the MacBook, as riverar with sudo:  sudo bash zg0-probe.sh
set -u
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || { echo "STOP: this is not the MacBook (eng-uk-0006)"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "STOP: run it with sudo"; exit 1; }
cd /
echo "host: $(scutil --get LocalHostName)   $(date -u +%FT%TZ)"
B=/Users/rodbot/zeo/bin; S=/Users/rodbot/zeo/setup
echo "== rodbot's guard programs:"
for f in zgh pomar-gh-hook.sh pomar-remote-check pomar-no-python-hook.sh; do
  [ -e $B/$f ] && printf '   %-24s %s  %s\n' $f "$(stat -f '%Su:%Sg %Lp' $B/$f)" "$(shasum -a 256 $B/$f | cut -c1-16)" || printf '   %-24s missing\n' $f
done
echo "== rodbot's setup files (names, owners, lines):"
ls -l $S 2>&1 | sed 's/^/   /'
echo "== the repository allow-list (repository names):"
sed 's/^/   /' $S/pomar-repo-allowlist.txt 2>&1
echo "== seat directories by owner (owner and folder only):"
awk '{print "   " $1, $2}' $S/pomar-gh-dirs.conf 2>&1
echo "== how rodbot's Claude settings register hooks:"
for f in /Users/rodbot/.claude/settings.json /Users/rodbot/.claude/settings.local.json; do
  [ -e $f ] && { echo "   $f ($(stat -f '%Su %Lp' $f)):"; /usr/bin/jq -c '.hooks // "no hooks"' $f 2>&1 | cut -c1-600 | sed 's/^/      /'; }
done
echo "== rodbot's PATH lines mentioning zeo/bin:"
grep -n 'zeo/bin' /Users/rodbot/.zshrc /Users/rodbot/.zshenv /Users/rodbot/.zprofile 2>/dev/null | sed 's/^/   /'
M="/Library/Application Support/ClaudeCode"
echo "== managed settings: $(ls -la "$M" 2>&1 | tr '\n' ' ')"
[ -e "$M/managed-settings.json" ] && /usr/bin/jq -c . "$M/managed-settings.json" | cut -c1-600
echo "== folders for root-owned copies:"
for d in /usr/local /usr/local/libexec /usr/local/etc /usr/local/libexec/zeo-guard /usr/local/etc/zeo-guard; do printf '   %-32s %s\n' $d "$(stat -f '%Su:%Sg %Lp' $d 2>/dev/null || echo absent)"; done
echo "== zeodev's Claude settings: $(ls -la /Users/zeodev/.claude 2>&1 | tr '\n' ' ' | cut -c1-300)"
echo "ZG0 PROBE DONE"
