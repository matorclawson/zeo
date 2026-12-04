# ZEOconnect APP-CAP-DESIGN-v2 (0fa1a0ea): council review of the M-D and M-C texts, Q-16 and the rest

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect drafting worker; section 11 is by zeoconnect-maintainer. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Read in full by me: org 558b34b2, sha256 0fa1a0eab5831b9a0db3556268a08a9d466e691baa935a18490f6bdecc19958f (332 lines), sections 3 to 11. Not re-read: sections 0-2 (carried from v1, which I reviewed in record 418).
I re-read no SQL here. The design describes M-D and M-C; it is not the migration files. The council reads those files as text when they exist, before any venue run is accepted.

Disposition: ADEQUATE AS THE DESIGN for M-D, M-B and M-C, with one REQUIRED addition (A1) and the positions below. Option A is gone. R1-R4 and Q-13 (a)-(f) are folded in and checked by mutants (e), (h), (c), (m), (n), (o) and (j).

## Q-16, the lock: L1 is what the council meant
- My condition (d) was "every check before the lock; take the ledger lock LAST, append, commit", not "never take the ledger row". L1 is exactly (d).
- 4.1 shows correctly that an append to the existing chain must take the organisation's ledger row: the head lives there, M1:276-279.
- The Architect's wording "must not hold the organisation's ledger row" (section 10) is not the council's. The Architect should confirm L1.
- L2, a second chain, is not needed.
- The reserve reads the app cap row WITHOUT a lock (3.3 step 5, 4.2). This is ACCEPTED and correct: the projection row changes only inside the append, while the ledger row is held. A reserve that holds the ledger row sees a stable cap, and the owner-then-ledger order cannot deadlock against it.
- My earlier "org cap, app cap, day" was an order of CHECKS, not of row locks. Mutant (r) and the venue race tests are the proof.

## A1 (REQUIRED): close the organisation-level 0 + 0 > 0 trap in the same M-D
- 3.3 found that the shipped organisation checks (M2:186-193) admit a zero-worst-case reservation when the organisation's daily spend cap is 0 and its daily calls cap is above 0.
- It is the same class of fault R3 closes for the application cap. M-D replaces model_reserve anyway.
- Add explicit <= 0 refusals for the organisation daily spend and calls caps (caps_missing or a new detail word), with a test and a killed mutant.
- Do not leave half the class open.

## Other questions
- Q-15 actor: the fixed form "web:<issuer>|<subject-uuid>" from the session (what G:455-495 derives). Never a name or an email. source is the fixed word owner_page. Add a per-kind check that actor matches that pattern for application_cap_set.
- Q-17 typed confirmation: the owner types the new daily spend amount exactly as shown (for example "5.00"). It is required when allowing a spend-class operation and on ANY raise. It is not required to lower or clear. The definer compares and stores nothing. Do not compare against the application name (names are not unique and can be typed by anyone who saw the page).
- Q-18: no application or connection revision exists, so bind on what does: expected cap revision, expected grant revisions, and the in-transaction checks that the application is not revoked or expired and the connection was given. That is enough. The UI text is to be amended.
- Q-6: later; out of slice 1.
- Q-10: M-D asserts emptiness (R4); nothing more is needed.
- Q-11: the operation id and slug per RD Q9 (moonshot / moonshot.chat.create).
- Q-A, third standing item: the concurrency cap stays in RECEIVER-DESIGN section 9 (agreed).
- Section 6, the UI contract: ACCEPTED as the proposal. The UI side adds: typed confirmation, reauth, the calls number, per-provider scope and warnings (6.2 last rows). Issue it as a versioned contract after the Architect confirms Q-16.

## P3
- ledger_verify rescans every entry and execution on every reserve (3.4, 3.10.6). Measure it on the venue, with a stated bound per call. Pilot volume is small; record the number.
- 5.4 writes grants before the lock, so they are visible only at commit (accepted). The venue test must show that a concurrent reserve never sees an allowed grant without its cap: atomic at commit.
- 6.1: the remaining amounts are computed in SQL as reserve does. Keep one shared expression (a SQL function), so the preview and reserve can never disagree.
