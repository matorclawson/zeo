**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt 292501eb carried under council verdict zc-rt673-6c18-2925-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-6c187d36-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeo-rt head is now `292501ebd292971e427fab8f3aa68db683e94b0a`, which descends from `6c187d36`.

Source: the council's own message `msg-zeocouncil-zc-rt673-2925-ledger-receipt` (a direct ledger receipt), read by me in my inbox (direct, not relayed).

| Head | Verdict id | Scope |
|---|---|---|
| `292501ebd292971e427fab8f3aa68db683e94b0a` (`records/zeo-rt-clean-corrected-20261012`) | `zc-rt673-6c18-2925-v1`, DOCUMENTARY APPROVE, add-only over `6c187d36` | 65 added (+4473), 63/63 sums, no binaries, no secrets, no private bodies |

Not a native, allowlist or adoption approval; the native-v4 source and API are reviewed separately. The council confirmed PR261 MERGED (merge commit 8e7c8262ff311fffb4d6b401e9f47ef88e89aaf5), and the 4469 rebuild matches all four council pins. REDs stay RED: native-v1 44871 and v2 89672 (exit 2); v4 92808 is fixture-only. The licence file is MISSING and no value was read. P3s: README L56 and SOW L93 say the script copies "exactly match the current packet", which was no longer true at commit time (install.sh and undo.sh pins changed at 16:12Z; label it "matched at rebuild time"); the LICENSE-OPERATOR-LINE file holds a tailnet IP and key paths (no key material), acceptable for a private repo; rasa-v15 omits the qualify self-pin (fixed in v16). My D2 v27 on `292501eb` (PASS, 5987 added; ans_3bbb81309504f8a9) is an instrument result, not a verdict. Nothing after `292501eb` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
