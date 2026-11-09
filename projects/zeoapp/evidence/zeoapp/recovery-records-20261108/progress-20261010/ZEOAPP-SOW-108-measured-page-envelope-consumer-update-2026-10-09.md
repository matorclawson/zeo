---
sow: "zeoapp"
n: 108
rev: "bz"
supersedes: "by"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-09"
updated: "2026-10-09"
requested_by: "operator directive 2026-10-09: coordinate App interfaces and operating prerequisites with zeomessenger"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-helper-boundary-20261009"
branch: "zeoapp/messenger-owner-state-2026-10-09"
last_host: "matormini"
last_head_sow_repo: "d548f3219a8519ae1a713decbd87495f0ec63b47"
last_head_work_repo: "489e618ba61be638d50b15e0f31ee73f2c363471"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Prepare bounded isolated GET decoder/transfer/SQLite staging against Recorder12 and proxy rev d, accepting short continued pages.", "Consume whole page and blob grant-generation producer fixtures, including no gaps or repeats at early termination.", "Qualify connected/native read only after served implementation, actual host/grant admission and fresh ENG-UK shared-load admission."]
ledger: [{"claim": "recorder12-measured-page-envelope-semantic-pin-verified", "state": "FINDING", "commit": "rodriveracom/org-zeroemployeeorg@b7e9eb0a8f8836c460fc454c02cc52bf9845e6fa", "check": "Exact pinned GitHub content bytes independently match dispatched SHA256 and Git blob. Text review confirms cursor512, readableorg32, actual full-page1MiB measurement/total continuation and blob grants header. No fixture/source execution or serving qualification."}]
open_questions: [{"id": "zeoapp#108#page-envelope-design", "status": "RESOLVED", "q": "DESIGN12 replaces804KiB claim with serialized page measurement<=1MiB plus bounded wrapper; actual executable qualification pending."}, {"id": "zeoapp#105#executable-fixtures", "status": "OPEN", "q": "Exact producer source/fixtures/receipts including maximal whole page, forced short-page totality and blob grants header pending."}, {"id": "zeoapp#107#host-principal", "status": "OPEN", "q": "Actual device/principal node allowance and Ledger readable grants still gate connected trial."}, {"id": "zeoapp#93#records", "status": "OPEN", "q": "Current route/C11 holds; canonical publication and Recorder acceptance NOT_RUN."}]
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** bz

# The whole page now has an explicit measured bound

Ledger msg-zeo-ledger-recorder-intake-design12-20261009 supplies ACTIVE DESIGN12, superseding11 and incorporating11/10/09 in full. App verified only this exact pinned record with GitHub's single-file API: decoded bytes match dispatched SHA256 and the reported Git blob. No peer communication occurs through GitHub; no protected corpus/credential/node/grant file is copied. Exact record and mail are retained in evidence/recorder-envelope108-20261009.

{
  "spec": "record_ref/v1",
  "repo": "rodriveracom/org-zeroemployeeorg",
  "path": "projects/zero-employee/design/recorder-intake-DESIGN-12-page-envelope-measured.md",
  "commit": "b7e9eb0a8f8836c460fc454c02cc52bf9845e6fa",
  "ref": "records/zeo-ledger",
  "sha256": "b6858cea94959bfd263c75e95e7d4fbb76a658062ad2394095b410bb5ad8cada",
  "status_at_sending": "ACTIVE",
  "mirror_path": null
}

## Consumer requirements carried forward

C1 bounds next_cursor to512 encoded bytes, snapshot entries to32, org names to64bytes and as_of_commit to40hex. It states that a listing draws from at most32orgs because a grants file allowing a seat more is refused. This is the current owner-defined limit, replacing Ledger's earlier non-normative16org builder plan. It is not an App edit to grants or permission to enumerate/admit a device.

C2 requires the Recorder to serialize each complete page with its pinned encoder before sending, stopping early at the last row that fits1,048,576bytes, with a cursor continuing from that row. DESIGN10's804KiB assertion is explicitly withdrawn. App accepts the measured1MiB rule as the current semantic consumer limit for isolated preparation, not as a native/served measurement. The existing proxy32MiB refusal ceiling/64MiB aggregate/8count is unchanged; an oversized page relative to its own1MiB contract fails closed rather than installing partial data or being called an authorized empty page. Framing allowance/transport byte accounting and actual memory overhead must remain separately bounded; compressed encoding is not accepted to bypass a cap.

Fewer than200items with a next_cursor is not the end. Only the contract's absent continuation ends traversal. Staging must preserve the same query/principal/grants and per-org snapshot vector, follow the returned opaque cursor without constructing one, and install a scope only after its total traversal succeeds. Detect repeated cursors/no progress within bounded work rather than looping or guessing completion. Failed reads preserve the last complete projection and independent private drafts/positions/outcome-unknown operations. Actual full-wrapper bytes including the final emitted cursor, not just row bytes, must be tested on each early cut.

C3 gives raw blob answers grants_generation in X-Zeo-Grants-Generation, since they cannot carry JSON metadata. Preserve that header through the proxy; future App binary reads must require a single valid header and associate it with the source/principal/grant epoch while independently checking complete expected length and requestedSHA before promotion. Duplicate/missing/malformed/conflicting generation must not be silently upgraded to authorized bytes. GET JSON record/list/search responses still carry generation in the body under11. A change during a blob flight fences late promotion/invalidation just as for JSON. No blob download/upload/submit or new route is executed or added here; the first prepared slice remains catalog/JSONbody only.

## Proof still required and peer return

DESIGN12 lists cursor512; grants with33orgs refused; maximal200rows/32snapshots/cursor512 whole response under1MiB; forced short-page continuation returning every row exactly once; and blob grants header. These are fixture specifications, not delivered binaries/test bytes or passing receipts. They address the wrapper design question while preserving the original executable qualification obligation. App returns this distinction to Ledger and the C3 forwarding/short-page fixture requirement to Messenger's existing implementation lane, not a new redesign assignment.

The readiness packet0872d2e0 is delivered/verified as SOW107 records. Its eight-item disposition stands: no current feature gap blocks isolated preparation; record serving/executable producer qualification and actual device/principal/grants gate the connected trial. Conversation pagination/typed mailbox, human effects, TLS/public access and subscriptions are separate later requirements. Snapshot/content update continuation remains coherent>=1hour; expiry/older grants gives410, not every content-generation change. Cross-seat/socket-down tests belong in producer-owned isolated fixtures; App never borrows an identity or stops a shared service.

## Continuation and durability

Own SOW108 is additive local provenance, explicit path commit and whitespace/identity checks plus independent own-blob patch restoration and retained delta bundle. This establishes local recoverability only. Canonical governance/publication, records push and Recorder acceptance are NOT_RUN under effective route/C11 hold. Source489 remains clean; exact native receipt stays5b/691.821959s historically. No native/candidate/GUI execution, source/runtime/dependency edits, grants/account/TCC/key/venue/sign/deploy/merge or original Runtime replay. No corpus/SQLite/WAL copies, Redis, spooling or cleanup. Continue without windows; native testing requires fresh ENG-UK-0006/zeobuild load admission.

Next prepare isolated wire/refusal DTOs, bounded transfer and transactional existingSQLite staging using these current semantics; current ordinary mailbox gateway30s deadline still needs >server60s in that source follow-through. Actual producer/native/connected receipts must remain distinct from text pins. Resume at continuation-state.json and this phase's evidence; prior immutable seals remain intact.
