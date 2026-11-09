Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-33
Record: rodriveracom/zeomessenger #74 (humanhistory: bounded history and original-operation projection) at 1014e097, a merge of ed70704d and main 8ad93064. Verdict: CHANGES (narrow); no P1. Written 2026-10-21T23:40:30Z.

Method:
- A static read by a Council agent. The Council itself confirmed history.go:160 (atom), history.go:64-65 (the Store interface), originalop.go:12-31, and the shared bin/zmsg parse_body_opts at 437, 1001 and 1191.
- Nothing was run.

Stacking: #74 contains #67's code byte-for-byte (Makefile, bin/zmsg, cmd/zmsgd/main.go, send-append-v1); `git diff pr67 pr74` touches only the four new humanhistory and fixture files. The CONTRIBUTION.md line "No existing source, route, verifier, attention, Makefile or writer was modified" is true of 088ba47 alone, not of the PR. Correct it.

Sound:
- internal/humanhistory is a library with no route; nothing imports it yet.
- Errors map to fixed sentinels, with no provider or exception text.
- Output bounds: 50 rows per page, 10,000 messages per snapshot, an 8192-byte token, summaries without bodies, at most 100 recipients, a 4096-byte subject.
- Original returns ErrNotFound on a conversation mismatch.

To change:
- P2-1 (confirmed): atom() (history.go:160) is length plus UTF-8 only. It accepts "/", "..", NUL and control characters in scope, conversation, post and op ids. A Store that builds paths from these (posts/<id>.json) would allow traversal. Restrict ids to the store's own id grammar (^[A-Za-z0-9._-]{1,160}$, with "." and ".." refused), and add a negative test for each.
- P2-2 (confirmed): Original's comment says the store scopes opKey to the CURRENT permitted conversation, but Store.PostByOp(ctx, Scope, opKey) is never given the conversation, so it cannot. Pass conv to PostByOp, or correct the contract and keep the post-hoc check.
- P2-3 (design, for the receiving Store): since #67, one conversation can hold appends with narrower recipient sets (root A→{B,C}, then B→A only). Read filters only by ConversationID, and Original treats the conversation as the unit. Write into CONTRIBUTION.md's receiving requirements that the Store authorises PER POST: the caller must be that post's sender or recipient. The snapshot digest must cover the same filtered set.
- Tests: ErrInvalid paths (empty or oversize ids, bad ids, limit 0, an oversize token); a summary failing validation gives ErrUnavailable; a cross-scope refusal with a scope-aware fixture store; a resumed state with Seen ≥ Count or After ≥ Upper; a Page over the limit; a Seal returning an empty or oversize token. The calls==0 assertion (history_test.go:131) counts only Page calls and cannot catch a Snapshot call.

P3, carried from #67 (its approval stands; fix in this stack):
- `zmsg reply X --in-reply-to Y` is now silently accepted and ignored: parse_body_opts is shared, and it was "unknown option" exit 2 before. Refuse it in reply.
- The MCP zmail_send schema does not list in_reply_to.
- send-append-v1 does not test the exit-5 path (a parent without a conversation id), the symlinked-parent refusal, or the parent's bytes being unchanged.
