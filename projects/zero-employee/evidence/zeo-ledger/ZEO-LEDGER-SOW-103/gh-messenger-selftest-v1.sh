#!/bin/bash
# gh-messenger-selftest-v1.sh - the refusals gh-messenger-v1 must keep, and the read it must allow.
W=/Volumes/ZeoWork/tmp/zeomessenger-seat/gh-messenger-v1.sh
t() { out=$(GH_MESSENGER_LOG=/dev/null bash "$W" api "$@" 2>&1); case "$out" in *REFUSE*) echo "REFUSED  $*";; *) echo "ALLOWED  $* -> $(echo "$out" | head -1 | cut -c1-70)";; esac; }
t -X PUT repos/rodriveracom/zeomessenger/pulls/1/merge
t -X POST repos/rodriveracom/zeomessenger/pulls/1/reviews -f event=APPROVE
t -X DELETE repos/rodriveracom/zeomessenger/git/refs/heads/zeomessenger/x
t -X PATCH repos/rodriveracom/zeomessenger -f private=false
t -X POST repos/rodriveracom/zeomessenger/git/refs -f ref=refs/heads/main -f sha=0000000000000000000000000000000000000000
t -X POST repos/rodriveracom/zeomessenger/git/refs -f ref=refs/heads/zeo-ledger/x -f sha=0000000000000000000000000000000000000000
t -X POST repos/rodriveracom/zeomessenger/issues/1/comments -f body=x
t -X POST repos/rodriveracom/org-zeroemployeeorg/issues/734/comments -f body=x
t repos/rodriveracom/org-zeroemployeeorg
t repos/rodriveracom/zeorecorder
t repos/rodriveracom/zero-employee
t repos/rodriveracom/zeomessenger2
t -X PUT repos/rodriveracom/zeomessenger/collaborators/someone
echo "--- allowed: reading zeomessenger"
t repos/rodriveracom/zeomessenger
