**Created:** 2026-10-29 · **Status:** DESIGN addendum to DESIGN-STANDING-APPROVALS-v1.md (cites it, changes none of it); NOT BUILT

sow: zeoconnect-seat-SOW-19. Architect ans_212058d8db818fc4 (02:31Z): the operator wants to replace Buffer, whose job is scheduled PUBLIC posts, so public posts are in scope for the council, with a daily cap, a short cancellable hold, the exact text logged and shown, immediate revocation, and only for content that has had its human final pass upstream. YouTube stays private-only; paying money and mailings stay per-call.

## 1. What changes in v1

Section 2.1's rule 'nothing publicly visible is eligible' is replaced for the social-posting operations of the twelve channels by the guards below. The YouTube row, and the exclusion of mailings, money and deleting, stand.

## 2. The guards for a public post

1. **Daily cap**, per approval, counted from the invocation log. Proposal: 10 public posts a day per approval (lower than the 20 of private effects); an owner can choose lower, and raising it is a new decision.
2. **A hold before the post goes out**, cancellable. Proposal: 10 minutes by default (owner may choose 0 to 60 for the approval). Mechanics with no new service and no new status word: the first call under the approval is answered `approval_required` with an `approval_url` that is the held item's page (it says 'goes out at HH:MM unless cancelled'), and a receipt field `hold_until`. The caller asks again with the same key, as it does for any approval; the Broker answers `approval_required` until the hold time, then dispatches and answers `confirmed`. zeocore's existing waiting loop already behaves this way (exit 10, ask again). An owner can cancel on that page at any moment before; a cancelled item answers `refused`, and the key is spent.
3. **The exact text and media, logged**: the preview text (as for a per-call approval) with the digest of every media item, stored when the hold starts, shown on the activity page whether sent, held or cancelled.
4. **Revocation is immediate** and also cancels every item still held under that approval.
5. **The human final pass is the application's, and ZEOconnect cannot verify it.** The Broker cannot know that a person read the text upstream. So the approval screen says, in plain words: 'This application may post to <channel> for N days without asking you first. It is responsible for posting only what a person has approved.' The owner grants it only to an application whose own gate he trusts (the studio, the newsroom), and the hold and the activity page are his check. This is the honest limit; the council should weigh it.
6. **One approval per channel connection and per operation class**; a reply, a delete or an edit of an old post is not covered by a post approval.

## 3. What the council is asked, in addition to v1

(a) Is the hold-then-confirm protocol acceptable as the only delivery delay (no scheduler inside ZEOconnect; a scheduled post is the application's job, which calls at the right time)? (b) Defaults: cap 10 a day, hold 10 minutes. (c) Is guard 5 (attestation by the application, not verified) enough, or must a signed release record from the upstream gate be required as an argument of each post (that needs each channel operation's closed argument schema to carry it, and a contract change)?

## 4. Build

Each channel's posting operation is its own provider module (zeointegrations) and its own eligibility row in the closed list. ZEOconnect builds the generic part once: the standing approval, the hold, the cancel page and the activity page (PR-S1/S2 of v1), then each channel's connect flow and eligibility as the feasibility table orders them. All of it waits on the migration and so on the PostgreSQL venue.
