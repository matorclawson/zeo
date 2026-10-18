#!/usr/bin/env bash
# gh-architect-v1.sh - the Stage A Architect's only route to GitHub (ZEO-LEDGER-SOW-42 rev c, sections 1 and 6 item 6).
# Allows: GET on repos/rodriveracom/org-zeroemployeeorg/...; POST repos/.../issues/<n>/comments for n in COMMENT_THREADS,
# with exactly one body field. Refuses everything else before calling gh. Logs time, method, path, decision, exit;
# never a field value. Exits: gh's status when allowed; 40 refused; 41 aborted before a decision.
# GH_ARCHITECT_DRYRUN=1 decides and logs but never calls gh; it exists only for the refusal self-test.
set -uo pipefail
GH=/opt/homebrew/bin/gh
REPO=rodriveracom/org-zeroemployeeorg
COMMENT_THREADS=" 734 729 728 730 735 740 722 763 764 765 768 769 787 795 796 "
LOG=${GH_ARCHITECT_LOG:-/Volumes/ZeoWork/zeo-evidence/architect/gh-architect-calls.tsv}
METHOD="-"; APATH="-"; DONE=""
log() { printf '%s\t%s\t%s\t%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" "$3" "$4" >> "$LOG"; }
trap 'r=$?; if [ -z "$DONE" ]; then log "$METHOD" "$APATH" "ABORTED" "$r"; exit 41; fi' EXIT
refuse() { DONE=1; log "$METHOD" "$APATH" "REFUSED: $1" "-"; echo "gh-architect REFUSE: $1 ($METHOD $APATH)" >&2; exit 40; }
[ "${1:-}" = api ] || { APATH="${1:-none}"; refuse "only api"; }
shift
explicit=""; fields=0; okfield=1; path=""
args=("$@"); i=0
while [ $i -lt ${#args[@]} ]; do
  a=${args[$i]}
  case "$a" in
    -X|--method) i=$((i+1)); explicit=${args[$i]:-};;
    -f|-F|--field|--raw-field) i=$((i+1)); kv=${args[$i]:-}; fields=$((fields+1)); [ "${kv%%=*}" = body ] || okfield=0;;
    --jq|-q) i=$((i+1));;
    --paginate) ;;
    -*) APATH=$a; refuse "flag $a";;
    *) if [ -z "$path" ]; then path=$a; else refuse "second path"; fi;;
  esac
  i=$((i+1))
done
if [ -n "$explicit" ]; then METHOD=$(printf '%s' "$explicit" | tr a-z A-Z); elif [ $fields -gt 0 ]; then METHOD=POST; else METHOD=GET; fi
APATH=${path#/}
case "$APATH" in ""|*//*|*%*|*\\*|graphql*) refuse "path form";; esac
case "/${APATH%%\?*}/" in */./*|*/../*) refuse "path form";; esac
case "$APATH" in "repos/$REPO/"*) ;; *) refuse "repository";; esac
P=${APATH%%\?*}
if [ "$METHOD" = GET ]; then
  [ $fields = 0 ] || refuse "fields on GET"
elif [ "$METHOD" = POST ]; then
  [[ "$P" =~ ^repos/rodriveracom/org-zeroemployeeorg/issues/([0-9]+)/comments$ ]] || refuse "the only write is an issue comment"
  case "$COMMENT_THREADS" in *" ${BASH_REMATCH[1]} "*) ;; *) refuse "thread ${BASH_REMATCH[1]} not allowed";; esac
  [ $fields = 1 ] && [ $okfield = 1 ] || refuse "exactly one body field"
else
  refuse "method $METHOD"
fi
DONE=1
if [ "${GH_ARCHITECT_DRYRUN:-}" = 1 ]; then log "$METHOD" "$APATH" "ALLOWED (dry run, gh not called)" 0; echo "ALLOWED $METHOD $APATH"; exit 0; fi
"$GH" api "$@"; rc=$?
log "$METHOD" "$APATH" "ALLOWED" "$rc"
exit $rc
