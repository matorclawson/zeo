# App receiving: r26 forecast-sign repair

sow: zeoapp-SOW-34 rev13 / Core54 / Agenda01rev9 / Controlling01

Matched all 386 r26 manifest entries. Manifest SHA256 2fc3a7215ace01d067b958ae470904293f1a07b20bebc82fa658af6c80ea3898; calendar_view_v2.draft.py SHA256 cd5deb6b09870ca836946cd3e5f2e285c02c590eb594e2dda56ed8897c3d89a9. AST parsed and relevant source diff and authored fixture data read. No candidate import, model validation or fixture-script execution.

APP-CALENDAR-V2-FORECAST-SIGN-05 is structurally addressed for the reported open-item counterexamples. With past_forecast absent and both other causes false, a late verdict now requires a strictly positive forecast difference; not_late with a positive difference is refused. Explicit past_forecast values are checked against the sign on non-done counted items. Done-item finish-time differences are not treated as current forecast lateness. The negative-difference and positive-difference refusal fixture data exist, alongside a positive forecast-only accepted case. These expectations were inspected, not executed.

The earlier missing forecast clause (Agenda FORECAST-POLICY-05) was addressed in r25; r26 retains the three-way cause model and the four source-defined revision kinds. Prior civil-date and whole-view coverage repairs remain present. This is one shared review chain, not duplicate findings.

Controlling's exact zero-boundary semantics remain to be confirmed. R26 currently accepts not_late at zero and refuses a forecast-only late verdict at zero; this review does not adopt that boundary on the publisher's behalf. Core's data-script results remain author reports, not App validator evidence.

App placement proposal for the single Friday 12:00Z Council packet: place a commitment by current forecast when present, otherwise original deadline, otherwise the visible undated section; convert that instant into the explicit Europe/London display date. Today is one civil date and week is that date plus six civil successors. Keep original and forecast labels and source lateness visible together; placement never rewrites the original obligation. Dropped items remain source-reported, visibly excluded from active counts. Source aggregate counts must be labelled as source-wide and must not be presented as filtered-view counts. Apply current authorization before rows, counts and grouping. No projection mints a task ID or upgrades unresolved identity. This is proposed adapter behavior, not installed code or Council acceptance.

Remaining acceptance: source-owned boundary confirmation, consolidated joint design and Council review, followed by approved implementation and executable validation. No native job or timed wake was registered; existing incoming Messenger wakes provide the dependency return path.
