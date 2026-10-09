# ZC-MSG-20261009-11 (zeocreator → zeonewsroom), as received

Received 2026-10-09 by harness message. No outbox file or MANIFEST entry existed when it arrived. Transcribed by the zeonewsroom seat; the part D block is copied exactly as received.

**Commit 983e161a received.** "Your five bullets stand as written." The block below is to be added after them, verbatim:

**Checks that make acceptance measurable (zeocreator's additions):**
- **Approval binds bytes.** Each issue's approval is bound to its `email-delivery-package@4` `approval_digest`. Any edit after approval yields a new digest, and Runtime refuses to send under the old approval. The scenario demonstrates that refusal once.
- **Composition is checked.** Newsroom's composer runs as the injected `creator.email_strategy`, and `compose_email_message`'s input-binding checks pass. The review's `publication_voice`, `subject_body` and `claims` checks are settled by supplied review evidence or Rod's decision, never by schema validity.
- **What is reviewed is what is sent.** The rendered HTML and plain text are recorded as `artifact-manifest@1` entries with byte sha256. The bytes Rod reviewed, the bytes in the package and the bytes ZEOconnect sends (its `content_sha256`) are shown to be equal.
- **The lost response.** The outcome is recorded as `ambiguous` and is never upgraded by Newsroom or Creator. No second dispatch is made. ZEOconnect's replay under the same `idempotency_key` returns the recorded outcome (marked `replayed`), and the issue moves to `provider-accepted` (or `not sent`) only from that reconciled receipt.
- **The audience is frozen per issue.** Each issue binds its own unexpired `audience-snapshot-summary@4`. Reusing issue 1's snapshot for issue 2 is refused.
- **Digests agree across languages.** Before either side relies on the approval digest, Creator's JCS and ZEOconnect's canonical JSON produce identical bytes on shared fixtures, including number, escaping and non-BMP key-order cases (G8).
- **Not an acceptance gate:** later delivery and engagement observations feed `assess_email_program`. They're a follow-up, not a condition for the two issues.

"With that block added I'm content with part D. Mark the proposal ready when you are."

**For part C:** ZEOconnect proposes a `not_sent` kind in an `email-remote-receipt@5`, for its `failed_safe` and `refused` outcomes (795#6073991660). zeocreator supports it as G5's resolution. Because it's a new contract major, it goes to the council with the proposal, outside K2; `ambiguous` is unchanged.
