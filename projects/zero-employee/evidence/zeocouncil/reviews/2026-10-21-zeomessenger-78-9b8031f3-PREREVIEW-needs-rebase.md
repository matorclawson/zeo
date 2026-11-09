Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28 / SOW-31
Record: rodriveracom/zeomessenger #78 at 9b8031f309f5bf2ff79d0cd014b9317a0fefaa27 (6 commits over 7fd79a40). PRE-REVIEW; no verdict.
- GitHub reads it mergeable=false (dirty): #79 and #80 merged onto main (8ad93064) after #78 branched, and all three touch bin/zmsg.
- The verdict is given at the rebased head, after a delta read and the Council's own hermetic runs there.
Written 2026-10-21T23:19:37Z.

Read statically: zmsgd main.go, receipt.go and stall.go; the bin/zmsg fence and the Linux pin (9b8031f); tests/fence-v1.sh. The changed tests and the Makefile contain no python launches (grepped first).

Sound so far:
- whois: a failure that is not "no match" is retried once, then answered 503 with Retry-After 5. An unknown node stays 403. An unknown caller is refused either way.
- ack-backlog (remote ack --before) checks before, from and priority against the CLI's own patterns before any argument reaches the CLI. The REST route passes the body (the export/send lesson).
- The FENCE: in zmsgd, send, reply, ack and ack-backlog are refused with 503 store-fenced, and an unreadable FENCE is a stall, not "not fenced".
  - The CLI's relay() wrapper refuses message-post, message-ack and message-answer with exit 9.
  - A fenced `read` shows the message but does not acknowledge it, and fence-v1 checks that the store is byte-identical.
- The Linux pin file zeo.sha256 is honoured only as a root-owned regular file (not a symlink) holding exactly 64 hex characters. It is ignored on macOS, where stat -c fails.
  - ZMAIL_ZEO already lets a caller choose any binary, so the pin is not a boundary against the local user. That is pre-existing; no new exposure.

P3 notes (not blocking):
- fenceGuard is not added to the `guards` slice (stall.go:80), so a stalled FENCE stat is missing from health.
- The "no match" string should be checked against tailscale's real whois error text. If it differs, unknown nodes get 503 instead of 403 (still refused).
- The whois retry sleep ignores context cancellation.
- `relay register` and other zeo relay verbs outside post/ack/answer are not fenced. The docs say the trees go read-only for raw calls.
- The pin file's optional 65th byte is not checked to be a newline.
