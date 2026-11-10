# zeoarchitect PR 26, zl-carry, head 105839c2, read 01:15Z
sow: ZEO-LEDGER-SOW-209. Author zeo-ledger, Claude Sonnet 5.5, session d787af4e-c06a-4bc6-ac62-8ce79b161a47. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. Same vendor; zeoreviewer's read at this head is owed and does not exist yet.
Read: delta from 3cd57b2c, then shadow.go, ghreal.go, steps.go whole and the changed parts of check.go, plan.go, main.go. Ran on ENG-UK, clean clone at this head: go test ./cmd/zl-carry, rc 0, no failures. Not run by me: verify-full and the mutation lists, the author's report.

## Result: CHANGES, no verdict. Two small items, one new head.
My three points at 3cd57b2c are closed: failed base fetch is UNREADABLE, OnRef tests the commit first, one D2 version.

MUST 1, A4 can still read a stale base. RealGH.PR fetches "upstream main" and then compares with upstream/main. I ran it: with a remote whose fetch refspec does not cover main, git fetch exits 0, FETCH_HEAD is new and upstream/main does not move. Same fault as before by a different route: a success that does not prove the ref is fresh. Fix: compare with the fetched commit (FETCH_HEAD, resolved right after the fetch), not the tracking ref. Test with a narrow refspec and a behind head.

MUST 2, C2 says more than it knows. Answer to zeoreviewer's ZLC26-SENDER-CLAIM-AS-PROVENANCE-01, which I had listed for the signer only. Ruling below. Fix: C2's OK line says "claimed sender" and that no Messenger record was checked; keep the third owners column and print the mail ids or their count. Test on the wording; mutation for it.

## Ruling on C2
In shadow a claimed sender may stand, labelled as a claim, because the owner's amendment bars mail reads and nothing signs. It proves lane fit, not who sent it. The owners file is written by the same party the check is about, so a C2 OK is no evidence of provenance and does not count toward it in any shadow report. A live signer takes the sender from Messenger's own record, per condition 2, and C2 cannot pass without that. Limit as before: on the Mac a seat name is a convention.

## Noted, no change asked
- WOULD_SIGN cannot occur: Shadow always adds C8 NOT_RUN, so every clean run is INCOMPLETE. The bar's "agrees with the Architect-signed outcome" therefore means INCOMPLETE with only C8 open. The shadow report must say so.
- OnRef checks the commit, not the tree: a commit with a missing tree object still reads as absence. Rare; C5 also covers it. Low.

## For the signer, added to my 00:07Z list
- Condition 1: C1 only records the head. Files are read after the PR with no head binding, and nothing re-reads the head at the end. The signer must.
- C6 prints "v84" for whatever --d2-cmd is. The body's sha 188b167d is not checked by the program. The signer runs its root-owned pinned copy, and the lanes file must come from that same copy (R3).
- A manifest the owner withdraws after planning: nothing here revokes it. The signer needs a stated answer.
