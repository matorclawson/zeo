#!/usr/bin/env bash
# gh-ledger-v9.sh - the only way ZEO-LEDGER reaches GitHub while its pane holds the architect's credential
# (elders' review r5, Q-G1 B condition 1, org#734 comment 5832226477). Refuses every call outside the allowlist
# and logs every call, allowed or refused, as time, method, path, decision and exit. Field values are never logged.
# v1 used an associative array, which macOS bash 3.2 lacks: it died while parsing and exited 0 (it sent nothing,
# but it failed open). v2 checked fields inside $(...), where a refusal exits only the subshell: a doubled force
# field was logged as refused and then sent. v3: every exit before a decision is 5; all checks run in this shell;
# a checked field given twice, a field read from a file, --input outside git objects, --hostname, an attached
# flag form, a second path, and a path with .. // % or a backslash all refuse. GH_LEDGER_DRYRUN=1 decides and
# logs but never calls gh; the self-test runs only that way, so no test call can reach GitHub. v4: v3 never
# defaulted the method to GET, so it refused every read (closed, not open); a call with no -X and no field is a GET.
# v5: refusal exits 40 and an abort 41 (gh itself exits 4 when not authenticated, so 4 was ambiguous); the dry-run flag is gone, because the elders ruled a dry flag can have a bug too (2026-09-25, org#734 5833377127): self-tests run with no credential reachable instead.
# v6: a path is refused for a segment that is exactly . or .. (traversal), for //, % or a backslash; v5 refused any "..", which blocked the compare API (compare/main...records/x) the daily integration needs.
# v7: comments are also allowed on issues 728 (pomar), 730 (DuckTyper) and 735 (zbs), the streams' own threads, for landing and integration notices (r5 Q-G1 condition 1 allows "threads you post landing notices to"; the operator's direction of 2026-09-27).
# v8: refs, merges-free pushes and pull requests are also allowed for org-repo branches zeo-ledger/org-fix-<slug>, for the shared-file fixes the elders direct as their own PR (r11 §2.2, the Make version guard); nothing else changes.
# v9: the operator's B1 and B2 (org#729 comment 5859364470, 2026-09-27): a second repository, rodriveracom/zero-employee,
# for development branches zeo-ledger/msg-<slug> only (git objects, create, fast-forward, a pull request to main; no merge,
# no comment, no delete there), and comments on org issue 740 (ZEOAPP's thread). Review, publication, gold-merge and
# deployment stay refused in both repositories.
# v10: the operator (2026-10-09: "share with your peers a personalized relevant update of what you are up to in their respective ticket") adds comments, and only comments, on each peer seat's own ticket: 722 zeoconnect, 763 ZEO-RT, 764 POMAR council review, 765 ZEOAPP recovery, 768 DuckTyper council, 769 POMAR briefing, 787 zeocore, 795 zeocreator, 796 zeonewsroom. Nothing else changes.
# v12: the operator created the Recorder project (2026-10-09, org-memory DESIGN-01, SOW-101): a fourth repository,
# rodriveracom/zeorecorder, under the same rules as zeomessenger: development branches zeo-ledger/<slug> only, PRs opened
# by ZEO-LEDGER, never merged, reviewed, deleted or configured. Otherwise v11.
# v13: the operator, 2026-10-12 about 03:15 UTC, relayed verbatim by the Architect (msg-architect-20261012T031719Z-07ac3d): "we have git@github.com:matorclawson/zeomerger.git, make sure to use that for zeomerger". Two more repositories: matorclawson/zeomerger, the fork, for development branches zeo-ledger/<slug> only (git objects, create, fast-forward; no pull request, merge, comment or delete there); and rodriveracom/zeomerger, gold, for reads and for a pull request to main whose head is matorclawson:zeo-ledger/<slug>, nothing else (no git objects, refs, merge, review, comment or delete). Otherwise v12.
# v11: the operator moved the mailbox into its own project at /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger (2026-10-09, with the
# elders r35 and r18 handover): a third repository, rodriveracom/zeomessenger, for development branches zeo-ledger/<slug> only
# (git objects, create, fast-forward, a pull request to main; no merge, no review, no comment, no delete there). Nothing else changes.
# v14: bounded org fork integrate refs, owner-pinned integrate PRs, and closing/comments on exactly ten stale ledger PRs.
# Effective principal is the invoking gh context; this source does not read or change credentials.
# Usage: gh-ledger-v14.sh api <gh api arguments>   (only the api subcommand; no graphql)
# Allowlist:
#   repository  rodriveracom/org-zeroemployeeorg, and rodriveracom/zero-employee for the msg branches below
#   reads       any GET on either
#   writes      POST git/blobs, git/trees, git/commits (the only calls that may use --input)
#               POST git/refs creating refs/heads/records/zeo-ledger or an integrate branch
#               PATCH git/refs/heads/<those branches> with force=false only
#               POST merges with base = an integrate branch (a new commit on top of it, so a fast-forward of it)
#               POST pulls with head = one of those branches and base = main
#               POST issues/<n>/comments for n in COMMENT_THREADS
#   zero-employee  POST git/blobs, git/trees, git/commits; POST git/refs creating refs/heads/zeo-ledger/msg-<slug>;
#               PATCH git/refs/heads/zeo-ledger/msg-<slug> with force=false; POST pulls with that head and base main
#   never       anything else: merge, review, update-branch, DELETE, settings, rulesets, another repository
set -uo pipefail
GH=/opt/homebrew/bin/gh
REPO=rodriveracom/org-zeroemployeeorg
# v15 (2026-10-17): the operator renamed rodriveracom/zero-employee to rodriveracom/zeoruntime (id unchanged, GitHub redirects the old name). The allowlist names the NEW name only; the old name is refused.
ZE=rodriveracom/zeoruntime
ZM=rodriveracom/zeomessenger
ZR=rodriveracom/zeorecorder
ZMF=matorclawson/zeomerger
ZMG=rodriveracom/zeomerger
ORGF=matorclawson/org-zeroemployeeorg
STALE_PRS=" 843 863 864 865 866 867 868 869 871 872 "
ZM_RE='^zeo-ledger/[a-z0-9][a-z0-9-]{0,39}$'
MSG_RE='^zeo-ledger/msg-[a-z0-9][a-z0-9-]{0,39}$'
COMMENT_THREADS=" 734 729 728 730 735 740 722 763 764 765 768 769 787 795 796 843 863 864 865 866 867 868 869 871 872 "
LOG=${GH_LEDGER_LOG:-/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-calls.tsv}
BRANCH_RE='^(records/zeo-ledger|zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?|zeo-ledger/org-fix-[a-z0-9-]{1,40})$'
INTEG_RE='^zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?$'
METHOD="-"; APATH="-"; DONE=""

