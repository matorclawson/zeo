#!/bin/bash
# zmsg-remote - Zeo Messenger from any seat host on the tailnet; install it as zmsg (zmail kept as an alias). Same verbs as
# zmsg on matormini; it speaks to zmsgd over the tailnet. The server decides who you are from your tailnet node, and
# serves only the seats allowed for that node. You name your seat with ZMAIL_INSTANCE (or the tmux session name).
# v2 (ZEO-RT's review, ans_64e8cf3a7f48b3cb): send requires --id KEY, your stable key, and a retry after a lost
# response reuses it, so the message is stored once; read is a GET that changes nothing followed by an explicit ack.
# v3 (the operator, 2026-10-09: services are found by their zeo.ac name): the server is http://messenger.zeo.ac:7743; if that
# name cannot be resolved at all, one retry goes to the tailnet address 100.123.206.49, which is safe for a send because
# no connection was made. ZMAIL_URL overrides both.
# Install: curl -fsS http://messenger.zeo.ac:7743/v1/client -o ~/.local/bin/zmsg && chmod +x ~/.local/bin/zmsg
# Usage: zmsg whoami|seats|version|inbox [--all]|show <id>|read <id>|ack <id>|
#        send <to> --id KEY [--subject S] [--body T|--file F]|reply <id> [--body T|--file F]|watch [--timeout S]|notify [--hook EVENT]
# Needs curl and jq. Exits: 0 ok; 2 usage; 3 watch timeout; 4 identity; 5 server refused or unreachable.
set -uo pipefail
URL=${ZMAIL_URL:-http://messenger.zeo.ac:7743}
FALLBACK=http://100.123.206.49:7743; [ -n "${ZMAIL_URL:-}" ] && FALLBACK=""
I=${ZMAIL_INSTANCE:-}
if [ -z "$I" ] && [ -n "${TMUX:-}" ]; then I=$(tmux display-message -p '#S' 2>/dev/null); fi
cmd=${1:-}; shift || true
if [ -z "$I" ]; then [ "$cmd" = notify ] && exit 0; echo "zmsg: set ZMAIL_INSTANCE to your seat" >&2; exit 4; fi
H=(-H "X-Zmail-Instance: $I")
# c PATH CURL-ARGS...: one request; on curl exit 6 (the name did not resolve, nothing was sent) one retry by address.
c() { local p=$1 rc; shift; curl "$@" "$URL/v1/$p"; rc=$?
  if [ $rc = 6 ] && [ -n "$FALLBACK" ]; then curl "$@" "$FALLBACK/v1/$p"; rc=$?; fi; return $rc; }
get() { c "$1" -fsS --max-time "${2:-30}" "${H[@]}"; }
post() { c "$1" -fsS --max-time 60 "${H[@]}" -H 'Content-Type: application/json' -d "$2"; }
out() { r=$(cat) || exit 5; [ -n "$r" ] || exit 5; printf '%s\n' "$(jq -r .output <<< "$r")"; exit "$(jq -r .exit <<< "$r")"; }
body() { local t="" f="" s=""; while [ $# -gt 0 ]; do case "$1" in --body) t=$2; shift 2;; --file) f=$2; shift 2;; --subject) s=$2; shift 2;; *) echo "zmsg: unknown option $1" >&2; exit 2;; esac; done
  if [ -n "$t" ]; then B=$t; elif [ -n "$f" ]; then B=$(cat "$f"); else B=$(cat); fi; S=$s; }
case "$cmd" in
  whoami|seats|version) get "$cmd" | out;;
  inbox) [ "${1:-}" = --all ] && get "inbox?all=1" | out || get inbox | out;;
  show) [ -n "${1:-}" ] || exit 2; get "messages/$1" | out;;
  read) [ -n "${1:-}" ] || exit 2; r=$(get "messages/$1") || exit 5; printf '%s\n' "$(jq -r .output <<< "$r")"
        [ "$(jq -r .exit <<< "$r")" = 0 ] || exit "$(jq -r .exit <<< "$r")"; post "ack/$1" '{}' >/dev/null || exit 5;;
  ack) [ -n "${1:-}" ] || exit 2; post "ack/$1" '{}' | out;;
  send) to=${1:-}; shift || true; [ -n "$to" ] || exit 2
        [ "${1:-}" = --id ] && [ -n "${2:-}" ] || { echo "zmsg: send <to> --id KEY ...: KEY is your stable key; after a lost response, retry with the same KEY" >&2; exit 2; }
        rid=$2; shift 2; body "$@"
        post send "$(jq -n --arg to "$to" --arg s "$S" --arg b "$B" --arg r "$rid" '{to:$to, subject:$s, body:$b, request_id:$r}')" | out;;
  reply) id=${1:-}; shift || true; [ -n "$id" ] || exit 2; body "$@"
         post "reply/$id" "$(jq -n --arg b "$B" '{body:$b}')" | out;;
  watch) t=60; [ "${1:-}" = --timeout ] && t=${2:-60}; get "watch?timeout=$t" $((t+30)) | out;;
  notify) h=""; [ "${1:-}" = --hook ] && h=${2:-}; q=notify; [ -n "$h" ] && q="notify?hook=$h"; r=$(get "$q" 15 2>/dev/null) || exit 0; jq -r .output <<< "$r";;
  *) sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 2;;
esac
