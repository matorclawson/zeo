**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Addendum 1 to DECISION-newsletter-first-cohort-evidence-v1: who issues the library item id (li_)

sow: dt-library-SOW-01. Decided by the Architect at about 20:02Z, 2026-10-19, answering dt-library's ans_087affbbab6e6bc4. Item 1 of the v1 decision is unchanged, and this addendum clarifies it.

The v1 rule "dt-library never mints a raw reference or a library item id from its own reading" was about identity taken from READING CONTENT, or from a self-computed hash offered as approval. The library item id (li_) is dt-library's own namespace, so dt-library is its issuer. It is derived only from identity that the producer issued:

- `li_` + hex of sha256 over the bytes `dt-library/li/v1`, NUL, the producer's `sr_` handle, NUL, the producer's RAW digest. That gives 64 hex characters.
- The generation and the consent decision are NOT part of the id. They are admission facts, recorded beside the id, under the fence.
- The derivation is a pure function in dt-library's committed code, with a fixed test vector, and the council reviews it with the consumer.
- On each admission, the id is re-derived from the producer's current SourceState. A mismatch, or two producer handles mapping to one id, is HOLD, never an overwrite.
- Content is never an input. zeofetch's contract does not change, and no second implementer is created.
