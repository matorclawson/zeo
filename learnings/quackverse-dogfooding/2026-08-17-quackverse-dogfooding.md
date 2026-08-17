- date: 2026-08-17
  stream: quackverse-dogfooding
  sow-ref: quackverse-dogfooding-SOW-02
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Independently re-verifying every SHIPPED claim proves the code is
    CORRECT. It does not prove the code is REPRESENTATIVE of the thing it
    was built to demonstrate. Those are two different checks.
  ground: >
    Round 1's data_cleaning/metrics_tracker rebuilds were independently
    verified working (fresh clone, fresh venv, a real bug reproduced then
    confirmed closed) and the verification was genuinely thorough -- but
    neither app touched zeo_core.integrations.* at all, so the "does this
    showcase what zeocore can actually do" question went unasked until the
    operator asked it directly after the SOW closed. RULING-280 charters
    round 2 to close the gap, additive not corrective.
