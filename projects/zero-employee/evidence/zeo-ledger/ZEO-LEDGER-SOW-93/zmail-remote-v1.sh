#!/bin/bash
# zmail-remote-v1.sh - the org mailbox from any tailnet host (ZEO-LEDGER-SOW-93). Same verbs as zmail on matormini; it
# speaks to zmaild over the tailnet. The server decides who you are from your tailnet node, and serves only the seats
# allowed for that node. You name your seat with ZMAIL_INSTANCE (or the tmux session name).
# Install: curl -fsS http://100.123.206.49:7743/v1/client -o ~/.local/bin/zmail && chmod +x ~/.local/bin/zmail
# Usage: zmail whoami|seats|inbox [--all]|read <id>|ack <id>|send <to> [--subject S] [--body T|--file F]|
#        reply <id> [--body T|--file F]|watch [--timeout S]|notify [--hook EVENT]
# Needs curl and jq. Exits: 0 ok; 2 usage; 3 watch timeout; 4 identity; 5 server refused or unreachable.
set -uo pipefail
URL=${ZMAIL_URL:-http://100.123.206.49:7743}
I=${ZMAIL_INSTANCE:-}
if [ -z "$I" ] && [ -n "${TMUX:-}" ]; then I=$(tmux display-message -p '#S' 2>/dev/null); fi
cmd=${1:-}; shift || true
if [ -z "$I" ]; then [ "$cmd" = notify ] && exit 0; echo "zmail: set ZMAIL_INSTANCE to your seat" >&2; exit 4; fi
H=(-H "X-Zmail-Instance: $I")
get() { curl -fsS --max-time "${2:-30}" "${H[@]}" "$URL/v1/$1"; }
post() { curl -fsS --max-time 60 "${H[@]}" -H 'Content-Type: application/json' -d "$2" "$URL/v1/$1"; }
out() { r=$(cat) || exit 5; [ -n "$r" ] || exit 5; printf '%s\n' "$(jq -r .output <<< "$r")"; exit "$(jq -r .exit <<< "$r")"; }
body() { local t="" f="" s=""; while [ $# -gt 0 ]; do case "$1" in --body) t=$2; shift 2;; --file) f=$2; shift 2;; --subject) s=$2; shift 2;; *) echo "zmail: unknown option $1" >&2; exit 2;; esac; done
  if [ -n "$t" ]; then B=$t; elif [ -n "$f" ]; then B=$(cat "$f"); else B=$(cat); fi; S=$s; }
case "$cmd" in
  whoami|seats) get "$cmd" | out;;
  inbox) [ "${1:-}" = --all ] && get "inbox?all=1" | out || get inbox | out;;
  read) [ -n "${1:-}" ] || exit 2; get "messages/$1" | out;;
  ack) [ -n "${1:-}" ] || exit 2; post "ack/$1" '{}' | out;;
  send) to=${1:-}; shift || true; [ -n "$to" ] || exit 2; rid=""; if [ "${1:-}" = --id ]; then rid=${2:-}; shift 2; fi; body "$@"
        post send "$(jq -n --arg to "$to" --arg s "$S" --arg b "$B" --arg r "$rid" '{to:$to, subject:$s, body:$b, request_id:$r}')" | out;;
  reply) id=${1:-}; shift || true; [ -n "$id" ] || exit 2; body "$@"
         post "reply/$id" "$(jq -n --arg b "$B" '{body:$b}')" | out;;
  watch) t=60; [ "${1:-}" = --timeout ] && t=${2:-60}; get "watch?timeout=$t" $((t+30)) | out;;
  notify) h=""; [ "${1:-}" = --hook ] && h=${2:-}; r=$(get "notify?hook=$h" 15 2>/dev/null) || exit 0; jq -r .output <<< "$r";;
  *) sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'; exit 2;;
esac
