#!/bin/bash
# zmaild-selftest-v2.sh - exercises a running test zmaild (REST, MCP and refusals) against a throwaway mailbox.
# Usage: zmaild-selftest-v1.sh <base-url> <test-dir>   (the test dir's nodes file allows this node to act as alpha only)
set -u
U=$1; T=$2
pass=0; fail=0
check() { if eval "$2"; then echo "ok    $1"; pass=$((pass+1)); else echo "FAIL  $1"; fail=$((fail+1)); fi; }
A=(-H "X-Zmail-Instance: alpha")
r=$(curl -s "${A[@]}" "$U/v1/whoami"); check "REST whoami as alpha" '[[ "$(jq -r .output <<< "$r")" == alpha* ]]'
code=$(curl -s -o /dev/null -w '%{http_code}' -H "X-Zmail-Instance: beta" "$U/v1/whoami"); check "acting as beta, not allowed for this node, is refused 403" '[ "$code" = 403 ]'
code=$(curl -s -o /dev/null -w '%{http_code}' "$U/v1/whoami"); check "no instance named is refused 403" '[ "$code" = 403 ]'
r=$(curl -s "${A[@]}" -H 'Content-Type: application/json' -d '{"to":"beta","subject":"t","body":"over the tailnet"}' "$U/v1/send"); check "REST send stores" '[[ "$(jq -r .output <<< "$r")" == STORED* ]]'
n=$(ls "$T"/mbox/messages | grep -c '\.beta\.json$'); check "the message is in beta's inbox in the store" '[ "$n" = 1 ]'
init=$(curl -s "${A[@]}" -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"t","version":"1"}}}' "$U/mcp")
check "MCP initialize echoes the protocol version and offers tools" 'jq -e ".result.protocolVersion==\"2025-06-18\" and (.result.capabilities.tools!=null)" <<< "$init" >/dev/null'
code=$(curl -s -o /dev/null -w '%{http_code}' "${A[@]}" -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","method":"notifications/initialized"}' "$U/mcp"); check "MCP notification gets 202" '[ "$code" = 202 ]'
tl=$(curl -s "${A[@]}" -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' "$U/mcp"); check "MCP tools/list has 8 zmail tools" '[ "$(jq ".result.tools|length" <<< "$tl")" = 8 ]'
call=$(curl -s "${A[@]}" -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"zmail_send","arguments":{"to":"beta","body":"via mcp"}}}' "$U/mcp")
check "MCP tools/call zmail_send stores" '[[ "$(jq -r ".result.content[0].text" <<< "$call")" == STORED* ]] && [ "$(jq .result.isError <<< "$call")" = false ]'
bad=$(curl -s "${A[@]}" -H 'Content-Type: application/json' -d '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"zmail_send","arguments":{"to":"Bad Name!","body":"x"}}}' "$U/mcp"); check "MCP send with a bad seat name is an error result" '[ "$(jq .result.isError <<< "$bad")" = true ]'
r=$(curl -s "${A[@]}" "$U/v1/watch?timeout=6"); check "REST watch as alpha times out with exit 3 (no mail for alpha)" '[ "$(jq .exit <<< "$r")" = 3 ]'
code=$(curl -s -o /dev/null -w '%{http_code}' "$U/v1/client"); check "the client script is served" '[ "$code" = 200 ]'
b1=$(curl -s "${A[@]}" -H "Content-Type: application/json" -d '{"to":"beta","body":"retry","request_id":"rk-9"}' "$U/v1/send"); b2=$(curl -s "${A[@]}" -H "Content-Type: application/json" -d '{"to":"beta","body":"retry","request_id":"rk-9"}' "$U/v1/send"); check "REST send retried with one request_id stores one message" '[ "$(ls "$T"/mbox/posts | grep -c msg-alpha-rk-9)" = 1 ]'
echo "passed $pass, failed $fail"; [ $fail = 0 ]
