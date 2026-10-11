#!/bin/bash
# zmail-v2.sh - (v2: send takes --id KEY, a caller-chosen stable request id; the message id becomes msg-<sender>-<KEY>, so a retry after a lost response stores nothing new, and the same id with a different body is refused by the store. ZEO-RT's review, mailbox msg-zeo-rt-20261009T052734Z-34838a. Without --id, send still makes a fresh id and is not retry-safe. Otherwise v1.)
# zmail-v1.sh - the org mailbox's command (ZEO-LEDGER owns org communication; the operator, 2026-10-09).
# One store: the zero-employee relay message log (relay message-post / -inbox / -ack / -answer, D1, in main), at one
# canonical managed root on matormini. This command only hides its flags; it adds no second store and no state.
# Message life: delivered -> acknowledged -> answered (an answer is a new message back to the sender). "Answered" is not
# "done": work state stays in the stream's SOW.
#
# Identity: ZMAIL_INSTANCE, else the tmux session name when it is a registered instance. Seats on one host run as the same
# macOS user, so this is a naming convention, not a security boundary (the same limit as zeo-tmux-seats).
#
# Usage:
#   zmail whoami | seats
#   zmail send <to[,to...]> [--id KEY] [--subject S] [--body TEXT | --file F]   (stdin when neither is given)
#   zmail inbox [--all]          unread (delivered, not yet acknowledged) by default; --all includes the rest
#   zmail read <message-id>      prints the message, then acknowledges it
#   zmail ack <message-id>
#   zmail reply <message-id> [--body TEXT | --file F]   retry-safe: the same message gets one answer, ever
#   zmail watch [--timeout SECONDS]   blocks until unread mail exists (exit 0, prints it) or timeout (exit 3)
#   zmail notify [--hook EVENT] [--tmux]   prints nothing when there is no unread mail; with --hook, prints the Claude
#                                          Code hook JSON that adds the unread summary to the session's context
# Exits: 0 ok; 2 usage; 3 watch timeout; 4 identity unknown; other: the relay's status.
set -uo pipefail
ROOT=${ZMAIL_ROOT:-/Volumes/ZeoWork/zeo-mailbox/org}
ZEO=/Volumes/AIPEMedia1/code/zeo-recovery-20261003/peer-first-implementation-20261008/current-main-artifacts/artifacts/zeo
ZEO_SHA256=6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081
LOG=${ZMAIL_LOG:-/Volumes/ZeoWork/zeo-mailbox/zmail-calls.tsv}
JQ=/opt/homebrew/bin/jq

die() { echo "zmail: $2" >&2; exit "$1"; }
[ -d "$ROOT" ] || die 2 "no mailbox at $ROOT"
[ "$(shasum -a 256 "$ZEO" | cut -c1-64)" = "$ZEO_SHA256" ] || die 2 "the zeo binary is not the pinned $ZEO_SHA256"
relay() { "$ZEO" relay "$1" --root "$ROOT" --managed-relay-root "$ROOT" "${@:2}"; }
log() { printf '%s\t%s\t%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "${ME:--}" "$1" "$2" >> "$LOG"; }

known() { [ -f "$ROOT/instances/$1.json" ]; }
me() {
  local i=${ZMAIL_INSTANCE:-}
  if [ -z "$i" ] && [ -n "${TMUX:-}" ]; then i=$(tmux display-message -p '#S' 2>/dev/null); fi
  [ -n "$i" ] && known "$i" || die 4 "who am I? set ZMAIL_INSTANCE to your registered instance (zmail seats lists them)"
  ME=$i
}
gen() { "$JQ" -r '(.message_generation // 0) | if . > 0 then . else 1 end' "$ROOT/instances/$1.json"; }
body_from() { # --body TEXT | --file F | stdin
  if [ -n "${BODY_TEXT:-}" ]; then printf '%s' "$BODY_TEXT"; elif [ -n "${BODY_FILE:-}" ]; then cat "$BODY_FILE"; else cat; fi
}
parse_body_opts() {
  BODY_TEXT=""; BODY_FILE=""; SUBJECT=""; REQID=""
  while [ $# -gt 0 ]; do case "$1" in
    --body) BODY_TEXT=${2:-}; shift 2;; --file) BODY_FILE=${2:-}; shift 2;; --subject) SUBJECT=${2:-}; shift 2;; --id) REQID=${2:-}; shift 2;;
    *) die 2 "unknown option $1";; esac; done
  [ -z "$BODY_FILE" ] || [ -f "$BODY_FILE" ] || die 2 "no file $BODY_FILE"
}
unread_json() { relay message-inbox --instance "$ME" --json | "$JQ" -c '[.[] | select(.log_state=="delivered")]'; }
summary() { # one line per message: id, from, first line of the body
  "$JQ" -r '.[] | "\(.post_id)  from \(.from_instance)  \((.body // "") | split("\n")[0] | .[0:100])"'
}

