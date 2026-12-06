# Task journey evidence

The versioned [definition](task-journeys-v1.json) describes two independent human
goals: local notes → saved request → Back, and live send → answer → decision.
It records actual source behavior, missing transitions and unexercised paths.
It is not a usability pass or a connected acceptance claim.

On the authorized build host/account, from the repository root:

```sh
python3 scripts/journey-report.py > task-journeys.md
```

The report contains a Mermaid map, transition table, state meanings and answers
to the council's implementation questions. Solid edges are implemented; dotted
edges are partial or intended. The source hashes must match before rendering.
Update the affected definition after inspecting a behavioral change. Do not
copy private notes, messages, credentials or entire logs into the definition.

Keep exact build evidence in a separate receipt: source commit, toolchain,
complete App file hashes and native result. A native pass does not establish
the human journey. Prepare the App and owner prerequisites before requesting
current foreground availability; assess the local journey independently of
the live recipient or HTTPS deployment.

An optional `--assessment assessment.json` merges a separately recorded trace.
Its schema version is 1; `definition_sha256` is the SHA256 of the parsed
definition serialized with sorted keys, compact separators and UTF-8 Unicode.
It names the exact `source`, complete `app_manifest` (relative file names to
SHA256), `evidence_type` (`human_observation` or `automated_interaction`) and
`trace_reference`. Each `journeys` entry names an `id`, `outcome` (`completed`,
`stopped`, `incomplete`), `explanation_needed`, `context_reentered`,
`lost_position`, `delays`, `stop_boundary`, and a nonempty `trace`. Each trace
event has `step`, UTC `utc` ending in Z, `result` and `evidence_reference`.
References point to the preserved recording/action trace or selected redacted
screenshots, rather than embedding their private contents.

This validates the shape and identity of the reported observations; it does not
certify that supplied observations are true. Human goal completion requires a
human observation and the success transition in the trace. Automated event
counts cannot establish usability. Findings should name the affected transition,
the break in the human goal and the shared interaction rule that should change.

`make journey-test` exercises refusal of stale source bindings, invented
observations, unknown transitions, an automated usability pass and an incomplete
completion trace. The normal window-free native gate includes it.

Service-status reinspection (2026-10-12, source `9afc8682b26965b3267ce9e36a6f0fd050f21a4e`):
Services adds a separate sidebar/palette destination and StateObject. The mapped
`rememberWorkOrigin`, `openLinkedTask`, `returnFromLinkedWork`, Search, publication
and correction paths retain their transitions. `OperatorStore.serviceReadPolicy`
exposes the existing Offline policy for public reads without changing request
authority, enrollment or freshness. Only Shell/Store bindings changed; all other
bound source bytes still match. The definition is re-bound after this inspection;
both assessments remain `not_run`. Archived definitions/observations are retained
unchanged. This is source reinspection, not a new human or connected assessment.
