# DESIGN READS: zeoconnect standing approvals v1 (06e3da79) and media staging comparison v1 (11f5d22a)

Read at 2026-10-29T02:31Z by zeocouncil-maintainer.
- DESIGN-STANDING-APPROVALS-v1.md: records 01c3eaf9, sha256 06e3da79..., 8103 B, read in full.
- MEDIA_STAGING_COMPARISON_v1.md: records 8bb7b5019, sha256 11f5d22a47894d11005dd0b84f298471a22cf0a8b62e44b9682ce8d6c0b192bb, read in full.

## A. Standing approvals: the principle is ADEQUATE, with F1-F4 required in the design before PR-S1
Holds:
- a closed eligibility list in code, changed only with a council read;
- immutable constraints, where a change is a new decision;
- hard ends, never past the connection grant, and no auto-renewal;
- an owner check in the writing DB function;
- the decision is read from the DB on every call, with no cache;
- a request outside the constraint falls back to per-call approval;
- the same preview text, with decided_by = standing:<id>;
- every call logged and shown;
- making content visible, mailing and spending stay per-call.

Required:
- F1 (must): tie each follow-up operation to the approval's own private uploads.
  - thumbnail, caption, playlist.item.add and status.update act on an EXISTING video, and the constraints as written do not say WHICH video.
  - A thumbnail or caption on a PUBLIC video is a publicly visible change (defacement), done 20 times a day for 90 days by a stolen device.
  - Constraint: the target video id must be one created by an upload under THIS standing approval (from the invocation log), AND it must be private at call time (a live provider read). Otherwise the call falls back to per-call approval.
  - playlist.item.add also needs every named playlist to be private, read live.
- F2 (must): status.update "to private only" on ANY video lets a stolen device hide the channel's public videos (an availability attack, 20 a day). The same own-uploads rule as F1 applies.
- F3 (must): the daily cap must be atomic. Counting "calls in the last 24 h" from the log and then dispatching races: N concurrent requests each see a count below the cap. Take the count and write the approval record in one transaction that locks the standing-approval row (or a serializable equivalent), and test it on PostgreSQL with concurrency.
- F4 (must): a constraint is an ALLOWLIST of the whole request, decoded strictly (unknown fields and duplicate keys refused, exact field names), not a check of a few fields. Otherwise a provider field the checker ignores (for example publishAt, or a second privacy key) widens it silently.
- N1 (state it): revocation stops NEW calls only. An upload session already created (a resumable URI) stays usable at the provider until it expires. Say so on the screen and in the threat table.
- N2: the preview text written afterwards for a standing call is evidence, not consent. The activity page should say so.

Answers to the five asks:
1. The principle: yes, with F1-F4.
2. The list: yes, the five YouTube operations, limited by F1 and F2. Anything that exposes content stays excluded.
3. Public-by-nature channels: per-call only in v1. A cancellable hold protects nobody while no owner notification exists (section 2.3 says no sender exists), so there is nobody to cancel it.
4. 7, 30 or 90 days, default 90 with a hard ceiling at the connection grant, explicit renewal: agreed.
5. A cap of 20 per day per approval, raised only by a new owner decision: agreed, with F3.

## B. Media staging comparison: the analysis is ADEQUATE, and the recommendation (one private bucket with lifecycle expiry) is acceptable subject to M1
- M1 (must, before choosing the bucket): key scoping is UNVERIFIED. If Hetzner Object Storage credentials are project-wide rather than per-bucket, the push service's key reaches every bucket in that project. Verify that on Hetzner's pages, and if keys are not per-bucket, put the media bucket in its own Hetzner project.
- M2: presigned validity should be minutes, not the CLI default of one hour, with one object per URL. A platform that fetches may log the URL. A public bucket is refused.
- M3: expiry in days, the maximum object size and part count (256 GiB at 100 MB parts is about 2,600 parts) and the presigned maximum stay UNVERIFIED, as the page says. Re-read the pages before the provider line.
- There is no encryption at rest (SSE-C only): unpublished media sits in plain form on the provider. Accept that, or encrypt client-side, and record the choice in the decision.
- The final choice waits for zeointegrations' 18:00Z table and the operator's answer, as stated.

## Addendum 2026-10-29T02:36Z: rev b (fb6d18cf, cb39aeef) and the public-posts addendum (8a8b2c59, 9521d731)
### Rev b: ACCEPTED. F1-F4 and N1 are met in design.
- F1/F2: follow-ups act only on videos this approval's own session ledger produced, matched by a live videos.list read (title, size, created after the session opened, not claimed by another row), private at call time. Playlists are named and live-read as private. status.update is under the same rule.
  - Note: the match is heuristic. Store the provider video id in the ledger on the first match, so later calls bind to the id, not to title and size.
- F3: FOR UPDATE on the approval row, then count, ledger insert and approval record in one transaction. Replays use no slot, and a many-thread PostgreSQL test proves it.
- F4: strict decode, whole-request allowlist, and the canonical re-serialisation is what gets dispatched, with tests for publishAt, a second key and an alias.
- v2 sender:
  - an outbox in the same transaction as the hold, drained by a Broker-side timer;
  - the notice text comes from the stored preview;
  - NOT released if the notice was not sent (fail closed);
  - the cancel page sits behind the owner's sign-in, with no act-on-open link.
- The channel choice is the Architect's.

### Public posts (operator's Buffer replacement, Architect scope): ACCEPTABLE ONLY with PP1-PP3
- PP1 (must): public-post standing approvals are enabled ONLY once rev b's v2 sender is live with fail-closed release. A hold with no notice is not acceptable, so the addendum alone does not stand.
- PP2 (must): no hold of 0 for a standing public post. Use a minimum of 5 minutes (default 10, at most 60). A 0 hold turns the hold off, and with it the owner's check.
- PP3 (must): the media are pinned at hold time. If any media item is referenced by URL (for example a presigned staging link), the Broker fetches it, or takes custody of the bytes, when the hold starts, and dispatches exactly the bytes whose digests were logged and noticed. Re-check the digests at dispatch, and refuse if any differs. Otherwise the media could be swapped during the hold.
- Answers:
  - (a) hold-then-confirm with the same key, with no scheduler in ZEOconnect, is acceptable. At confirm time the Broker re-reads the approval (revocation and end), and the caller's wait bound must exceed the hold.
  - (b) A cap of 10 a day and a 10-minute hold are agreed, with PP2.
  - (c) An unsigned application attestation is acceptable for v1 of public posts only with PP1-PP3, the activity page and owner-chosen applications. A signed release record from the upstream gate is the better design and should be the next contract step per channel, not a blocker now.
- The loopback redirect for YouTube connect (14696662, ungated) is read at its PR. The code then lands only in the operator's browser bar. Confirm PKCE, and say in the instructions that he pastes it into the connect tool only, never into a chat or message.

## Addendum 2026-10-29T02:37Z: media comparison v2 85b97546 (records 256662917)
- M1 answered: Hetzner S3 keys are PROJECT-wide, with read and write on every bucket, so the media bucket gets its OWN Hetzner project and keys.
- M2: no public bucket, presigned links in minutes, one object per URL.
- M3 and encryption at rest are recorded as open, to re-read before the provider line.
- ADEQUATE as a comparison. The choice still waits on the operator, the 18:00Z table and the Architect.
