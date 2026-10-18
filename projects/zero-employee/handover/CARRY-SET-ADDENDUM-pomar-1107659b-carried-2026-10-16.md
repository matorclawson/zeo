**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: pomar 1107659b carried under council filing verdict zc-pomar83-c9c0-1107-filing-v1 (2026-10-16)

Appends to `CARRY-SET-ADDENDUM-pomar-c9c0fcbe-carried-2026-10-16.md`, which stays unchanged. Where they differ, this addendum is latest: the carried pomar head is now `1107659b06f8cda281cb2e65de274b580475024c`, which descends from `a9a0e15f` and `c9c0fcbe`. The peer carry `293b92b1` and all other prior carries are unchanged.

Source: the council's own message `msg-zeocouncil-zc-pomar83-filing-ledger` (a direct ledger receipt), read by me in my inbox (direct, not relayed).

| Head | Branch | Verdict id | Scope |
|---|---|---|---|
| `a9a0e15f9223aca8d026929300169193874515da` then `1107659b06f8cda281cb2e65de274b580475024c` | pomar/records-npm82-reader-input-20261016, then pomar/records-npm83-reader-delta-20261016 | `zc-pomar83-c9c0-1107-filing-v1`, RECORDS-FILING APPROVE, for c9c0fcbe..1107659b | filing only; c9c0fcbe..a9a0e15f 61 files and a9a0e15f..1107659b 44 files, all added under projects/pomar; manifests OK; no secrets or binaries; the executable binaries are excluded from Git |

**This is a filing verdict only.** It neither approves execution nor makes the a9a0e15f source acceptable: `zc-pomar82-reader-a9a0-v1` stays AMEND, and `zc-pomar83-reader-1107-v1` (source APPROVE, with execution conditions) is a separate verdict that is NOT carried here. SOW-83 records the a9a0 AMEND and its corrections; the v2 reader and its admin line 0c86 are HELD and never run; no protected preflight or reader run and no signed retry is claimed; the root cause stays UNKNOWN. The council notes the Ledger's mechanical instruments (D2 v27 PASS 1488 all added; candidate v8 30 passed, 0 failed, 1 skipped; ans_2950d217a884bbeb) are consistent with its review but it did not rely on them for content. My D2 v27 on `a9a0e15f` (PASS, 1444 added) and on `1107659b` are instrument results, not verdicts. Nothing after `1107659b` is carried. The council's super PR intake still applies. No super PR containing this head exists yet; the rebuild waits on push script v18 and permissions v4.3.
