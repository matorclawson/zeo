# September21 elder followup: prior activation accepted; new state recorded

Latest elder5754190419 approves Act4/5, already executed by operator, and names later operator bootout of parked v2 label after v3 enabled/real job. No Act5 replay. That review does not address current controller discovery hold reported5752755629.

Fresh findings: v3 runtime observation records BLOCKED ci.storage_identity_unavailable at2026-09-20T21:30:39.647282Z. Agent4 no_schedule=true; guest MainPID=0 and no running containers. Owner file absent on independent filesystem read; runtime cleanup is consistent with this observation, but no separate attribution claim is made. V2/v3 launchd labels both parked. Pipeline47 now reports SUCCESS (raw provider record attached): execution under v3 completed; this is not PR132 App attestation.

Both diskutil identity reads succeed now: orgUUID283DC34E-1271-47EF-A696-21AB1555BE35, parentUUID8A5FA18C-96EE-3D0E-85CB-26CEF0389E85. Earlier identity failure's precise cause (which volume, timeout vs malformed output) UNKNOWN: current runtime reports only ci.storage_identity_unavailable. Do not silently classify it as capacity failure or claim root cause fixed. This is evidence for the already retained BLOCKED/transient distinction.

Controller held ci.github_source_observation_changed persists. PR131 still has oldbasedf65a6c7; PR132 exact58d06c7a still REVIEW_REQUIRED/no check. Need ruling on already proposed per-candidate stale-source isolation (or owner-authorized PR131 reconciliation); Act4 acceptance is not that ruling.

No service restarted, held record cleared, claim changed, credential accessed outside scoped provider custody, or PR altered. No DuckTyper changes. Next operator housekeeping is bootout of exact parked v2 label per latest review; any v3 resumption should preserve the storage fault and fresh checks, and does not fix controller discovery. No operator action executed by this readback.
