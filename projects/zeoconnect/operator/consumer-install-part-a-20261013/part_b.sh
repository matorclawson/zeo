#!/bin/sh
# zeoconnect-ops SOW 6, part B: load the two launchd jobs of the WEB consumer. Run only AFTER part A, and only when the Architect
# and zeoconnect have said so (the migration-stack hold). Usage: sh part_b.sh <full 40-hex commit part A installed>
# While migrations of main are not applied in production, the consumer's first pass WRITES A HOLD and deploys nothing
# (zeoconnect, ans_93c1c269bcf072fa). This script reads that back and stops. It never clears a hold.
set -eu

COMMIT="${1:?usage: part_b.sh <full commit>}"
[ "${#COMMIT}" -eq 40 ] || { echo "need the full 40-hex commit" >&2; exit 2; }

D="$HOME/.local/share/zeoconnect-consumer"
KH="$HOME/.ssh/known_hosts_zeoconnect"
CKEY="$HOME/.ssh/id_ed25519_zeoconnect_consumer"
LA="$HOME/Library/LaunchAgents"
UIDN="$(id -u)"
HOST="$(awk '!/^#/ && NF {print $1; exit}' "$KH" | sed 's/^\[//; s/\].*$//; s/:.*$//')"
CSSH="ssh -i $CKEY -o IdentitiesOnly=yes -o UserKnownHostsFile=$KH -o BatchMode=yes root@$HOST"
step() { printf '\n== %s\n' "$*"; }

step "B1/6 part A is in place: the consumer's restricted key reaches the actuator, and the local install exists"
[ -f "$CKEY" ] || { echo "no consumer key: run part A first" >&2; exit 3; }
[ -x "$D/installed/.venv/bin/zeoconnect-web-consumer" ] || { echo "no installed consumer: run part A first" >&2; exit 3; }
$CSSH '/usr/local/libexec/zeoconnect/web-actuator status'
echo "local generation: $(cat "$D/state/generation") (the actuator checks it against the host's file on every effect)"

step "B2/6 the plists from the release commit, with the consumer's own key in place of the root key"
mkdir -p "$LA" "$D/logs"
for name in ac.zeo.zeoconnect.web-release-build ac.zeo.zeoconnect.web-consumer; do
  git --git-dir="$D/mirror.git" show "$COMMIT:deploy/consumer/$name.plist" \
    | sed 's#id_ed25519_zeoconnect_hetzner#id_ed25519_zeoconnect_consumer#' > "$LA/$name.plist.new"
  plutil -lint "$LA/$name.plist.new" >/dev/null
  mv "$LA/$name.plist.new" "$LA/$name.plist"
  echo "installed $name.plist"
done
grep -q id_ed25519_zeoconnect_consumer "$LA/ac.zeo.zeoconnect.web-consumer.plist" || { echo "consumer plist still names another key" >&2; exit 4; }
grep -q 'baseline-migrations-sha256' -A1 "$LA/ac.zeo.zeoconnect.web-consumer.plist" && echo "baseline in the plist: $(grep -A1 baseline-migrations-sha256 "$LA/ac.zeo.zeoconnect.web-consumer.plist" | tail -1 | sed 's/<[^>]*>//g' | tr -d ' ')"

step "B3/6 load the build job, then the consumer job (skipped if loaded)"
for name in ac.zeo.zeoconnect.web-release-build ac.zeo.zeoconnect.web-consumer; do
  launchctl print "gui/$UIDN/$name" >/dev/null 2>&1 && echo "$name already loaded" || launchctl bootstrap "gui/$UIDN" "$LA/$name.plist"
done

step "B4/6 run one consumer pass now"
launchctl kickstart -k "gui/$UIDN/ac.zeo.zeoconnect.web-consumer"
sleep 20
tail -20 "$D/logs/consumer.log" 2>/dev/null || true

step "B5/6 read back: no deploy happened"
ls "$D/state/hold" 2>/dev/null && echo "(a hold is written: expected while the migration stack is unapplied)" || echo "no hold file"
ls "$D/state/receipts" 2>/dev/null | tail -3 || true
$CSSH '/usr/local/libexec/zeoconnect/web-actuator status'
echo "public identity: $(curl -sS -o /dev/null -D - https://connect.zeo.ac/ | grep -i '^zeoconnect-release' | tr -d '\r')"

step "B6/6 done"
printf 'Part B loaded both jobs. The consumer takes no further act until a hold is cleared, with a reason, by the Architect and zeoconnect:\n  zeoconnect-web-consumer clear --state %s/state --hold <id> --reference <evidence> --applied-migrations-sha256 <digest> --generation 1\n' "$D"
