# ZEOconnect Instagram and Threads posting: design note read, before code

Subject: /Volumes/ZeoWorkCS/zeoconnect-maintainer/POSTING-META-DESIGN-20261101.md sha256 prefix 99956c7d7a138a24.
Read against ZEOconnect PR 307 head fd0d5d67 (custody, member, bluesky) and main 2ad79f30 (youtube, newsletter).
Not read: Meta's pages. No code exists, so nothing was run.

## Result: ADEQUATE as a design, with D1 to D5 fixed in the note or the first PR
The shape is right: exact-hash vendoring, one approval per write step, attempted row before send, unknown never re-sent,
stated limits on media and on Instagram account proof. Threads text first is the right first slice.

### D1 HIGH: "It also blocks double publish" is only true one at a time
Section 4 checks the table, then section 5 inserts. Two publish executions for one container, approved twice or on two
workers, both read "created" and both send. The only unique index named is one outcome per attempt.
Fix: the database decides. A unique index on (execution_id, step_kind) where phase = 'attempted' makes a second send of
one execution impossible, which is the durable form of "never re-sent". For one container, take the check and the
attempted insert in one transaction under a lock on the container (or a partial unique index on the create's execution
id for publish attempts), so one loses. A refused publish may try again, so a plain unique index alone is not enough:
say which you choose. Test on PostgreSQL with two real sessions, not sequentially.

### D2 HIGH: nothing may raise out of the callback after the send
app/custody/envelope.py:605-609 turns any exception from provider_call into CustodyProviderCallFault, "credential
dispatch failed safely". Section 5 writes the outcome inside that callback. If the outcome write raises after Meta took
the request, the fault says safe and a post may be public. app/connectors/newsletter.py:391 shows the handling this
needs: a label set before the fault tells not_sent from unknown.
Fix: the callback returns a value in every case once the request may have left. Better, write the outcome after
vault.dispatch returns, so a slow database does not keep the decrypted token in memory. A failed attempted insert in the
callback is the one definite not-sent case: return it as a value. Same family as CONNECT307-POST-REDIRECT-UNKNOWN-01.

### D3 MEDIUM: the publish preview cannot be built from the table as drawn
Section 4 builds it "FROM THE STORED CREATE ROW" with the caption in full and the media URL. Section 5 stores only
caption_digest and media_url_origin. Either store them, or read the approved create's snapshot by create_execution_id
and compare to caption_digest and refuse on difference. Say which. The second keeps post text out of a new table.

### D4 MEDIUM: "in full" does not fit the preview cap
app/broker/member.py:170 caps preview at 2000 characters. The note allows a 2200-character caption with about 230
characters of wording around it, and a carousel of 10 children each with a line. So a legal caption cannot be approved.
Refuse with a fixed word, as member.py:2176 does, and never cut as youtube's [:2000] does at member.py:2199 (harmless
there, the fields are short). Set the model bound to what fits, or raise the cap. Test at the boundary. Carousel preview
needs its own answer.

### D5 MEDIUM: if Bearer fails on a host, do not fall back to a URL token
Q2 leaves Authorization Bearer unproven. The enrolment identity read will show it, safely. If a host needs access_token
as a query parameter, the token enters URLs, and the client's URL handling and every log become custody questions. That
is a new read before code, not a local change. State this in the note.

### D6 LOW: smaller gaps
- 'expired' appears in section 4's state list, but section 5 has no such outcome and section 8 stores no reads. Drop it,
  or record it. Meta refuses an expired container anyway.
- Broker writer is "insert only", yet the publish check must read. Name the read path. It goes through tenant().
- The hash test proves the repo tree. Also assert zeo_integrations.__file__ resolves under the vendored copy, in the
  built wheel as well, since an implicit namespace package merges any other same-named directory on the path.
- Section 3: map by the client's outcome_unknown, not by status, so a plain IntegrationError such as INVALID_RECEIPT is
  covered. One test per client error type.
- Later zeointegrations changes re-pin one file for every publisher: publishing/__init__.py already moves in PR 26,
  which is at CHANGES and may touch _graph_failure. Pin ffd36552 now; do not take PR 26's file as an in-place update.
- The approver sees a URL and a hash, not the picture. A link from the allowlisted origin on the approval page would
  fix that. Your choice with the owner; not a condition.

## Answers
Q8: accept the owner mark, as a record only. It takes the actor from the session, not a form field, is append-only, and
never makes that container publishable again. To post again takes a new create and a new exact approval, so a wrong
"not published" cannot make a double post. Five hours is fair for that; a read-only held state in stage 1 is also fine.
Q9: one migration with a qualify receipt is acceptable. Whether the operator's direction covers it is the Architect's to
say, not mine; ask once there.
Q12: no new source read needed for the client. I read and gated it at ffd36552 under PR 25, and the pin 4074985d matches
main's provenance. In the PR I check the hash table and the adapter, table and dispatchers, which are the new code.
This is a credential family and a migration, so the PRs come to Council.
Q2, Q3, Q4: zeointegrations must answer from Meta's pages. Meta's refusal codes decide whether an expired token reads as
repair or plain refusal; until then it fails safe.
Q1, Q5, Q6, Q7, Q10, Q11: not mine.


## Existing defect found on the way (not this design): YouTube preview, MEDIUM
Merged code, since c7e43c1 (2026-10-07). main 2ad79f30, app/connectors/youtube.py:1051: a video upload preview shows
size, privacy, time, title and a 12-hex hash. Metadata also carries description (up to 5000 bytes), tags, category and
default language, and the request carries made_for_kids and notify_subscribers. approval.html heads the preview
"Exactly what will be sent". So a public upload's description is posted unseen, though the digest binds it. snapshot.py
lines naming youtube in its operation lists: 0. I did not raise this in my reads of PR 289, which did not change the
preview, and this read is not a full trace of the page's other fields. Fix: show them, and refuse at the 2000 cap rather
than the [:2000] cut at member.py:2199, which would then matter. The new social_preview must not copy this.

## Added from PR 309 (D7, MEDIUM)
Section 9 calls adding container creates to ELIGIBLE_OPERATIONS "a reviewed one-line change". approve_many groups by
display name across every organisation the owner has. A container create lands on a specific account, so the group key
must use connection id and organisation first, which needs the pending view changed. Not one line.

## CORRECTION to D2 (HIGH was overstated; now LOW)
I wrote that an exception after the send "says safe and a post may be public". That read the fault's words, not what the
Broker does. tests/test_bluesky_write_boundary.py at PR 307 a868b151 shows a dispatcher that raises is recorded AMBIGUOUS
and never replayed, through the real MemberBroker. So a raised outcome write ends as unknown, which is right. What remains
is small: the fault's text says "failed safely", and writing the outcome after vault.dispatch keeps the decrypted token
out of a database wait. Still a good shape, not a blocker. D1 stands.
