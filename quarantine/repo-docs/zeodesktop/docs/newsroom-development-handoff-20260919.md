# Newsroom development handoff — 2026-09-19

Content and plain-text editing are ready for app development against the pinned exchange below. Runtime admission remains proposed; native and connected acceptance remain pending. This report records independent source inspection, not an organizational-seat decision or a claim that the backend tests were rerun.

## Source evidence and precedence

Read-only `git show` resolved both immutable objects in `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom-connected-20260918`:

| Record | Exact commit | Role |
| --- | --- | --- |
| Newsroom review corrections | `1d7b3e99f10f833c77c20ffcb9ad0689062f2bca` | Content contract, OpenAPI, fixtures, mock and authoritative implementation documents |
| Flat reviewer packet refresh | `a06861bd890f02d36073497ccffc1f94dcbcb84e` | Frozen review export including review #715 corrections; does not supersede source documents |

The [single authored shared brief](https://github.com/rodriveracom/zeonewsroom/blob/1d7b3e99f10f833c77c20ffcb9ad0689062f2bca/docs/handoffs/connected-editorial-brief.md) is now located and read. This supersedes the earlier discovery report's missing-brief observation. Its proposed org-corpus destination is `projects/zero-employee/briefs/connected-editorial-v1-20260918.md`; the prepared patch is not evidence of canonical publication.

Also read at those exact objects: [exchange runbook](https://github.com/rodriveracom/zeonewsroom/blob/1d7b3e99f10f833c77c20ffcb9ad0689062f2bca/docs/runbooks/editorial-exchange.md), [Runtime mapping handoff](https://github.com/rodriveracom/zeonewsroom/blob/1d7b3e99f10f833c77c20ffcb9ad0689062f2bca/docs/handoffs/runtime-editorial-v1.md), [contract guide](https://github.com/rodriveracom/zeonewsroom/blob/1d7b3e99f10f833c77c20ffcb9ad0689062f2bca/contracts/editorial-v1/README.md), mock launcher, and the complete [reviewer packet](https://github.com/rodriveracom/zeonewsroom/blob/a06861bd890f02d36073497ccffc1f94dcbcb84e/docs/reviews/connected-editorial-backend-20260918.md) in bounded chunks. The packet includes provider-test preparation, ZEOconnect recovery and underlying Gmail pipeline documents.

The app's [immutable snapshot manifest](../contracts/newsroom-editorial-v1/UPSTREAM.json) records the same implementation/reviewer commits and per-file SHA-256 values. Consume those bytes rather than another session's moving checkout. The exchange is version **1.0**, receiving API version **1.0.0**. Review #715's disposition is precisely **content/editing contract ready for development; Runtime seam provisional**.

## Ready content/editing boundary

Newsroom owns scoped content/evidence, immutable revisions and editorial history. Swift owns local interaction state, responsive native presentation and accessibility. Read the scoped snapshot completely, retain its high-water mark, then consume incremental changes; duplicate event delivery is normal. Persist server-derived updates and cursor together. Snapshot revision links preserve snapshot identity; fetching current item is an explicit refresh. On 410, replace the server-derived cache from a new snapshot while preserving pending local edits. Tombstones hide the current source item without erasing history.

Save with the expected base revision and a stable request ID. The immutable revision ID and digest returned by Newsroom acknowledge the save. On 409, preserve local content and show the newer server revision for recovery; no last-writer-wins merge. A save is never approval. Ordinary edits cannot reassign scope, product type, evidence, source review or Creator artifact binding. Original source review references do not freshly approve edited text.

V1 human editing is explicitly **plain text**: send `content.html: null`; non-null human HTML is rejected. Original rich HTML remains in its immutable revision, but images, tables, layout and active anchors are not preserved in the edited delivery body. Kit receives escaped paragraph HTML compiled from acknowledged text; URLs remain literal text. Use `plaintext-edit.fixture.json` to explain and verify this boundary. Never imply WYSIWYG fidelity. Render untrusted HTML inertly without scripts or remote images; the evidence projection excludes raw MIME.

## Proposed Runtime boundary: do not implement a second authority

`ActionRequest`, `VerifiedDecision`, `ExecutionReceipt` and Runtime fixture alternatives are candidate adapter shapes, not an accepted command API. `source_work_ref` is a Newsroom source identity; Runtime owns canonical work identity, final Today placement and action availability. Content hints do not grant authority. Newsroom intentionally has no consequential action-admission endpoint. Missing real Runtime resolution fails with 503 rather than fabricating a decision.

Runtime must map the existing admission/receipt transport and device enrollment, revalidate current revision, authority, editorial policy and exact Kit destination/configuration, and durably record one decision/operation before acknowledgement. An observed superseded revision must be refused. A later racing edit remains unapproved; the proposed seam does not promise latest-at-decision-commit or a distributed edit lock.

Semantic intent persists through retries, failed/unknown outcomes and tombstones. Request ID and work label do not enter its digest. The proposed RFC 8785 UTF-8/SHA-256 rules and Python/Go golden vectors must match; intentional second drafts for the same revision/destination are unsupported in v1. Changed destination configuration requires fresh admission.

After Runtime's durable decision, review may leave Today while its operation remains retrievable. Delayed Newsroom propagation is synchronization-pending, not another decision and not automatic Today reopening. Receipt sequence is per operation; highest observed sequence drives status, gaps remain visible, and older arrivals cannot regress status. Synchronization `complete` means no gaps through the highest seen sequence, not final execution or no future receipt.

Runtime retains dispatch authority over the existing ZEOconnect broker. A second browser approval may remain necessary; one-click execution is not qualified. Draft creation, editorial acceptance, publication authority and observed delivery stay separate. Kit's authenticated API resource URL is not a verified browser editor link: current connector documentation leaves `verified_link` unset pending enrolled-account qualification. Unknown creation without a retained object ID stays unknown; do not recreate or infer absence. Runtime owns linked failure/uncertainty attention work.

Runtime review remains queued until its owner reaches the current task checkpoint. No owner contact was initiated by this handoff work.

## Supplied mock and isolated source instructions

The supplied mock binds only `127.0.0.1`, uses synthetic content and supports local revision persistence, stale-edit conflicts, snapshots/changes and tombstones. It refuses Runtime synchronization and performs no provider operation. Its fixed demo bearer is not an enrollment credential. Fixture cursor strings are illustrative; consume cursors generated by the running mock.

Prepare a separate checkout in the approved development venue, with a fresh destination path; never switch, reset or clean the backend owner's checkout:

```sh
git clone --no-hardlinks --no-checkout /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom-connected-20260918 /absolute/new/path/newsroom-app-fixture
git -C /absolute/new/path/newsroom-app-fixture checkout --detach 1d7b3e99f10f833c77c20ffcb9ad0689062f2bca
git -C /absolute/new/path/newsroom-app-fixture rev-parse HEAD
```

Verify the printed SHA exactly before resolving the pinned environment or running the launcher. In that separate checkout and approved venue, the upstream usage is:

```sh
uv run python scripts/mock_editorial.py --port 8096 --database /absolute/disposable/path/newsroom-editorial-demo.sqlite
```

Use `Authorization: Bearer offline-editorial-demo`, organization `demo-org`, publication `demo-publication`, starting at `/v1/organizations/demo-org/publications/demo-publication/editorial/snapshot`. Preserve that disposable database path between mock restarts to assess acknowledged revision persistence; use separate client state to exercise concurrent editing. Mock success is development evidence only. These instructions were inspected and documented, not executed by this task. Do not regenerate or edit the pinned contract snapshot in place to make a client pass.

## Repository and native venue observations

Read-only GitHub metadata on 2026-09-19 reports [app PR #1](https://github.com/rodriveracom/zeoapp/pull/1) **OPEN**, `mergedAt: null`, head `fbf0bff9b55e9a2c09734ab04268b2c2d42094c2`; remote main remains `22f994b3c47b7fcfc41bec86796b6370a32271b7`. This differs from the reported merge. Neither PR nor main was mutated. The local app worktree HEAD inspected was `ee8afaa65025c82f11f87f7f43aff2408145e7aa`; these are distinct source observations, not an instruction to reset another session.

GitHub lists **zero registered workflows** for `rodriveracom/zeoapp`. Native CI remains the inactive `ci/templates/operator-native.yml` template under the existing activation restriction; no activation was attempted. The [native acceptance plan](evidence/native-acceptance-plan.md) requires exact committed source in the approved isolated venue and separate real-window evidence.

Read-only local metadata reports `xcode-select -p` as `/Library/Developer/CommandLineTools`; installed `/Applications/Xcode.app` reports **27.0**, with macOS 27 SDKs. The required qualified route pins Xcode 26.3 build `17C529`, SDK 26.2 and hosted image `20260907.0337.1`. No matching installed Xcode was found. The previously observed Xcode 27 license block was not bypassed or retested through candidate execution. CLT selection does not waive the approved native build/test venue requirement. No approved native runner was discovered or contacted by this bounded read-only inspection.

## Evidence claims and remaining acceptance

The backend reviewer packet reports Newsroom `make verify`: 64 tests, none skipped, including eight controlled PostgreSQL 16.2 concurrency cases; five Python/Go intent vectors matched. It reports prior ZEOconnect validation of 201 tests and 91.56% coverage. These remain **backend-owner reported results**, not tests independently rerun for the app.

This task ran no candidate app/backend code, mock, native build, tests, provider call, migration or deployment. Native compilation, execution, UI assessment and connected acceptance remain pending. Actual acceptance still needs the agreed Runtime adapter/device enrollment, real proposal and acknowledged restart-safe edit, recoverable conflict, exact admitted Kit destination, durable decision removal from Today, retained operation, verified browser draft link, same-operation lost-response reconciliation and linked uncertainty/failure attention. Prepare the exact external-test packet before any remaining external-effect permission request; the mock, shared brief and merged backend PRs do not themselves authorize provider mutation.
