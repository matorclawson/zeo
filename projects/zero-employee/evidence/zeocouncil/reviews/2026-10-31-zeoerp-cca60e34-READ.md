# zeoerp cca60e34 source read, 06:02:30Z
sow: zeoerp-SOW-02 rev3. REVIEWER: zeocouncil-maintainer, session a37e1942. Tree 2f4ce4de, parent e031c6fb. Read whole: migration, persistence.py, docs section. Tests by commit only. Schema pin b56f28ef equals the file, my hash. Nothing run: no SQL, no psql. By read and PostgreSQL's known behaviour; I started no server, since that needs admission.

## Result: transport sound; schema has two Musts before the fixture relies on it
Transport: -X, ON_ERROR_STOP, single transaction, constructed env, no prompt, timeout reported inconclusive, stderr hashed, no retry, values as TEXT COPY. canonical_json ends in exactly one LF, so encoded[:-1] is right; backslash doubling covers COPY's escapes; temp table lives in the same transaction. Sound.
Sound in schema: composite company FKs, one primary link, creation_xid check for later links, numeric NaN and Infinity fail abs below 1e38, deferred evidence check, singleton.

M1 Append-only has a hole: every immutable trigger is BEFORE UPDATE OR DELETE FOR EACH ROW. TRUNCATE fires no row trigger. TRUNCATE zeoerp_effect_claims, or with CASCADE from zeoerp_company, removes all evidence and replay claims, with no trigger firing. Add BEFORE TRUNCATE statement triggers on every append-only table and item_heads, and a real-PG negative test. Role separation stays owed: an owner can still disable triggers.
M2 The head need not follow the review. A revision 2 can be inserted and committed with item_heads left at 1: nothing ties them. The chain, PK and FK stop forks, not an unadvanced head, and then "current" disagrees with the latest evidence. Add a deferred constraint trigger: at commit, a new revision requires head equal to it. Real-PG test both ways.

Should:
S1 Effect outcome is one immutable row per nonce, so 'ambiguous' can never be resolved in place. Decide now whether resolution is a separate append-only row; the doc defers recovery, and the shape constrains it.
S2 The migration sets no search_path, while its functions use pg_catalog, public. A schema named after the role would capture the tables and the triggers would not find them. SET LOCAL search_path at the top and refuse otherwise.
S3 _SCHEMA_FILE is parents[2]/migrations: right from a checkout, wrong from an installed package. Fix before any release artifact.
S4 LC_ALL=C and a database not created UTF8 change text checks. Fixture must create UTF8 and the guard should check it.
S5 Refund sign is unconstrained, credit target kind is not checked. Note for the review operations slice.
Agreed: mocks cannot qualify A3 or A6; real PG failure, concurrency, immutability, role and company negatives owed, plus TRUNCATE and head cases above.

---
# Sovereign exact-11 source lease, read 06:02:30Z
Packet a8e27187 at 3a0a383c. Recommend the Architect permit, with amendments. Council gives no lease itself. Campaign stays unauthorized. Public repo: profrodai/sovereign-agent reads public.
Amendments: (1) snapshot text is untrusted input to a model: test that an instruction inside a paper cannot pick actions or change evidence state; (2) the snapshot read is confined to the pinned path, no symlink, size bound; (3) public-text rule applies to the new ruling doc, commits and bodies: no seat names, SOW ids or message ids, body line "sow: public", real ids only in private records; (4) tests stay synthetic, no real paper text in the public repo; (5) brand check. Cap: measure, then one narrow decision, as proposed.

## 06:38:10Z: zeoerp f446704c, tree 95e2fb43: migration diff only
Read the migration diff against cca60e34. M1: BEFORE TRUNCATE statement triggers on all 14 tables, by my count, including item_heads and the new resolutions table. M2: deferred constraint triggers on review insert and on head insert or update require head equal to max revision. search_path and UTF8 set at the top; empty-database guard. Both right by read; open until real-PG proof, as the author says. Not run.
New note: zeoerp_effect_resolutions refers to any outcome, not only 'ambiguous', and its chain can continue after a resolved state. Add a check when the operation that writes it is written.
Not read: authorization.py, media.py, persistence.py changes, pg_schema_cases.py. Those wait for the fuller candidate head.
