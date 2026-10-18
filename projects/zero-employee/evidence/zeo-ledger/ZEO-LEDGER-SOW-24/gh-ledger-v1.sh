#!/bin/bash
# gh-ledger-v1.sh - the only way ZEO-LEDGER reaches GitHub while its pane holds the architect's credential
# (elders' review r5, Q-G1 B condition 1, org#734 comment 5832226477). Refuses every call outside the allowlist
# and logs every call, allowed or refused, as method, path, time, decision and exit. Field values are never logged.
# Usage: gh-ledger-v1.sh api <gh api arguments>   (only the api subcommand; no graphql)
# Allowlist:
#   repository  rodriveracom/org-zeroemployeeorg only
#   reads       any GET on it
#   writes      POST git/blobs, git/trees, git/commits
#               POST git/refs creating refs/heads/records/zeo-ledger or an integrate branch
#               PATCH git/refs/heads/<those branches> with force=false only
#               POST merges with base = an integrate branch (a new commit on top of it, so a fast-forward of it)
#               POST pulls with head = one of those branches and base = main
#               POST issues/<n>/comments for n in COMMENT_THREADS
#   never       anything else: merge, review, update-branch, DELETE, settings, rulesets, another repository
set -uo pipefail
GH=/opt/homebrew/bin/gh
REPO=rodriveracom/org-zeroemployeeorg
COMMENT_THREADS=" 734 729 "
LOG=${GH_LEDGER_LOG:-/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-calls.tsv}
BRANCH_RE='^(records/zeo-ledger|zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?)$'
INTEG_RE='^zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?$'

log() { printf '%s\t%s\t%s\t%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" "$3" "$4" >> "$LOG"; }
refuse() { log "$METHOD" "$APATH" "REFUSED: $1" "-"; echo "gh-ledger REFUSE: $1 ($METHOD $APATH)" >&2; exit 4; }

METHOD=GET; APATH="-"
[ "${1:-}" = api ] || { METHOD="-"; APATH="${1:-none}"; refuse "only 'api' is allowed"; }
shift
ARGS=("$@")
explicit=""; hasfield=0; declare -A F=()
i=0; path=""
while [ $i -lt ${#ARGS[@]} ]; do
  a=${ARGS[$i]}
  case "$a" in
    -X|--method) i=$((i+1)); explicit=${ARGS[$i]:-};;
    -X*) explicit=${a#-X};;
    --method=*) explicit=${a#--method=};;
    -f|-F|--field|--raw-field) i=$((i+1)); kv=${ARGS[$i]:-}; hasfield=1; F[${kv%%=*}]=${kv#*=};;
    --input) i=$((i+1)); hasfield=1;;
    --jq|-q|-H|--header|--template|-t|--cache|-p|--preview|--hostname) i=$((i+1));;
    -*) ;;
    *) [ -z "$path" ] && path=$a;;
  esac
  i=$((i+1))
done
if [ -n "$explicit" ]; then METHOD=$(tr '[:lower:]' '[:upper:]' <<<"$explicit"); elif [ $hasfield = 1 ]; then METHOD=POST; fi
APATH=${path#/}
[ -n "$APATH" ] || refuse "no path"
case "$APATH" in graphql*) refuse "graphql is not allowed";; esac
P=${APATH%%\?*}
case "$P" in "repos/$REPO"|"repos/$REPO/"*) ;; *) refuse "outside $REPO";; esac
SUB=${P#repos/$REPO}; SUB=${SUB#/}

ok=""
if [ "$METHOD" = GET ]; then ok="read"
else
  case "$METHOD $SUB" in
    "POST git/blobs"|"POST git/trees"|"POST git/commits") ok="git-data object";;
    "POST git/refs")
      r=${F[ref]:-}; b=${r#refs/heads/}
      [[ "$r" == refs/heads/* && "$b" =~ $BRANCH_RE ]] || refuse "ref create for '$r'"
      ok="ref create $b";;
    "PATCH git/refs/heads/"*)
      b=${SUB#git/refs/heads/}
      [[ "$b" =~ $BRANCH_RE ]] || refuse "ref update for '$b'"
      [ "${F[force]:-false}" = false ] || refuse "force update"
      ok="ref fast-forward $b";;
    "POST merges")
      b=${F[base]:-}
      [[ "$b" =~ $INTEG_RE ]] || refuse "merge into '$b'"
      ok="build merge into $b";;
    "POST pulls")
      h=${F[head]:-}; h=${h#*:}
      [[ "$h" =~ $BRANCH_RE ]] || refuse "pull request from '$h'"
      [ "${F[base]:-}" = main ] || refuse "pull request base '${F[base]:-}'"
      ok="open pull request from $h";;
    "POST issues/"*"/comments")
      n=${SUB#issues/}; n=${n%/comments}
      [[ "$n" =~ ^[0-9]+$ && "$COMMENT_THREADS" == *" $n "* ]] || refuse "comment on #$n"
      ok="comment on #$n";;
    *) refuse "write not on the allowlist";;
  esac
fi
"$GH" api "${ARGS[@]}"; rc=$?
log "$METHOD" "$APATH" "ALLOWED: $ok" "$rc"
exit $rc