log() { printf '%s\t%s\t%s\t%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" "$3" "$4" >> "$LOG"; }
trap 'r=$?; if [ -z "$DONE" ]; then log "$METHOD" "$APATH" "ABORTED before decision" "$r"; echo "gh-ledger ABORT" >&2; exit 41; fi' EXIT
refuse() { DONE=1; log "$METHOD" "$APATH" "REFUSED: $1" "-"; echo "gh-ledger REFUSE: $1 ($METHOD $APATH)" >&2; exit 40; }

# v16 (2026-10-18, the operator's routine-toggle ruling relayed by the Architect, msg-architect-arch-ledger-ready-toggle-20261018): exactly ONE new action, `gh-ledger-v16.sh ready <pr-number>`, which marks ready for review a PR of rodriveracom/org-zeroemployeeorg that is OPEN, a DRAFT, based on main, and whose head is a zeo-ledger/integrate-<date>[-n] or zeo-ledger/org-fix-<slug> branch on matorclawson/org-zeroemployeeorg. It reads the PR first (REST GET), refuses on any mismatch, and sends one FIXED GraphQL mutation (markPullRequestReadyForReview) whose only variable is the PR node id, checked to be a PR id. The `api` verb still refuses every graphql path and every other write; nothing else changes from v15.
READY_RE='^zeo-ledger/(integrate-[0-9]{8}(-[0-9]+)?|org-fix-[a-z0-9-]{1,40})$'
if [ "${1:-}" = ready ]; then
  METHOD=READY; APATH="pulls/${2:-none}/ready"
  [ $# = 2 ] || refuse "ready takes exactly one PR number"
  rn=$2
  [[ "$rn" =~ ^[1-9][0-9]{0,6}$ ]] || refuse "ready needs a PR number"
  rinfo=$("$GH" api "repos/$REPO/pulls/$rn" --jq '[.base.repo.full_name,.head.repo.full_name,.head.ref,.base.ref,.state,(.draft|tostring),.node_id]|@tsv' 2>/dev/null) || refuse "cannot read PR $rn"
  IFS=$'\t' read -r r_base r_headrepo r_headref r_baseref r_state r_draft r_node <<<"$rinfo"
  [ "$r_base" = "$REPO" ] || refuse "PR $rn is not in $REPO"
  [ "$r_headrepo" = "$ORGF" ] || refuse "PR $rn head is not on $ORGF"
  [[ "$r_headref" =~ $READY_RE ]] || refuse "PR $rn head branch is not a zeo-ledger integrate or org-fix branch"
  [ "$r_baseref" = main ] || refuse "PR $rn base is not main"
  [ "$r_state" = open ] || refuse "PR $rn is not open"
  [ "$r_draft" = true ] || refuse "PR $rn is not a draft"
  [[ "$r_node" =~ ^PR_[A-Za-z0-9_-]{4,60}$ ]] || refuse "PR $rn node id is not a pull request id"
  DONE=1; log "READY" "pulls/$rn" "ALLOWED: mark ready PR #$rn from $r_headref" "0"
  exec "$GH" api graphql -f query='mutation($id:ID!){markPullRequestReadyForReview(input:{pullRequestId:$id}){pullRequest{number isDraft}}}' -f id="$r_node" --jq '"ready #"+(.data.markPullRequestReadyForReview.pullRequest.number|tostring)+" draft="+(.data.markPullRequestReadyForReview.pullRequest.isDraft|tostring)'
fi
[ "${1:-}" = api ] || { APATH="${1:-none}"; refuse "only 'api' is allowed"; }
shift
ARGS=("$@")
explicit=""; hasfield=0; hasinput=0; path=""
FK=(); FV=(); FT=()
i=0
while [ $i -lt ${#ARGS[@]} ]; do
  a=${ARGS[$i]}
  case "$a" in
    -X|--method) i=$((i+1)); explicit=${ARGS[$i]:-};;
    -X*) explicit=${a#-X};;
    --method=*) explicit=${a#--method=};;
    -f|--raw-field|-F|--field)
      i=$((i+1)); kv=${ARGS[$i]:-}; hasfield=1
      FK[${#FK[@]}]=${kv%%=*}; FV[${#FV[@]}]=${kv#*=}; FT[${#FT[@]}]=$a;;
    -f*|-F*|--field=*|--raw-field=*) refuse "attached field flag form";;
    --input) i=$((i+1)); hasfield=1; hasinput=1;;
    --input=*) hasfield=1; hasinput=1;;
    --hostname|--hostname=*) refuse "--hostname";;
    --jq|-q|-H|--header|--template|-t|--cache|-p|--preview) i=$((i+1));;
    -*) ;;
    *) if [ -z "$path" ]; then path=$a; else refuse "second positional argument"; fi;;
  esac
  i=$((i+1))
