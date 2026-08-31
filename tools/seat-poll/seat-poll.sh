#!/usr/bin/env bash
# seat-poll.sh — bootstrap seat inbox poller (communication-topology doctrine).
#
# Every seated binding runs one of these for its whole session: poll registered
# repos every INTERVAL seconds for new issue/PR comments since the cursor,
# surface anything addressed to (or naming) this seat, and keep a durable
# cursor so restarts never re-alert. "The corpus channel is the first read,
# not the last" — made mechanical.
#
# Usage:
#   seat-poll.sh --seat "Sparring (zero-employee)" [--handle zes2] \
#     [--interval 30] [--state ~/.zeo-seat-poll] [--once] \
#     [--repo rodriveracom/org-zeroemployeeorg] [--repo owner/name ...]
#
# --once: one forced check (everything since the cursor), then exit 0. Use it
# at BOOT and before any clock-relevant filing; the loop form is for sessions.
#
# Requires: gh (authenticated), jq via gh's --jq. Read-only; no effects.
# Native replacement: 2D-III delivery states + Unit 5 attention policy. This
# script is labeled interim and expires with the interim-channel rule.

set -euo pipefail

SEAT="" HANDLE="" INTERVAL=30 ONCE=0
STATE="${HOME}/.zeo-seat-poll"
REPOS=()
while [ $# -gt 0 ]; do
  case "$1" in
    --seat) SEAT="$2"; shift 2 ;;
    --handle) HANDLE="$2"; shift 2 ;;
    --interval) INTERVAL="$2"; shift 2 ;;
    --state) STATE="$2"; shift 2 ;;
    --once) ONCE=1; shift ;;
    --repo) REPOS+=("$2"); shift 2 ;;
    -h|--help) sed -n '2,20p' "$0"; exit 0 ;;
    *) echo "seat-poll: unknown flag $1" >&2; exit 1 ;;
  esac
done
[ -n "$SEAT" ] || { echo "seat-poll: --seat is required" >&2; exit 1; }
[ ${#REPOS[@]} -gt 0 ] || REPOS=("rodriveracom/org-zeroemployeeorg")

mkdir -p "$STATE"
CURSOR_FILE="$STATE/cursor-$(echo "$SEAT$HANDLE" | tr -cd 'a-zA-Z0-9')"
[ -f "$CURSOR_FILE" ] || date -u +%Y-%m-%dT%H:%M:%SZ > "$CURSOR_FILE"

echo "seat-poll: seat='$SEAT' handle='${HANDLE:-—}' repos='${REPOS[*]}' every ${INTERVAL}s; cursor $(cat "$CURSOR_FILE")" >&2

while true; do
  SINCE="$(cat "$CURSOR_FILE")"
  NOW="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  for REPO in "${REPOS[@]}"; do
    # Issue + PR comments share one endpoint; 'since' filters server-side.
    gh api "repos/$REPO/issues/comments?since=$SINCE&per_page=100" --paginate --jq '
      .[] | {url: .html_url, at: .created_at, user: .user.login,
             head: (.body | split("\n") | map(select(
               startswith("FROM:") or startswith("TO:") or startswith("SUBJECT:")
             )) | join(" | "))}' 2>/dev/null |
    while IFS= read -r line; do
      if [ -n "$HANDLE" ] && printf '%s' "$line" | grep -qi "$HANDLE"; then
        echo "[$REPO] $line"
      elif printf '%s' "$line" | grep -qi "$(printf '%s' "$SEAT" | cut -d'(' -f1 | tr -d ' ')"; then
        echo "[$REPO] $line"
      fi
    done
  done
  printf '%s\n' "$NOW" > "$CURSOR_FILE"
  [ "$ONCE" = "1" ] && exit 0
  sleep "$INTERVAL"
done
