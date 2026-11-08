# Copy details — accepted owner amendments and remaining data decisions

sow: zeoconnect-ui-SOW-31

Authoritative owner message msg-zeoconnect-20261024T020910Z-62e4cf at02:09:11Z AGREE with seven amendments. This note supersedes conflicting proposals/golden examples in b7220bb64/7a89db8ab. Council design review remains required before source code; no Council verdict received through this message. Ledger ans_56df3d8deab2019e merely confirms correction routed UNCHECKED, no answer requested or duplicate acknowledgment sent.

## Accepted implementation constraints

- No migration in this PR. Owner retains app/identity/*, app/connections/* and SQL. UI owns projector module, control, templates and WEB tests. Owner adds no data-read code for this PR; post-PR migration is the owner's optional follow-up requiring operator ruling and venue receipt.
- Device exports only actual DeviceView facts: device_id,organisation_id,device_name,owner_approved,revoked_at,refresh_expires_at,active. Common display fields derive only from these and already verified organisation context. Unknown application/created_at/last_used_at are omitted and named in unavailable_fields with reason not_read_by_web_yet; no null-means-unassigned inference. Application export's existing joined devices may show known device membership.
- Approval projector waits for actual222 merge onto actual main. Do not edit approval/history/list source before that. Applications/connections/devices have no competing writer per owner; source preparation waits for Council pre-code design decision.
- Reverse application references owner-only. A member connection snapshot omits applications and includes unavailable_fields [{field: applications, reason: owner_only}], never a misleading empty list.
- Copy saved state only. Beside checkboxes show Saved: allowed / not allowed, while unsaved edits are visibly marked Unsaved changes and never enter the export. A saved grant is not effective authorization: controls/expiry/allowlists still apply.
- Project JSON at page render using the same guarded page read. No click-time fetch, new route/query path, new connect-src, URL/log data or list N+1. observed_at is render time; generated_at from earlier owner conditions uses the same render instant. Non-executable JSON island/data attribute plus same-origin deferred page-local script-src self, no inline executable script/unsafe-inline. Other pages retain existing CSP. Clipboard failure/manual selectable JSON fallback must be truthful and accessible.
- Owner requests list bound100 with explicit truncated and total, JSON maximum64KiB and explicit error rather than silent cut. Accounts may have display email; no message body or raw provider subject ID. Exact allowlist dicts, golden files, malicious secret-bearing fixtures/canaries, role/session/current-org refusal tests and visible text are required. Common schema_version1,kind,id,name,organization,status{code,text},created/last_used/expires/observed_at,state_source=saved,unavailable_fields retained where facts exist; unknown fields omitted and explained.

## Source-derived decisions still needed

Application list ApplicationView only exposes counts, created/grant/revocation facts; detail has choices/operations/instances, but row context does not. ConnectionView lacks revision/exposed operations/reverse applications. No new reads plus no owner data contribution cannot produce these missing facts. Proposed v1: omit unknown summary fields with not_read_by_web_yet, detail copy includes its already-read complete saved choices, subject to explicit owner decision. This is a proposed reduction in row completeness, not accepted implementation or user acceptance.

Source inspected af8f228: app/connections/web_connections.py:53-54 LIST_LIMIT=500; app/identity/web_devices.py:25 LIST_LIMIT=100 and equivalent returns views[:LIST_LIMIT] at211. Already capped tuples expose no truthful total. Proposed v1:100 output cap when complete facts permit it, total only when actually known; unknown source truncation/count explicitly unavailable rather than false total or falsely claiming complete. Owner disposition requested; no new SQL/count path fabricated. Record unknown truncation as a distinct unavailable fact, not false.

Owner-approved public schema keys status.code and refresh_expires_at conflict with the earlier literal forbidden-word test. Exact closed-key goldens and injected secret canary checks remain required; do not silently weaken secret exclusion or filter legitimate public operation IDs/names. Specific test interpretation remains presented for owner disposition, not independently ruled by UI.

## Resumption and obligations

Owner answered with acceptance of amendments and the exact remaining v1 completeness/count question. Council gets this same-review update. After Council design disposition and owner data decisions, UI implements approved disjoint application/connection/device pieces; approval source waits for222. Final delivery remains one reviewed PR with four kind goldens, secret-exclusion tests and actual exact-head whole gate at supported placement/admission. No source code, source test, provider request, migration, gate or PR executed by this note. History2d13 checkpoint and owner merge/release handoff retained. Current drive freeze is unchanged absent actual receiving evidence.
