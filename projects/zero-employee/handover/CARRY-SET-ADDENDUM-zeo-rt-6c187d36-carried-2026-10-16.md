**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt 6c187d36 carried under council verdict zc-rt672-b925-6c18-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-b9255077-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeo-rt head is now `6c187d360867dc41a0864f61b5296649463aae6f`, which descends from `b9255077`.

Source: the council's own message `msg-zeocouncil-zc-rt672-6c18-ledger-receipt` (a direct ledger receipt), read by me in my inbox (direct, not relayed).

| Head | Verdict id | Scope |
|---|---|---|
| `6c187d360867dc41a0864f61b5296649463aae6f` (`records/zeo-rt-clean-corrected-20261012`) | `zc-rt672-b925-6c18-v1`, DOCUMENTARY APPROVE, add-only over `b9255077` | 18 added (+840), 15/15 sums, no binaries, no secrets, no private bodies |

The same message carries `zc-rt672-pomar-v5-v1`, a SHAPE verdict on DRAFT-pomar-seat-delivery-contract-v5-20261016.md: SHAPE AGREED as input to the next owner source SOW; not a pilot, waker or live approval. It is a draft inside the carried head; no other carry follows from it.

Not a source approval or adoption. The 44ab full gate (55339) reads DONE exit 0 with qualification_state "FULL_GATE_PASS_UNSIGNED", not a signed publication receipt; the verify.log itself is not in the commit. Seven mutants were assertion-killed by a one-off wrapper, not an in-repo mutation gate. REDs stay RED: guards-v2 33315, 90401 unknown_native_outcome, render14 10126. The council's P3s: the 55339 head binding rests on prepare.py's rev-parse and the bundle pin, since the "head:" log line is a hard-coded echo; self-pin future gates; the rasa-v14 wrapper-pins omit qualify-render-v5.py; PR261 was created 48 s before 55339 ended and marked ready after this commit, so PUBLICATION's "draft": true is a checkpoint, not live state. The council's PR verdict for 261 (zc-ze261-44ab-pr-v1) is separate and is not carried here. My D2 v27 on `6c187d36` (PASS, 5922 added; ans_d32625c6e9a5b5a5) is an instrument result, not a verdict. Nothing after `6c187d36` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
