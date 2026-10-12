#!/usr/bin/env bash
# gh-architect-v7-readonly-ci-20261012.sh - the Stage A Architect's only route to GitHub (ZEO-LEDGER-SOW-42 rev c, sections 1 and 6 item 6).
# Allows: GET on repos/rodriveracom/org-zeroemployeeorg/...; POST repos/.../issues/<n>/comments for n in COMMENT_THREADS,
# with exactly one body field. Refuses everything else before calling gh. Logs time, method, path, decision, exit;
# never a field value. Exits: gh's status when allowed; 40 refused; 41 aborted before a decision.
# v2 (the operator, 2026-10-10, "you must monitor which prs have been merged and notify the actors"): adds GET-only on
# repos/<owner>/<repo>/pulls and repos/<owner>/<repo>/pulls/<n> for the repositories in PR_REPOS. Nothing else changes.
# v3: the same rule over more repositories: zeoapp, zeocreator, pomar, ducktyper-visuals, zeobroadcastingstudio-assets,
# profrodai-resources and rasa-community-benchmarks, which seats named as theirs. Nothing else changes.
# v4: adds rodriveracom/zero-employee (Runtime, zeo-rt PR 241). Nothing else changes.
# v5 (the operator, 2026-10-11: "each actor must do its own pushing and open its own prs"; he approved this widening,
# limited to the Architect's own repo): for OWN_REPO only, GET anything under repos/OWN_REPO, POST repos/OWN_REPO/pulls
# to open a PR (fields title, head, base, body and draft only, at least title, head and base), and POST
# repos/OWN_REPO/issues/<n>/comments with exactly one body field. Never a merge, a review, PATCH, PUT or DELETE, there or
# anywhere. Nothing else changes.
# v6-readonly-repos-20261012: four explicit PR-read repositories, per Architect ans_55b35ebb775d6753.
# Existing v6 is retained separately; no new own-repo writes or methods are added.
# GH_ARCHITECT_DRYRUN=1 decides and logs but never calls gh; it exists only for the refusal self-test.
set -uo pipefail
GH=/opt/homebrew/bin/gh
REPO=rodriveracom/org-zeroemployeeorg
OWN_REPO=rodriveracom/zeoarchitect
PR_REPOS=" zeroemployeeorg/zeocore rodriveracom/zeomessenger rodriveracom/zeonewsroom rodriveracom/zeoconnect rodriveracom/zeobroadcastingstudio rodriveracom/zeorecorder rodriveracom/ducktyper rodriveracom/org-ducktyper-ai rodriveracom/org-profrodai rodriveracom/org-rasahq rodriveracom/profrod-site RasaHQ/rasa-community rodriveracom/zeoapp zeroemployeeorg/zeocreator zeroemployeeorg/pomar rodriveracom/ducktyper-visuals rodriveracom/zeobroadcastingstudio-assets profrodai/profrodai-resources RasaHQ/rasa-community-benchmarks rodriveracom/zero-employee rodriveracom/zeoarchitect RasaHQ/rasa-community-resources rodriveracom/zeomerger rodriveracom/zeocouncil "
COMMENT_THREADS=" 734 729 728 730 735 740 722 763 764 765 768 769 787 795 796 "
LOG=${GH_ARCHITECT_LOG:-/Volumes/ZeoWork/zeo-evidence/architect/gh-architect-calls.tsv}
METHOD="-"; APATH="-"; DONE=""
log() { printf '%s\t%s\t%s\t%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$1" "$2" "$3" "$4" >> "$LOG"; }
trap 'r=$?; if [ -z "$DONE" ]; then log "$METHOD" "$APATH" "ABORTED" "$r"; exit 41; fi' EXIT
refuse() { DONE=1; log "$METHOD" "$APATH" "REFUSED: $1" "-"; echo "gh-architect REFUSE: $1 ($METHOD $APATH)" >&2; exit 40; }
[ "${1:-}" = api ] || { APATH="${1:-none}"; refuse "only api"; }
shift
explicit=""; fields=0; okfield=1; prfield=1; path=""
args=("$@"); i=0
while [ $i -lt ${#args[@]} ]; do
  a=${args[$i]}
  case "$a" in
    -X|--method) i=$((i+1)); explicit=${args[$i]:-};;
    -f|-F|--field|--raw-field) i=$((i+1)); kv=${args[$i]:-}; fields=$((fields+1)); k=${kv%%=*}
      [ "$k" = body ] || okfield=0
      case "$k" in title|head|base|body|draft) ;; *) prfield=0;; esac;;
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
P=${APATH%%\?*}
PRREAD=""
if [[ "$P" =~ ^repos/([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+)/pulls(/[0-9]+)?$ ]]; then
  case "$PR_REPOS" in *" ${BASH_REMATCH[1]} "*) PRREAD=1;; esac
fi
# v7: only exact-head CI reads for the existing PR_REPOS, no new write route.
if [ "$METHOD" = GET ] && [[ "$P" =~ ^repos/([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+)/commits/[0-9a-f]{40}/(status|check-runs)$ ]]; then
  case "$PR_REPOS" in *" ${BASH_REMATCH[1]} "*) PRREAD=1;; esac
fi
OWN=""
case "$P" in "repos/$OWN_REPO"|"repos/$OWN_REPO/"*) OWN=1;; esac
case "$APATH" in "repos/$REPO/"*) ;; *) [ -n "$PRREAD" ] || [ -n "$OWN" ] || refuse "repository";; esac
if [ "$METHOD" = GET ]; then
  [ $fields = 0 ] || refuse "fields on GET"
elif [ "$METHOD" = POST ] && [ -n "$OWN" ] && [ "$P" = "repos/$OWN_REPO/pulls" ]; then
  [ $prfield = 1 ] && [ $fields -ge 3 ] || refuse "a PR takes only title, head, base, body and draft"
elif [ "$METHOD" = POST ] && [ -n "$OWN" ] && [[ "$P" =~ ^repos/rodriveracom/zeoarchitect/issues/[0-9]+/comments$ ]]; then
  [ $fields = 1 ] && [ $okfield = 1 ] || refuse "exactly one body field"
elif [ "$METHOD" = POST ] && [ -z "$PRREAD" ] && [ -z "$OWN" ]; then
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
