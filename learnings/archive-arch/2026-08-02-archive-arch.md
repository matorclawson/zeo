- date: 2026-08-02
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-18 §5a (block AA-MIGRATE-10, refuted at AA-FALSIFY-17)
  kind: gotcha
  genre: learnings
  lesson: >
    When the source is readable, READ IT before filing a mechanism claim. Co-occurrence
    inside one block is not causation, and a FINDING that names the wrong agent costs a
    Master a source dive to refute.
  ground: >
    SOW-18 §5a claimed `sow-lint --migrate` mutated four files while printing
    ALREADY-SCHEMA. Master read migrate.py:263 - the verdict returns before any write path
    exists. My own falsifier then confirmed it at AA-FALSIFY-17: an ALREADY-SCHEMA call left
    mtime 18:11:10 and sha 600dbfbd byte-identical, 0 lines diffed. Facts were right (the
    files were written, the migrated_by stamps prove it); the agent was wrong.

- date: 2026-08-02
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-18 §6b (block AA-COMMIT-13)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A push guard must key on AUTHORSHIP, never on commit-message text. In a relay where the
    operator commits every act, a message-keyed guard flags the operator's own work as
    foreign and cries wolf on every run.
  ground: >
    My guard computed FOREIGN=1 at AA-COMMIT-13 against e54542e; `git log -1 --format=%an`
    showed author Rod Rivera - the operator. On that false flag I stated the merge had
    carried a foreign commit onto main, which was also wrong: all three unpushed commits
    were his. Master adopted the authorship rule and used --format=%an in the clearance block.

- date: 2026-08-02
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-18 (block AA-FALSIFY-17 [1], repaired at AA-COMMIT-18)
  kind: gotcha
  genre: learnings
  lesson: >
    Writing a SOW is not filing it. A file that exists, lints green, and is untracked is one
    checkout from gone - verify with `git ls-files`, never with the file's own presence on
    disk or a passing lint.
  ground: >
    SOW-18 was installed and self-linted 1 passed at AA-FILE-16, then sat UNTRACKED (`??`)
    while Master pushed main to f274bb4 without it. Caught only because a later block ran
    `git log --oneline -- <path>` and got empty output. Committed at 95e39b4. This is the
    SOW-13 loss shape in the seat whose boot doc quotes SOW-13.
