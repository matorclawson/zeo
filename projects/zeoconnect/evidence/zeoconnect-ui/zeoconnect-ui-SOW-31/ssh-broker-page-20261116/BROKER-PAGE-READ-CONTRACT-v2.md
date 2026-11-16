# SSH broker page — read contract and first implementation slice

sow: zeoconnect-ui-SOW-31 / zeoconnect-seat-SOW-20 receiving. November 16, 2026. DESIGN PROPOSAL, not an admitted API or source change. Architect direction7c31194f assigns the page, first PR November17 at12PM UTC. SOW20a5424ed7 requires both readers, Architect, and applicable operator rulings before code. This note supplies the UI slice without claiming those reads have completed.

## User outcome

An authenticated organization owner opens “SSH broker” in Connect and sees who requested which named host operation, when it started/ended, its outcome, and the source-reported allowlist snapshot. No run, tunnel, retry, approve, edit, enable, revoke, shell, or credential-entry action is provided by this page. A pending or unknown session never looks successful; a failed read never looks like an empty audit history.

## Exact source and proposed integration

Gold main983edea067d62905d37cf3e527c5d58c6fd2bc0d verified via GitHub. SOURCE-LOOKUP.json pins eight files read from available exact Git objects with lazy fetch disabled. The folder named main is actually another seat's ad143b branch, left untouched. Relevant files match exact gold.

Existing app/web/browser.py /invocations and /members follow signed_in, organizations, current owner, and an injected store. app/identity/web_invocations.py uses scoped session digest and a restrictive database definer for org reports. The new page should follow that authorization shape and default-deny backend enforcement, but must NOT reuse invocation report data as if it supplied SSH grants or sessions. Existing metadata cannot invent effective SSH permissions.

Proposed UI files: a separate app/web/ssh_broker_page.py router/view module, app/web/templates/ssh_broker.html, a small owner-only navigation link in base.html, and focused synthetic route/projection tests. Injection point in factory/browser composition must be agreed with the lead before edits to shared files. New source branch/worktree proposed zeoconnect-ui/zeoconnect-ui-SOW-31-broker-page under the canonical repo worktrees path after S0/overlap confirmation. No worktree was created yet. No DB migration or privileged definer implementation belongs to this UI contribution; lead owns the sanitized read adapter and its security/venue proof.

## Proposed read boundary — lead must accept or amend

One server-owned read returns one organization-scoped snapshot for the current authenticated owner. Organization is derived from the validated membership/header selection and rechecked by the adapter, never accepted from model metadata. The session is passed privately to the adapter, never rendered. A fresh request rechecks authorization and organization. No private host file, broker.env, remote SSH command, provider call, or broker key read is used to populate WEB.

Session projection (proposed): opaque session reference; stable seat/device label; named host label; operation ID from the owner contract (ssh.command.read, ssh.command.run, or ssh.tunnel.open); registered command ID or authorized service label/port; start/end timestamps; finite recorded outcome; optional exit_status; safe refusal word; record cursor. No command body/arguments, output, request reason, gateway ticket, device token, key reference/material, environment, stack trace, or arbitrary exception text. Fields must be a closed projection and escaped plain text. Exact backend status vocabulary is still owned by SOW20; until agreed the UI must not invent terminal mappings. Unknown backend status fails the row/snapshot safely, never maps to success.

Allowlist projection (proposed): seat/device label, named host label, allowed registered command IDs or named service/port targets, privilege labels, and configured caps, only when the authoritative source provides them. State which allowlist layer this is, its revision/digest and observation time. A grant row is not proof of effective access: operator stops, global/device allowlists, approval requirements, target pinning, daily budget/caps, and runtime availability still bind. Never label “can connect now” from this display. If only grants are available, label “Configured SSH grants,” not “Effective access.”

Bounding proposal for owner agreement: fixed newest-first page size at most50sessions/50grant rows, stable opaque cursor, explicit more-results flags, no free-form server-side query. Deterministic ordering on timestamp plus record ID; no full-table materialization before clipping. Snapshot includes observed_at and whether each source is available; source unavailable returns an explicit503 read state, not empty success. Live stale snapshots must carry their timestamp and must not masquerade as current permission. Partial session/allowlist failure must be separately visible or fail the whole read; no silent substitution of an empty list.

## Page states and rendering

- Signed out/expired: existing safe sign-in/refresh flow, no snapshot loaded.
- Non-owner/no active organization: unavailable404, no cross-org rows or source probe.
- Authorized but adapter unconfigured/not installed: explicit “SSH broker records are not available yet,” no synthetic activity or grants.
- Available and empty: “No SSH sessions in this view” and “No configured grants in this view” only after successful source reads; label limits/cursor.
- Recorded rows: US reader-facing dates and12-hour AM/PM, explicit UTC label and machine-readable ISO time in time datetime; en-US page language. Shared base lang=en-US alignment should be a separate small standards PR under the standing language ruling, not silently bundled into the SSH feature.
- Source failure: fixed user message,503/no-store, no exception text or command output.

