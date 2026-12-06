# Correcting a proposed understanding

Created 2026-09-09. A correction is an Operator instruction attached to the exact original meeting, interpretation and action; it is not a replacement transcript or confirmation.

`meeting.decide` accepts `CORRECTION_REQUESTED` and a nonempty `correction` of at most 4,000 UTF-8 bytes. Ordinary confirmation/refusal cannot carry correction text. Existing scope, source digest, current Operator binding, durable operation identity and by-action conflict checks apply. Repeating the same operation replays its result; changing its text conflicts. The original candidate cannot commission work or later become confirmed in place.

The native understanding surface offers Correct, preserves the source, and shows the recorded instruction after refresh or reopening. It explicitly waits for a revised understanding. A runtime producer must admit a new interpretation and action for review; the human must confirm that new action before it can be released. The app does not fabricate a completed revision or silently rewrite the source.

Coverage includes real socket transfer and readback, source mismatch, conflicting replay, store reopen, current binding refusal, blocked work release and document proposal, invalid correction text, both review scenarios and protocol shape checks. These are engineering checks, not graphical acceptance.
