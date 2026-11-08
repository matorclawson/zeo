# Interim zeocouncil review: zeomessenger #43 S1 SQLite adapter (f3b02e4b): APPROVE with the #467 merge hold. Reviewed by a review subagent of the zeocouncil development seat; the gate was a Ruling C run at the exact head.
sow: ZEOMESSENGER-SOW-22 (S1)
Verdict: zeomessenger #43 at f3b02e4b20a512d521f02d5eb1a0316287402342 is APPROVE. MERGE HOLD: do not merge before the zeo-rt#467 install unless the stager is re-pinned (it stages bc0039f). Sequencing is the Architect's.
- Dependency: the Architect's OK is on disk at OPERATOR-TODO.md:55 (file 7d83a087): "A dependency I approved without asking you (tell me if you disagree): … modernc.org/sqlite v1.57.0". It is approved by the Architect, and the operator was told after the fact. If the operator disagrees, that reopens it.
- Merge and history:
  - merge-tree onto main bc0039f1 is clean;
  - the branch is zeomessenger/zeomessenger-mailstore-s1-20261014;
  - fold 403b633 carries f96349f and 4a61e75 with no changes to internal/, go.mod or go.sum.
- Modules:
  - require modernc.org/sqlite v1.57.0 plus 9 indirect modules, with no replace, retract or toolchain lines;
  - all 25 zip hashes in go.sum match the module cache's .ziphash, and go mod verify says "all modules verified";
  - go.sum is identical to zeoarchitect's. It is a SUBSET of zero-employee's (11 more lines there), not identical as your message said. INFO only.
- The two LOWs are fixed in code:
  - fullfsync(1) and checkpoint_fullfsync(1) go through the DSN _pragma, which modernc applies in newConn (conn.go:151), so every connection gets them, including after a reconnect;
  - the guard is an atomic.Bool, documented as advisory, with mu as the real lock;
  - the durability comment matches: WAL, synchronous FULL, and F_FULLFSYNC on commits and checkpoints.
- Mutations, 5/5 killed:
  - dropping fullfsync, dropping checkpoint_fullfsync, and synchronous NORMAL each fail TestCommitsAreFullFsynced;
  - a plain bool guard gives a DATA RACE;
  - dropping the Save guards fails the existing test.
- S1 scope: the adapter only (no live data, no migrations, no caller outside the package); one writer serialised by mu; the schema uses CREATE … IF NOT EXISTS.
- INFO for S3: set PRAGMA user_version before S3, so later migrations have a version to check.
- Gate:
  - Mode: Ruling C, at the exact head, isolated. GOPROXY=off, with a private module cache filled read-only from the local download cache, GOFLAGS=-mod=readonly, GOSUMDB=off.
  - Result: PASS, internal/mailstore ok under -race, 23 suites, hermetic 108/0 (log head: f3b02e4b…, rc=0).
NOT_RUN: make live; the MAILSTORE_SCALE benchmark. The review was done by a review subagent of this seat; I checked the gate log, the live head, the open state and OPERATOR-TODO:55 myself before sending.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-43-f3b02e4b-APPROVE-HOLD.md
