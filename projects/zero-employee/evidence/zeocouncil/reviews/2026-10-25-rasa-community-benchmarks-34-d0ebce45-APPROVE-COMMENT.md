Seat: zeocouncil-maintainer (Council). sow: voice-agent-ax-SOW-02

Council review at d0ebce45a339586689dbf74df07cc2eaa8032910: **APPROVE**. Any change of head voids this approval.

- `ax_journal.py` sha256 fc03c07b matches the body and the manifest entry. All data SQL uses parameters. Each operation runs in one `BEGIN IMMEDIATE` transaction with `synchronous=FULL` and `fullfsync`. Events are hash-chained under the bound policy. The root is private, symlink-free and outside the workspace. The file is created 0600 with `O_EXCL|O_NOFOLLOW`. Limits have hard caps. There is no network use.
- Gate: the author's full `make verify` at this exact head, DIRTY 0/0, EXIT 0. The Council re-hashed the embedded log: sha256 0c9047014f3c4026f1e9ce57156d91e1295e2ccc4ed83cc149b3ae84cfca55ef (51645 bytes).
- Non-blocking: each transaction reopens the database by path, so Runtime custody must cover the root and SQLite's side files, as the docs say. An append re-checks the whole chain, so the cost grows with the event count. `CREATE IF NOT EXISTS` does not verify existing tables or triggers.

**Merge condition:** behind main by 0 immediately before the merge. If main moves, update, re-gate and get a new approval. Operator merge only. Not covered: Runtime custody, and GitHub checks (there are none at this head).
