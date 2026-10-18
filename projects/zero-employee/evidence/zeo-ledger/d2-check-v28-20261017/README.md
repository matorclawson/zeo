**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# d2-check-v28: four new seat lanes (2026-10-17)

`d2-check-v28.sh` is `d2-check-v27.sh` plus four lanes and a header line, nothing else (`diff v27 v28` shows exactly those five added lines). Ruled by the Architect: msg-architect-20261016T232552Z-bd5620 and ans_79fb75488d5cd2c0, option (a) for all four seats. Each lane is `projects/<project>/(sow|evidence)/<seat>/` and `learnings/<seat>/`, the shape of zeoconnect-ops:

- `zeoconnect-ui` and `zeoconnect-integrations` (project zeoconnect)
- `zeo-rt-seats` and `zeo-rt-ledger` (project zero-employee)

Designs are not admitted by these lanes (the Architect named sow, evidence and learnings only).

Qualification, run 2026-10-17 on matormini against main e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa:

1. A/A, v27 versus v28 on two unchanged streams: zeo-rt 587aac3a (PASS) and zbs da69c5f0 (PASS); the checks files are byte-identical for both.
2. New lane, zeoconnect-ui records head b32d4372121231eb296768ea63683ceaaf6f703d (fetched from the seat's local checkout, base is main): v28 PASS, 187 added, add-only, lane clean, no big or credential hit.
3. Negative: the same head run as stream zeo-rt-ledger REFUSES (lane outside).
4. An unknown stream still prints `REFUSE: no lane for <stream>`.

Not shown: nothing here is a council verdict, and the PASS in item 2 is an instrument result about shape, not about the content of the audit.
