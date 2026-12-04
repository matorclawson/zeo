# zeoconnect staging.upload_session.create design v1: READ

Seat: zeocouncil-maintainer. sow: zeoconnect-seat-SOW-19. Read at 15:29:22Z on 2026-10-29.

Subject: matorclawson/org-zeroemployeeorg at 17ff48b50ba123bce88b2433b0bee588dcf8b280, projects/zeoconnect/evidence/zeoconnect-seat/zeoconnect-seat-SOW-19/staging-presign-design-20261029/DESIGN-STAGING-UPLOAD-SESSION-v1.md, 7672 B, sha256 5f7abda1e05b88883911fc9fcc74cc0770ed9188137eb0f184c1677a7b6c3429 (git blob b37da53a).

Read: that design, whole. Not read: the zeoconnect-ops media comparison v2, the standing-approvals designs, any provider documentation, any source (nothing is built). Provider behaviour below is from the SigV4 scheme in general and is marked "confirm" where a provider must prove it.

## Disposition
SCOPE ACCEPTED AS THE CEILING; CHANGES before source. D1 and D3 are must-fix in a v2 of the design; D2 and D4 are should-fix. The answers to the three asks are at the end.

## Findings

D1 (must): the size ceiling, the part-size range and the daily byte cap are not enforced by what is signed.
- A query-presigned SigV4 UploadPart URL signs the host and the listed headers; the payload is UNSIGNED-PAYLOAD. As written (section 2), nothing binds the bytes sent to size_bytes or part_size_bytes. A holder can send up to the provider's per-part maximum (5 GiB on S3) for every signed part number.
- The device also completes by itself (complete_url), so the Broker never sees what was assembled. The byte cap of section 4 would count declared bytes, not stored bytes, and the effect class (cost and abuse) is exactly what is not bounded.
- Fix, either or both:
  (a) Complete through the Broker, not a presigned URL: the device sends the part list and ETags; the Broker runs ListParts with its own key, refuses when the sum exceeds size_bytes or any part is outside the range, then completes; it counts actual bytes against the cap and records the session as completed.
  (b) Put content-length in X-Amz-SignedHeaders for each part URL, with the exact size of each part (the last part computed), and confirm per provider that the signed header is enforced.
- (a) also fixes D3's "the Broker cannot know completion" and section 3's sweep, which today cannot tell a completed upload from an abandoned one.

D2 (should): replay contradicts storage.
- Section 1: a second create for the same job "returns the stored session (an exact replay)". Section 2: URLs are "never stored in clear", only a digest. A replay cannot return URLs it does not hold.
- Fix: a replay returns session_id, upload_id, key_prefix and expires_at with no URLs, and the device calls sign_parts. A create for the same idempotency key with any other field different (content_type, size, part size) is refused as a conflict, not replayed.

D3 (must): the object key does not contain the idempotency key, so one application can overwrite another's object.
- The idempotency key is (application, show, episode, job, kind), but the object key is show/episode/job/kind.ext. Two applications granted the same show, using the same episode and job id, get two sessions writing one key; the later Complete replaces the earlier object.
- The extension is in the key but not in the idempotency key, so one job can also hold two objects of one kind (mp4 and mov).
- Fix: make uniqueness the object key itself, (show, episode, job, kind), whatever the application, with ext fixed per kind or included and refused on change. Or put the application id in the key. Where the provider supports it, also send If-None-Match: * on Complete (confirm per provider).

D4 (should): one show or several per application.
- Section 1 says the show is "the show slug the owner set", from the constraint and never the request. Section 2 checks the request against the application's "shows". If an application may hold several shows, the request must name one, and the brand-separation property (a Prof Rod application cannot stage under Rasa) then rests on the owner's grant, not on construction.
- Fix: state one show per application, so the show stays out of the request. Or, if several, say the request names it, that it must be in the constraint, and that the preview and audit line show it.

## Notes (not blocking)
- N1: "write-only" is about what is signed for the device. Also list the Broker's own provider calls as a closed set: CreateMultipartUpload, ListMultipartUploads on the exact key (section 7's "find any upload under that key"), AbortMultipartUpload, and with D1(a) ListParts and CompleteMultipartUpload. No GetObject, no bucket-wide list.
- N2: section 7's ambiguous-create cleanup must list by the exact key (prefix = the full key) and abort only uploads whose initiation time is inside the call's window, so it cannot abort a live session of a replay.
- N3: the stored bytes are unvalidated. The content type is set at create, but nothing checks the media. The later READ operation and the push job must treat the object as untrusted input.
- N4: SigV4 expiry is checked when a request starts, so a part that starts at minute 14 may run past 15. That is fine; say it in the device guidance.
- N5: the upload id is not a capability by itself (it needs a signature). Storing it in clear in the session row is fine, and the audit digest of it is a sensible extra.
- N6: the new provider and connection type is very likely a migration (C2) and the Broker paths are C1, so the source PR is council-owned and needs the PostgreSQL venue receipt, as the design says.
- Brand: "Prof Rod" and "Rasa" appear only as show prefixes in an internal design; the per-application show constraint is the separation control. Nothing goes outside. Not a finding.

## The three asks
1. The scope as the ceiling: YES, with D1 to D4.
2. The write-only rule: YES for device-signed requests, with the Broker's own call set closed as in N1.
3. A 15-minute URL (5 to 60) with re-signing through sign_parts on the same session and device: ACCEPTABLE. The 24-hour session, the Broker's sweep and the lifecycle rule as a second line are the right shape once the Broker knows completion (D1(a)).
