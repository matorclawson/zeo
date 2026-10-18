#!/bin/sh
# Key intake and devices go-live: #87, #89, #90, #91 (the operator's direction of
# 2026-10-12: connections and devices through the web app). Run by zeoconnect-ops
# on matormini, from the filed copy, after checking its sha (the Architect's
# ruling: the last go-live by a one-off script; later releases go through the
# consumer):
#   sh <its directory>/intake_golive.sh
# Rollback (to the "predecessor:" step 1 prints), if ever needed:
#   ssh ... root@167.233.92.24 'ln -sfn /srv/zeoconnect/releases/<predecessor> /srv/zeoconnect/current.next && mv -T /srv/zeoconnect/current.next /srv/zeoconnect/current && systemctl restart zeoconnect-web && systemctl try-restart zeoconnect-broker'
# Prints step names and non-secret facts only; stops at the first failure.
# Admission stays OFF: the Architect turns it on only for the operator's intake.
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
RELEASE=0.1.0a1-9efb9eebc1b7
COMMIT=9efb9eebc1b78abba98f0198f0b018119a54f55c
HUBSPOT_PORTAL=6711345
SSH="ssh -i $HOME/.ssh/id_ed25519_zeoconnect_hetzner -o IdentitiesOnly=yes -o UserKnownHostsFile=$HOME/.ssh/known_hosts_zeoconnect -o BatchMode=yes root@167.233.92.24"
REPO=/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect
for f in zeoconnect-intake.service zeoconnect-intake.timer; do
  test -f "$HERE/$f" || { echo "missing $HERE/$f"; exit 1; }
done

echo "1/6 the code first (before its migrations, #89's deploy order): switch to $RELEASE"
$SSH "set -e; echo predecessor: \$(basename \$(readlink /srv/zeoconnect/current)); R=/srv/zeoconnect/releases/$RELEASE; test -f \$R/release.json; grep -q '\"commit\": \"$COMMIT\"' \$R/release.json; ln -sfn \$R /srv/zeoconnect/current.next; mv -T /srv/zeoconnect/current.next /srv/zeoconnect/current; readlink /srv/zeoconnect/current; systemctl restart zeoconnect-web; systemctl try-restart zeoconnect-broker; sleep 5; systemctl is-active zeoconnect-web zeoconnect-broker"

echo "2/6 the Broker's settings: HubSpot pinned to $HUBSPOT_PORTAL, owner-approved devices served"
$SSH "set -e; f=/etc/zeoconnect/broker.env; grep -vE '^ZEOCONNECT_(EXPECTED_HUBSPOT_PORTAL|BROKER_ALLOW_OWNER_APPROVED_DEVICES)=' \$f > \$f.new; printf 'ZEOCONNECT_EXPECTED_HUBSPOT_PORTAL=%s\nZEOCONNECT_BROKER_ALLOW_OWNER_APPROVED_DEVICES=true\n' $HUBSPOT_PORTAL >> \$f.new; chown zeoconnect-broker:zeoconnect-broker \$f.new; chmod 0400 \$f.new; mv -f \$f.new \$f; stat -c '%a %U' \$f; grep -E '^ZEOCONNECT_(EXPECTED_|BROKER_ALLOW)' \$f"

echo "3/6 the migrations: 20261012120000_sealed_intake and 20261012140000_devices_in_web"
test "$(git -C $REPO rev-parse HEAD)" = "$COMMIT" || { echo "the zeoconnect checkout is not at $COMMIT"; exit 1; }
(cd $REPO && node_modules/.bin/supabase db push --linked --yes 2>&1 | grep -vE 'new version|We recommend' | tail -6)

echo "4/6 the intake units (the hardened service and its 5 s timer)"
for f in zeoconnect-intake.service zeoconnect-intake.timer; do
  $SSH "install -m 0644 -o root -g root /dev/stdin /etc/systemd/system/$f.new && mv -f /etc/systemd/system/$f.new /etc/systemd/system/$f" < "$HERE/$f"
done
$SSH "set -e; systemctl daemon-reload; systemctl restart zeoconnect-broker; systemctl start zeoconnect-intake.service; journalctl -u zeoconnect-intake --since '-2 min' --no-pager -o cat | tail -3; systemctl enable --now zeoconnect-intake.timer; systemctl show zeoconnect-intake -p LimitCORE -p RestrictAddressFamilies -p SystemCallFilter | cut -c1-80; systemctl is-active zeoconnect-broker zeoconnect-intake.timer"

echo "5/6 readbacks"
$SSH "curl -s -o /dev/null -w 'broker healthz %{http_code}\n' http://127.0.0.1:8200/healthz"
curl -sS -m 10 -D - -o /dev/null https://connect.zeo.ac/ | grep -iE '^HTTP|zeoconnect-release'
curl -sS -m 10 -o /dev/null -w 'connect page (signed out) %{http_code}\n' https://connect.zeo.ac/connections/new/hubspot

echo "6/6 done. Admission is still OFF; the Architect turns it on for your key."
