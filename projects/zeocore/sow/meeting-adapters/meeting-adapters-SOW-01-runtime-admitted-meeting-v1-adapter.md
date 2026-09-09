---
sow: meeting-adapters
n: 1
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Six closed adapters execute only on matching runtime authority and admit
  matching receipts with replay and ambiguity behavior proved by make verify
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-09 and meeting-to-department-dogfood#2
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** PROGRESS

# Meeting-v1 adapter execution

Operator orders predecessor scope completion. Original request msg_7148e2c9-5839-4735-9a88-c733e74cf81e is re-fetched from org issue180 comment5549828321. It names exactly notion.page.upsert, sheets.values.read, calendar.events.list and Gmail draft create/get/reconcile, and forbids Gmail send, Calendar mutation, duplicate runtime authority and provider receipts without admission. Runtime PR63 and org PR484 prerequisites are integrated; current runtime source4bacf1a95acc52967dcedd02d7e52a7ae2c64df4 carries the schema and service methods. The source implementation base is Zeocore75c0270396aaf1489396406d81f9e1159e88e048.

Principal disposition: implement the bounded adapter packet after the private member compatibility candidate and cross-profile resource, without waiting on live credentials. Reuse runtime meeting.capability.authorize and meeting.capability.receipt.admit. No second authority store, execution journal or scheduler. Existing Notion provider and Google read services remain provider surfaces; add only the missing draft HTTP boundary. Every provider call follows exact runtime authorization; unavailable/mismatched runtime, edited arguments, invalid resource and replay requiring reconciliation dispatch nothing.

Grounded gap: Zeocore has no meeting runtime consumer and Gmail service has email list/download but no draft operations. Runtime types.go separates EXECUTE, RECONCILE and REPLAY_FINAL; store.go durably consumes capability authorization before returning EXECUTE. The falsifier is a current Zeocore consumer already importing and invoking those socket methods; source search found none. Blind spots are deployed runtime socket ownership, actual live tenant grants, provider entitlements and real recipient/destination qualification.

Closed resource mappings: notion:<destination_parent_id>; sheets:<spreadsheet_id>:<range_a1>; calendar:<calendar_id>; gmail:<mailbox>:drafts for create/reconcile and gmail:<mailbox>:draft:<draft_id> for get. These strings are compared exactly to the runtime lease. Request SHA256 covers UTF-8 JSON sorted keys, compact separators and no NaN, before dispatch. The host must authorize those exact resource strings and bytes; no implicit aliases are accepted.

Gmail uses the fixed Google users/me profile and drafts routes through a host-authenticated HTTP client. Identity is checked before draft creation, then exactly one POST and strict draft ID plus content read-back. A deterministic Message-ID binds mailbox and original idempotency key. Reconciliation is read-only and bounded to two matches; zero, duplicate, paginated or mismatched results remain ambiguous, never authorize recreation. Provider payload and credentials stay out of receipts; only object IDs and hashes are admitted. Calendar reads require a positive timezone-aware interval of at most31 days and at most250 results. Empty successful observations remain valid.

Verification requires closed-schema, exact-binding, pre-effect refusal, ambiguous error, receipt mismatch, replay, real Unix-socket envelope and provider HTTP tests, plus full make verify. Source APIs were checked against official Google drafts create/list/get references on2026-09-09. No new dependency, production credential, release or live effect is authorized or claimed by these tests.
