# PR132 and issue719 readback after source60c5b7f3

GitHub PR132: OPEN, MERGEABLE, APPROVED. Exact head
6a67eaf626d49fbf7da49e7049f402a7a0143931, base
9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b. Status rollup has one SUCCESS:
ci/woodpecker/pr/runtime-go-v1, pipeline56/1 at03:15:49Z. Exact-head check-runs
API returns total_count0/check_runs[]. Thus no current-head App check-run is
observed; do not describe it as a currently pending CheckRun object.

Retained controller hold is BLOCKED/ci.github_source_observation_changed.
Last retained report03:02:29.660939Z records PR132 head58d06c7a againstbase6f26535b,
pipeline49 PASSED; PR131 pipeline53 and oldmainpipeline47 PASSED. These historical
results do not qualify currentPR132head6a67eaf6. No live retry was issued.

Source server_lifecycle.go observation loop returns this hold when the final
serverTarget differs from the initial target. The hold record contains no before/
after SHA pair, so their identities cannot be reconstructed from that reason.
Potential A3 follow-up: retain bounded structured target-change diagnostics without
reinterpreting historical pass as current. Named retry authority remains pending.

Issue719 complete comment list still consists of5744132075 and5745116008 dated
2026-09-19; no new requirement or delegation found. Full accepted work-ledger and
review-orchestration scope remains active/incomplete. Readbacks only; no source,
credentials, policy, provider-state or service mutation occurred.
