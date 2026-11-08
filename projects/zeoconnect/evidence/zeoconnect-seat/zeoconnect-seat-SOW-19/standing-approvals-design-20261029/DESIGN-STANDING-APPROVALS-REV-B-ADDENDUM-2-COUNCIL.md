**Created:** 2026-10-29 · **Status:** binding notes on DESIGN-STANDING-APPROVALS-v1-REV-B.md and the public-posts addendum; NOT BUILT

sow: zeoconnect-seat-SOW-19. From the council's reads ans_b55d4c5fa84673c0 (rev b ACCEPTED) and ans_19dfd591b51a1670 (public-posts addendum acceptable only with PP1-PP3).

1. **Ledger binds to the provider video id.** At the first successful live match of a session to its video, the ledger row stores the provider video id; later calls bind to the id, not to title and size.
2. **PP1.** Public-post standing approvals switch on only once the v2 sender is live with fail-closed release. Until then public channels are per-call; the code path for a public hold is not enabled by default.
3. **PP2.** A standing public post has a hold of at least 5 minutes, default 10, at most 60. No 0-minute hold.
4. **PP3.** Media are pinned at hold time. A media item given by URL (for example a presigned staging link) is fetched, or its bytes taken into custody, when the hold starts; what is dispatched is exactly the bytes whose digests were logged and noticed, digests re-checked at dispatch, refusal on any difference.
5. At confirm time (the repeat call after the hold) the approval is re-read: revocation and end are honoured. The caller's wait must exceed the hold.
6. An unsigned attestation of the upstream human pass is acceptable in v1 only with PP1-PP3, the activity page and owner-chosen applications; a signed release record per channel is the better next contract step, not a blocker.
7. **YouTube connect command** (council, on the loopback redirect): PKCE is used (S256 challenge at the authorisation address; the verifier is sealed in custody at start, read only to exchange the code, and deleted after). The command tells the operator to paste the address only into its prompt, never into a chat, message or ticket.
