- date: 2026-08-06
  stream: zeo-sparring
  sow-ref: SP-ZEO-56
  kind: gotcha
  genre: learnings
  lesson: >
    Deliverables in transit need version-unique filenames even when the repo
    path is stable; a re-delivery under the same name makes the operator's
    Downloads dir a collision zone only the sha gate can catch.
  ground: >
    W01 T1/R2 revision batch shipped to ~/Downloads under the same names as
    the original batch at SP-ZEO-56; shasum -c was the only defense. Operator
    ruled: always unique names. Encoded in SOW-9 claim 4.
- date: 2026-08-06
  stream: zeo-sparring
  sow-ref: SP-ZEO-62
  kind: gotcha
  genre: learnings
  lesson: >
    A belt-and-braces step can sabotage the step it was guarding (git rm
    --cached before git mv), and stderr-silencing turns the sabotage
    invisible; never 2>/dev/null a mutating act inside a chained block.
  ground: >
    SP-ZEO-62: rm --cached emptied the index entries the mv needed, the
    silenced mvs failed invisibly, the commit pathspec refused - repair
    SP-ZEO-63 single-purpose, no silencing, landed first try.
