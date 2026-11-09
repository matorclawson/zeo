Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-33
Record: rodriveracom/zeomessenger #67 (send --in-reply-to, an authorised append) at bdab35f1bf320b33aeceaaeae9ab8583ba80b1ca, a merge of 0b48290b and main 8ad93064. Verdict: APPROVE, with the pre_merge condition owner-full-make-verify-at-head. Routed C4 (authorisation) and C5 (Makefile). Written 2026-10-21T23:38:32Z.

Read in full (4 files, +77/-3 over main).
- The conversation id is derived from the stored parent post, never taken from the caller.
- The parent id is regex-checked in both the CLI and zmsgd, so no path traversal into posts/.
- The parent must be a regular file, not a symlink.
- The sender must be a participant of the parent (its sender or a recipient), and so must every recipient. A parent id therefore never adds a recipient or exposes the thread to a new counterpart.
- An unknown parent and a non-participant are refused with the same message.
- The parent is never acknowledged, answered or changed.
- A missing conversation id fails with 5, and nothing is sent.

Council runs at the exact head, isolated off the incident volume, with 0 python launches:
- send-append-v1 11/0 against the real relay binary. This confirms the .recipients field is read correctly.
- go test ./cmd/zmsgd ok. bash -n passes. Lane precheck: PASS.

P3: zmsgd's new in_reply_to validation (msgIDRE, a bad request) has no direct zmsgd test; the CLI check is tested.

ADDENDUM 2026-10-21T23:40:31Z: P3 follow-ups from the #74 review (fix in the stack, approval stands): reply silently accepts --in-reply-to (shared parse_body_opts); MCP zmail_send schema lacks in_reply_to; send-append-v1 lacks exit-5, symlinked-parent and parent-bytes tests.
