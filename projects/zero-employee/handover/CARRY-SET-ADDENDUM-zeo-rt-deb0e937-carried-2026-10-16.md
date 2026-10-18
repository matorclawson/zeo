**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt deb0e937 carried under council verdict zc-rt681-8d9c-deb0-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-8d9c7de6-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeo-rt head is now `deb0e937405180b8812266b01147f36b6eaeffef`, which descends from `8d9c7de6`.

Source: the council's own message `msg-zeocouncil-zc-rt681-deb0-ledger-receipt` (a direct ledger receipt), read by me in my inbox (direct, not relayed).

| Head | Verdict id | Scope |
|---|---|---|
| `deb0e937405180b8812266b01147f36b6eaeffef` (`records/zeo-rt-clean-corrected-20261012`) | `zc-rt681-8d9c-deb0-v1`, DOCUMENTARY APPROVE, add-only over `8d9c7de6` | one commit, 55 added (+5728), 53/53 sums, no binaries, no secrets, no private bodies |

No native readiness and no owner-source approval is implied; the owner-proposal SOURCE review for this head is separate and pending. All 13 pure-v5 proposed files are byte-identical to rasa-bench v5 at org-rasahq 9ac8dfc8, and all 8 mutation logs are ASSERTION kills with no panic, timeout, signal or build failure (group 10157, exit 0), consistent with the council's correction `zc-ax-nqc-kills-corr-v1`. The owner proposal v2 is labelled honestly: only observer.go and the new native_result_darwin.go change, gofmt only, NOT_COMPILED and NOT_NATIVE_RUN, with no adapter, absence candidate, allowlist or finite per-call bound. PR readback: zero-employee #260 MERGED at a1d59daf (head 40cf8438), with the earlier Runtime SOURCE approval applying only to 01c19181. The schedule-view addition is QUEUED_ON_PREREQUISITES (the ProfRod release AND batch 1). SOW-681 is CLOSEOUT/RECON. My D2 v27 on `deb0e937` (PASS, 6168 added; ans_6238c9ac3289a8f1) is an instrument result, not a verdict. Nothing after `deb0e937` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
