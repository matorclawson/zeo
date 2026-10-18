#!/bin/bash
# author's hermetic matrix for gh-ledger-v14: no credential reachable (empty HOME and GH_CONFIG_DIR), scratch log.
W=/Volumes/ZeoWork/zeo-ledger/v14-review-20261014/gh-ledger-v14.sh
E=/Volumes/ZeoWork/zeo-ledger/v14-review-20261014/emptyhome
LOGF=/Volumes/ZeoWork/zeo-ledger/v14-review-20261014/matrix-calls.tsv; : > "$LOGF"
run() { want=$1; shift; out=$(env -i HOME=$E GH_CONFIG_DIR=$E PATH=/usr/bin:/bin GH_PROMPT_DISABLED=1 GH_LEDGER_LOG=$LOGF /bin/bash $W "$@" 2>&1); rc=$?; if [ "$want" = REFUSE ]; then [ $rc = 40 ] && r=ok || r="WRONG rc=$rc"; else [ $rc != 40 ] && r="ok(rc=$rc, reached gh)" || r="WRONG refused: $out"; fi; printf '%-9s %s\n' "$want" "$r  <- $*"; }
O=repos/rodriveracom/org-zeroemployeeorg; F=repos/matorclawson/org-zeroemployeeorg
# allowed
run ALLOW api $F/git/refs -f ref=refs/heads/zeo-ledger/integrate-20261014 -f sha=0123456789012345678901234567890123456789
run ALLOW api -X PATCH $F/git/refs/heads/zeo-ledger/integrate-20261014-2 -f sha=0123456789012345678901234567890123456789 -F force=false
run ALLOW api $F/git/blobs -f content=x
run ALLOW api $F/pulls
run ALLOW api $O/pulls -f head=matorclawson:zeo-ledger/integrate-20261014 -f base=main -f title=t
run ALLOW api -X PATCH $O/pulls/872 -f state=closed
run ALLOW api -X PATCH $O/pulls/843 -f state=closed
run ALLOW api $O/issues/872/comments -f body=x
run ALLOW api $O/pulls -f head=records/zeo-ledger -f base=main -f title=t
# refused: fork
run REFUSE api $F/git/refs -f ref=refs/heads/records/zeo-ledger -f sha=0123456789012345678901234567890123456789
run REFUSE api $F/git/refs -f ref=refs/heads/main -f sha=0123456789012345678901234567890123456789
run REFUSE api $F/git/refs -f ref=refs/tags/zeo-ledger/integrate-20261014 -f sha=0123456789012345678901234567890123456789
run REFUSE api -X PATCH $F/git/refs/heads/zeo-ledger/integrate-20261014 -f sha=0123456789012345678901234567890123456789 -F force=true
run REFUSE api -X PATCH $F/git/refs/heads/zeo-ledger/integrate-20261014 -f sha=0123456789012345678901234567890123456789
run REFUSE api $F/pulls -f head=zeo-ledger/integrate-20261014 -f base=main -f title=t
run REFUSE api $F/issues/1/comments -f body=x
run REFUSE api -X DELETE $F/git/refs/heads/zeo-ledger/integrate-20261014
run REFUSE api -X PATCH $F/pulls/872 -f state=closed
run REFUSE api $F/merges -f base=zeo-ledger/integrate-20261014 -f head=main
run REFUSE api ${F}x/git/blobs -f content=x
# refused: org repo pulls, closing, comments
run REFUSE api $O/pulls -f head=zeo-ledger/integrate-20261014 -f base=main -f title=t
run REFUSE api $O/pulls -f head=evil:zeo-ledger/integrate-20261014 -f base=main -f title=t
run REFUSE api $O/pulls -f head=matorclawson:matorclawson:zeo-ledger/integrate-20261014 -f base=main -f title=t
run REFUSE api $O/pulls -f head=matorclawson:zeo-ledger/integrate-20261014 -f base=develop -f title=t
run REFUSE api -X PATCH $O/pulls/873 -f state=closed
run REFUSE api -X PATCH $O/pulls/125 -f state=closed
run REFUSE api -X PATCH $O/pulls/872 -f state=open
run REFUSE api -X PATCH $O/pulls/872 -f state=closed -f title=x
run REFUSE api -X PATCH $O/pulls/872 -f state=closed -f state=closed
run REFUSE api -X PATCH $O/pulls/872 -f title=x
run REFUSE api -X PATCH $O/pulls/872 -F state=closed -F body=@/etc/hosts
run REFUSE api -X PATCH "$O/pulls/872?x=1" -f state=closed
run REFUSE api -X PATCH $O/pulls/872 --input /etc/hosts
run REFUSE api -X PATCH $O/pulls/872/merge -f state=closed
run REFUSE api -X PUT $O/pulls/872/merge
run REFUSE api -X PATCH repos/rodriveracom/zeocore/pulls/872 -f state=closed
run REFUSE api -X PATCH $O/pulls/872 -fstate=closed
run REFUSE api $O/issues/873/comments -f body=x
run REFUSE api $O/pulls/872/reviews -f event=APPROVE
run REFUSE api -X PUT $O/pulls/872/merge
run REFUSE api graphql -f query=x
run REFUSE api repos/zeroemployeeorg/zeocore/pulls/125
run REFUSE api -X DELETE $O/git/refs/heads/records/zeo-ledger
run REFUSE pr close 872
