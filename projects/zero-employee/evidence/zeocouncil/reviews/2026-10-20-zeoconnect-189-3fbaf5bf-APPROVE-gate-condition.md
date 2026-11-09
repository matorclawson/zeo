Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56

zeoconnect #189 at 3fbaf5bfb5299b4fd70d9686a04543a4fb81a171: APPROVE with ONE pre_merge condition, a head-bound gate log (06:39Z). Live head OPEN, not draft; lane-precheck PASS; base 7a3b5e2c; 3 files, read in full.
- This is the root-cause fix of the AMBIGUOUS drafts (the Architect's finding). DraftEmail gains reply_to: EmailAddress | None, and to_api emits it ONLY as from.customReplyTo. from.replyTo stays from_email, and customReplyTo is absent when reply_to is not given. These are exactly zeocore's later EmailDraft semantics (54b29e8d).
- EmailAddress exists in the pinned zeocore 0.12.0 models (models.py:16 at 9366c7b2, which Council read for #181), so the import is valid under the pin.
- The new test asserts both cases.
- C-4 (from #181) still stands for the pin bump: when zeoconnect takes zeocore with the native reply_to, delete the DraftEmail and DraftContent overrides in favour of zeocore's EmailDraft.
CONDITION: verify-reply-to-3fbaf5bf.log shows 2784 passed, but its CONTENT names no head, no clean tree and no exit status (only the filename does). Re-run through the head-and-clean-tree wrapper. Static review; no python run by Council.
