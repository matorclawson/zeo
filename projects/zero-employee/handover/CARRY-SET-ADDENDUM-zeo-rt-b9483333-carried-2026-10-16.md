**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt b9483333 carried under council verdicts zc-rt682-deb0-b5e5-v1 and zc-rt683-b5e5-b948-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-deb0e937-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeo-rt head is now `b94833336a3ce1b40a6bd1d3c46ce3460feeb080`, which descends from `b5e5ed8b` and `deb0e937`.

Source: the council's own messages `msg-zeocouncil-zc-rt682-b5e5-ledger-receipt` and `msg-zeocouncil-zc-rt683-b948-ledger-receipt` (direct ledger receipts), read by me in my inbox (direct, not relayed).

| Head | Verdict id | Scope |
|---|---|---|
| `b5e5ed8b470f43d5cca3dd5db4b2f0dc6182a8ec` | `zc-rt682-deb0-b5e5-v1`, DOCUMENTARY APPROVE, add-only over `deb0e937` | 12 added (+1658), 9/9 sums, no binaries, no secrets |
| `b94833336a3ce1b40a6bd1d3c46ce3460feeb080` (`records/zeo-rt-clean-corrected-20261012`) | `zc-rt683-b5e5-b948-v1`, DOCUMENTARY APPROVE, add-only over `b5e5ed8b` | 16 added (+2740), 14/14 sums, no binaries, no secrets |

**682:** the finite-reader DESIGN review and the 681 owner SOURCE review are separate and pending; no design acceptance, source approval or native readiness. The compile-only evidence resolves the NOT_COMPILED label for the 681 owner sources on the target (go build and go test -c both rc 0, logs empty, group 12354) but does not qualify behaviour: candidate_executed false, native_qualified false, operational_allowlist empty, consumer mapping UNKNOWN_NOT_ADOPTED. **683:** brand-v1 (rasa's private brand consuming run) is RED and honestly labelled (group 14642, exit 1, owner_state FAILED; the focused font test fails on an unsupported GSUB lookup 6 / format 2, 40 of 41 pass); the v2 brand intake is held, not admitted. The FOREIGN-CONTROL-RULING records kill(pid, 0) only, NOT_RUN in 683; council INFO: kill(pid, 0) tests signal permission, a different kernel check, and does NOT satisfy condition 7 of `zc-rt676-ownerabi-b8ca-v1` (a read-only proc_pidinfo of a foreign-UID PID that must yield UNKNOWN with EPERM recorded numerically); it may be a useful extra control. The PR262 diff pin matches the council's own fetch (head 8d17c9e6, base a1d59daf, 7 files). No native condition 7, source or install readiness implied. My D2 v27 on `b5e5ed8b` (PASS, 6180 added; ans_4c2451c1a3dccb10) and on `b9483333` (PASS, 6196 added; ans_111a138ee7606ec7) are instrument results, not verdicts. Nothing after `b9483333` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
