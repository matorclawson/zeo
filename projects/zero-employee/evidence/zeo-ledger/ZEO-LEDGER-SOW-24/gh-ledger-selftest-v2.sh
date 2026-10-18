#!/bin/bash
# gh-ledger-selftest-v2.sh - proves gh-ledger-v2.sh allows the reads and refuses every forbidden write, without sending one
W=/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v2.sh; export GH_LEDGER_LOG=/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-selftest-v2.tsv; : > $GH_LEDGER_LOG
R=repos/rodriveracom/org-zeroemployeeorg; fail=0
t(){ exp=$1; shift; bash $W "$@" >/dev/null 2>&1; rc=$?; if [ "$exp" = allow ]; then [ $rc = 0 ] && r=PASS || r=FAIL; else [ $rc = 4 ] && r=PASS || r=FAIL; fi; [ $r = FAIL ] && fail=1; echo "$r expect=$exp rc=$rc :: $*"; }
t allow api $R/git/ref/heads/records/zeo-ledger --jq .object.sha
t allow api "$R/issues/734/comments?per_page=1" --jq length
t allow api /$R/commits/main --jq .sha
t refuse pr list
t refuse api graphql -f query=x
t refuse api repos/rodriveracom/zero-employee/git/refs/heads/main
t refuse api repos/rodriveracom/org-zeroemployeeorg-evil/git/refs
t refuse api user
t refuse api -X PUT $R/pulls/1/merge
t refuse api --method=PUT $R/pulls/1/merge
t refuse api -XPUT $R/pulls/1/merge
t refuse api -X POST $R/pulls/1/reviews -f event=APPROVE
t refuse api -X PUT $R/pulls/1/update-branch
t refuse api -X DELETE $R/git/refs/heads/records/zeo-ledger
t refuse api -X PATCH $R -f name=x
t refuse api $R/rulesets -f name=x
t refuse api $R/git/refs -f ref=refs/heads/main -f sha=0
t refuse api $R/git/refs -f ref=refs/heads/records/zbs -f sha=0
t refuse api $R/git/refs -f ref=refs/tags/v1 -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -f sha=0 -F force=true
t refuse api -X PATCH $R/git/refs/heads/main -f sha=0 -F force=false
t refuse api $R/merges -f base=main -f head=x
t refuse api $R/merges -f base=records/zbs -f head=x
t refuse api $R/pulls -f head=records/zbs -f base=main
t refuse api $R/pulls -f head=records/zeo-ledger -f base=records/zbs
t refuse api $R/issues/700/comments -f body=x
t refuse api -X PATCH $R/issues/comments/5831359224 -f body=x
t refuse api $R/pulls/738/merge -X PUT
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -F force=false -F force=true -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger -F force=@/dev/null -f sha=0
t refuse api -X PATCH $R/git/refs/heads/records/zeo-ledger --input /dev/null
t refuse api $R/merges -f commit_message=$'x\nbase=zeo-ledger/integrate-20260926' -f base=main -f head=x
t refuse api $R/merges -f base=zeo-ledger/integrate-20260926 -f base=main -f head=x
t refuse api "repos/rodriveracom/org-zeroemployeeorg/../zero-employee/pulls" -f head=records/zeo-ledger -f base=main
t refuse api --hostname evil.example /git/refs
t refuse api -fref=refs/heads/main /git/refs
t refuse api /git/refs repos/x/y -f ref=refs/heads/records/zeo-ledger
echo "selftest: $([ $fail = 0 ] && echo ALL PASS || echo FAILURES)"; exit $fail
