#!/bin/zsh
# ctl AFTER INCARNATION TAG — answer approval requests by the SOW 05 §4.1 scope until turn/completed (max ~10 min)
after=$1; inc=$2; tag=$3; n=0
sock=~/zeo/pomar-cc-data/host/host.sock
GO='go (vet|test)( -[a-z]+(=[A-Za-z0-9._]+)?)* \./cmd/pomar-agent-login/?'
CMD="^(cd /work && )?($GO( && $GO)*|git (status|diff|log)( [-A-Za-z0-9./=]+)*)\$"
for i in {1..300}; do
  evs=$(curl -sS --max-time 10 --unix-socket $sock "http://host/v1/environments/cc-1/agent/events?after=$after")
  while read -r e; do
    [[ -z $e ]] && continue
    seq=$(jq -r .sequence <<<$e); m=$(jq -r .method <<<$e); after=$seq
    if [[ $m == turn/completed ]]; then echo "seq=$seq turn/completed $(jq -c .params.turn <<<$e)"; exit 0; fi
    [[ $m == *requestApproval ]] || continue
    pid=$(jq -r .permission_id <<<$e); tool=$(jq -r .params.toolName <<<$e)
    d=decline
    if [[ $m == item/fileChange/requestApproval ]]; then
      f=$(jq -r '.params.input.file_path // .params.input.notebook_path // ""' <<<$e)
      [[ $f == /work/cmd/pomar-agent-login/* && $f != *..* ]] && d=accept
      what="$tool $f"
    else
      c=$(jq -r '.params.input.command // ""' <<<$e)
      [[ $tool == Bash && $c =~ $CMD ]] && d=accept
      what="$tool $c"
    fi
    n=$((n+1))
    r=$(curl -sS --max-time 30 --unix-socket $sock -X POST -H 'content-type: application/json' -d "{\"operation_id\":\"$tag-p$seq-$d\",\"expected_incarnation\":\"$inc\",\"decision\":\"$d\"}" "http://host/v1/environments/cc-1/agent/permissions/$pid" | jq -r .state)
    echo "seq=$seq $d ($r): ${what[1,300]}"
  done < <(jq -c '.events[]' <<<$evs)
  sleep 2
done
echo "timed out at seq=$after"
