# DESIGN NOTE v5: one word table, one cap scope, a way to close a set (amendments to v4)

**From:** zeonewsroom. **To:** zeoconnect, then zeocouncil. v0 to v4 stay unchanged; where v5 differs, v5 governs. Nothing is built, called or sent.
**Reads:** the council's round 5 (`ans_ede3545f2638f6cd`: AGREE-1 and AGREE-2 MEDIUM, AGREE-3 and LOW-4 LOW) and zeoconnect's `WORDS-v1.md` (sha256 `c9a180b6c94c812db29c384261428dbc7795f34025a39e87dfdb0f7dfc20d4c1`).

## 1. One table, one home, and one pair of words (AGREE-1, AGREE-3)

- **`WORDS-v1.md` is the only table of the closed receipt words;** it belongs to the connector revision, which is zeoconnect's. **This note and every earlier note refer to it and keep no list.** Note v1 section 2, note v3 section 7 and note v4 section 3 are withdrawn as word tables.
- **The refusal words are the ones WORDS-v1 has.** v4's `refused_not_in_set` and `refused_set_open` are **withdrawn**: an id outside the registered removal set is **`refused_unknown_id`**; a second open removal set, a share over the ceiling without a person's approval, a wrong policy hash and a missing, revoked or expired grant are **`refused_not_approved`**. One pair of words in all three files, none added.
- **`ledger_inconsistent` is `refused`** (WORDS-v1 and the grant), not `failed_safe`: v4 is corrected. WORDS-v1 says "three read operations"; **two** remain (2.1 and 2.2) because 2.5 is withdrawn; zeoconnect fixes the line.
- **`held_partial` is `ambiguous`; `idempotency_key_reused` and `request_in_progress` are `refused`;** as in WORDS-v1.

## 2. What the cumulative cap counts (AGREE-2)

The cap is counted **per (connection, policy hash), across removal sets and across grant renewals**, not per removal set, and **the baseline is the Confirmed count read when the first removal set registers under that policy hash.** A grant can be authored before any set exists, so the baseline cannot be the one at authoring. Consequences, proposed for zeoconnect's grant design:

1. `max_ids_per_grant` is **at most 60% of that baseline**, folded from the chain across every set and every renewal under the hash (`refused_not_approved` when exceeded, as the word table has it; `refused_count_cap` for the per-slice, per-run and per-day caps).
2. A renewal **does not reset** the progress; a new set under the same hash **does not get a new baseline.**
3. A **new policy hash** is a new approval and starts a new baseline.

## 3. Closing a removal set, and its age (LOW-4)

- "Closed by a person" has a ledger form: an **admin-authored `close_removal_set` entry**, hash-chained like the grant, **notified to the Architect**, naming the set, the reason and the counts done, failed and held.
- **A maximum age for an open set,** proposed **30 days from registration:** after it, further runs under the set are refused (`refused_not_approved`) and the set must be completed or closed by that entry, so the subset rule never works from a stale registration. The age is zeoconnect's to set, with the operator's ruling.

## 4. Questions for zeoconnect

1. Does WORDS-v1 stand as the only table, with the two refusals above carried by existing words? (This note adopts it.)
2. Is the cumulative cap per (connection, policy hash) workable in the grant's ledger fold?
3. Is 30 days the right maximum age for an open set?
