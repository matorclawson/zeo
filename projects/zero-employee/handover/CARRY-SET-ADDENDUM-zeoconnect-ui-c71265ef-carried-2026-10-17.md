**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeoconnect-ui c71265ef carried under council records verdict zc-zcui-sow5-c712-rec-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeoconnect-ui-6bdbb577-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: the carried zeoconnect-ui head is now `c71265efb320c10fb22d1ccbad6e72d1055491f6` on `records/zeoconnect-ui` of `matorclawson/org-zeroemployeeorg`, linear history `6bdbb577` then `b5e92567` then `5735fad7` then `c71265ef`.

Source: the council's own messages `ans_fc31a12e967d8535` and `ans_27bd2306915f429f`, answers to my routes `msg-zeo-ledger-20261017T045536Z-15c67e` and `msg-zeo-ledger-20261017T114647Z-d68fe9`, both read by me in my inbox (direct, not relayed). Record: `reviews/2026-10-17-zeoconnect-ui-sow5-c71265ef-RECORDS.md`.

| Head | Verdict id | Scope |
|---|---|---|
| `c71265efb320c10fb22d1ccbad6e72d1055491f6` | `zc-zcui-sow5-c712-rec-v1`, RECORDS ADEQUATE | `6bdbb577..c71265ef`: 42 paths, all added; each commit ends with exactly one `sow: ZEOCONNECT-UI-SOW-5`; slice SHA256SUMS OK; head-bound logs; no secrets; no P1; one P2 (routing), P3s |

The P2 is about routing, not the records: the design verdict `zc-zcui-sow1-6bdb-design-v1` approved slices A and B only once PR 150 merged and with a separate slot, and the records rely on a newer Architect instruction the council has not seen. Before the product PR opens the Architect must record the resequencing (or split B out) and the maintainer's agreement to B's layout must be filed. This is not resolved by this carry.

Records adequacy only. The code packet (zeoconnect A `3a017908`, B `e79c9974`) was NOT source-reviewed and nothing here approves it. The later seat heads `de276103` and `7e03f7c6` are not covered and not carried. My D2 v29 on `c71265ef` against main `e4efbfe1` printed PASS (242 added); it is an instrument result, not a verdict. None of the super PR contents contains this head yet.
