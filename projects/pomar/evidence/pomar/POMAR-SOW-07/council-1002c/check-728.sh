#!/bin/bash
# check-728.sh: POMAR's scheduled read of org issue #728 (the council's note of
# 2026-10-02 17:55Z §7). Prints each comment not yet seen and not POMAR's own
# (ZEO-RT posts under the same login, so POMAR's are told by their opening
# "**POMAR →"). State: the newest comment id and time seen, and the time of the
# last successful check. A failed read changes no state and exits 1.
set -u
S=$HOME/zeo/tmp/pomar/watch
mkdir -p "$S"
SEEN=$S/last-seen        # "ID CREATED_AT" of the newest comment read
OK=$S/last-ok            # the time of the last successful check
LOG=$S/log
now=$(date -u +%FT%TZ)
since=$(awk '{print $2}' "$SEEN" 2>/dev/null)
since=${since:-2026-10-02T17:55:00Z}
last_id=$(awk '{print $1}' "$SEEN" 2>/dev/null)
out=$("$HOME/zeo/bin/zgh" api "repos/rodriveracom/org-zeroemployeeorg/issues/728/comments?since=$since&per_page=100" 2>&1) || {
    echo "$now FAIL $out" | head -c 400 >>"$LOG"; echo >>"$LOG"
    echo "CHECK FAILED at $now: $(printf '%s' "$out" | head -c 200)"; exit 1; }
new=$(printf '%s' "$out" | jq -r --arg last "${last_id:-0}" '
    [.[] | select((.id | tostring) != $last and (.id > ($last | tonumber)))]
    | map(select(.body | startswith("**POMAR →") | not))
    | .[] | "=== \(.id) \(.user.login) \(.created_at)\n\(.body)\n"') || { echo "CHECK FAILED at $now: bad JSON"; exit 1; }
newest=$(printf '%s' "$out" | jq -r 'max_by(.id) // empty | "\(.id) \(.created_at)"')
[ -n "$newest" ] && echo "$newest" >"$SEEN"
echo "$now" >"$OK"
n=$(printf '%s' "$new" | grep -c '^=== ')
echo "$now ok new=$n newest=${newest:-none}" >>"$LOG"
if [ "$n" = 0 ]; then echo "NO NEW COMMENTS (checked $now)"; else echo "NEW COMMENTS: $n"; printf '%s\n' "$new"; fi
