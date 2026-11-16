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

## Council findings disposition — November 16, 2026

Council ans_38746b460c67d754, relayed by Ledger msg-zeo-ledger-zl-relay-council-ui31-sshpage-20261116: ADEQUATE design, not signature, merge, or gate approval. Primary record /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-16-zeoconnect-ui31-ssh-broker-page-contract-READ.md, supplied SHA prefix064f7de3c872c43f. The following supersedes v1/v2 pagination/display ambiguity; wire changes require owner agreement before implementation.

N1 MEDIUM — deterministic non-null cursor: propose adding recorded_at, a server-generated NOT NULL append-only audit timestamp, to the sanitized session projection. Keyset is (recorded_at, session_id), both NOT NULL, newest first,50rows. started and ended remain nullable actual execution times; a refusal before execution does not invent a start time. UI labels recorded_at “Recorded” and started “Started” only when present. A cursor never uses nullable started, a client timestamp, render time, or a synthetic fallback. If recorded_at is absent/invalid, the source is unavailable and no cursor is issued. The lead must accept this additive projection change or explicitly guarantee an equivalent non-null server timestamp; original v0 is not silently relabeled. No fabricated audit row and no fake terminal status.

N2 MEDIUM — real WEB authorization at the SQL read boundary: both session and allowlist-mirror queries must constrain organization and verify an active owner from the bound session inside SQL. Selecting an org from the header or filtering rows after a privileged read is insufficient. If the lead uses a definer path, its explicit organization argument must be checked against the bound session/current owner before returning any row; no reliance on RLS magically applying to a definer-owned view. A security-invoker view is an alternative only if the underlying role grants and policies enforce the same restrictions. The owner chooses and proves the implementation; UI adds no migration/DB privilege.

Lead PG acceptance must exercise the actual WEB runtime role and effective grants: owner A sees A only; requesting B returns no rows/refuses; member A and expired/revoked owner see no rows; cursor or host IDs from B cannot traverse into B; grant mirror follows the same constraint. A SQLite fake or HTML owner check is not proof of database role enforcement. Both readers review the exact SQL and real-role receipt before that source is wired as a working view. UI synthetic route tests separately prove unauthorized requests never invoke the adapter and wrong-org snapshots are rejected, but cannot replace the PG test. No permission to run a venue is inferred.

N3 LOW — approver privacy: approver is an opaque approved role or seat label supplied by the closed projection, never email or a free-form human identity. Prefer an explicit approver_label field in the future owner adapter; if v0 retains approver, its semantics must still be a safe label and raw approver identity is excluded before WEB. A role label is not evidence of operator-wide visibility. All labels are escaped, bounded plain text; missing label shows “Not recorded.”

N4 LOW — bytes_out: a nonnegative integer count only, rendered using en-US integer formatting and a “Bytes out” heading. Never render byte content, decoded output, base64, previews, output strings, or tooltips. Invalid/negative/noninteger values are rejected by the closed adapter projection; do not stringify arbitrary data. Tests must include an unexpected output/ticket/email sentinel to prove it never enters the page payload or HTML.

The November16 interim ENG-UK gate amendment supersedes v1/v2’s standard-launcher-only waiting statement; see INTERIM-GATE-AMENDMENT-RECEIVING.md. No code/gate/build/CI/PG run occurred. Council design adequacy is recorded; independent Reviewer design response and owner wire-field acceptance remain pending.

## Reviewer protocol amendments — v4, November 16, 2026

Reviewer ans_119cdbb0eb54b035 (record /Volumes/ZeoWorkCS/zeo-evidence/zeoreviewer/mail-review-20261116-108100/REVIEW.md) returns AMEND on v1, after independently matching all eight gold source pins. These requirements supersede any earlier suggestion to reuse the invocation adapter’s EMPTY-on-denial behavior. No source or gate approval follows. Proposed values below require lead acceptance before implementation; they are not claims of existing infrastructure.

### UI31-READ-DENIED-VS-EMPTY-01: closed read envelope

A read returns exactly one discriminator: snapshot, denied, expired, or unavailable. This is a UI read envelope, separate from SSH session domain statuses completed/failed/unknown/refused. A snapshot contains one authorized organization’s complete bounded projection, observed_at, view_revision, snapshot_id, session rows, configured grant rows, more-results flags, and optional next cursors. Only snapshot may carry any rows or cursors, including an authorized successful empty snapshot. Denied, expired, and unavailable carry no snapshot, rows, counts, old cursor, or partial payload. Fixed read-state codes, not exception strings, may identify unavailable subcases (not_configured, source_failed, invalid_cursor, invalid_projection, deadline_exceeded). No generic raw reason in the failure envelope.

