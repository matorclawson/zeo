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

- date: 2026-08-17
  stream: quackverse-dogfooding
  sow-ref: quackverse-dogfooding-SOW-04
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Building the SECOND real capability against a framework, not just
    verifying the first one's happy path, is what actually finds bugs in
    already-"SHIPPED" code -- round 1's own error path had never been
    exercised because only its happy path was ever run.
  ground: >
    Round 2's own new DownloadFromDriveTool triggered an unhandled
    pydantic ValidationError on its own graceful-skip path, tracing back
    to round 1's pipeline_tools.py using "DC_" machine_message codes
    against CapabilityResult's own "QC_"-prefix contract -- present since
    SOW-02, invisible because SOW-02's ledger only ever ran the happy
    path. Fixed mechanically (9 call sites), reverified byte-identical
    happy-path output before/after. Second-instance exposure (CLAUDE.md
    s6) caught what a green gate on the first instance could not.
  lesson_2: >
    A claude.ai-session-level OAuth connector (e.g. this session's own
    Google Drive MCP tool) is NOT interchangeable with an installed-app
    OAuth client a downstream Python process loads from its own
    client_secrets.json -- authenticating the former would have looked
    like unblocking the checkpoint while actually proving nothing about
    whether the target app's own credential-loading code works.
  ground_2: >
    CHARTER-03 needed zeocore-examples' own run_demo_drive.py to
    construct a real GoogleDriveService from a real client_secrets.json
    file path and complete a real InstalledAppFlow.run_local_server
    consent. Master's own session Drive connector authorizes Master's
    own tool calls, not that file-loading code path -- named explicitly
    and left as a genuine operator checkpoint rather than routed around.
