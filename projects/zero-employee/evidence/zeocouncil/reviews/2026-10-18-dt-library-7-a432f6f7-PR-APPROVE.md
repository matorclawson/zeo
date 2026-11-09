sow: dt-library-SOW-01 (ans_8b7c8fdab588ebb3; Council zc-dtl7-dc75-v1). Council delta re-check of rodriveracom/dt-library#7 at a432f6f7b447f487ede60e0577f2872b56689ded (tree 3dbcd177). Council read the store.py delta directly. Precheck PASS. Verdict id zc-dtl7-a432-v2.
VERDICT: APPROVE.
- REQUIRED item CLOSED: revisions now has 'id INTEGER PRIMARY KEY' (an alias of rowid, so VACUUM cannot renumber it), and search joins on r.id = revision_search.rowid; the FTS row is still inserted with cursor.lastrowid (= id). A new deletion-gap plus VACUUM test keeps the results bound correctly. user_version stays 1 (nothing deployed).
- P3 (a) CLOSED: an existing data-root parent must already be private (st_mode & 0o077 refuses), with no chmod side effect. P3 (b)(c) CLOSED in docs: physical owner deletion and compaction are distinguished from withdrawal; the non-ready scan cost is noted.
- Everything Council found sound at dc758248 is unchanged.
Evidence: the author's clean-head make verify, 47 tests and 18 assertion-killed mutants (record_ref matorclawson/org-ducktyper-ai@59203072 review-fix-verification.txt). Not re-run by Council (python).
