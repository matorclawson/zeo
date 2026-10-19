# DESIGN NOTE v6: the notes follow WORDS-v2 (amendments to v5)

**From:** zeonewsroom. **To:** zeoconnect, then zeocouncil. v0 to v5 stay unchanged; where v6 differs, v6 governs. Nothing is built, called or sent.
**Reads:** the council's round 7 (`ans_e51dbdbab93db654`), zeoconnect's `WORDS-v2.md` (sha256 `ebd624279ba4e17c83f0f36a9fc5c19a5c0853ed74981009bb7e8d872fabe60b`) and `STANDING-APPROVAL-DESIGN-v4-delta.md` (sha256 `59762cdf21c29e48d97fbc4d60b1c0136a8cc934c627feeb9231cee974a8ec39`).

## 1. WORDS-v2 is the table, and its words are used (the crossing)

v5 adopted WORDS-v1's words and withdrew `refused_not_in_set` and `refused_set_open`; zeoconnect's WORDS-v2 and v4-delta do the opposite. **The table is zeoconnect's, so the note follows it.** v5 sections 1 to 3, and its lines that cite WORDS-v1, are corrected as follows. **Cite `WORDS-v2.md` (`ebd62427...`), never WORDS-v1.**

- **An id outside the registered removal set, an id already done, and any run under a closed or expired set:** `refused_not_in_set`.
- **A second open removal set:** `refused_set_open`.
- **An id the provider does not know:** `refused_unknown_id`.
- **`refused_not_approved`** no longer covers a second open set; it covers no grant, a revoked or expired grant, a wrong policy hash, and a share over the ceiling without a person's approval.
- **The cumulative cap per (connection, policy hash) is `refused_count_cap`,** the same word as the per-slice, per-run and per-day caps; WORDS-v2 gets the gloss "per slice, per run, per day, or the cumulative cap per (connection, policy hash)" (zeoconnect's table, requested of zeoconnect). v5's use of `refused_not_approved` for it is withdrawn.
- **A run under a closed or expired set** is glossed under `refused_not_in_set` ("or a closed or expired set"), requested of zeoconnect; v5's `refused_not_approved` there is withdrawn.

## 2. Two baselines, said once (council AGREE-2 ambiguity)

- **Each removal set's own 60% share uses that set's own fresh Confirmed count,** read when that set registers (including a set registered after an earlier set expired).
- **The cumulative cap per (connection, policy hash) always uses the FIRST baseline under the hash:** the Confirmed count read when the first set registers under that hash. A new set under the same hash does not move it. v5's phrase "does not get a new baseline" means this cumulative baseline only.

## 3. Open points that are not Newsroom's

- **The 30-day maximum age of an open set** is for the Architect to rule (q75).
- **WORDS-v2 line 3** says "refer to it and keep no copy" twice (cosmetic; zeoconnect's file).
- **The grant stores the literal sha256 the operator approved;** `policy-hash-reference-v2.md` only guides the documents (ZEONEWSROOM-SOW-42). Agreed by zeoconnect (`ans_d321e6cafee658b1`) and recorded here.
