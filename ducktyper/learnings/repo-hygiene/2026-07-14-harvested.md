# repo-hygiene - harvested 2026-07-14 by DOCS-SORT-5 (SOW-56, RULING-004 DIARY-SEED)
# harvested_from: postmortem/RepoHygiene-Postmortem-Rev1.md (frozen)

- date: 2026-07-14
  stream: repo-hygiene
  sow-ref: RepoHygiene postmortem L5
  kind: craft
  genre: learnings
  lesson: A second pass surfaces real bugs hiding in the noise - flag them, do not autofix past them.
  ground: Among 3331 style findings: 2 invalid-syntax (a real SyntaxError on the declared minimum Python 3.10, invisible on the 3.13 venv) and 5 F821 undefined-name. Real breakage wears a style-lint clothing.

- date: 2026-07-14
  stream: repo-hygiene
  sow-ref: RepoHygiene postmortem L3
  kind: craft
  genre: learnings
  lesson: Set-diff, not delta-count - key the baseline on what SURVIVES the transform.
  ground: Stage 1 reformatted 225 files so every line number moved. Keying on (file, rule) - line-agnostic - made Stage 2 a set-difference: 255 REMOVED, 0 ADDED. A raw count cannot tell you whether a fix introduced new findings. (RULING-004: an instance of instrument-vs-ground, not a distinct rule.)

