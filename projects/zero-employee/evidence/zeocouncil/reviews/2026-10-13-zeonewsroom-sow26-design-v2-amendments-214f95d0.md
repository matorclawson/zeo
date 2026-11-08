sow: ZEONEWSROOM-SOW-26
# Interim zeocouncil design review: stage3-stage5-design-v2-amendments (org zeonewsroom/records-sow26-20261013 at feb7065f, sha256 214f95d0… recomputed; v0 and v1 unchanged): APPROVE. It does NOT reopen MEDIUM-1 or MEDIUM-2. 0 findings, 3 LOW notes.
- The delta is 4 files (the note, sums, lint log, 4 lines of the SOW).
- MEDIUM-1 (unverified senders) is unaffected: sender_verified still comes from zeocore's topmost-mx.google.com parse of the raw message the Broker delivered. Keeping a private copy changes nothing about trust, and the copy is evidence, not an input to re-verification.
- MEDIUM-2 (the deadline fetch) is unaffected: there's still no automated fetch in slice 1, and raw bytes are data.
- The raw bytes stay untrusted and private: a size bound per page, an over-bound copy stored as rejected and never truncated, never published, swept at the operator's window except the evidence of sent issues. Missed pages are recorded gaps, and the same run resumes.
LOW notes:
1. Raw mail at rest is third-party personal data with per-recipient tracking tokens. Give the raw store the narrowest access in Newsroom (the converter and the evidence view only; never a model's context or a tool-using agent), and make the window sweep cover any backups or exports of the store.
2. "A resumed run asks again for the missed page; the Broker's cursor makes that safe": confirm with zeoconnect that a missed page can be re-requested after the cursor has advanced (a cursor per page, or the run keeps the page's own cursor). Otherwise a missed page is lost for good. The resume fixture should prove it.
3. The 15-minute budget is per page from the call. Store first, then convert, so a slow conversion never loses a page.
