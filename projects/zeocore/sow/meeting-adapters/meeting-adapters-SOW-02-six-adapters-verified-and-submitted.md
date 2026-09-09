---
sow: meeting-adapters
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Source candidate receives independent approval and normal integration with
  host live qualification explicitly separate
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

# Six meeting adapters implemented and held on independent integration

Advances meeting-adapters-SOW-01. Source PR65 is57df48b8b361a7137b654ed1c00523cf5e5ab45d, based on75c0270396aaf1489396406d81f9e1159e88e048. Runtime PR63 and org PR484 were independently re-fetched and are merged. Runtime schema and coordinator/API bytes at4bacf1a95acc52967dcedd02d7e52a7ae2c64df4 grounded the consumer.

Implementation: closed notion.page.upsert, sheets.values.read, calendar.events.list and Gmail draft create/get/reconcile. Exact canonical payload digest and resource binding precede runtime admission. Provider calls occur only after matching EXECUTE. RECONCILE refuses dispatch and REPLAY_FINAL reuses admitted state. Matching receipts are required; observation data reaches an optional host callback only after receipt admission. Failed receipt admission cannot silently authorize a second effect. No local authority ledger or scheduler exists.

Unix framing uses the runtime's four-byte big-endian length prefix with1MiB bounds, private socket/parent ownership, exact API version and request identity. The first implementation assumed newline framing; direct source inspection falsified it before the candidate was committed. Actual socket tests now verify good and malformed frames. Reconciliation can be admitted to the original runtime invocation; projected replay state is distinguished from a newly filed receipt.

Provider bounds: Sheets explicit A1 rectangles at most10000cells; Calendar positive aware interval at most31days and250results; Gmail exact mailbox identity, one create POST, bounded replies, fixed routes, exact ID/content read-back, deterministic mailbox/key Message-ID and read-only reconciliation of at most two candidates. Missing search results never authorize recreation. Notion preserves marker/title/content and page identity. Credentials, provider exception strings and message bodies do not enter receipts. Gmail send and Calendar mutation are absent from the closed contract.

Full make verify and unchanged pre-push pass4080 tests,4skipped,90.44percent coverage, strict typing, architecture, hygiene and strict documentation. Added54tests cover all six operations, empty and bounded reads, authority mismatch, replay, ambiguity, runtime framing and post-admission observations. The final documentation-only provider-class name correction also passed strict docs-build. The guide is wired into the site and clearly states this source API is newer than published0.10.0.

Remaining: exact-head independent protected review and normal integration; trusted host composition and designated live runtime lease/provider account/destination qualification. Tests use controlled runtime/provider observations and do not establish deployed authority, OAuth entitlement, recipient acceptance or delivery. No new package dependency or release was made.
