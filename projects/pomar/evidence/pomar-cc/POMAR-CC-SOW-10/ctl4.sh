#!/bin/zsh
# ctl4 AFTER INCARNATION TAG ALLOWFILE — cc-4 controller: accepts a permission
# request only when its command is exactly a line of ALLOWFILE; declines the rest.
# Stops at turn/completed. Prints each decision.
after=$1; inc=$2; tag=$3; allow=$4; sock=~/zeo/pomar-cc-data/host/host.sock
for i in {1..200}; do
  evs=$(curl -sS --max-time 10 --unix-socket $sock "http://host/v1/environments/cc-4/agent/events?after=$after")
  while read -r e; do
    [[ -z $e ]] && continue
    seq=$(jq -r .sequence <<<$e); m=$(jq -r .method <<<$e); after=$seq
    if [[ $m == turn/completed ]]; then echo "seq=$seq turn/completed $(jq -c .params.turn.status <<<$e)"; exit 0; fi
    [[ $m == *requestApproval ]] || continue
    pid=$(jq -r .permission_id <<<$e); c=$(jq -r '.params.input.command // ("FILE " + (.params.input.file_path // ""))' <<<$e)
    d=decline; grep -Fxq -- "$c" $allow && d=accept
    curl -sS --max-time 30 --unix-socket $sock -X POST -H 'content-type: application/json' -d "{\"operation_id\":\"$tag-p$seq-$d\",\"expected_incarnation\":\"$inc\",\"decision\":\"$d\"}" "http://host/v1/environments/cc-4/agent/permissions/$pid" > /dev/null
    echo "seq=$seq $d: ${c[1,240]}"
  done < <(jq -c '.events[]' <<<$evs)
  sleep 2
done
echo "timed out at seq=$after"
