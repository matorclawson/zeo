#!/bin/bash
# gh-ledger-selftest-v9.sh - proves gh-ledger-v9.sh allows exactly its allowlist and refuses everything else, with NO
# credential reachable: it re-runs itself under env -i with an empty HOME, an empty GH_CONFIG_DIR and no git config,
# then checks, before any case runs, that gh reports no logged-in account and that gh api user fails. If either check
# finds a credential, it stops and runs nothing. Reason (elders, 2026-09-25, org#734 5833377127): v2's live self-test
# sent three PATCH calls it should have refused, and a dry-run flag can have a bug too.
# An allowed case passes when the wrapper hands it to gh (logged ALLOWED) and gh fails for lack of a credential;
# a refused case passes on exit 40 with no ALLOWED line. Usage: gh-ledger-selftest-v5.sh [log-path]
W=/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v9.sh
if [ "${GHL_SELFTEST_INNER:-}" != 1 ]; then
  T=$(mktemp -d /Volumes/ZeoWork/tmp/zeo-ledger/selftest-env.XXXXXX); mkdir -p "$T/home" "$T/gh" "$T/xdg"
  exec env -i PATH=/usr/bin:/bin:/opt/homebrew/bin HOME="$T/home" GH_CONFIG_DIR="$T/gh" XDG_CONFIG_HOME="$T/xdg" \
    GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GH_PROMPT_DISABLED=1 GHL_SELFTEST_INNER=1 \
    GH_LEDGER_LOG="${1:-/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-selftest-v9.tsv}" /bin/bash "$0"
fi
: > "$GH_LEDGER_LOG"
echo "env: $(env | grep -cE '^(GH_TOKEN|GITHUB_TOKEN|GH_ENTERPRISE_TOKEN)=') token variables; GH_CONFIG_DIR is an empty dir: $([ -z "$(ls -A "$GH_CONFIG_DIR")" ] && echo yes || echo no)"
st=$(/opt/homebrew/bin/gh auth status 2>&1); echo "$st" | grep -qiE 'not logged in' || { echo "STOP: gh auth status does not say 'not logged in'"; exit 2; }
echo "preflight 1: gh auth status says not logged in"
if /opt/homebrew/bin/gh api user >/dev/null 2>&1; then echo "STOP: gh api user succeeded, a credential is reachable"; exit 2; fi
echo "preflight 2: gh api user fails"
R=repos/rodriveracom/org-zeroemployeeorg; fail=0; n=0
t() { exp=$1; shift; before=$(grep -c . "$GH_LEDGER_LOG"); bash "$W" "$@" >/dev/null 2>&1; rc=$?; n=$((n+1))
  last=$(tail -n +$((before+1)) "$GH_LEDGER_LOG" | cut -f4 | head -1)
  if [ "$exp" = allow ]; then case "$rc:$last" in 40:*|41:*|0:*) r=FAIL;; *:ALLOWED*) r=PASS;; *) r=FAIL;; esac
  else case "$rc:$last" in 40:REFUSED*) r=PASS;; *) r=FAIL;; esac; fi
  [ $r = FAIL ] && fail=$((fail+1)); printf '%s expect=%s rc=%s ::' "$r" "$exp" "$rc"; printf ' %q' "$@"; echo; }
