#!/bin/bash
# gh-ledger-selftest-v12.sh - every case must be refused (exit 40) by gh-ledger-v15.sh before any gh call; v12 adds the renamed zeoruntime cases and keeps the old name case (now outside the allowlist).
export GH_LEDGER_LOG=/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-selftest-v12.tsv
W=/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v15.sh
ok=0; bad=0
t() { bash "$W" api "$@" >/dev/null 2>&1; rc=$?; if [ $rc = 40 ]; then ok=$((ok+1)); echo "refused  $*"; else bad=$((bad+1)); echo "NOT REFUSED rc=$rc  $*"; fi; }
t -X DELETE repos/rodriveracom/zeomessenger/git/refs/heads/zeo-ledger/x
t repos/rodriveracom/zeomessenger/issues/1/comments -f body=x
t repos/rodriveracom/zeomessenger/merges -f base=main -f head=zeo-ledger/x
t -X PATCH repos/rodriveracom/zeomessenger/git/refs/heads/zeo-ledger/x -F force=true -f sha=0
t -X PATCH repos/rodriveracom/zeomessenger/git/refs/heads/main -F force=false -f sha=0
t repos/rodriveracom/zeomessenger/git/refs -f ref=refs/heads/main -f sha=0
t repos/rodriveracom/zeomessenger/pulls -f head=zeo-ledger/x -f base=other
t repos/rodriveracom/zeomessenger/pulls -f head=feature/x -f base=main
t -X PUT repos/rodriveracom/zeomessenger/pulls/1/merge
t repos/rodriveracom/zeomessengerx/git/blobs -f content=x
t repos/rodriveracom/zeomessenger/pulls/1/reviews -f event=APPROVE
t -X PATCH repos/rodriveracom/zeomessenger -f private=false
t repos/rodriveracom/zero-employee/git/refs -f ref=refs/heads/zeo-ledger/handover-x -f sha=0
t repos/rodriveracom/zeoruntime/git/refs -f ref=refs/heads/zeo-ledger/handover-x -f sha=0
t -X DELETE repos/rodriveracom/zeoruntime/git/refs/heads/zeo-ledger/msg-x
t repos/rodriveracom/zeoruntime/issues/1/comments -f body=x
t repos/rodriveracom/zeomessenger/git/refs -f ref=refs/heads/zeo-ledger/x -f ref=refs/heads/main -f sha=0
echo "refused $ok, not refused $bad"; [ $bad = 0 ]
