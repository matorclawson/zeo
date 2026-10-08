#!/bin/zsh
# rt4 INCARNATION DELAY — stands in for RT on cc-4's controller route: replies to
# each pending controller request through POST .../controller/requests/{id}/reply.
# The first reply (success) after DELAY seconds; later ones are error replies.
# Native transport only, not an organisational acknowledgement.
inc=$1; delay=$2; sock=~/zeo/pomar-cc-data/host/host.sock; n=0; typeset -A done
for i in {1..300}; do
  reqs=$(curl -sS --max-time 10 --unix-socket $sock http://host/v1/environments/cc-4/agent/controller/requests)
  for id in $(jq -r '.requests | to_entries[] | select(.value.state=="pending") | .key' <<<$reqs); do
    [[ -n ${done[$id]} ]] && continue
    r=$(jq -c --arg id $id '.requests[$id]' <<<$reqs); n=$((n+1)); done[$id]=1
    echo "$(date -u +%H:%M:%S) request $n: $(jq -c '{capability,data,call:.binding.call_id,op:.binding.operation_id}' <<<$r)"
    if [[ $n == 1 ]]; then sleep $delay; text="post 41 is waiting. Its code word is ORCHARD-41."; ok=true; else text="post 99 is not the current command."; ok=false; fi
    body=$(jq -c --arg t "$text" --argjson ok $ok --arg rid "rt-reply-$(jq -r .binding.operation_id <<<$r)-$n" '{reply_id:$rid, binding:.binding, text:$t, success:$ok}' <<<$r)
    echo "$(date -u +%H:%M:%S) reply $n: $(curl -sS --max-time 30 --unix-socket $sock -X POST -H 'content-type: application/json' -d "$body" http://host/v1/environments/cc-4/agent/controller/requests/$id/reply | jq -c '{state, reply_id:.reply.reply_id}')"
  done
  [[ $n -ge 2 ]] && exit 0
  sleep 2
done
