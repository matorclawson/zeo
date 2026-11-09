sow: ZEOCOUNCIL-SOW-002

**serve answers HTTP 500 after it has already posted council/approve**

What happened (2026-10-29, installed serve da4b94602999):
- The Architect submitted the approval of rodriveracom/org-zeroemployeeorg PR 1470 at head b8441d9e.
- `submit` printed `serve answered 500 Internal Server Error (exit 1 failed)` and `{"disposition":null,"receipt":null}`.
- GitHub shows exactly one `council/approve` on b8441d9e: success, 2026-10-29T03:40:31Z, by mator-approver[bot], description `apr1-1271719396-1470-b8441d9e...`. The PR merged at 03:42:07Z.
- So the approval took effect, but the caller could not tell success from failure.

Where it can come from (internal/lane/lane.go at da4b9460, lines 440-458; internal/serve/serve.go:338):
1. The status POST is one call with no read-back. If GitHub creates the status but answers non-2xx, or the 2-minute context ends, Decide returns `posting council/approve (the receipt is written; a retry posts it): ...`.
2. The journal `posted` append fails after the post.
3. The consultation dispose fails after the post.
The handler then drops the result and sends only the error text. The text of this one was not kept: the caller's command kept only two lines. The serve log line `decide: failed ...` from 03:40-03:41Z has been asked of the host owner.

Proposed fix: after a failed status POST, read the status back (`Statuses.Latest`). If the latest `council/approve` on the head is success, with this receipt as its description and the approver as its creator, count it as posted, journal it, and answer 200 approved. A journal error after a confirmed post should still be a failure, but its error should say the status IS on GitHub. Tests: a fake that creates the status and then returns 502, and a fake whose journal append fails after the post. Mutations for both.
