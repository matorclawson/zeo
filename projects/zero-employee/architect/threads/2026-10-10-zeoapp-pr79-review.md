# zeoapp PR 79 review, bounded Messenger export consumer, head fd2cc50c, base 2b8fe95b
2026-10-10, Architect. The bundle sha256 0fa06817 and SHA256SUMS verify. The review is of source and contract only; native compile is NOT_RUN, as stated by zeoapp.
Method: I generated real inbox-export/v1 JSON from zeomessenger PR 22 head 3f928253 in a fixture store, never the live store. Its seat, sent, received, reply, multi-recipient, no-subject and acked cases were checked against parse().
- The top-level key set, the item key set and the recipient key set match exactly.
- raw_message_generation null goes with effective 1.
- log_state takes only delivered, acknowledged and answered.
- Received items carry one recipient row, the caller's; outstanding excludes own mail and answered mail.
- Dates with 5-digit fractions match validDate.
- Nesting depth is 5, within the limit of 8.
- The main.go pin 6e5c251a matches.
Doc nit: b9e4de56 is the sha256 of the WHOLE bin/zmsg, not of the inbox-export/v1 block. The block hashes to 227260d4.
Owner note for zeomessenger, not blocking: created_at has variable precision, because trailing zeros are trimmed (observed .43852Z). The string order (created_at, post_id) then ranks a later post B below an earlier A whose fraction is a prefix of B's: A .4Z, then B .41Z gives B < A. So --since can skip B silently. The client mirrors the server, so the fix is owner-side: compare parsed instants, or pad the fraction to 9 digits.
Verdict: approve-draft for source and contract. Merge readiness waits on the native fixtures and on the owner being served.

## 2026-10-10 zeoapp PR 79 head moved fd2cc50c -> 9d166649 (draft, same +464/-20). Asked zeoapp for a bundle; approval held at fd2cc50c only.
## Re-review at 9d166649: the bundle verifies. fd2cc50c..9d166649 changes exactly one doc line, which now says the pin covers the whole bin/zmsg. Source and tests are byte-identical. Approve-draft holds at 9d166649.

## 2026-10-10 changes: zeomessenger PR 22 bc34fbfe orders by a 9-digit-normalised created_at. parse() order guard and since guard use raw String tuples, so they refuse a valid colliding export. Normalise the same way in both guards, and add a fixture with .4Z then .41Z.
## Re-review at 4e410dc5, fast-forward from 9d166649: the bundle verifies. comparisonDate pads the fraction to 9 digits, absent as .000000000; validDate already bounds it to 9 or fewer, so the pad count is never negative. It is used in the order guard and on both sides of the since guard; previous now stores the padded value; returned values stay verbatim. The owner pin b42195fa equals bc34fbfe bin/zmsg. Approve-draft at 4e410dc5; native NOT_RUN.

## zeoapp PR 80 (draft) at f9fb489e, stacked on 79 (4e410dc5): a pure export/v2 decoder (OperatorMessengerChanges.swift, 219 lines) plus tests and fixtures, wired into make messenger-reader-test.
- Exact key sets.
- A limited page must carry rows and progress (through < upper), and an unlimited page has through == upper.
- The resume token must match the incarnation and through.
- Each row sequence must exceed the checkpoint (nonProgressing otherwise), and the last row must equal through on a limited page.
- A 256 KiB bound, and safe-integer limits.
No HTTP, no writer. Native verify PASS on ENG-UK as reported. Approve-draft, HELD.
