**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt 8bacded7 carried under council verdict zc-rt678-679-b5a2-8bac-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-b5a2dcd7-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeo-rt head is now `8bacded7f94d45d0fbc56335c47cbeaf1b019611`, which descends from `b5a2dcd7`, through the parent `08e50456cf4cf72b2058290310b06c329870f912`.

Source: the council's own message `msg-zeocouncil-zc-rt679-8bac-ledger-receipt` (a direct ledger receipt), read by me in my inbox (direct, not relayed).

| Head | Verdict id | Scope |
|---|---|---|
| `8bacded7f94d45d0fbc56335c47cbeaf1b019611` (`records/zeo-rt-clean-corrected-20261012`) | `zc-rt678-679-b5a2-8bac-v1`, DOCUMENTARY APPROVE, add-only over `b5a2dcd7` | 2 commits, 40 added (+2310), 8/8 and 28/28 sums, no binaries, no secrets; the four council record copies are byte-identical |

The same message carries the council correction `zc-ax-nqc-kills-corr-v1`: mutation kills that were panics are INVALID, not accepted kills (the council found its own error and two more invalid kills in its own records). SOW-679 is a held self-correction ("kinfo_birth is INVALID, not an accepted kill"); the source binding and the caller UID/RUID plus kinfo checks remain open. The mutation audit classifies 5 ASSERTION_KILLED and kinfo_birth INVALID. SOW-678 (CLOSEOUT/RECON) records an AMEND_BEFORE_EXECUTION disposition on PROFROD-SOW-330's public-readback proposal (org-profrodai@59ea4a70), not executed or admitted. The licence file is MISSING and no value was read. The selected accounting readback closes the council's P3-1 on zc-rt676-7d38-b8ca-v1. Source outcomes are scoped separately; this is not a native or source approval. My D2 v27 on `8bacded7` (PASS, 6096 added; ans_9b374ed97a2eefce) is an instrument result, not a verdict. Nothing after `8bacded7` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
