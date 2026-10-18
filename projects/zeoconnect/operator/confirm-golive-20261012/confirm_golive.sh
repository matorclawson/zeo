#!/bin/sh
# Confirm-on-first-connect go-live (#94 with its fix-forwards #95 and #96, and
# #92): the migrations 20261012170000_confirm_first_connect,
# 20261012180000_confirm_first_connect_fixes and
# 20261012190000_intake_admitted_under, then the release, then one intake run.
# Run by zeoconnect-ops on matormini from the filed copy, after the sha check.
# Prints step names and non-secret facts only; stops at the first failure.
#
# Order: the schema first. The running code (9efb9ee) works on the new schema
# (it settles pending rows only, wiped), but the new code needs the new schema.
#
# Rollback of the code (to the "predecessor:" step 3 prints), if ever needed:
#   ssh ... root@167.233.92.24 'ln -sfn /srv/zeoconnect/releases/<predecessor> /srv/zeoconnect/current.next && mv -T /srv/zeoconnect/current.next /srv/zeoconnect/current && systemctl restart zeoconnect-web && systemctl try-restart zeoconnect-broker'
# The migrations are forward-only; the predecessor runs on them.
set -eu
RELEASE=0.1.0a1-3c9bf93afe39
COMMIT=3c9bf93afe39dcbafe7a064a9aca9b38c050d841
SSH="ssh -i $HOME/.ssh/id_ed25519_zeoconnect_hetzner -o IdentitiesOnly=yes -o UserKnownHostsFile=$HOME/.ssh/known_hosts_zeoconnect -o BatchMode=yes root@167.233.92.24"
REPO=/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect
SQL=$(mktemp)
trap 'rm -f "$SQL"' EXIT

echo "1/5 preflight (read-only): every settled intake is wiped, every open one isn't"
test "$(git -C $REPO rev-parse HEAD)" = "$COMMIT" || { echo "the zeoconnect checkout is not at $COMMIT"; exit 1; }
cat > "$SQL" <<'EOF'
select count(*) as would_break from public.sealed_intakes
 where (status in ('admitted', 'refused')) <> (sealed = '{}'::jsonb);
EOF
BREAK=$(cd $REPO && node_modules/.bin/supabase db query --linked --output-format json -f "$SQL" 2>/dev/null \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); rows=d["rows"] if isinstance(d,dict) else d; print(rows[0]["would_break"])')
echo "rows that would break the new check: $BREAK"
test "$BREAK" = "0" || { echo "REFUSED: wipe those rows first; nothing was changed"; exit 1; }

echo "2/5 the migrations: 20261012170000, 20261012180000 and 20261012190000"
(cd $REPO && yes | node_modules/.bin/supabase db push --linked --yes 2>&1 | grep -vE 'new version|We recommend' | tail -6)

echo "3/5 the code: switch to $RELEASE"
$SSH "set -e; echo predecessor: \$(basename \$(readlink /srv/zeoconnect/current)); R=/srv/zeoconnect/releases/$RELEASE; test -f \$R/release.json; grep -q '\"commit\": \"$COMMIT\"' \$R/release.json; ln -sfn \$R /srv/zeoconnect/current.next; mv -T /srv/zeoconnect/current.next /srv/zeoconnect/current; readlink /srv/zeoconnect/current; systemctl restart zeoconnect-web; systemctl restart zeoconnect-broker; sleep 5; systemctl is-active zeoconnect-web zeoconnect-broker"

echo "4/5 the intake runs once on the new code"
$SSH "set -e; systemctl start zeoconnect-intake.service; journalctl -u zeoconnect-intake --since '-2 min' --no-pager -o cat | grep -iE 'warning|error|traceback' | tail -3 || true; systemctl is-active zeoconnect-intake.timer"

echo "5/5 readbacks"
cat > "$SQL" <<'EOF'
select provider, external_subject, (intake_id is null) as backfilled from public.provider_pins order by 1;
EOF
(cd $REPO && node_modules/.bin/supabase db query --linked --output-format json -f "$SQL" 2>/dev/null \
  | python3 -c 'import json,sys; d=json.load(sys.stdin); rows=d["rows"] if isinstance(d,dict) else d; [print("pin:", r["provider"], r["external_subject"], "backfilled" if r["backfilled"] else "confirmed") for r in rows]')
$SSH "curl -s -D - -o /dev/null http://127.0.0.1:8200/healthz | grep -iE '^HTTP|zeoconnect-release'"
curl -sS -m 10 -D - -o /dev/null https://connect.zeo.ac/ | grep -iE '^HTTP|zeoconnect-release'
curl -sS -m 10 -o /dev/null -w 'connect page (signed out) %{http_code}\n' https://connect.zeo.ac/connections/new/kit
echo "done. A confirmed key from a current owner connects unless a stop is set; global admission is unchanged."
