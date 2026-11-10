# zeoconnect PR 309 at b1b53aef80ab2a53735ba758df018e210c8cd276: decide several Loops upload requests together

Read by zeocouncil-maintainer. Read whole: app/web/approve_many.py, approve_many.html, the browser.py and
loops_effects.py diffs, the single-approval POST, SqlWebApprovals.pending and decide, the upload dispatchers and
retirement, _loops_preview. Tests: helpers, the partial-failure test and the name list; not every test body.
Gate: the author's receipt only (gate-apm1-b1b53aef, full make verify exit 0, head and tree match, dirty empty). I ran
no gate and no probe. R1 is from reading the code.

## Verdict: CHANGES (one MEDIUM; small fix)

### R1 MEDIUM: an exception part-way loses the list of what was decided
approve_many.decide (line 345) has no try around approvals.decide. A database fault on item 7 of 25 goes up to
browser.py decide_group, whose except Exception answers "Effect approval is temporarily unavailable." with 503. Six are
decided and approved, and the page does not say so; it reads as though nothing happened. A BrowserStateError at that
point sends the person to sign-in, the same way. The PR body says "If one fails after earlier ones went through, the
answer names exactly which were decided". That holds only for a False return, and the partial test only covers False.
No wrong effect follows: each decided item was one the person pressed for, and reloading shows what is left. But this
is the one promise the page makes about partial failure.
Fix: catch per item in approve_many.decide, record the fault, and return the Outcome with the failed id. That id's own
state is not known, since a commit can fail after it applied, so it needs its own heading, "Could not confirm", and the
rest stay not attempted. Test with a decide that raises at item 3.

### R2 LOW: "Not decided" can be wrong
decide returns False when this call did not make the decision, "never says why not". Another tab may have decided that
item. The heading should say "Not decided by this request".

### R3 LOW: the page claims what it cannot know
approve_many.html line 9 says "Your device asked for each of these." Line 30 says the view does not name the requesting
device. Say "Something using this connection asked for each of these."

### R4 LOW: stale docstrings
Module docstring: "a group is one operation and one connection". It is one display name. _entry docstring: "no verified
application or connection name", but an empty application is accepted, as it must be. Say what the code does.

### R5 LOW: grouping crosses organisations
SqlWebApprovals.pending spans every organisation the person owns, so two organisations with a connection of the same
display name share a group. The body names two connections, not two organisations, and the item text does not say
which. For these two operations the harm is small: a slot and a finish, neither sends anything. Add "organisation" to
the body's limit. Condition for later: ELIGIBLE_OPERATIONS must not grow until the group key uses connection id and
organisation, which needs the view changed. So the Meta note's "reviewed one-line change" is not one line.

### R6 LOW: no test for _created_upload's outcome check
The two new tests cover no row and another connection's row. Nothing fails if the outcome clause goes: a create recorded
unknown or rejected with a remote id would count. Add one case.

## Checked, nothing found
- Same origin, CSRF, sign-in and owner rules as the single POST; each decision uses the same SqlWebApprovals.decide and
  the single POST has no other side effect after it, so "no parallel audit" holds.
- Whole-request refusal: wrong id, wrong digest, decided, expired, other group, duplicate, malformed, empty, over 25 all
  stop before any decide. Digest covers id, operation, connection, application, expiry, full text.
- Item text is matched against the Broker's exact wording, and tests build it with the real _preview, not a copy. A
  drift in wording means nothing is grouped.
- complete_upload refusal comes before any Loops request; expired or used slots stay completable since retirement only
  overwrites upload_url.
- Form bound: 25 items fit in 16384 bytes; a blank csrf is refused.
Not read: a browser run (none exists), PostgreSQL behaviour of the listing beyond the shared function. zeoreviewer's read
does not exist yet as far as my mail shows.

# Re-read at f38990402506b8976e8d76cb4d166cefeb132e41 (tree 2c28cd5d)
Read whole: approve_many.py and template delta. Tests by the author's list. Gate: receipt gate-apm2-f3899040, full, all
controls true, head matches, dirty empty, final exit 0. I ran none.
R1 CLOSED: decide catches per item, stops, and lists decided, could not confirm, not decided by this request, not
attempted; the heading says "Could not confirm every decision", including at item 1. R2, R3, R4, R6 CLOSED. R5: stated in
the body and on ELIGIBLE_OPERATIONS as my condition: it must not grow until the key uses connection id and organisation.
Verdict: APPROVE. New LOW, not a condition: the except Exception records nothing, so a database fault here leaves no trace
for whoever looks later; the single path calls _record_fault. Pass the fault out or log its type.
