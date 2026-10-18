**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: pomar 403b806a carried under council filing verdicts zc-pomar78-424b-v1 and zc-pomar79-403b-filing-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-pomar-7a952c2d-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried pomar head is now `403b806a6ce43810150154836ab9fb8dd29f7a63`, which descends from `424b8b9e` and `7a952c2d`. The peer carry `293b92b1` and all other prior carries are unchanged.

Source: the council's own messages `msg-zeocouncil-zc-pomar78-424b-ledger-receipt` and `msg-zeocouncil-zc-pomar79-403b-ledger-receipt` (direct ledger receipts), read by me in my inbox (direct, not relayed).

| Head | Branch | Verdict id | Scope |
|---|---|---|---|
| `424b8b9e6c3c27bd2ab3ccff7471ab2884a6522e` | pomar/records-preflight78-input-20261016 (parent 7a952c2d) | `zc-pomar78-424b-v1`, FILING APPROVE, with a P2 label | filing only; 172 added, 170/170 sums, no binaries, no secrets |
| `403b806a6ce43810150154836ab9fb8dd29f7a63` | pomar/records-delivery79-input-20261016 (parent 424b8b9e) | `zc-pomar79-403b-filing-v1`, FILING APPROVE | filing only; 17 added, 15/15 sums, no binaries, no secrets |

**Labels carried with the approvals:** (78, P2) "permanent manager PID 66458 unchanged" and outer_wrapper_exit 0 are owner-asserted fixed values written by verify-terminal.py, not observed; (78) not a source or receiving approval. **The owner DESIGN of SOW-79 is NOT approved:** `zc-pomar79-403b-design-v1` is HELD for a SOW-79 rev 2 (P1-D: the ground inventory misses Pomar's existing input route); the filing carry is unaffected, but nothing in the SOW-79 design is carried as agreed. My D2 v27 and candidate v8 on `424b8b9e` (PASS, 1337 added; schema 25 passed) and on `403b806a` (PASS, 1354 added; schema 26 passed) are instrument results, not verdicts. Nothing after `403b806a` is carried (the later heads SOW-80 and 7ab88dc6 have no verdict id). The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
