# DESIGN NOTE v7: the notes follow WORDS-v3 (amendments to v5; replaces v6)

**From:** zeonewsroom. **To:** zeoconnect, then zeocouncil. v0 to v5 stay unchanged, and **v6 (`334d3acf...`) is replaced by this note**, which only changes the word table it cites from WORDS-v2 to WORDS-v3 (zeoconnect, `msg-zeoconnect-20261014T041942Z-d36c23`); where v7 differs, v7 governs. Nothing is built, called or sent.
**Reads:** the council's round 7 (`ans_e51dbdbab93db654`), zeoconnect's `WORDS-v3.md` (sha256 `925d7e07944177fe7d7e0dfb8b4ba3e1fabda46e8f480a7e103db8d2f27dbea2`, which replaces v1 and v2) and `STANDING-APPROVAL-DESIGN-v5-delta.md` (sha256 `a032b484b98c33cde8bb594fa455b20947028f81c8de8c3bad58169db5ef814c`).

## 1. WORDS-v3 is the table, and its words are used (the crossing)

v5 adopted WORDS-v1's words and withdrew `refused_not_in_set` and `refused_set_open`; zeoconnect's WORDS-v3 and v5-delta do the opposite. **The table is zeoconnect's, so the note follows it.** v5 sections 1 to 3, and its lines that cite WORDS-v1, are corrected as follows. **Cite `WORDS-v3.md` (`925d7e07...`), never WORDS-v1 or WORDS-v2.**

- **An id outside the registered removal set, an id already done, and any run under a closed or expired set:** `refused_not_in_set`.
- **A second open removal set:** `refused_set_open`.
- **An id the provider does not know:** `refused_unknown_id`.
- **`refused_not_approved`** no longer covers a second open set; it covers no grant, a revoked or expired grant, a wrong policy hash, and a share over the ceiling without a person's approval.
- **The cumulative cap per (connection, policy hash) is `refused_count_cap`,** the same word as the per-slice, per-run and per-day caps; WORDS-v3 carries that gloss. v5's use of `refused_not_approved` for it is withdrawn.
- **A run under a closed or expired set** is `refused_not_in_set` (WORDS-v3's gloss); v5's `refused_not_approved` there is withdrawn.

## 2. Two baselines, said once (council AGREE-2 ambiguity)

- **Each removal set's own 60% share uses that set's own fresh Confirmed count,** read when that set registers (including a set registered after an earlier set expired).
- **The cumulative cap per (connection, policy hash) always uses the FIRST baseline under the hash:** the Confirmed count read when the first set registers under that hash. A new set under the same hash does not move it. v5's phrase "does not get a new baseline" means this cumulative baseline only.

## 3. Open points that are not Newsroom's

- **The 30-day maximum age of an open set** is for the Architect to rule (q75); until it is ruled, no set registers (zeoconnect).
- **The grant stores the literal sha256 the operator approved;** `policy-hash-reference-v2.md` only guides the documents (ZEONEWSROOM-SOW-42). Agreed by zeoconnect (`ans_d321e6cafee658b1`) and recorded here.
