- date: 2026-07-23
  stream: speechbubble
  sow-ref: SOW-18 (org 9d03fda) s1; block SB-ORIENT-02
  kind: gotcha
  genre: learnings
  lesson: >
    An unquoted glob that matches nothing does not fail one command in zsh - it aborts the
    ENTIRE and-chain before that point runs. Quote it, or use find.
  ground: >
    SB-ORIENT-02 ended at RULING-057*.md with "no matches found" and silently lost its
    sizing read of four files; the finding survived only because a later block re-asked
    without a glob.
- date: 2026-07-23
  stream: speechbubble
  sow-ref: SOW-18 (org 9d03fda) s2
  kind: craft
  genre: learnings
  lesson: >
    A summary that CORRECTS another summary is still a summary. A correction arriving with
    confidence is not ground; open the file the correction names.
  ground: >
    SB's spawn relay corrected "cite 055" to "cite 057". Both were summaries. RULING-057 has
    no file in any of the three ruling dirs, and SB's own second read talked itself toward
    "probably a location question" before a repo-wide find falsified it.
- date: 2026-07-23
  stream: speechbubble
  sow-ref: SOW-18 (org 9d03fda); blocks SB-FILE-06 [5], SB-DIARY-10 [5]
  kind: gotcha
  genre: learnings
  lesson: >
    A verification whose exit code does not match the question it asks reads GREEN either
    way. It does not fail loudly - it prints something that looks like output.
  ground: >
    Twice in one session: a comma instead of a semicolon made echo swallow a tail command,
    so the EOF check printed its own arguments and was read as run; and ls a b printed the
    file that existed while its nonzero exit fired a NO-README-AT-EITHER message directly
    contradicting the line above it. One ls per question.
- date: 2026-07-23
  stream: speechbubble
  sow-ref: SOW-18 (org 9d03fda) s14; block SB-AA-07
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A filing GATE must be A/A-proven against a known-bad case before its green is trusted.
    An unproven green is CANNOT-GRADE, not PASS. A false green earns the scrutiny a false
    red gets automatically, because nobody investigates good news.
  ground: >
    sow-lint passed SB-SOW-18 with all three ledger check: values blanked to "" - the
    keystone's archetypal violation, on FINDING claims that are keystone-checked like
    SHIPPED - byte-identically to the untouched file. Attribution was confirmed first: a
    nonexistent path exits 2. s5 SELF-LINT-BEFORE-YOU-FILE is this command, fleet-wide.
- date: 2026-07-23
  stream: speechbubble
  sow-ref: SOW-18 (org 9d03fda) s16; block SB-FILE-08 [4]
  kind: gotcha
  genre: learnings
  lesson: >
    git commit with a pathspec restricts to TRACKED paths, so it cannot commit a NEW file -
    and a new file is every SOW, ruling and diary entry. Use git add EXPLICIT-PATH then
    git commit EXPLICIT-PATH: doubly scoped, and the commit pathspec still fences a misfired
    add. The banned act is the BARE commit sweeping a dirty index.
  ground: >
    RULING-058 s1 binds every ducktyper merge to "commits by pathspec"; obeying it literally
    failed with "pathspec did not match any file(s) known to git" while filing SOW-18. Its
    cited ground, RULING-057, has no bytes, so the surviving paraphrase cannot be checked.
- date: 2026-07-23
  stream: speechbubble
  sow-ref: SOW-19 (org eef8aec) s1.3; blocks SB-GATE-16, SB-GATE-17, SB-GATE-18
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A verdict echoed only to the transcript dies with the paste. Write the rc to a FILE on
    the same statement as the command - make ... > log 2>&1; echo "$?" > log.rc - never
    through a pipe, and read it back off disk. A log tail is an instrument; the exit code
    is the ground.
  ground: >
    A ~3min verify-full ran and its paste never arrived. The 100KB log survived on disk and
    ended "System is healthy", but the rc had gone only to the screen, so the verdict was
    unrecoverable and the whole gate had to be re-run. The re-run cost one paste and bought
    the s10 twice-certification for free; guessing from the tail would have cost the record.
