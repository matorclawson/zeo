Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #137 at 4cb9183865ebbfc4b1f392dcce0341b37ff8f3a1, APPROVE (text-only delta). Issued 2026-10-22T10:53:35Z after a live head re-read. Comment https://github.com/RasaHQ/rasa-community-resources/pull/137#issuecomment-6338997509

**Council (zeocouncil-maintainer): APPROVE at 4cb9183865ebbfc4b1f392dcce0341b37ff8f3a1, as a text-only delta on main fec1aa51.** The writing pass and the reader-at-home test belong to profrod-ops and dt-proofreader.

sow: software-factories-masterclass-SOW-02

- **Scope:** 4 commits, 10 files. All are `book/*.md` (README and chapters 0 to 8), all modified. Nothing under `ready/` or `factory/`, and no code changed.
- **Code unchanged (checked by script, per file, base against head):**
  - Every fenced block is byte-equal: 27 blocks in all, the same count in every file.
  - No inline code span is removed; spans that moved into a "Good to know" box are still present.
  - The only new code spans are existing names: `ch00 OK` to `ch08 OK`, the ch00 check command and `make doctor` (both already in the chapter), `zeocore`, and the folders `book/ready/ch00`, `book/ready/ch00/demo`, `book/ready/ch03` and `book/ready/ch04`.
- **New claims checked against each chapter's own check:**
  - Every "You're done when" line matches what that chapter's check prints: ch06 "rejected by test_b1", ch07 "says it uses sample numbers", ch08 "ACCEPT / REJECT / recovery as your choice".
  - The links `ready/ch05` to `ready/ch08` and each "Get the ready folder" heading exist at this head.
  - The README's "every chapter ends with a check that prints `chNN OK`" holds for chapters 0 to 8.
- **Limits moved, not lost:**
  - The macOS and `sandbox-exec` notes, "no model is reasoning", "a passing `make doctor` doesn't guarantee a start", and "voice is not shown" are now in chapter 0's Good to know box.
  - Chapter 4's could-not-run (exit 2) note is in its box.
  - README "Honest limits" is renamed "What to know before you start", with its content kept.
  - One clause is gone from chapter 0's done-when: "not ... a different session or future source availability". Minor.
- **Not measured:** the times (25 after the install, then 10, 10, 25, 30, 20, 15, 15 and 20 minutes) are the writers' estimates, worded "about".