The route is GET-only. Use existing content-security/escaping/header conventions and Cache-Control:no-store. No client polling daemon or model-generated HTML, no page-side proxy to arbitrary URLs, and no link from untrusted row content. Long labels wrap at narrow widths; tables have semantic captions/headers and empty/error status text.

## Acceptance cases to implement and run only on ENG-UK

| Case | Required observation |
|---|---|
| Owner in organization A | Only A’s source-authorized projection, no B rows |
| Member/nonmember/expired owner | Backend read refuses, route emits unavailable/refresh, no snapshot leak |
| Forged organization/query/cursor | Cannot bypass current membership; invalid cursor rejected or safe fixed error |
| Raw extra fields or hostile labels | Secrets/output/arguments/tickets never serialized; HTML escaped |
| Unknown/failure/timeout | No successful terminal label or automatic retry |
| No source vs successful empty source | Different unavailable and empty states |
| Allowlist read fails or is stale | No fabricated “no grants” or effective-access claim |
| Limits and pagination | Bounded backend query, deterministic cursor, explicit next-page state |
| POST/edit/run/tunnel attempt on page | Method refused, no state mutation/service/network action |
| 320px/accessibility/US formatting | Wrapped safe text, semantic table, UTC-labeled US copy |

No tests, rendering, build, gate, CI, production probe, provider request, or Python candidate import were run. Exact-head full gate and any new DB proof run only on ENG-UK under the current bounded route. Private repository GitHub Actions are not an alternative.

## Open dependencies and next execution

Lead: S0 review disposition; no-overlap/shared-file injection choice; viewer/org policy; exact session/grant/status projection; owner-approved backend read implementation. Ops: which allowlist layer/revision is authoritative and safe display labels, without any live config or key output. UI can implement the page against that accepted injected protocol as soon as design reads and scope are confirmed; first PR target remains November17 at12PM UTC, with unavailable state disclosed if backend integration cannot yet be exercised. A source-only view does not meet installed acceptance.

No new full-gate launch while route is proposed/not runnable. Runtime case ans_ebe2b24246094a7b remains open; no reuse of af3007d/H1 candidate or previous windows. Current clean source/keeper and all no-seat-delete rules remain unchanged. Next Architect checkpoint no later than November16 at7:48AM UTC (three hours after assignment), or at any PR. No persistent timer is registered; existing Messenger delivery is the continuation.

## Owner contract receiving — November 16, 2026, 4:50 AM UTC

Owner ans_6b634227a4400d5d confirms UI claim/no overlapping writer and provides ssh-broker-interface-contract-v0-20261116.md SHA2564c2cab6bb716957509fa6daaa696ed2f447cbe7c29e900b1b8da8c2d22d1b01f. Draft v0, both documents under review; TBD fields must not be hard-coded. Owner owns ssh_sessions append-only table and migration in PR2 plus a sanitized org-scoped WEB view and Broker-written allowlist mirror. WEB cannot read the host’s allowlist files. UI will target an injected Protocol and synthetic fixture, then connect the real adapter only after the lead supplies it. No fabricated grant/read success when missing.

Exact proposed session projection from owner: session_id, started, ended, seat, host_id, label, operation, command_id or host_port, privilege, approver, status (completed, failed, unknown, refused), exit_status, refusal, bytes_out. No output, command text, ticket, token, address, key, or device token. The original design’s “start/end timestamps,” “exit code,” and “refusal code” map to these owner names. Not every field is required on every status; record invariants/nullability must be pinned before source types. No extra “active,” “expired,” or “approved” status is invented. UI must not claim real-time active-session coverage from a terminal-only read contract.

Viewer is the active owner of the organization to which the ssh_host connection belongs, and the operator. For implementation, operator visibility must use an existing explicitly authorized principal path or that same owner context; UI will not add a global operator bypass. Newest-first keyset cursor uses (started, session_id),50 per page. Retention90days is a proposal only, so no hard-coded90-day filter or promise. A source/mirror absent or unreadable is unavailable, not empty. Safe allowlist mirror covers named hosts, command IDs/privilege, and seat-to-host grants; addresses and scripts are excluded. It does not prove global allowlists/control status/effective access.

Shared composition seam and nullable/unknown field invariants remain to be fixed after readers’ S0 disposition. No source code has been written; the owner’s Protocol suggestion is the intended implementation path after required design reads, not a gate waiver.
