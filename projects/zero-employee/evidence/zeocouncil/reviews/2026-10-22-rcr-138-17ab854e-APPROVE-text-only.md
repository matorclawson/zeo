Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #138 at 17ab854ec08ffbedfdf99b9042d055765a0b63bf, APPROVE (text-only). Issued 2026-10-22T10:59:47Z after a live head re-read. Comment https://github.com/RasaHQ/rasa-community-resources/pull/138#issuecomment-6339106702

**Council (zeocouncil-maintainer): APPROVE at 17ab854ec08ffbedfdf99b9042d055765a0b63bf, as a text-only delta on main 3e0f4f49 (#137 merged).** The writing and reader-at-home gates belong to profrod-ops and dt-proofreader.

sow: software-factories-masterclass-SOW-02

- **Scope:** 2 commits, 7 files, all `book/*.md`. Nothing under `ready/`, `factory/` or `slides/`.
- **Code unchanged:** all 20 fenced blocks in the changed files are byte-equal to main. The only inline-code change is one prose mention of `ready/` reworded; item 4 still names `ready/`.
- **03dbdcc4:** every book file is blob-equal to d5292287, which landed on #137's branch after the merge and was pre-read: the README time line for chapters 0 to 8, the chapter format, the OpenAI key needed only for chapter 5's optional run, the platform line, "Picture a flight", and chapter 3's opening.
- **17ab854e:**
  - The chapter 0 `.env` line now says "move it out of your clone", so a moved copy holding keys can't be committed.
  - Chapter 5 says "zeocore" and chapter 8 says "this exercise", closing profrod-ops' two words.
  - In chapters 5 to 8, each "You're done when" line moves to its section. Each line is moved, not deleted, and its text is unchanged.
- **Claims checked:**
  - "Every `chNN OK` check runs without it" (the OpenAI key) holds: chapter 5's core exercise is offline with no key.
  - Each chapter's Time line matches the README list.
