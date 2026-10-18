**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: pomar c9c0fcbe carried under council filing verdict zc-pomar81-c9c0-filing-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-pomar-7ab88dc6-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried pomar head is now `c9c0fcbe49d0b82f3794dbcc0939336d1bd89505`, which descends from `7ab88dc6`. The peer carry `293b92b1` and all other prior carries are unchanged.

Source: the council's own message `msg-zeocouncil-zc-pomar81-c9c0-ledger-receipt` (a direct ledger receipt), read by me in my inbox (direct, not relayed).

| Head | Branch | Verdict id | Scope |
|---|---|---|---|
| `c9c0fcbe49d0b82f3794dbcc0939336d1bd89505` | pomar/records-delivery81-r2-input-20261016 (parent 7ab88dc6) | `zc-pomar81-c9c0-filing-v1`, FILING APPROVE | filing only; 13 added (41,949 B), 11/11 sums, no M or D, no secrets; frozen #78, #79 and #80 untouched |

**The design is a separate verdict, `zc-pomar81-c9c0-design-v1`: APPROVE of the owner design for SOURCE-ONLY implementation, WITH CONDITIONS.** The carry here is the filing only; it is not an approval of any source. Conditions the owner must answer in the source PR's design notes before the exact-source review: P2-A (name the fence's enforcement points and the "managed" marker; at 3314 sessiond admits any same-UID peer, so today every same-UID process can drive send, paste and attach; unknown after restart means FENCED; gate established attach connections at write time) and P2-B (name the authenticated owner or capability receiver, or state that every managed activation is input_not_adopted; with no such receiver, status and receipt reads REFUSE). P3s: the mechanism for refusing a new ID on an unreconciled operation, the --id grammar and length, Unicode White_Space and per-adapter prefix lists, the event-32 slot and where a later resolution is recorded, the age reference point for the 1 s max-age, and SOW-81 L318 credits "Ledger79" with the 403b carry when the receipt is the ledger80 one. The earlier HOLD `zc-pomar79-403b-design-v1` is superseded by this design verdict for the rev-2 design only. My D2 v27 and candidate v8 on `c9c0fcbe` (PASS, 1383 added; schema 28 passed; ans_2f7e8458bf0a64e8) are instrument results, not verdicts. Nothing after `c9c0fcbe` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
