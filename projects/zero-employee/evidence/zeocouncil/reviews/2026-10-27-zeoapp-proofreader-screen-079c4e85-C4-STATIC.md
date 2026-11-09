# zeoapp proofreader private screen at matorclawson/zeoapp 079c4e85: council C4 static findings (not source approval)

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoapp. REVIEWER: zeocouncil-maintainer.
sow: zeoapp-SOW-34 rev13
Written 2026-10-27T09:04:52Z.

## Read by me, at 079c4e85119033a5da166d1e17c48857da504c28, app/ConversationWeb/
- proofreader_backend.py (79 lines) and proofreader_state.py (139 lines), in full.
- application.py: the review routes and headers (l.33-38, 64-66, 93-131).
- sessions.py: PrivateStore.locked/read, require, current_locked.
- review_web/index.html, in full. review.js: scanned for DOM sinks and storage.
NOT read: proofreader_input.py in full, review.css, the tests. NOT run: anything.

## Boundaries: correct
- Session: GET and POST both go through sessions.require (session, expiry, CSRF). POST also requires Origin == self.origin and the x-zeo-csrf header.
- At commit, current_locked rechecks the exact principal, the session state "ready" and the expiry under the store lock. It never refreshes, makes no wire call and does not nest.
- The lock is truly global: locked(key) ignores the key and flocks "custody-global-lock". So the claim that ACL changes and review commits serialise holds.
- Authorisation comes ONLY from the issue ACL ("review-acl:<issue>", provisioned membership by verified principal partition). require is called with action None, so conversation classes grant nothing.
  - register is operator-only.
  - resolve_own: operator or reviewer, or a listed resolver.
  - resolve_assigned: a listed resolver only.
  - An editor cannot resolve its own comment unless it is assigned.
- Authority is checked twice under the lock, before the read-modify and again just before the write. Both checks are bound to the ACL's copy_sha256, so a stale copy is refused (review_forbidden_or_stale).
- Replay: the operation id is bound to the actor and a fingerprint of the full operation. A different payload or actor gives a 409, and the same one returns the original receipt. expected_version is enforced.
- Copy is never mutated: decisions set only the decision, and resolution never applies text.
- The documents dict is bound at construction (sha256 of the text equals the key, size 1 MiB or less).
- UI: review.js writes only through textContent and createTextNode (no innerHTML, eval or document.write). The CSP is default-src 'none' with self-only script, style and connect, frame-ancestors none and base-uri none. no-store, no-referrer and frame DENY are set. There is no public route and no share capability.

## Findings (none blocks this private slice)
- P3-1, capacity: state, events and operation receipts live in ONE store entry capped at 30000 bytes (store read bound 32768).
  - Every operation appends an event holding the whole op (a comment body can be 2048 chars) plus a receipt.
  - Roughly 10 to 12 long comments, or a large finding set at register, fill the entry. After that every write returns 409 review_capacity, with no archive path, so the review is stuck.
  - Before the 18:00Z usable flow, add a test at a realistic size (the actual RF1 findings count, plus 20 comments of 1 to 2 KB), and either split events and receipts into separate keys or state the ceiling on screen.
- P3-2: a resolved comment cannot be reopened (comment_already_resolved). The contract mentions reopen evidence. Either add reopen as its own event, or state that it is out of this slice.
- NOTE: review.js keeps the one pending operation, including its comment body, in sessionStorage (per tab, same origin). That is acceptable for reconcile. Confirm it is cleared on logout as well as on access or reload failure.

## Verdict
Static read ADEQUATE for the private screen's session, ACL and read/write boundaries. This is not source approval. The PR still needs the full gate, the C-1 to C-7 tests where they apply (C-2, C-5, C-6, C-7; the public share is absent), and the council's exact-head review.