cmd=${1:-}; shift || true
case "$cmd" in
  whoami) me; echo "$ME (generation $(gen "$ME"), mailbox $ROOT)";;
  seats) for f in "$ROOT"/instances/*.json; do "$JQ" -r '"\(.instance_id)\t\(.seat_type)\t\(.status)"' "$f"; done;;
  send)
    me; to=${1:-}; shift || true; [ -n "$to" ] || die 2 "send <to[,to...]>"
    IFS=, read -r -a rcpts <<< "$to"; for r in "${rcpts[@]}"; do known "$r" || die 2 "no such seat: $r (zmail seats)"; done
    parse_body_opts "$@"; b=$(body_from); [ -n "$b" ] || die 2 "empty message"
    [ -z "$SUBJECT" ] || b="Subject: $SUBJECT"$'\n\n'"$b"
    if [ -n "$REQID" ]; then [[ "$REQID" =~ ^[A-Za-z0-9._-]{1,80}$ ]] || die 2 "--id: 1-80 letters, digits, dot, dash, underscore"; id="msg-$ME-$REQID"
    else id="msg-$ME-$(date -u +%Y%m%dT%H%M%SZ)-$(openssl rand -hex 3)"; fi
    out=$(relay message-post --from "$ME" --to "$to" --message-id "$id" --body "$b" 2>&1); rc=$?
    log send "$id -> $to rc=$rc"; echo "$out"; exit $rc;;
  inbox)
    me; if [ "${1:-}" = --all ]; then relay message-inbox --instance "$ME" --all --json | "$JQ" -r '.[] | "\(.post_id)  \(.log_state)  from \(.from_instance)  \((.body // "") | split("\n")[0] | .[0:100])"'
    else u=$(unread_json); n=$("$JQ" length <<< "$u"); echo "$n unread"; summary <<< "$u"; fi;;
  read)
    me; id=${1:-}; [ -n "$id" ] || die 2 "read <message-id>"
    f="$ROOT/messages/$id.$ME.json"; [ -f "$f" ] || die 2 "no message $id in $ME's inbox"
    "$JQ" -r '"id: \(.message_id // .post_id // "-")\nfrom: \(.from_instance)\nat: \(.created_at)\nstate: \(.log_state // "-")\n---\n\(.body)"' "$f"
    st=$("$JQ" -r '.log_state // ""' "$f")
    if [ "$st" = delivered ]; then relay message-ack --message "$id" --instance "$ME" --generation "$(gen "$ME")" >/dev/null && log ack "$id"; fi;;
  ack)
    me; id=${1:-}; [ -n "$id" ] || die 2 "ack <message-id>"
    relay message-ack --message "$id" --instance "$ME" --generation "$(gen "$ME")"; rc=$?; log ack "$id rc=$rc"; exit $rc;;
  reply)
    me; id=${1:-}; shift || true; [ -n "$id" ] || die 2 "reply <message-id>"
    parse_body_opts "$@"; b=$(body_from); [ -n "$b" ] || die 2 "empty reply"
    f="$ROOT/messages/$id.$ME.json"; [ -f "$f" ] || die 2 "no message $id in $ME's inbox"
    if [ "$("$JQ" -r '.log_state // ""' "$f")" = delivered ]; then relay message-ack --message "$id" --instance "$ME" --generation "$(gen "$ME")" >/dev/null || true; fi
    out=$(relay message-answer --message "$id" --instance "$ME" --generation "$(gen "$ME")" --operation-id "op-$id-$ME" --body "$b" 2>&1); rc=$?
    log reply "$id rc=$rc"; echo "$out"; exit $rc;;
  watch)
    me; t=0; [ "${1:-}" = --timeout ] && t=${2:-0}; start=$(date +%s)
    while :; do
      u=$(unread_json); if [ "$("$JQ" length <<< "$u")" -gt 0 ]; then summary <<< "$u"; exit 0; fi
      [ "$t" -gt 0 ] && [ $(( $(date +%s) - start )) -ge "$t" ] && exit 3
      sleep 5
    done;;
  notify)
    ME=""; i=${ZMAIL_INSTANCE:-}; [ -z "$i" ] && [ -n "${TMUX:-}" ] && i=$(tmux display-message -p '#S' 2>/dev/null)
    { [ -n "$i" ] && known "$i"; } || exit 0     # not a mailbox seat: stay silent, never break a hook
    ME=$i; hook=""; tmuxbanner=0
    while [ $# -gt 0 ]; do case "$1" in --hook) hook=${2:-}; shift 2;; --tmux) tmuxbanner=1; shift;; *) shift;; esac; done
    u=$(unread_json 2>/dev/null) || exit 0; n=$("$JQ" length <<< "$u"); [ "$n" -gt 0 ] || exit 0
    text="You have $n unread org mailbox message(s) for $ME. Read each with: zmail read <id>; answer with: zmail reply <id> --body ...
$(summary <<< "$u")"
    [ $tmuxbanner = 1 ] && [ -n "${TMUX:-}" ] && tmux display-message "zmail: $n unread for $ME" 2>/dev/null
    if [ -n "$hook" ]; then "$JQ" -n --arg e "$hook" --arg t "$text" '{hookSpecificOutput:{hookEventName:$e, additionalContext:$t}}'
    else echo "$text"; fi;;
  *) sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'; exit 2;;
esac
