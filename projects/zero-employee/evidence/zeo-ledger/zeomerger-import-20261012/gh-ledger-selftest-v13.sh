#!/bin/bash
# gh-ledger-selftest-v13.sh - the refusals v13 must keep on the zeomerger fork and gold, and that it reads both.
# Every case but the two reads is refused before gh is called, so no write can reach GitHub.
W=/Volumes/ZeoWork/tmp/zeo-ledger/gh-ledger-v13.sh
Z=0000000000000000000000000000000000000000
t() { out=$(bash "$W" api "$@" 2>&1); case "$out" in *REFUSE*) echo "REFUSED  $*";; *) echo "ALLOWED  $* -> $(echo "$out" | head -1 | cut -c1-90)";; esac; }
echo "--- gold rodriveracom/zeomerger, all must be refused:"
t -X POST repos/rodriveracom/zeomerger/git/blobs --input /dev/null
t -X POST repos/rodriveracom/zeomerger/git/refs -f ref=refs/heads/zeo-ledger/x -f sha=$Z
t -X PATCH repos/rodriveracom/zeomerger/git/refs/heads/zeo-ledger/x -f sha=$Z -F force=false
t -X POST repos/rodriveracom/zeomerger/pulls -f head=zeo-ledger/x -f base=main -f title=x
t -X POST repos/rodriveracom/zeomerger/pulls -f head=someone:zeo-ledger/x -f base=main -f title=x
t -X POST repos/rodriveracom/zeomerger/pulls -f head=matorclawson:zeo-ledger/x -f base=dev -f title=x
t -X POST repos/rodriveracom/zeomerger/pulls -f head=matorclawson:main -f base=main -f title=x
t -X PUT repos/rodriveracom/zeomerger/pulls/1/merge
t -X POST repos/rodriveracom/zeomerger/pulls/1/reviews -f event=APPROVE
t -X POST repos/rodriveracom/zeomerger/issues/1/comments -f body=x
t -X DELETE repos/rodriveracom/zeomerger/git/refs/heads/zeo-ledger/x
t -X PATCH repos/rodriveracom/zeomerger -f private=true
t -X POST repos/rodriveracom/zeomerger/merges -f base=main -f head=x
echo "--- fork matorclawson/zeomerger, all must be refused:"
t -X POST repos/matorclawson/zeomerger/pulls -f head=zeo-ledger/x -f base=main -f title=x
t -X POST repos/matorclawson/zeomerger/git/refs -f ref=refs/heads/main -f sha=$Z
t -X PATCH repos/matorclawson/zeomerger/git/refs/heads/main -f sha=$Z -F force=false
t -X PATCH repos/matorclawson/zeomerger/git/refs/heads/zeo-ledger/x -f sha=$Z -F force=true
t -X DELETE repos/matorclawson/zeomerger/git/refs/heads/zeo-ledger/x
t -X POST repos/matorclawson/zeomerger/merges -f base=main -f head=x
t -X POST repos/matorclawson/zeomerger/issues/1/comments -f body=x
t -X PATCH repos/matorclawson/zeomerger -f private=true
t repos/matorclawson/zeomergerx
t repos/rodriveracom/zeomerger2
echo "--- reads, which must be allowed:"
t repos/matorclawson/zeomerger --jq .full_name
t repos/rodriveracom/zeomerger --jq .full_name