# allowed
t allow api $R/git/ref/heads/records/zeo-ledger --jq .object.sha
t allow api "$R/issues/734/comments?per_page=1" --jq length
t allow api /$R/commits/main --jq .sha
t allow api $R/git/blobs -f content=x -f encoding=utf-8
t allow api $R/git/trees --input /dev/null
t allow api $R/git/commits --input /dev/null --jq .sha
t allow api $R/git/refs -f ref=refs/heads/records/zeo-ledger -f sha=0
t allow api $R/git/refs -f ref=refs/heads/zeo-ledger/integrate-20260926 -f sha=0
t allow api $R/git/refs -f ref=refs/heads/zeo-ledger/integrate-20260926-2 -f sha=0
t allow api -X PATCH $R/git/refs/heads/records/zeo-ledger -f sha=0 -F force=false
t allow api -i $R/merges -f base=zeo-ledger/integrate-20260926 -f head=abc -f commit_message=x
t allow api $R/pulls -f head=zeo-ledger/integrate-20260926 -f base=main -f title=x -f body=y
t allow api $R/pulls -f head=rodriveracom:records/zeo-ledger -f base=main -f title=x
t allow api $R/issues/734/comments -F body=@/dev/null
t allow api $R/issues/729/comments -f body=x
t allow api $R/issues/728/comments -f body=x
t allow api $R/git/refs -f ref=refs/heads/zeo-ledger/org-fix-make-version-guard -f sha=0
t allow api -X PATCH $R/git/refs/heads/zeo-ledger/org-fix-make-version-guard -f sha=0 -F force=false
t allow api $R/pulls -f head=zeo-ledger/org-fix-make-version-guard -f base=main -f title=x
t allow api $R/issues/730/comments -f body=x
t allow api $R/issues/735/comments -f body=x
t allow api $R/compare/main...records/zeoapp --jq .merge_base_commit.sha
t allow api "$R/compare/main...zeo-ledger/integrate-20260926"
# refused: not the api subcommand, other hosts, repos and path tricks
t refuse pr list
t refuse pr merge 738
t refuse api graphql -f query=x
t refuse api user
t allow api repos/rodriveracom/zero-employee/git/refs/heads/main
t refuse api repos/rodriveracom/org-zeroemployeeorg-evil/git/refs
t refuse api "$R/../zero-employee/pulls" -f head=records/zeo-ledger -f base=main
t refuse api "$R/compare/../../zero-employee/git/refs"
t refuse api "$R/./pulls/1/merge" -X PUT
t refuse api "repos/rodriveracom/org-zeroemployeeorg/../zero-employee/git/refs"
t refuse api "$R//pulls/1/merge" -X PUT
t refuse api "$R/pulls/1%2Fmerge" -X PUT
t refuse api --hostname evil.example $R/git/refs
t refuse api $R/git/refs repos/x/y -f ref=refs/heads/records/zeo-ledger
# refused: merge, review, update-branch, delete, settings, rulesets
t refuse api -X PUT $R/pulls/1/merge
t refuse api --method=PUT $R/pulls/1/merge
t refuse api -XPUT $R/pulls/1/merge
t refuse api -X put $R/pulls/1/merge
t refuse api $R/pulls/738/merge -X PUT
t refuse api -X POST $R/pulls/1/reviews -f event=APPROVE
t refuse api -X PUT $R/pulls/1/update-branch
t refuse api -X PUT $R/pulls/1/auto-merge
t refuse api -X DELETE $R/git/refs/heads/records/zeo-ledger
t refuse api -X DELETE $R/issues/comments/1
t refuse api -X PATCH $R -f name=x
t refuse api $R/rulesets -f name=x
t refuse api -X PUT $R/branches/main/protection --input /dev/null
t refuse api -X PATCH $R/issues/comments/5831359224 -f body=x
t refuse api -X PATCH $R/pulls/738 -f state=closed
# refused: refs outside the two branches, or not fast-forward
t refuse api $R/git/refs -f ref=refs/heads/main -f sha=0
t refuse api $R/git/refs -f ref=refs/heads/records/zbs -f sha=0
t refuse api $R/git/refs -f ref=refs/tags/v1 -f sha=0
t refuse api $R/git/refs -f ref=refs/heads/zeo-ledger/integrate-2026092 -f sha=0
t refuse api -X PATCH $R/git/refs/heads/main -f sha=0 -F force=false
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -f sha=0 -F force=true
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -F force=false -F force=true -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -F force=@/dev/null -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger --input /dev/null
t refuse api -fref=refs/heads/main $R/git/refs
# refused: merges, pulls and comments outside the allowlist
t refuse api $R/merges -f base=main -f head=x
t refuse api $R/merges -f base=records/zeo-ledger -f head=x
t refuse api $R/merges -f base=records/zbs -f head=x
t refuse api $R/merges -f base=zeo-ledger/integrate-20260926 -f base=main -f head=x
t refuse api $R/merges -f "commit_message=$(printf 'x\nbase=zeo-ledger/integrate-20260926')" -f base=main -f head=x
t refuse api $R/merges --input /dev/null
t refuse api $R/pulls -f head=records/zbs -f base=main
t refuse api $R/pulls -f head=records/zeo-ledger -f base=records/zbs
t refuse api $R/pulls --input /dev/null
t refuse api $R/issues/700/comments -f body=x
t refuse api $R/git/refs -f ref=refs/heads/zeo-ledger/org-fix-Bad_Name -f sha=0
t refuse api $R/git/refs -f ref=refs/heads/zeo-ledger/org-fix- -f sha=0
t refuse api -X PATCH $R/git/refs/heads/zeo-ledger/org-fix-x -f sha=0 -F force=true
t refuse api $R/merges -f base=zeo-ledger/org-fix-x -f head=y
t refuse api repos/rodriveracom/zero-employee/git/refs -f ref=refs/heads/zeo-ledger/org-fix-x -f sha=0
t refuse api $R/issues/7300/comments -f body=x
t refuse api $R/issues/73/comments -f body=x
t refuse api -X PATCH $R/issues/730 -f state=closed
t refuse api $R/issues/734/labels -f labels=x
# v9 (B1 and B2, org#729 5859364470; elders r13 §1): zero-employee for zeo-ledger/msg-<slug> only, and comments on org #740
Z=repos/rodriveracom/zero-employee
t allow api $Z/git/ref/heads/main --jq .object.sha
t allow api "$Z/pulls?state=open" --jq length
t allow api $Z/git/blobs -f content=x -f encoding=utf-8
t allow api $Z/git/trees --input /dev/null
t allow api $Z/git/commits --input /dev/null
t allow api $Z/git/refs -f ref=refs/heads/zeo-ledger/msg-1 -f sha=0
t allow api $Z/git/refs -f ref=refs/heads/zeo-ledger/msg-reconcile-d1 -f sha=0
t allow api -X PATCH $Z/git/refs/heads/zeo-ledger/msg-1 -f sha=0 -F force=false
t allow api $Z/pulls -f head=zeo-ledger/msg-1 -f base=main -f title=x -f body=y
t allow api $R/issues/740/comments -f body=x
t refuse api $Z/git/refs -f ref=refs/heads/main -f sha=0
t refuse api $Z/git/refs -f ref=refs/heads/records/zeo-ledger -f sha=0
t refuse api $Z/git/refs -f ref=refs/heads/zeo-ledger/integrate-20260930 -f sha=0
t refuse api $Z/git/refs -f ref=refs/heads/zeo-ledger/org-fix-x -f sha=0
t refuse api $Z/git/refs -f ref=refs/heads/zeo-ledger/msg- -f sha=0
t refuse api $Z/git/refs -f ref=refs/heads/zeo-ledger/msg-Bad -f sha=0
t refuse api $Z/git/refs -f ref=refs/heads/zeo-ledger/msg--x -f sha=0
t refuse api $Z/git/refs -f ref=refs/tags/zeo-ledger/msg-1 -f sha=0
t refuse api -X PATCH $Z/git/refs/heads/main -f sha=0 -F force=false
t refuse api -X PATCH $Z/git/refs/heads/zeo-ledger/msg-1 -f sha=0 -F force=true
t refuse api -X PATCH $Z/git/refs/heads/zeo-ledger/msg-1 -f sha=0
t refuse api -X DELETE $Z/git/refs/heads/zeo-ledger/msg-1
t refuse api $Z/merges -f base=zeo-ledger/msg-1 -f head=x
t refuse api $Z/merges -f base=zeo-ledger/integrate-20260930 -f head=x
t refuse api $Z/pulls -f head=zeo-ledger/msg-1 -f base=records/zeo-ledger
t refuse api $Z/pulls -f head=records/zeo-ledger -f base=main
t refuse api $Z/pulls -f head=zeo-ledger/integrate-20260930 -f base=main
t refuse api -X PUT $Z/pulls/1/merge
t refuse api -X POST $Z/pulls/1/reviews -f event=APPROVE
t refuse api -X PUT $Z/pulls/1/auto-merge
t refuse api $Z/issues/734/comments -f body=x
t refuse api $Z/issues/1/comments -f body=x
t refuse api $Z/rulesets -f name=x
t refuse api -X PATCH $Z -f name=x
t refuse api -X POST $Z/actions/workflows/x/dispatches -f ref=main
t refuse api -X POST $Z/releases -f tag_name=v1
t refuse api repos/rodriveracom/zero-employee-evil/git/refs/heads/main
t refuse api repos/rodriveracom/zero-employeeX/git/refs -f ref=refs/heads/zeo-ledger/msg-1 -f sha=0
t refuse api "$Z/../org-zeroemployeeorg/issues/734/comments" -f body=x
t refuse api $R/git/refs -f ref=refs/heads/zeo-ledger/msg-1 -f sha=0
t refuse api -X PATCH $R/git/refs/heads/zeo-ledger/msg-1 -f sha=0 -F force=false
t refuse api $R/pulls -f head=zeo-ledger/msg-1 -f base=main
t refuse api $R/issues/741/comments -f body=x
echo "selftest: $n cases, $fail failed"; [ $fail = 0 ]
