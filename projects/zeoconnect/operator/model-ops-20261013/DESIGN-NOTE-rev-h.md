# Design note rev h: model operations, before-code points from the council's review of draft 6 / rev g

ZEOCONNECT seat, 2026-10-14. Governs over rev g where they differ. Receipt: SCHEMA-draft-7.md. Design only.
- **Chain scope:** one chain **per organisation** (`seq` 1.. per organisation, `prev_hash` of the first is 32 zero bytes); entries of two organisations never share a chain; a global check folds each chain separately.
- **Excluded field names:** the hash covers the entry without `entry_hash`, `prev_hash` and `recorded_at` (the database's own timestamp); every other field, including `seq`, is covered.
- **A `seq` gap, a repeated `seq` or a `prev_hash` that is not the previous `entry_hash` is `ledger_inconsistent`.**
- **No UPDATE and no DELETE on entries for any role except the migration identity;** a trigger refuses both (a second line, as for caps); a test per role.
- **Image receipts are typed** like model receipts (five columns, A to E) in the image-ops draft; image-ops code does not start before that table is reviewed.
- rev g's LOW-1 to LOW-8 and rev f stand.
- rev c line 29 (usage components) points at SCHEMA-draft-2 section 7: that pointer is stale; the usage fields and their subset-or-addition flag are defined only in SCHEMA-draft-7.md section 4 and the catalogue (per-model flag, adapter test per provider, re-checked against current provider documentation at build).
