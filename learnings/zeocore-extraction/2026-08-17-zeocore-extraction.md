- date: 2026-08-17
  stream: zeocore-extraction
  sow-ref: zeocore-extraction-SOW-01
  kind: gotcha
  genre: learnings
  lesson: >
    A gate green everywhere transitive dependencies mask the same gap is not
    testing what it claims to test.
  ground: >
    zeocore[all] was missing requests (github integration's real dependency),
    invisible in every local venv and in CI's own install path because
    requests was always present transitively -- only caught installing
    zeocore[all] alone into a genuinely fresh venv.

- date: 2026-08-17
  stream: zeocore-extraction
  sow-ref: zeocore-extraction-SOW-01
  kind: gotcha
  genre: learnings
  lesson: >
    A multi-version support claim in pyproject.toml is untested until the
    first real run on those OTHER versions, not before.
  ground: >
    Local dev ran exclusively on Python 3.13 all session. CI's first real
    run (zeocore run 32043618492 and predecessors) immediately found a
    whole-suite-crashing pathlib Path.__init__/__new__ split on 3.10/3.11,
    invisible the whole time, then two more real cross-version bugs once
    fixing the first let the suite complete.

- date: 2026-08-17
  stream: zeocore-extraction
  sow-ref: zeocore-extraction-SOW-01
  kind: craft
  genre: learnings
  lesson: >
    "Typechecks" and "matches the README" are textual claims. Only running
    the exact snippet against the real installed artifact counts as
    verifying it.
  ground: >
    A README quick-start draft referenced ctx without constructing it (a
    real NameError) and claimed result.status prints as 'success' when it
    prints CapabilityStatus.success -- both caught only by running it, fixed
    before publishing.