Route precheck remains necessary, then authoritative adapter/session+organization owner check occurs in the same SQL read boundary. If the owner or session is revoked after precheck, adapter returns denied/expired; route discards every previously read field and renders404 unavailable or401 refresh with no-store. It must not render “No sessions” or “No grants.” No old snapshot cached across principal, session generation, organization, membership, or cursor validation. Unexpected mixed discriminator/data, unknown envelope state, or a snapshot claiming another organization is invalid_projection and becomes fixed503 unavailable; no partial rendering. Every response, including redirect/refresh/denied/errors and unconfigured, uses no-store.

### UI31-READ-BOUNDS-02: proposed finite limits for owner acceptance

| Input/projection | Proposed bound |
|---|---|
| Session/grant page | At most50rows each; query at most51 bounded projected records for more-results |
| session_id | Canonical UUID text36ASCII characters |
| host_id, command_id, registered operation | At most64ASCII characters; closed registered formats/operation set |
| seat/device display label, approver role/seat label | At most80Unicode code points and320UTF-8bytes, no control characters; never email/raw personal identity |
| host display label | At most128Unicode code points and512UTF-8bytes, no controls |
| status, privilege, refusal | Closed owner-approved enums only; no arbitrary strings |
| recorded_at/started/ended | Strict parsed UTC timestamp at most35ASCII characters; recorded_at non-null; absent actual start/end stay null |
| exit_status | Null or signed32-bit integer consistent with owner session status |
| bytes_out | Nonnegative integer at most2^63-1, never boolean/string/data payload |
| Port | Integer1..65535 from configured mirror, never arbitrary destination text |
| Per-grant command/service/cap entries | At most32registered commands,16named port entries,8closed named numeric cap entries; cap values0..2^63-1 |
| view_revision and snapshot_id | Opaque bounded identifiers at most128ASCII characters each, no secret/key material |
| Cursor query input | At most1024ASCII bytes, URL-safe opaque form; oversize/refused before decode/backend query |
| Total successful serialized projection | At most131072UTF-8bytes, including nested lists/labels/cursors; bounded encoding, no arbitrary object dump |
| Backend read | One absolute2-second budget for both sources, authorization, and cursor validation; verified DB cancellation/rollback and connection release |

Bounds are enforced in query/projection before unbounded result materialization, then revalidated before template serialization. Do not fetch whole tables, large raw JSON, scripts, or arbitrary records then slice. Row-count limits are not substitutes for nested/byte/deadline limits. Over-limit fields/lists/total bytes or unknown shapes fail closed as invalid_projection; never trim into a successful empty or silently truncate permissions. Pagination is the only way to request further valid rows. If the real adapter cannot enforce/cancel the proposed deadline, it remains unavailable; a web future timeout with a live background query does not meet this contract. No new polling daemon or unbounded thread is introduced.

Cursor is issued/validated only by the trusted server adapter, binding the authenticated principal/session generation, organization, view_revision, snapshot_id, applicable allowlist revision, and non-null (recorded_at, session_id) position. Proposed expiry is at most5minutes and never outlives the current session. Snapshot fixes an audit high-water mark so later inserts cannot reorder an existing pagination walk; every read still rechecks current authorization. A changed allowlist/view revision or invalid/expired/cross-org cursor yields no wider query and no fallback to all organizations. UI does not decode/trust cursor fields or sign client-supplied metadata. Implementation can use an accepted scoped opaque server-side cursor; no new signing-key service or credential install is authorized by this note.

### Required causal checks

1. Route precheck sees owner; authoritative adapter then returns denied/expired after revocation: no snapshot/cursor/old rows render, correct refresh/unavailable and no-store.
2. Authorized snapshot with both lists empty renders empty; unavailable/denied never does.
3. Cursor issued for organization A replayed while B is selected fails before a broader query; stale view/allowlist/session binding and oversized cursor do likewise.
4. Huge nested grants, multibyte/control labels, oversized body, unknown enums, negative/noninteger byte counts, or mixed failure payload refuse before serialization.
5. Deadline exhaustion cancels/rolls back the backend read, drains query work/releases connection, and cannot return partial or eventual background success.
6. Wrong-org snapshot returned by a malicious/faulty adapter is rejected despite route precheck.

These proposed checks supplement the ten original acceptance cases. They are NOT executed tests. Lead must accept envelope, numeric limits, deadline/cancellation, and cursor semantics before source types are frozen. Core SSH identity/SQL/source proof remains SOW20-owned; both-reader/Architect S0 requirements continue.