done
if [ -n "$explicit" ]; then METHOD=$(printf '%s' "$explicit" | tr '[:lower:]' '[:upper:]'); elif [ $hasfield = 1 ]; then METHOD=POST; else METHOD=GET; fi
APATH=${path#/}
[ -n "$APATH" ] || refuse "no path"
case "$APATH" in *//*|*%*|*\\*) refuse "path form";; graphql*) refuse "graphql is not allowed";; esac
case "/${APATH%%\?*}/" in */./*|*/../*) refuse "path form";; esac
P=${APATH%%\?*}
# CUR is exactly one of the two repositories; a longer name that shares the prefix is refused.
case "$P" in
  "repos/$REPO"|"repos/$REPO/"*) CUR=$REPO;;
  "repos/$ZE"|"repos/$ZE/"*) CUR=$ZE;;
  "repos/$ZM"|"repos/$ZM/"*) CUR=$ZM;;
  "repos/$ZR"|"repos/$ZR/"*) CUR=$ZR;;
  "repos/$ZMF"|"repos/$ZMF/"*) CUR=$ZMF;;
  "repos/$ZMG"|"repos/$ZMG/"*) CUR=$ZMG;;
  "repos/$ORGF"|"repos/$ORGF/"*) CUR=$ORGF;;
  *) refuse "outside $REPO, $ZE, $ZM, $ZR, $ZMF, $ZMG and $ORGF";;
esac
SUB=${P#repos/$CUR}; SUB=${SUB#/}
# In zero-employee only the msg branches may be written; in the org repo only the ledger branches.
if [ "$CUR" = "$ORGF" ]; then WRITE_RE=$INTEG_RE; elif [ "$CUR" = "$ZE" ]; then WRITE_RE=$MSG_RE; elif [ "$CUR" = "$ZM" ] || [ "$CUR" = "$ZR" ] || [ "$CUR" = "$ZMF" ] || [ "$CUR" = "$ZMG" ]; then WRITE_RE=$ZM_RE; else WRITE_RE=$BRANCH_RE; fi

# The checked fields, read in this shell: at most once each, never from a file (-F key=@file).
V_ref=""; V_force=""; V_base=""; V_head=""
for k in ref force base head; do
  n=0; v=""; j=0
  while [ $j -lt ${#FK[@]} ]; do
    if [ "${FK[$j]}" = "$k" ]; then
      n=$((n+1)); v=${FV[$j]}
      case "${FT[$j]}:$v" in -F:@*|--field:@*) refuse "field $k read from a file";; esac
    fi
    j=$((j+1))
  done
  [ $n -le 1 ] || refuse "field $k given $n times"
  case $k in ref) V_ref=$v;; force) V_force=$v;; base) V_base=$v;; head) V_head=$v;; esac
done

ok=""
if [ "$METHOD" = GET ]; then
  [ $hasinput = 0 ] || refuse "--input on a read"
  ok="read"
else
  case "$METHOD $SUB" in
    "POST git/blobs"|"POST git/trees"|"POST git/commits") ok="git-data object";;
    *) [ $hasinput = 0 ] || refuse "--input outside git-data objects";;
  esac
  if [ -z "$ok" ]; then
    case "$METHOD $SUB" in
      "POST git/refs")
        b=${V_ref#refs/heads/}
        [[ "$V_ref" == refs/heads/* && "$b" =~ $WRITE_RE ]] || refuse "ref create for '$V_ref' in $CUR"
        ok="ref create $b";;
      "PATCH git/refs/heads/"*)
        b=${SUB#git/refs/heads/}
        [[ "$b" =~ $WRITE_RE ]] || refuse "ref update for '$b' in $CUR"
        [ "$V_force" = false ] || refuse "ref update without force=false"
        ok="ref fast-forward $b";;
      "POST merges")
        [ "$CUR" = "$REPO" ] || refuse "merge in $CUR"
        [[ "$V_base" =~ $INTEG_RE ]] || refuse "merge into '$V_base'"
        ok="build merge into $V_base";;
      "POST pulls")
        h=${V_head#*:}
        [[ "$h" =~ $WRITE_RE ]] || refuse "pull request from '$h' in $CUR"
        if [ "$CUR" = "$REPO" ] && [[ "$h" =~ $INTEG_RE ]]; then
          [ "$V_head" = "matorclawson:$h" ] || refuse "integrate pull request head not on matorclawson"
        fi
        [ "$V_base" = main ] || refuse "pull request base '$V_base'"
        ok="open pull request from $h";;
      "PATCH pulls/"*)
        [ "$CUR" = "$REPO" ] || refuse "close in $CUR"
        [ "$APATH" = "$P" ] || refuse "query on close"
        n=${SUB#pulls/}
        [[ "$n" =~ ^[0-9]+$ && "$STALE_PRS" == *" $n "* ]] || refuse "close on #$n"
        [ ${#FK[@]} = 1 ] && [ "${FK[0]}" = state ] && [ "${FV[0]}" = closed ] || refuse "close requires exactly state=closed"
        ok="close stale ledger PR #$n";;
      "POST issues/"*"/comments")
        [ "$CUR" = "$REPO" ] || refuse "comment in $CUR"
        n=${SUB#issues/}; n=${n%/comments}
        [[ "$n" =~ ^[0-9]+$ && "$COMMENT_THREADS" == *" $n "* ]] || refuse "comment on #$n"
        ok="comment on #$n";;
      *) refuse "write not on the allowlist";;
    esac
  fi
fi
# v13: the zeomerger fork takes git objects and its own branch refs, never a pull request; gold takes only reads and a
# pull request from the fork.
if [ "$CUR" = "$ZMF" ]; then case "$ok" in "open pull request"*) refuse "pull request in $CUR";; esac; fi
if [ "$CUR" = "$ZMG" ]; then
  case "$ok" in read) ;; "open pull request from "*) [[ "$V_head" == matorclawson:* ]] || refuse "pull request head not on matorclawson in $CUR";; *) refuse "only reads and a pull request from the fork in $CUR";; esac
fi
if [ "$CUR" = "$ORGF" ]; then
  case "$ok" in read|"git-data object"|"ref create "*|"ref fast-forward "*) ;; *) refuse "only reads, git objects and integrate refs in $CUR";; esac
fi
DONE=1
"$GH" api "${ARGS[@]}"; rc=$?
log "$METHOD" "$APATH" "ALLOWED: $ok" "$rc"
exit $rc
