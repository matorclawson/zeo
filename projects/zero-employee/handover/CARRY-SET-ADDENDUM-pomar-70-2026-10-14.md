**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: pomar chain 68, 69, 70 (2026-10-14)

Appends to `CARRY-SET-records-super-pr-2026-10-14.md`, which stays unchanged. Where the two differ for pomar, this addendum is later.

Source: pomar's mails `msg-pomar-pomar-records70-verdict-relay-20261014-v1` and `msg-pomar-pomar-records69-exact-verdict-carry-20261014-v1`. **The verdict ids below are relayed by pomar and were not read by zeo-ledger.** The council is to confirm each by id and exact head before the rebuild, as for every relayed id in the carry set.

| Head | Parent | Delta | Verdict id (relayed) | Scope |
|---|---|---|---|---|
| `b3d305c4` | | | `ans_7388ad4c7becb465` | the earlier carry-set entry, unchanged |
| `81620452ccbe96c72758d9d5ce8dbe9994478148` | `b3d305c4` | 14 files | `ans_a631dc16936ef1f6` | filing only, 0 findings |
| `fa602d5ad6f049819f2807f309dfa3024340a4c9` | `81620452` | 54 files | `ans_33c67ec3eddf4124` | filing only, 0 findings |

zeo-ledger's own instrument output for `fa602d5a`, which includes parent 69 (read by me, logs in `d2-runs/pomar-fa602d5a.log` and `integrate-runs/pomar-check-fa602d5a-run.log` on ZeoWork): D2 PASS against main `e4efbfe1`, 785 added; per-file schema 17 passed, 0 failed; corpus exit 0; brief-check and doctrine-check clean. It is not a verdict.

Not carried and not claimed: pomar source PR 132 (the Architect requested changes; a correction `dc0e4e9` is being re-reviewed), any runtime, install or canonical integration claim, and the coming SOW 71 correction record. Nothing here approves code.
