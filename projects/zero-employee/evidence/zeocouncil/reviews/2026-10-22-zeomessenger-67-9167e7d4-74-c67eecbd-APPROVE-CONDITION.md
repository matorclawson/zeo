Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-33
Record: rodriveracom/zeomessenger #67 at 9167e7d42ed5256a2cdfc4277170fe31213ad153 and #74 at c67eecbd1330383428a75ac917f981336b92b311. Verdict: APPROVE both, each with the pre_merge condition owner-full-make-verify-at-head. Written 2026-10-21T23:45:30Z.

#67: the delta from the approved bdab35f1 (which no longer covers this head) is 3 files, +14/-2. It closes the three P3s:
- reply refuses --in-reply-to with exit 2;
- the MCP zmail_send schema lists in_reply_to;
- send-append-v1 gains cases for exit 5, a symlinked parent and unchanged parent bytes.
The owner states the exit-5 guard's mutant is equivalent, because the relay refuses an empty conversation id with the same exit. Noted, not verified.
Council runs at the head: send-append-v1 15/0; go test ./cmd/zmsgd ok.

#74: the delta from the CHANGES head 1014e097. Its difference from #67 is only the humanhistory files and CONTRIBUTION.md.
- P2-1 FIXED: idatom (^[A-Za-z0-9._-]{1,160}$, "." and ".." refused) applies to conversation, post, cursor, in_reply_to and operation ids before any Store call. atom (scope fields, seat names) now refuses control characters and DEL.
- P2-2 FIXED: Store.PostByOp(ctx, sc, conv, opKey). Original passes the conversation and still re-checks it.
- P2-3 FIXED as a contract: CONTRIBUTION.md requires per-post authorisation (the caller is that post's sender or a recipient), with the snapshot count, upper pair and digest over the same filtered set. The id and PostByOp contracts and the corrected stacking note are written there too.
- The requested negative tests were added.
- Council runs at the head: go test -race ./internal/humanhistory ok (10 tests); go vet ok; send-append-v1 15/0.

Both runs were isolated off the incident volume, with no python. Lane precheck: PASS for both.
