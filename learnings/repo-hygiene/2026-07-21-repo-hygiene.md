# repo-hygiene learnings — 2026-07-21
Genre: learnings (teaches, binds nothing). Stream: repo-hygiene. Append-only.

- date: 2026-07-21
  stream: repo-hygiene
  sow-ref: RH-EXEC-21d / RH-PROVE-09 / RH-GRIND-55 (3 block-ids, one session)
  kind: gotcha
  genre: learnings
  lesson: >
    A set-diff over a file that gains or loses lines must key on CONTENT
    (file, code, line-stripped message), never on raw line number. A line-keyed
    diff reads pure renumbering as N-gone + N-added and produces a false verdict.
  ground: >
    Bit three times in one session: RH-EXEC-21d read 139 header-removal
    renumbered E501 rows as "collateral" (the 139==139 balance was the tell);
    RH-PROVE-09 a /tmp-vs-/private-tmp path bug gave checked=0 vacuous; RH-GRIND-55
    a 2-line import insertion renumbered 5 mypy errors and the site-keyed diff
    flagged them "added" — reverted good work on the buggy verdict, RH-GRIND-57
    re-proved CLEAN with a line-stripped key. Root cause: the diff instrument is
    rebuilt from memory each block and reintroduces the same defect because
    stream instruments have no durable home (org/tools is hooks-only).

- date: 2026-07-21
  stream: repo-hygiene
  sow-ref: RH-FILE-12 / RH-FILE-27 (2 block-ids)
  kind: gotcha
  genre: learnings
  lesson: >
    A file written by a stream's own authoring tool lands in the stream's
    sandbox, NOT on the operator's disk. Only an operator-run block (heredoc-to-disk)
    writes the sow_repo. Route every file-write through the operator + a post-write
    wc-l/sha verify.
  ground: >
    Twice: RH-FILE-12 wrote the Rev-24 SOW via create_file, sow-lint reported
    path-does-not-exist; RH-FILE-27 called bash_tool to write the SHIPPED SOW,
    got not-a-git-repository (the sandbox has no clone). Both caught at zero cost
    by the linter/git; both fixed by re-writing via an operator-run heredoc. The
    successful filings (Rev 24, SOW-04/05/06) all used the heredoc+verify shape.
