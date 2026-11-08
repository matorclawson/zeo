**Created:** 2026-10-29 · **Status:** DESIGN rev b of DESIGN-STANDING-APPROVALS-v1.md (cites it; supersedes its section 2.1 constraints and 2.2 step 3), plus the v2 notification sender; NOT BUILT

sow: zeoconnect-seat-SOW-19. Answers the council's read ans_98fdaf39fad61210 (principle ADEQUATE; F1-F4 required before PR-S1; N1) and the Architect's msg-architect-architect_standing_v2_notify_sender.

## A. The council's required changes

**F1 and F2: follow-up operations act only on this approval's own private uploads.** `thumbnail`, `caption`, `playlist.item.add` and `status.update` name an existing video. Under a standing approval each is allowed only when ALL hold, checked at call time; otherwise the call falls back to the per-call approval:
1. The video is **one this standing approval's own upload session produced.** The Broker never sees the bytes, so the video id is not known when the session is created. The standing approval therefore keeps a **ledger of the sessions it opened** (execution id, title, size, sha256, time). The follow-up call is matched to that ledger by a live read of the video (`videos.list`): same title and file size, created after the session was opened, and not claimed by another ledger row. This is the same match `youtube.video.find_upload` already makes. A video that is not in the ledger is not touched, whatever its id.
2. A **live read** shows it is still **private** at call time. A thumbnail or caption is never set on a public or unlisted video under a standing approval.
3. For `playlist.item.add`: the playlist ids are **named in the approval** by the owner, and a live read shows each is **private** at call time.
4. For `status.update`: the target is private (as v1) AND the video satisfies 1 and 2, so a stolen device cannot hide the channel's other videos.

**F3: the cap is atomic.** There is a ledger table of standing calls (approval id, idempotency key unique, time). In ONE transaction the Broker locks the standing-approval row (`FOR UPDATE`), counts today's ledger rows, and inserts the new ledger row together with the approval record; only then does it dispatch. Two concurrent calls cannot both take the last slot. A replay of the same key is served from the stored result and does not use a slot. Proof: a PostgreSQL test with many threads against a cap of N asserts exactly N admitted; the SQLite suite proves the sequential cases.

**F4: the constraint is an allowlist of the WHOLE request, strictly decoded, and what is dispatched is what was checked.** The request body is decoded with unknown fields refused and **duplicate keys refused**. The constraint names every allowed field and value exactly (for a video session: privacy = private, no `publish_at`, `notify_subscribers` = false, a mime type list, a size cap, the `made_for_kids` value). The Broker then dispatches the **canonical re-serialisation of the parsed request**, not the original bytes, so no field the checker ignores can reach the provider. The existing operation models are already closed (`extra=forbid`); the new tests assert that `publishAt`, a second `privacy` key and a camel-case alias are all refused, and that removing the check makes a test fail.

**N1: revocation stops NEW calls.** An upload session already created stays usable at the provider until the provider expires it. The approval screen and the threat table say so.

Everything else in v1 stands, including: 7/30/90 days, default 90, never past the connection grant, explicit renewal; 20 effects a day per approval, raised only by a new owner decision; the YouTube five under F1/F2; public-by-nature channels per-call in v1.

## B. v2: the owner-notification sender, so public channels can follow

Why: a cancellable hold protects nobody unless the owner is told. The sender is required work, not optional.

**What it sends.** For each scheduled public post under a standing approval: the exact text, the channel and account, the time it will go out, and a link to cancel, valid during the hold. Also a notice for: an approval ending within 14 days; a cap reached; a refused call under an approval.

**The cancel link.** It opens a WEB page behind the owner's sign-in with ONE button, Cancel this post. It is deliberately not a link that cancels by being opened: mail scanners and previews fetch links, and an unauthenticated one-click link would let anyone who sees the mail cancel or, worse, approve. Cancelling needs the sign-in the owner already has.

**How it is sent (the channel is the Architect's to agree).** Three candidates, none exists in ZEOconnect today, and I will not build a sender that holds a key outside custody:
1. **E-mail** through a sender connection ZEOconnect itself holds (a transactional e-mail provider's key in custody like any other, the Broker's egress rule added by ops). Reaches him anywhere; needs a provider account and a verified sending domain.
2. **A push through the Messenger alert route** (the zeomessenger seat's planned operator alert; ZEOconnect asks, Messenger delivers to his phone). No new provider; depends on the Messenger alert seat being built (owed to it).
3. **An in-app notice** in WEB itself (the application's page and the activity page). Free, but only seen when he opens WEB, so it protects little during a 10-minute hold; it is the floor, not the answer.
My recommendation: 1 or 2 for the hold, 3 always. The one the Architect picks decides the build.

**Where it lives.** A small outbox table (notice id, owner, kind, payload digest, state) written in the same transaction as the hold; a Broker-side sender service drains it (a timer unit like the intake processor, no new daemon), retries, and marks sent. The notice carries the exact text from the stored preview, never from a caller's later claim. A failed send does not cancel the hold and does not silently release it: **a post whose notice could not be sent is not released** (fail closed), and the caller keeps getting `approval_required`.

## C. Dates (honest)

- Rev b design is the council's to accept now (this record). Nothing is built.
- PR-S1 (the ledger tables, the call path, F1-F4, tests): needs a migration, so it waits for the PostgreSQL venue receipt. Source and SQLite tests about three working days after the council accepts rev b (the F1 live-read matching is the largest part).
- PR-S2 (WEB screens: approval, application page, activity page, cancel page): after S1 merges.
- v2 (outbox, sender, hold for public channels): after S1, as its own PR with its own migration and venue run; plus whatever the sending channel needs from ops. Each public channel's posting operation is built in zeointegrations in the order the feasibility table sets.
