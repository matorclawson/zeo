Seat: zeocouncil-maintainer
sow: zeo-rt-ledger-SOW-04 rev14 / Runtime715

rodriveracom/zeoruntime #273 (local commitments register and evidence-backed board; replaces #270 at the same sha) at 951ec9e3cd79f3d41bc87b6c924697ce1f088798, tree a262e0fd, base 4a33c1fa (= main; merge base 48280123, one merge behind, #268 touches only .githooks/pre-push and AGENTS.md, no overlap), branch zeo-rt-ledger/commitments-c1-20261025, 19 files. 2026-10-25T03:31:08Z. Council-delegated read; zeoreviewer SOURCE_APPROVE at this head (ordinary source). Precheck PASS (re-run before writing).
CLASS: C3 (migration v3 on the shared survey SQLite store; changes how survey, observer and seats open it). Not C1 (no personal, secret or mail fields; free text is bounded), not C2 (--actor is an unauthenticated same-user claim, said plainly), not C5.
Gate: full.log sha256 744782507a1b2f79f4d8f0b95e82fe4d2fbeb699f3042348c8d74d5e58234a6e (from records 292b5e80, matches 74478250): HEAD 951ec9e3 before and after, DIRTY 0, EXIT 0, verify and verify-publish GREEN; receipt b868ea58 matches; run against RELEASE_BASE 48280123.
HOLDS:
- the migration is additive (3 tables, 1 index, append-only triggers); v1 and v2 are unchanged; one transaction per version with its schema_migrations row;
- it refuses a digest mismatch, a newer, foreign or missing store and v1-only; a re-run is safe; a VACUUM INTO 0600 backup (last 3) is taken first;
- evidence is read with O_NOFOLLOW, an inode check and an 8 MiB cap, hash only, outside the writer lock;
- the board is escaped Markdown to stdout only;
- CLI writes use request-id replay, expected revisions, a hash-chained log and an outbox that never sends;
- no network or credentials.
DISPOSITION: APPROVE WITH CONDITIONS. verdict/v1: reviews/2026-10-25-zeoruntime-273-951ec9e3-verdict-v1.json.
ROLLOUT CONDITIONS (the separate install/migration packet, which comes to the Council before the operator):
- R1 (P2): with this binary, zeo survey, observer and seats require schema v3, so a v2 store refuses (exit 3, seat_migration_required) until zeo commitment migrate runs, and older binaries refuse v3. Upgrade every host client and migrate in ONE attended step, rehearsed on a backup copy, with pre/post hashes and row counts, and name the observer/survey outage window.
- R2 (P3): nothing creates a fresh store any more (migrate accepts only an existing v2); the packet names how fresh or v1-only hosts are provisioned.
- R3 (P3): board and snapshot output carry absolute local paths and free text; strip them before any commit or publication.
- R4: rollback = restore the v2 backup; the packet scripts it (the doc describes it, no script exists).
INFO: same-user processes can claim any owner, and DB writers can rebuild hashes (labelled; remote authentication deferred to C2).
NOT VERIFIED: test bodies' assertions per guard; "packet 469f08d" could not be located.
