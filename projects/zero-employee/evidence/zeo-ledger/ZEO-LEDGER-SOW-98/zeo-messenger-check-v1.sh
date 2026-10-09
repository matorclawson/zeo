#!/bin/bash
# zeo-messenger-check-v1.sh - checks Zeo Messenger from the operator's iMac or from eng-uk-0006 (ZEO-LEDGER SOW-97).
# Read-only: it sends no message and acknowledges nothing (GET never acknowledges). It finds the Tailscale CLI, works out
# which tailnet machine it is on, checks the path to mac-mini, then asks the server who it is for each seat this machine
# may act as, and checks that a seat belonging to another machine is refused. It ends with a block to paste back.
# Usage: bash zeo-messenger-check-v1.sh
set -u
IP=100.123.206.49; PORT=7743; NAME=messenger.zeo.ac
pass=0; fail=0; out=""
note() { out+="$1"$'\n'; echo "$1"; }
ok()   { pass=$((pass+1)); note "PASS $1"; }
bad()  { fail=$((fail+1)); note "FAIL $1"; }
info() { note "INFO $1"; }

# 1. The Tailscale CLI: the app binary needs TERM set to answer as a CLI.
export TERM=${TERM:-dumb}
TS=""
for c in /Applications/Tailscale.app/Contents/MacOS/Tailscale "$(command -v tailscale 2>/dev/null)" /usr/local/bin/tailscale /opt/homebrew/bin/tailscale; do
  [ -n "$c" ] && [ -x "$c" ] || continue
  if "$c" ip -4 2>/dev/null | grep -q '^100\.'; then TS=$c; break; fi
done
if [ -z "$TS" ]; then bad "no working Tailscale CLI found; is Tailscale running and signed in?"; else ok "Tailscale CLI: $TS"; fi
ME=$([ -n "$TS" ] && "$TS" ip -4 2>/dev/null | head -1)
case "$ME" in
  100.97.168.76)   HOST=rodimac;     SEATS="operator";                 FOREIGN=zeo-ledger;;
  100.125.183.112) HOST=eng-uk-0006; SEATS="pomar pomar-cc ducktyper"; FOREIGN=operator;;
  100.123.206.49)  HOST=mac-mini;    SEATS="${ZCHK_SEATS:-zeo-ledger}"; FOREIGN=operator
                   [ "${ZCHK_ALLOW_MACMINI:-}" = 1 ] || { echo "STOP: this check is for the iMac or eng-uk-0006, not mac-mini" >&2; exit 1; };;
  *) HOST=unknown; SEATS=""; FOREIGN=operator;;
esac
note "machine: $HOST ($(hostname -s), user $(id -un)), tailnet address ${ME:-none}"
[ "$HOST" = unknown ] && bad "this machine's tailnet address ${ME:-none} is not one of the seat hosts"

# 2. The path to mac-mini.
if [ -n "$TS" ]; then
  if "$TS" ping -c 1 --timeout 5s "$IP" >/dev/null 2>&1; then ok "tailscale ping mac-mini"; else bad "tailscale ping mac-mini failed"; fi
fi
if nc -z -G 5 "$IP" "$PORT" >/dev/null 2>&1; then ok "port $PORT on mac-mini is open to this machine"; else bad "port $PORT on mac-mini is not reachable from here"; fi

# 3. Ask the server. The answer is JSON {"exit":0,"output":"..."}; jq if present, else plutil, else the raw text.
field() {
  if command -v jq >/dev/null 2>&1; then jq -r ".$1" 2>/dev/null
  else plutil -extract "$1" raw -o - - 2>/dev/null || cat; fi
}
call() { # seat path [host] -> sets CODE and BODY
  local h=${3:-$IP}
  BODY=$(curl -sS -m 10 -o /dev/stdout -w '\n%{http_code}' -H "X-Zmail-Instance: $1" "http://$h:$PORT$2" 2>&1)
  CODE=${BODY##*$'\n'}; BODY=${BODY%$'\n'*}
}
call "${SEATS%% *}" /v1/version
if [ "$CODE" = 200 ]; then ok "server answers: $(printf '%s' "$BODY" | field output | head -1)"; else bad "version: HTTP $CODE $BODY"; fi
for s in $SEATS; do
  call "$s" /v1/whoami
  w=$(printf '%s' "$BODY" | field output | head -1)
  if [ "$CODE" = 200 ] && printf '%s' "$w" | grep -q "^$s (generation [0-9]"; then ok "acts as $s: $w"; else bad "whoami as $s: HTTP $CODE $BODY"; fi
  call "$s" /v1/inbox
  if [ "$CODE" = 200 ]; then ok "inbox of $s readable: $(printf '%s' "$BODY" | field output | head -1)"; else bad "inbox of $s: HTTP $CODE $BODY"; fi
done
call "$FOREIGN" /v1/whoami
if [ "$CODE" = 403 ]; then ok "a seat of another machine ($FOREIGN) is refused"; else bad "acting as $FOREIGN was not refused: HTTP $CODE $BODY"; fi

# 4. The name. Until zeoconnect creates it, it does not resolve; that is expected, not a failure.
r=$(dig +short "$NAME" A 2>/dev/null | head -1)
[ -z "$r" ] && r=$(dscacheutil -q host -a name "$NAME" 2>/dev/null | awk '/ip_address/{print $2; exit}')
if [ -z "$r" ]; then info "$NAME does not resolve yet (zeoconnect is creating it)"
elif [ "$r" != "$IP" ]; then bad "$NAME resolves to $r, expected $IP"
else
  call "${SEATS%% *}" /v1/version "$NAME"
  if [ "$CODE" = 200 ]; then ok "$NAME resolves to $IP and the server answers by name"
  else info "$NAME resolves to $IP; the server does not accept the name yet (HTTP $CODE), until ZEO-LEDGER restarts it"; fi
fi

echo
echo "===== PASTE EVERYTHING BELOW BACK TO ZEO-LEDGER ====="
printf 'zeo-messenger-check-v1 on %s at %s: %d passed, %d failed\n%s' "$HOST" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$pass" "$fail" "$out"
echo "===== END ====="
