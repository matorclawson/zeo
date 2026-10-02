#!/bin/bash
# The sandboxes must catch each of these broken drafts: a pass here means a
# mutant survived, and the run fails.
set -u
cd "$(dirname "$0")"
SURVIVED=0
try() { # NAME SANDBOX VAR SOURCE SED
    local name=$1 sandbox=$2 var=$3 src=$4 expr=$5 m out
    m=$(mktemp "$PWD/mut.XXXXXX")
    sed "$expr" "$src" >"$m"; chmod +x "$m"
    if cmp -s "$m" "$src"; then echo "BROKEN $name: the edit did not apply"; SURVIVED=1; rm -f "$m"; return; fi
    out=$(env "$var=$m" bash "$sandbox" 2>&1 | grep -E '^FAIL|^TOTAL')
    rm -f "$m"
    if printf '%s\n' "$out" | grep -q '^FAIL'; then
        echo "CAUGHT $name"; printf '%s\n' "$out" | sed 's/^/    /'
    else
        echo "SURVIVED $name"; SURVIVED=1
    fi
}
try "the secrets line also on ssh's arguments" inbox-sandbox-test.sh CLIENT pomar-inbox \
    's/"zeo-gateway@\$HOST" \$verb "\$@"/"zeo-gateway@$HOST" $verb "$@" "$secrets"/'
try "a new request id on every start" inbox-sandbox-test.sh CLIENT pomar-inbox \
    's/    rid=\$(get request_id) || { rid=\$(hex 32); put request_id "\$rid"; }/    rid=$(hex 32); put request_id "$rid"/'
try "the secrets line written to the log" inbox-sandbox-test.sh CLIENT pomar-inbox \
    's/        log "\$verb \${\*:-} try=\$try rc=\$rc \${err:+err=\$err}"/        log "$verb ${*:-} try=$try rc=$rc $secrets"/'
try "a secret handed to an external command" inbox-sandbox-test.sh CLIENT pomar-inbox \
    's/^    put token "\$tok"; put generation "\$gen"$/    put token "$tok"; put generation "$gen"; \/usr\/bin\/true "$tok"/'
try "the key made without umask 077" gk-sandbox-test.sh GK opGK.sh \
    "s/'umask 077 \&\& exec/'exec/"
try "show prints the private half" gk-sandbox-test.sh GK opGK.sh \
    's/        \[ "\$(om "\$KEY")" = "\$U 600" \] \&\& say OK/        cat "$KEY"; [ "$(om "$KEY")" = "$U 600" ] \&\& say OK/'
try "retire copies instead of moving" gk-sandbox-test.sh GK opGK.sh \
    's|as_u /bin/mv -n "$f" "$to" \&\& \[ ! -e "$f" \]|as_u /bin/cp "$f" "$to" \&\& true|'
[ $SURVIVED = 0 ] && echo "ALL CAUGHT" || echo "A MUTANT SURVIVED"
exit $SURVIVED
