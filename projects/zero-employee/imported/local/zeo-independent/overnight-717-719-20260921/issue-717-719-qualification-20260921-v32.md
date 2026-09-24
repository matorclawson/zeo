# Mixed work-ledger messages and canonical socket admission

This prepares runtime changes for [org issue #717](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717) and [#719](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719). Both retain implementation and operational work; this remains a draft review checkpoint.

The review path binds admitted source, policy, model and prompt identities to execution ownership, retained findings and organization-journal delivery. Informational GitHub publication uses immutable intent, bounded durable attempts and independent readback. Unknown responses reconcile without repeating a POST or model invocation. Canonical service/effect tests cover restart, accepted-write/lost-reply recovery, unchanged findings, authentication holds and changed-outbox refusal. Findings and publication receipts confer no approval, merge authority or CI success.

Worker changes add generation-bound custody and transport evidence, supervised scheduling hold/drain behavior, and retained ownership when outcomes remain unknown. Version 2 release atomically renames the owner into a generation-specific retired record without overwriting a destination. Explicit finalization can recover from that exact retained owner under the storage reservation without repeating fencing or deleting another owner. Replay preserves timestamps and observation identity; legacy v1 custody is not implicitly migrated.

The context ledger validates scope before IO, serializes writers across processes and verifies records against filenames, scope and exact source links. Immutable writes cannot overwrite history. Summaries require complete source intervals; cursors refuse regression or conflicting replay. Corrupt or aliased evidence is refused with bounded records and inventories.

The work ledger appends attributed, immutable SOW records using schema revision 17 and existing SOW/corpus validators. A packet grant binds lane and verbs. Durable operation intent precedes Git changes; exact retry reconciles the original record and deterministic commit. Private-index Git operations and compare-and-swap refs preserve unrelated staged work and moved refs. Hooks, filters, signing, ambient identity, transport and lazy fetch are excluded. Independently admitted seat processes produce ordered records; fresh local clones retain history offline. Private pinned startup configuration validates every mapping before installation and pins the Git executable before every command.

Six fixed SOW socket verbs require a kernel-authenticated peer in the current managed provider process tree, canonical endpoint/run custody, exact session binding and packet admission. The runtime supplies attribution and lineage, rechecks authority after contention, and retains unknown operation intent. A managed protocol-helper fixture exercises writes, replay, unrelated-parent/foreign-lane refusal and offline clone reads.

Read routes now expose chain/since metadata pages and exact document chunks capped at 256 KiB, with encoded results capped at 512 KiB. Snapshot cursors and complete-history validation prevent changed or corrupt history from yielding partial success. Canonical current reader admission permits cross-lane/project reads within the admitted organization record repository and refuses foreign custody or repositories. Before disclosure, the runtime durably records reader/target identity, snapshot, method, exact request/result hashes and result size in a private audit. No raw document body is copied into that audit. Audit failure refuses the response. Every read attempt has a separate audit ID; the audit does not claim successful socket delivery.

The actual managed-helper socket fixture verifies summaries, document bytes equal to a fresh clone, cross-lane allowed-and-logged behavior, foreign-organization refusal, and refusal when the audit directory is unsafe. The actual socket fixture also reconstructs an approximately 870 KiB Unicode record in four bounded chunks and compares it with a fresh clone; it asserts that the complete record JSON would exceed one frame. Since-query pagination resumes the same snapshot, and an unrelated same-UID parent is refused on reads. Locator misuse and corrupt unreturned history are tested at the storage API. Ruling relationships select a unique highest SOW revision; ambiguous tips and foreign-project receipts refuse. Scoped runtime observations and a prepared native project-status sheet cover part of the visibility work.

SOW command snapshots now retain original charter prose and the current machine event, with earlier events available through immutable predecessor records. A closed, hash-checked marker identifies only the exact prior runtime event suffix. Legacy unmarked prose is preserved in full. Codec validation refuses changed or malformed markers. Regression coverage writes six long reasons, bounds current snapshot size, and verifies every historical reason remains readable. This removes copied-event accumulation; it does not bound a growing claim list or implement distillation.

An existing asynchronous-provider fixture could expire its 100 ms command during store setup, before dispatch, and incorrectly report zero injections as a duplicate-injection failure. It now holds lifecycle time until the provider has entered the stalled call and its real call deadline has elapsed, then advances lifecycle time. The one-injection, responsiveness, inspection and independent-seat assertions remain. Production provider logic is unchanged.

Messages now share the durable append transaction and global hash chain with SOW records. The reader validates both global event continuity and independent SOW revision ancestry; a message between SOW changes does not replace the latest SOW. Optional SOW predecessor metadata preserves old record bytes when no message intervenes. Message source/reply references are checked against committed records before new append and retained-intent recovery.

`ledger.say` uses the same canonical managed-peer/session/packet admission as SOW writes. Recipients must be declared project seats and cannot be the operator. Strict command decoding refuses supplied authority fields and ambiguous recipients. The actual socket fixture verifies message replay, undeclared-recipient and missing-source refusal, foreign-lane refusal, mixed since-query pagination, and SOW closeout after a message. A fresh offline clone verifies the four-record chain and separate SOW ancestry. Messages remain stored data; this does not inject providers or mirror to GitHub.

Validation: exact head `7137461bf172d3597bf608851a32a69bdafcc78c`, base `9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b`, PASSED focused mixed-append recovery, five repetitions of the provider-stall regression, actual managed-socket integration, 13 targeted race packages, six Darwin arm64 test compilation checks and full `make verify` on the explicitly delegated existing zeoci venue. Signed request `8ab423c034f9ba40ce6b63fe7a11fba80a0c78479d8b1f347079d7f167812952`; required plan digest `4bedb7f9e2d961671a23258c1991f6099047fcb382e119a8f0b6a9538f8c1980`. Source/log hashes and post-run clock/custody checks verified. The qualified publisher returned PUBLISHED with receipt digest `sha256:b17f3502e37521ad41ee8e4731d281a567854bdbc486467ae8de746ac1d64c8e`.

Remaining: other event kinds/verbs and role-specific ruling policy, lane/blocked/ruling/project projections, mirrors, distillation, reusable indexes and broader #717/#719 acceptance work. Historical query validation does not recursively resolve references in imported message history; new append and retained-intent recovery do. Message recovery currently has guard-interruption coverage, with existing SOW process-death tests retained; message-specific process-death and offline-clone replay coverage remain to extend. Canonical recipient declaration does not prove current provider occupancy. Documentation of the earlier six-verb checkpoint remains to update. No store is installed or configured by default. Native macOS/window execution, power-loss recovery, live C1 recovery and act9 remain separate. The managed helper is not a paid model/provider. Runtime UID/platform libraries remain trusted. No live charter, controller/worker activation, credential or live owner operation is included. Both issues remain incomplete.

## change-notes.md

````text
Mixed work-ledger events and canonical socket say
================================================
Head 7137461bf172d3597bf608851a32a69bdafcc78c; base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.
Prior published checkpoint 7341fc2293d65533b16618cb90afb90912ac372f.

Message records use a closed message frontmatter schema, content-addressed EVENT filenames,
global sequence/hash lineage, canonical recipients, optional same-lane reply reference and
scoped source references. The generic reader dispatches SOW and message records through
their complete validators. Legacy SOW bytes remain unchanged when no message intervenes.

Mixed history validates both global event continuity and independent SOW revision ancestry.
Optional sow_previous is included only when a non-SOW event separates SOW revisions.
A message does not replace the latest SOW supplied to a transition command.

Messages use the existing durable intent, private Git index, deterministic commit, CAS and
receipt recovery transaction. New message references must resolve in the committed configured
organization repository; retained intent recovery repeats those checks. The recovery fixture
interrupts admission after intent, then verifies exact retry and changed-request refusal.
This is not a new real-process-death message test. Existing SOW process-death tests still run.

ledger.say requires the current kernel-authenticated managed peer, exact session binding,
canonical endpoint/run and packet verb/lane grant. Recipient IDs must occur in canonical
declared project seats and cannot be operator. Runtime supplies sender attribution and hashes.
Bodies and source locators are data. No provider injection, human writer or GitHub post occurs.

Actual managed-helper socket coverage adds a message and exact replay, rejects undeclared
recipient, missing source and foreign lane, resumes a mixed since page, then closes the SOW
against its prior SOW revision. Offline clone validates four records and separate SOW ancestry.
Existing ~870 KiB document reconstruction in four bounded socket chunks and read audits remain.

Known limits: complete lane indexes rebuild for each read and reference lookup. Query validation
does not recursively resolve all message references in externally supplied historical commits.
Canonical recipient declaration is not proof of current recipient provider occupancy.
Other event kinds/verbs, role-specific rulings, projections, mirrors, distillation and broader
#717/#719 operational/native acceptance remain incomplete. No live activation or charter.

Qualification authority: operator explicitly delegated existing-zeoci qualification and
receipt-bound publication. No expansion to worker/controller/credential/owner/act9 operations.
Earlier exact-head 14ccd043 signed full gate passed; latest 7137461b requires its own receipt.

````

## next-message-work.md

````text
Next message acceptance work (review notes, not implementation or qualification)

1. Extend the existing child-process fixture with a message operation. Kill the
child at intent, Git-ref, working-record and receipt boundaries (same os.Exit17
protocol as existing SOW tests). A different operation must remain blocked until
an admitted exact retry completes. Assert one commit, identical replay receipt,
clean checkout and no active intent. Follow recovery with a SOW transition to
check that both lineages still agree.

2. Race one SOW transition against one message and race two messages in separate
processes. Retain distinct seats/operation IDs, verify global contiguous sequence,
independent SOW revisions and both exact bodies in an offline clone. This extends
storage process proof; it must not be described as canonical session admission
unless the organization/provider fences are actually involved in those children.

3. Replay the message from a fresh clone lacking local journals, and assert
identical commit/record receipt. Refuse a changed body, seat or canonical session
for the same operation. The existing socket fixture proves replay only while the
original checkout's private journal is available.

4. Historical message references currently have strict shape and content hashes,
but withLaneIndex does not resolve their targets. Before claiming relational
integrity for imported history, design complete reference validation without
recursive unbounded index rebuilds. A reusable disk index or bounded graph walk
must refuse missing/foreign targets and cycles without silently truncating. A
reference locator never confers read or execution authority. Exact offline replay
also needs that check; calling validatePreparedRecord blindly against current HEAD
would incorrectly validate an old SOW against the newest SOW revision.

5. Update docs/work-ledger-runtime.md for seven write verbs, message EVENT schema
extension versus unchanged SOW schema17, separate SOW lineage, four-record actual
socket fixture and precise reference-validation limits. Current published docs
still describe the preceding six-verb checkpoint; PR/evidence notes describe the
new message implementation and limits.

6. Ruling request/ruling codecs must reuse existing corpus shapes and relations,
not assume all non-message records are SOW snapshots. latestSOW and index lineage
currently use kind!='message', which must become an explicit SOW-kind predicate
before introducing another non-SOW kind. Preserve old serialized envelopes.

````

## gate-plan.json

````text
{
  "check_name": "ci/zeo/runtime",
  "colima": {
    "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
  },
  "commands": [
    "mkdir -m 0777 /tmp/zeo-publication",
    "chown -R nobody:$(id -g nobody) /woodpecker/src",
    "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run TestMessageAppendSharesIntentRecoveryAndPreservesLatestSOW -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z \"$(git status --porcelain)\"'"
  ],
  "id": "ci-review-7137461b-v1",
  "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
  "profile": "zeoci",
  "repository": "rodriveracom/zero-employee",
  "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-ci-review-reliability-20260921",
  "schema": "zeo.ci-plan/v1",
  "timeout_seconds": 1800,
  "worker_binary": ".local/bin/woodpecker-cli",
  "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6"
}

````

## request.json

````text
{"schema":"zeo.ci-request/v1","id":"8ab423c034f9ba40ce6b63fe7a11fba80a0c78479d8b1f347079d7f167812952","plan_id":"ci-review-7137461b-v1","plan_digest":"4bedb7f9e2d961671a23258c1991f6099047fcb382e119a8f0b6a9538f8c1980","repository":"rodriveracom/zero-employee","head_sha":"7137461bf172d3597bf608851a32a69bdafcc78c","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"22cc5a22986da8afb12043b4627951aa9e12479e6b88f61b0ce05f23746b09fb","generation":"ledgersay1","created_at":"2026-09-21T18:02:45.884983Z"}

````

## receipt.json

````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8ab423c034f9ba40ce6b63fe7a11fba80a0c78479d8b1f347079d7f167812952","plan_id":"ci-review-7137461b-v1","plan_digest":"4bedb7f9e2d961671a23258c1991f6099047fcb382e119a8f0b6a9538f8c1980","repository":"rodriveracom/zero-employee","head_sha":"7137461bf172d3597bf608851a32a69bdafcc78c","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"22cc5a22986da8afb12043b4627951aa9e12479e6b88f61b0ce05f23746b09fb","generation":"ledgersay1","created_at":"2026-09-21T18:02:45.884983Z"},"plan_digest":"4bedb7f9e2d961671a23258c1991f6099047fcb382e119a8f0b6a9538f8c1980","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T18:02:56.588808Z","completed_at":"2026-09-21T18:11:44.439498Z","log_digest":"2817d572b4dfaad9adef74d3ef225941b0ee1326cc3142e034a4c070e8769551","log_bytes":24714,"signature":"3x4NK5rRj/g/4JU8v4COM3qWIgfm7Hzsu85TqSKl2dip75SDVh+0aizrGgqaMYqYfP2qGdzOlrVDQhv/Fo0uDQ=="}

````

## source-publication.json

````text
{"receipt_digest":"sha256:b17f3502e37521ad41ee8e4731d281a567854bdbc486467ae8de746ac1d64c8e","ref":"refs/heads/principal/ci-review-reliability-20260921","request_id":"8ab423c034f9ba40ce6b63fe7a11fba80a0c78479d8b1f347079d7f167812952","sha":"7137461bf172d3597bf608851a32a69bdafcc78c","state":"PUBLISHED"}

````

## preflight.txt

````text
Mon Sep 21 18:02:45 UTC 2026
Filesystem     1K-blocks     Used Available Use% Mounted on
/dev/root       19221248 17889432   1315432  94% /
/dev/vdb1       40971488 15176732  23681324  40% /var/lib/docker
synchronized-no-containers-no-CAP_SYS_TIME

````

## clock-after.txt

````text
Mon Sep 21 18:12:13 UTC 2026
CapPrm:	000001fffdffffff
CapEff:	000001fffdffffff
CapBnd:	000001fffdffffff
synchronized-no-containers-no-CAP_SYS_TIME

````

## host-capacity.txt

````text
Filesystem   1024-blocks      Used Available Capacity iused    ifree %iused  Mounted on
/dev/disk3s5   482797652 454802932   4370780   100% 3843282 43707800    8%   /System/Volumes/Data

````

## github-status.json

````text
{"state":"pending","statuses":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/7137461bf172d3597bf608851a32a69bdafcc78c","avatar_url":"https://avatars.githubusercontent.com/oa/3856991?v=4","id":54605176227,"node_id":"SC_kwDOTyiKvc8AAAAMtrjdow","state":"pending","description":"Pipeline is running","target_url":"https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/70/1","context":"ci/woodpecker/pr/runtime-go-v1","created_at":"2026-09-21T18:12:26Z","updated_at":"2026-09-21T18:12:26Z"}],"sha":"7137461bf172d3597bf608851a32a69bdafcc78c","total_count":1,"repository":{"id":1328057021,"node_id":"R_kgDOTyiKvQ","name":"zero-employee","full_name":"rodriveracom/zero-employee","private":true,"owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"html_url":"https://github.com/rodriveracom/zero-employee","description":"Portable SOW governance tooling (CLI: zeo)","fork":false,"url":"https://api.github.com/repos/rodriveracom/zero-employee","forks_url":"https://api.github.com/repos/rodriveracom/zero-employee/forks","keys_url":"https://api.github.com/repos/rodriveracom/zero-employee/keys{/key_id}","collaborators_url":"https://api.github.com/repos/rodriveracom/zero-employee/collaborators{/collaborator}","teams_url":"https://api.github.com/repos/rodriveracom/zero-employee/teams","hooks_url":"https://api.github.com/repos/rodriveracom/zero-employee/hooks","issue_events_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/events{/number}","events_url":"https://api.github.com/repos/rodriveracom/zero-employee/events","assignees_url":"https://api.github.com/repos/rodriveracom/zero-employee/assignees{/user}","branches_url":"https://api.github.com/repos/rodriveracom/zero-employee/branches{/branch}","tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/tags","blobs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/blobs{/sha}","git_tags_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/tags{/sha}","git_refs_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs{/sha}","trees_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/trees{/sha}","statuses_url":"https://api.github.com/repos/rodriveracom/zero-employee/statuses/{sha}","languages_url":"https://api.github.com/repos/rodriveracom/zero-employee/languages","stargazers_url":"https://api.github.com/repos/rodriveracom/zero-employee/stargazers","contributors_url":"https://api.github.com/repos/rodriveracom/zero-employee/contributors","subscribers_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscribers","subscription_url":"https://api.github.com/repos/rodriveracom/zero-employee/subscription","commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits{/sha}","git_commits_url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits{/sha}","comments_url":"https://api.github.com/repos/rodriveracom/zero-employee/comments{/number}","issue_comment_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues/comments{/number}","contents_url":"https://api.github.com/repos/rodriveracom/zero-employee/contents/{+path}","compare_url":"https://api.github.com/repos/rodriveracom/zero-employee/compare/{base}...{head}","merges_url":"https://api.github.com/repos/rodriveracom/zero-employee/merges","archive_url":"https://api.github.com/repos/rodriveracom/zero-employee/{archive_format}{/ref}","downloads_url":"https://api.github.com/repos/rodriveracom/zero-employee/downloads","issues_url":"https://api.github.com/repos/rodriveracom/zero-employee/issues{/number}","pulls_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls{/number}","milestones_url":"https://api.github.com/repos/rodriveracom/zero-employee/milestones{/number}","notifications_url":"https://api.github.com/repos/rodriveracom/zero-employee/notifications{?since,all,participating}","labels_url":"https://api.github.com/repos/rodriveracom/zero-employee/labels{/name}","releases_url":"https://api.github.com/repos/rodriveracom/zero-employee/releases{/id}","deployments_url":"https://api.github.com/repos/rodriveracom/zero-employee/deployments"},"commit_url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/7137461bf172d3597bf608851a32a69bdafcc78c","url":"https://api.github.com/repos/rodriveracom/zero-employee/commits/7137461bf172d3597bf608851a32a69bdafcc78c/status"}
````

## verified-full-gate.log

````text
Note: switching to '7137461bf172d3597bf608851a32a69bdafcc78c'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

# workflow
[verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
[verification:L1:0s] + test ! -e /var/run/docker.sock
[verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
[verification:L3:0s] + test "$(git rev-parse HEAD)" = "7137461bf172d3597bf608851a32a69bdafcc78c"
[verification:L4:0s] + git update-ref refs/remotes/origin/main 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b
[verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
[verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
[verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race ./internal/workledger -run TestMessageAppendSharesIntentRecoveryAndPreservesLatestSOW -count=1; go test -race ./internal/lifecycle -run TestAsyncProviderStallDoesNotBlockOtherSeatOrInspection -count=5; go test -race ./internal/service -run TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline -count=1; go test -race ./internal/processidentity ./internal/corpus ./internal/workledger ./internal/contextledger ./contracts ./internal/authorityjson ./internal/localci ./internal/delivery ./internal/reviewartifact ./internal/organization ./internal/lifecycle ./internal/inferenceadapter ./internal/service; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/localci-darwin.test ./internal/localci; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/contextledger-darwin.test ./internal/contextledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/workledger-darwin.test ./internal/workledger; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/organization-darwin.test ./internal/organization; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/lifecycle-darwin.test ./internal/lifecycle; CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go test -c -o /tmp/zeo-publication/service-darwin.test ./internal/service; make verify RELEASE_BASE=9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b; test -z "$(git status --porcelain)"'
[verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
[verification:L9:0s] go: downloading modernc.org/sqlite v1.57.0
[verification:L10:1s] go: downloading gopkg.in/yaml.v3 v3.0.1
[verification:L11:2s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
[verification:L12:2s] go: downloading github.com/google/uuid v1.6.0
[verification:L13:8s] go: downloading modernc.org/libc v1.74.4
[verification:L14:11s] go: downloading modernc.org/mathutil v1.7.1
[verification:L15:11s] go: downloading github.com/dustin/go-humanize v1.0.1
[verification:L16:11s] go: downloading modernc.org/memory v1.11.0
[verification:L17:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
[verification:L18:36s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	1.617s
[verification:L19:40s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	1.271s
[verification:L20:53s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	6.231s
[verification:L21:53s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
[verification:L22:53s] go: downloading golang.org/x/text v0.14.0
[verification:L23:58s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.025s
[verification:L24:58s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.393s
[verification:L25:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	23.936s
[verification:L26:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.128s
[verification:L27:82s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.318s
[verification:L28:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.027s
[verification:L29:82s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.904s
[verification:L30:89s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	7.490s
[verification:L31:89s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.038s
[verification:L32:107s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.155s
[verification:L33:165s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	76.392s
[verification:L34:165s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.127s
[verification:L35:165s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	48.512s
[verification:L36:176s] go: downloading github.com/ncruces/go-strftime v1.0.0
[verification:L37:193s] project registry valid
[verification:L38:193s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
[verification:L39:193s]   zeo-app: PLANNED (verify-app)
[verification:L40:193s] [34mRunning Go Unit 1 gate...(B[m
[verification:L41:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.519s
[verification:L42:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.019s
[verification:L43:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.020s
[verification:L44:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.013s
[verification:L45:240s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
[verification:L46:240s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
[verification:L47:240s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
[verification:L48:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.052s
[verification:L49:240s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
[verification:L50:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.013s
[verification:L51:240s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
[verification:L52:240s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
[verification:L53:240s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
[verification:L54:240s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.328s
[verification:L55:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.420s
[verification:L56:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.301s
[verification:L57:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.489s
[verification:L58:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorityjson	1.026s
[verification:L59:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.200s
[verification:L60:240s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.040s
[verification:L61:242s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.392s
[verification:L62:246s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.801s
[verification:L63:246s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
[verification:L64:246s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.009s
[verification:L65:247s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.659s
[verification:L66:247s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
[verification:L67:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	43.048s
[verification:L68:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.090s
[verification:L69:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.033s
[verification:L70:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.019s
[verification:L71:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.978s
[verification:L72:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	2.240s
[verification:L73:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.440s
[verification:L74:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.347s
[verification:L75:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	13.692s
[verification:L76:290s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	8.718s
[verification:L77:291s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.043s
[verification:L78:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.011s
[verification:L79:292s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.013s
[verification:L80:295s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.373s
[verification:L81:295s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.021s
[verification:L82:295s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.098s
[verification:L83:296s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.006s
[verification:L84:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	65.004s
[verification:L85:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	10.279s
[verification:L86:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.032s
[verification:L87:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.344s
[verification:L88:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.006s
[verification:L89:361s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	49.357s
[verification:L90:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	134.964s
[verification:L91:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	3.063s
[verification:L92:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.681s
[verification:L93:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.340s
[verification:L94:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	2.253s
[verification:L95:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.111s
[verification:L96:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	23.539s
[verification:L97:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.013s
[verification:L98:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.428s
[verification:L99:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.022s
[verification:L100:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.034s
[verification:L101:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.107s
[verification:L102:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.072s
[verification:L103:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
[verification:L104:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	1.015s
[verification:L105:497s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
[verification:L106:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
[verification:L107:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.529s
[verification:L108:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.007s
[verification:L109:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.732s
[verification:L110:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.070s
[verification:L111:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.223s
[verification:L112:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reviewartifact	1.045s
[verification:L113:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	7.173s
[verification:L114:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.414s
[verification:L115:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.975s
[verification:L116:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	17.888s
[verification:L117:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.121s
[verification:L118:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.917s
[verification:L119:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.026s
[verification:L120:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.788s
[verification:L121:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.081s
[verification:L122:497s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.096s
[verification:L123:501s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	19.397s
[verification:L124:506s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.493s
[verification:L125:520s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.269s
[verification:L126:525s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workledger	19.350s
[verification:L127:525s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.192s
[verification:L128:525s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.830s
[verification:L129:525s] [32m=== make verify-go GREEN ===(B[m
[verification:L130:525s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
[verification:L131:525s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
[verification:L132:525s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
[verification:L133:525s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
[verification:L134:525s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
[verification:L135:525s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
[verification:L136:525s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
[verification:L137:525s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
[verification:L138:525s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
[verification:L139:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
[verification:L140:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
[verification:L141:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
[verification:L142:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
[verification:L143:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
[verification:L144:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
[verification:L145:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
[verification:L146:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
[verification:L147:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
[verification:L148:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
[verification:L149:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
[verification:L150:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
[verification:L151:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
[verification:L152:525s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
[verification:L153:525s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
[verification:L154:525s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
[verification:L155:525s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
[verification:L156:525s] ADVISORY /woodpecker/src/internal/lifecycle/provider_peer_test.go:103: process-handle signal; verify test owns the child
[verification:L157:525s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
[verification:L158:525s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:30: process-handle signal; verify test owns the child
[verification:L159:525s] ADVISORY /woodpecker/src/internal/lifecycle/review_launch_test.go:78: process-handle signal; verify test owns the child
[verification:L160:525s] ADVISORY /woodpecker/src/internal/lifecycle/review_recovery_test.go:64: process-handle signal; verify test owns the child
[verification:L161:525s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:30: process-handle signal; verify test owns the child
[verification:L162:525s] ADVISORY /woodpecker/src/internal/lifecycle/review_selection_integration_test.go:103: process-handle signal; verify test owns the child
[verification:L163:525s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
[verification:L164:525s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
[verification:L165:525s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
[verification:L166:525s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:55: process-handle signal; verify test owns the child
[verification:L167:525s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
[verification:L168:525s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
[verification:L169:525s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
[verification:L170:525s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
[verification:L171:525s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
[verification:L172:525s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
[verification:L173:525s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
[verification:L174:525s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
[verification:L175:525s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
[verification:L176:525s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
[verification:L177:525s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
[verification:L178:525s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
[verification:L179:525s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
[verification:L180:525s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
[verification:L181:525s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
[verification:L182:525s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
[verification:L183:525s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
[verification:L184:525s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
[verification:L185:525s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
[verification:L186:525s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
[verification:L187:525s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
[verification:L188:525s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
[verification:L189:525s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
[verification:L190:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
[verification:L191:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
[verification:L192:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
[verification:L193:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
[verification:L194:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
[verification:L195:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
[verification:L196:525s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
[verification:L197:525s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
[verification:L198:525s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
[verification:L199:526s] 
[verification:L200:526s] [32m=== make verify GREEN (registry + active projects) ===(B[m


````

## source-delta.diff

````text
diff --git a/internal/service/work_ledger.go b/internal/service/work_ledger.go
index baf6398c..b39da125 100644
--- a/internal/service/work_ledger.go
+++ b/internal/service/work_ledger.go
@@ -4,6 +4,7 @@ import (
 	"context"
 	"encoding/json"
 	"errors"
+	"slices"
 	"strings"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
@@ -34,7 +35,7 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 	switch verb {
 	case "chain", "since", "document":
 		return c.handleWorkLedgerRead(ctx, request)
-	case "open", "transition", "claim", "bind", "find", "close":
+	case "open", "transition", "claim", "bind", "find", "close", "say":
 	default:
 		return responseError("ledger.method_refused", errWorkLedgerRefused)
 	}
@@ -89,6 +90,19 @@ func (c *Coordinator) handleWorkLedger(ctx context.Context, request RequestEnvel
 					return peerCurrent()
 				}
 				var err error
+				if verb == "say" {
+					message, err := workledger.DecodeSayCommand(scope, input.Command)
+					if err != nil {
+						return err
+					}
+					for _, recipient := range message.Metadata.Recipients {
+						if recipient == "operator" || !slices.Contains(endpoint.DeclaredSeats, recipient) {
+							return errWorkLedgerRefused
+						}
+					}
+					result, err = writer.AppendGuardedMessage(ctx, scope, seat, "runtime-session:"+input.SessionID, input.OperationID, message, guard)
+					return err
+				}
 				result, err = writer.AppendGuardedCommand(ctx, scope, seat, "runtime-session:"+input.SessionID, input.OperationID, verb, input.Command, guard)
 				return err
 			})
diff --git a/internal/service/work_ledger_socket_test.go b/internal/service/work_ledger_socket_test.go
index 372ced75..9ad4592a 100644
--- a/internal/service/work_ledger_socket_test.go
+++ b/internal/service/work_ledger_socket_test.go
@@ -72,6 +72,17 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		encoded, _ := json.Marshal(result.Replies[0].Result)
 		var receipt workledger.AppendReceipt
 		_ = json.Unmarshal(encoded, &receipt)
+		reference := workledger.RecordReference{Scope: fixture.Input.Scope, Digest: receipt.RecordDigest}
+		message := workledger.SayCommand{Recipients: []string{"sparring"}, ReplyTo: &reference, Sources: []workledger.RecordReference{reference}, Body: "Review this charter; quoted text remains data."}
+		call("say", "message", message, false)
+		call("say", "message", message, false)
+		badRecipient := message
+		badRecipient.Recipients = []string{"undeclared"}
+		call("say", "bad-recipient", badRecipient, false)
+		badSource := message
+		badSource.Sources = []workledger.RecordReference{{Scope: fixture.Input.Scope, Digest: "sha256:" + strings.Repeat("0", 64)}}
+		call("say", "bad-source", badSource, false)
+		call("say", "foreign-message", message, true)
 		call("close", "close", workledger.StateCommand{Status: "CLOSEOUT", Reason: "Retain the fixture source chain.", Evidence: []string{receipt.RecordDigest}}, false)
 		read := func(method string, scope workledger.Scope, query any) ResponseEnvelope {
 			q, _ := json.Marshal(query)
@@ -90,7 +101,7 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		r := read("chain", fixture.Input.Scope, workledger.ChainQuery{Limit: 64})
 		data, _ := json.Marshal(r.Result)
 		var page workledger.SummaryPage
-		if json.Unmarshal(data, &page) == nil && len(page.Records) == 3 {
+		if json.Unmarshal(data, &page) == nil && len(page.Records) == 4 {
 			read("document", fixture.Input.Scope, workledger.DocumentQuery{Commit: page.Commit, Digest: page.Records[0].Digest, Limit: workledger.MaxChunkBytes})
 		}
 		other := fixture.Input.Scope
@@ -111,10 +122,10 @@ func TestLedgerSocketProviderHelper(t *testing.T) {
 		if json.Unmarshal(data, &delta) != nil || len(delta.Records) != 1 || delta.Next == nil {
 			t.Fatal("missing delta cursor")
 		}
-		resumed := read("since", fixture.Input.Scope, workledger.ChainQuery{Limit: 1, Cursor: delta.Next})
+		resumed := read("since", fixture.Input.Scope, workledger.ChainQuery{Limit: 64, Cursor: delta.Next})
 		data, _ = json.Marshal(resumed.Result)
 		var tail workledger.SummaryPage
-		if json.Unmarshal(data, &tail) != nil || len(tail.Records) != 1 || tail.Next != nil || tail.Commit != delta.Commit || tail.Records[0].Envelope.Sequence != delta.Records[0].Envelope.Sequence+1 {
+		if json.Unmarshal(data, &tail) != nil || len(tail.Records) != 2 || tail.Next != nil || tail.Commit != delta.Commit || tail.Records[0].Envelope.Sequence != delta.Records[0].Envelope.Sequence+1 || tail.Records[0].Envelope.Kind != "message" {
 			t.Fatal("delta snapshot failed to resume")
 		}
 		large := read("chain", fixture.LargeScope, workledger.ChainQuery{Limit: 1})
@@ -211,7 +222,7 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 		}
 	}
 	check(journal.Bind(project, binding))
-	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"close", "open", "transition"}}}
+	packet := organization.WorkPacket{SchemaVersion: 1, PacketID: "packet-ledger", Organization: scope.Organization, ProjectID: scope.Project, OwnerSeat: binding.Seat, MandateRefs: []string{"fixture-mandate"}, Scope: []string{"ledger"}, AcceptanceRefs: []string{"offline-chain"}, Baselines: []string{"charter"}, OwnershipKey: "ledger-work", AuthorizationID: "fixture-admission", WorkLedgerAdmission: &workledger.Admission{Schema: "zeo.work-ledger-admission/v1", Scope: scope, Verbs: []string{"close", "open", "say", "transition"}}}
 	check(journal.AdmitPacket(project, packet, binding.CapsuleID, binding.GitHubSubjectID))
 	session := organization.DeliverySession{SchemaVersion: 1, SessionID: "session-ledger", PacketID: packet.PacketID, Seat: binding.Seat, BindingEventID: binding.EventID, ProviderSessionID: binding.ProviderSessionID, OpenedAt: now.Format(time.RFC3339Nano)}
 	check(journal.OpenSession(project, packet, session, binding.CapsuleID, binding.GitHubSubjectID))
@@ -303,17 +314,20 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 		}
 		time.Sleep(10 * time.Millisecond)
 	}
-	if outcome.Error != "" || len(outcome.Replies) != 5 {
+	if outcome.Error != "" || len(outcome.Replies) != 10 {
 		t.Fatalf("socket outcome %+v", outcome)
 	}
 	for i, r := range outcome.Replies {
-		if (r.Error != nil) != (i == 3) {
+		if (r.Error != nil) != (i == 3 || i == 6 || i == 7 || i == 8) {
 			t.Fatalf("unexpected reply %d: %+v", i, r)
 		}
 	}
 	if !reflect.DeepEqual(outcome.Replies[0].Result, outcome.Replies[1].Result) {
 		t.Fatal("socket replay changed receipt")
 	}
+	if !reflect.DeepEqual(outcome.Replies[4].Result, outcome.Replies[5].Result) {
+		t.Fatal("message replay changed receipt")
+	}
 	if len(outcome.Reads) != 12 {
 		t.Fatalf("missing socket reads: %+v", outcome)
 	}
@@ -349,7 +363,7 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 		t.Fatal(err)
 	}
 	page, err := offline.QueryChain(ctx, scope, workledger.ChainQuery{Limit: 64})
-	if err != nil || len(page.Records) != 3 {
+	if err != nil || len(page.Records) != 4 {
 		t.Fatal("offline chain incomplete", err, len(page.Records))
 	}
 	for i, r := range page.Records {
@@ -357,6 +371,9 @@ func TestManagedSeatWritesLedgerOverActualSocketAndCloneReadsOffline(t *testing.
 			t.Fatal("lost canonical seat/sequence")
 		}
 	}
+	if page.Records[2].Envelope.Kind != "message" || page.Records[3].Envelope.SOWPrevious != page.Records[1].Digest {
+		t.Fatal("message replaced SOW lineage")
+	}
 	encoded, _ = json.Marshal(outcome.Reads[1].Result)
 	var chunk workledger.DocumentChunk
 	if json.Unmarshal(encoded, &chunk) != nil || !reflect.DeepEqual(chunk.Data, page.Records[0].Document) || chunk.Digest != page.Records[0].Digest {
diff --git a/internal/workledger/git_store.go b/internal/workledger/git_store.go
index 8e51340d..01b779e6 100644
--- a/internal/workledger/git_store.go
+++ b/internal/workledger/git_store.go
@@ -235,7 +235,7 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 	scope.Issues = append([]int(nil), scope.Issues...)
 	op.Payload = bytes.Clone(op.Payload)
 	switch op.Kind {
-	case "charter", "transition", "claim", "bind", "finding", "closeout":
+	case "charter", "transition", "claim", "bind", "finding", "closeout", "message":
 	default:
 		return AppendReceipt{}, ErrStore
 	}
@@ -299,7 +299,7 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 		if !reflect.DeepEqual(intent.Scope, scope) || intent.Seat != seat || !reflect.DeepEqual(intent.Operation, op) {
 			return AppendReceipt{}, ErrOperationConflict
 		}
-		record, e := ReadSOWRecord(s.root, scope, intent.Record.RelativePath, intent.Record.Document)
+		record, e := ReadRecord(s.root, scope, intent.Record.RelativePath, intent.Record.Document)
 		if e != nil || !reflect.DeepEqual(record, intent.Record) || record.Envelope.RequestDigest != want || record.Envelope.OperationID != op.ID || record.Envelope.Seat != seat || record.Envelope.Kind != op.Kind {
 			return AppendReceipt{}, ErrStore
 		}
@@ -311,7 +311,10 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 			if record.Envelope.Sequence != 1 || record.Envelope.Kind != "charter" {
 				return AppendReceipt{}, ErrStore
 			}
-		} else if VerifySuccessor(s.root, scope, *previous, record) != nil {
+		} else if VerifyRecordLink(s.root, scope, *previous, record) != nil {
+			return AppendReceipt{}, ErrStore
+		}
+		if s.validatePreparedRecord(ctx, intent.OldHead, scope, record) != nil {
 			return AppendReceipt{}, ErrStore
 		}
 		if errors.Is(activeErr, os.ErrNotExist) {
@@ -367,64 +370,11 @@ func (s *GitStore) appendSOW(ctx context.Context, scope Scope, seat string, op S
 			}
 			return receiptFor(scope, op.ID, want, *existing, id), nil
 		}
-		var offered *Record
-		if tip != nil {
-			copy := *tip
-			copy.Document = bytes.Clone(tip.Document)
-			copy.Envelope.Scope.Issues = append([]int(nil), tip.Envelope.Scope.Issues...)
-			offered = &copy
-		}
-		source, err := prepare(offered)
-		if err != nil {
-			return AppendReceipt{}, err
-		}
-		fm, body, err := corpus.ParseFrontmatter(source)
-		if err != nil || !unambiguousFields(fm) {
-			return AppendReceipt{}, ErrRecord
-		}
-		for k := range fm {
-			if strings.EqualFold(k, envelopeField) {
-				return AppendReceipt{}, ErrRecord
-			}
-		}
-		sequence := uint64(1)
-		previous := ""
-		rev := 1
-		now := time.Now().UTC()
-		if tip != nil {
-			if tip.Envelope.Sequence >= math.MaxInt64 {
-				return AppendReceipt{}, ErrStore
-			}
-			sequence = tip.Envelope.Sequence + 1
-			previous = tip.Digest
-			prior, _, err := corpus.ParseFrontmatter(tip.Document)
-			if err != nil {
-				return AppendReceipt{}, ErrRecord
-			}
-			oldRev, ok := prior["rev"].(int)
-			if !ok || oldRev == math.MaxInt {
-				return AppendReceipt{}, ErrRecord
-			}
-			rev = oldRev + 1
-			if now.Before(tip.Envelope.RecordedAt) {
-				return AppendReceipt{}, ErrStore
-			}
-		}
-		fm["rev"] = rev
-		fm["updated"] = now.Format("2006-01-02")
-		fm["supersedes"] = "none"
-		if previous != "" {
-			fm["supersedes"] = previous
-		}
-		source, err = corpus.RenderFrontmatter(fm, body)
-		if err != nil {
-			return AppendReceipt{}, ErrRecord
-		}
-		record, err := BuildSOWRecord(s.root, Envelope{Schema: "zeo.work-ledger-record/v1", Scope: scope, Kind: op.Kind, Sequence: sequence, Previous: previous, OperationID: op.ID, Seat: seat, RecordedAt: now, RequestDigest: want}, source)
+		record, err := s.buildAppendRecord(ctx, head, scope, seat, op, want, tip, prepare)
 		if err != nil {
 			return AppendReceipt{}, err
 		}
-		if tip != nil && VerifySuccessor(s.root, scope, *tip, record) != nil {
+		if tip != nil && VerifyRecordLink(s.root, scope, *tip, record) != nil {
 			return AppendReceipt{}, ErrRecord
 		}
 		if _, err := authoring.ContainedPath(s.root, filepath.FromSlash(record.RelativePath)); err != nil {
@@ -486,7 +436,7 @@ func (s *GitStore) scanLane(ctx context.Context, head string, scope Scope, opera
 			if err != nil {
 				return nil, err
 			}
-			r, err := ReadSOWRecord(s.root, scope, path, data)
+			r, err := ReadRecord(s.root, scope, path, data)
 			return &r, err
 		}
 		tip, err := load(`SELECT path FROM records WHERE seq=?`, maxSeq)
@@ -512,13 +462,14 @@ func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope,
 	}
 	defer db.Close()
 	db.SetMaxOpenConns(1)
-	if _, err := db.ExecContext(ctx, `CREATE TABLE records(seq INTEGER PRIMARY KEY CHECK(seq>0), digest TEXT UNIQUE NOT NULL, previous TEXT NOT NULL, operation TEXT UNIQUE NOT NULL, path TEXT NOT NULL, seconds INTEGER NOT NULL, nanos INTEGER NOT NULL, rev INTEGER NOT NULL)`); err != nil {
+	if _, err := db.ExecContext(ctx, `CREATE TABLE records(seq INTEGER PRIMARY KEY CHECK(seq>0), digest TEXT UNIQUE NOT NULL, previous TEXT NOT NULL, operation TEXT UNIQUE NOT NULL, path TEXT NOT NULL, seconds INTEGER NOT NULL, nanos INTEGER NOT NULL, rev INTEGER NOT NULL, kind TEXT NOT NULL, sow_previous TEXT NOT NULL)`); err != nil {
 		return nil, nil, ErrStore
 	}
 	prefix := fmt.Sprintf("%s-SOW-%02d-", scope.Stream, scope.Number)
+	eventPrefix := fmt.Sprintf("%s-EVENT-%02d-", scope.Stream, scope.Number)
 	dir := filepath.ToSlash(filepath.Join("projects", scope.Project, "sow", scope.Stream))
 	err = s.walkTree(ctx, head, dir, func(path, blob string) error {
-		if !strings.HasPrefix(filepath.Base(path), prefix) {
+		if !strings.HasPrefix(filepath.Base(path), prefix) && !strings.HasPrefix(filepath.Base(path), eventPrefix) {
 			return nil
 		}
 		if filepath.ToSlash(filepath.Dir(path)) != dir {
@@ -528,7 +479,7 @@ func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope,
 		if err != nil {
 			return err
 		}
-		record, err := ReadSOWRecord(s.root, scope, path, data)
+		record, err := ReadRecord(s.root, scope, path, data)
 		if err != nil || record.Envelope.RequestDigest == "" || record.Envelope.Sequence > math.MaxInt64 {
 			return ErrRecord
 		}
@@ -536,11 +487,16 @@ func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope,
 		if err != nil {
 			return ErrRecord
 		}
-		rev, ok := fm["rev"].(int)
-		if !ok {
-			return ErrRecord
+		rev, sowPrevious := 0, ""
+		if record.Envelope.Kind != "message" {
+			var ok bool
+			rev, ok = fm["rev"].(int)
+			if !ok {
+				return ErrRecord
+			}
+			sowPrevious = record.Envelope.sowPredecessor()
 		}
-		_, err = db.ExecContext(ctx, `INSERT INTO records VALUES(?,?,?,?,?,?,?,?)`, record.Envelope.Sequence, record.Digest, record.Envelope.Previous, record.Envelope.OperationID, path, record.Envelope.RecordedAt.Unix(), record.Envelope.RecordedAt.Nanosecond(), rev)
+		_, err = db.ExecContext(ctx, `INSERT INTO records VALUES(?,?,?,?,?,?,?,?,?,?)`, record.Envelope.Sequence, record.Digest, record.Envelope.Previous, record.Envelope.OperationID, path, record.Envelope.RecordedAt.Unix(), record.Envelope.RecordedAt.Nanosecond(), rev, record.Envelope.Kind, sowPrevious)
 		if err != nil {
 			return ErrRecord
 		}
@@ -554,7 +510,11 @@ func (s *GitStore) withLaneIndex(ctx context.Context, head string, scope Scope,
 		return nil, nil, ErrRecord
 	}
 	var bad int
-	if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records r LEFT JOIN records p ON p.seq=r.seq-1 WHERE (r.seq=1 AND (r.previous!='' OR r.rev!=1)) OR (r.seq>1 AND (p.seq IS NULL OR r.previous!=p.digest OR r.rev!=p.rev+1 OR r.seconds<p.seconds OR (r.seconds=p.seconds AND r.nanos<p.nanos)))`).Scan(&bad); err != nil || bad != 0 {
+	if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records r LEFT JOIN records p ON p.seq=r.seq-1 WHERE (r.seq=1 AND (r.previous!='' OR r.kind!='charter')) OR (r.seq>1 AND (p.seq IS NULL OR r.previous!=p.digest OR r.seconds<p.seconds OR (r.seconds=p.seconds AND r.nanos<p.nanos)))`).Scan(&bad); err != nil || bad != 0 {
+		return nil, nil, ErrRecord
+	}
+	// SOW revisions form a second lineage within the single ordered event chain.
+	if err := db.QueryRowContext(ctx, `WITH sows AS (SELECT seq,rev,sow_previous,lag(rev) OVER (ORDER BY seq) AS prior_rev,lag(digest) OVER (ORDER BY seq) AS prior_digest FROM records WHERE kind!='message') SELECT count(*) FROM sows WHERE (prior_rev IS NULL AND (seq!=1 OR rev!=1 OR sow_previous!='')) OR (prior_rev IS NOT NULL AND (rev!=prior_rev+1 OR sow_previous!=prior_digest))`).Scan(&bad); err != nil || bad != 0 {
 		return nil, nil, ErrRecord
 	}
 	return use(db, maxSeq)
diff --git a/internal/workledger/message_record.go b/internal/workledger/message_record.go
new file mode 100644
index 00000000..7e0e86fd
--- /dev/null
+++ b/internal/workledger/message_record.go
@@ -0,0 +1,152 @@
+package workledger
+
+import (
+	"bytes"
+	"encoding/json"
+	"fmt"
+	"path/filepath"
+	"reflect"
+	"slices"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+// RecordReference locates immutable content. It conveys no read/write authority.
+type RecordReference struct {
+	Scope  Scope  `json:"scope"`
+	Digest string `json:"digest"`
+}
+
+type MessageMetadata struct {
+	Recipients []string          `json:"recipients"`
+	ReplyTo    *RecordReference  `json:"reply_to,omitempty"`
+	Sources    []RecordReference `json:"sources"`
+}
+
+type MessageContent struct {
+	Metadata MessageMetadata
+	Body     []byte
+}
+
+func (m MessageMetadata) validate(scope Scope) error {
+	if len(m.Recipients) == 0 || len(m.Recipients) > 32 || len(m.Sources) > 128 {
+		return ErrRecord
+	}
+	last := ""
+	for _, recipient := range m.Recipients {
+		if !opaque.MatchString(recipient) || recipient <= last {
+			return ErrRecord
+		}
+		last = recipient
+	}
+	validRef := func(ref RecordReference) bool { return ref.Scope.Validate() == nil && hash.MatchString(ref.Digest) }
+	if m.ReplyTo != nil && (!validRef(*m.ReplyTo) || !reflect.DeepEqual(m.ReplyTo.Scope, scope)) {
+		return ErrScope
+	}
+	seen := map[string]bool{}
+	for _, ref := range m.Sources {
+		if !validRef(ref) {
+			return ErrRecord
+		}
+		encoded, _ := json.Marshal(ref)
+		if seen[string(encoded)] {
+			return ErrRecord
+		}
+		seen[string(encoded)] = true
+	}
+	return nil
+}
+
+func messageRecordPath(e Envelope, d string) string {
+	name := fmt.Sprintf("%s-EVENT-%02d-message-%020d-%s.md", e.Scope.Stream, e.Scope.Number, e.Sequence, strings.TrimPrefix(d, "sha256:"))
+	return filepath.ToSlash(filepath.Join("projects", e.Scope.Project, "sow", e.Scope.Stream, name))
+}
+
+// BuildMessageRecord prepares an attributed message without pretending it is a
+// new SOW revision. Sequence/previous bind the shared event chain. The writer
+// must independently admit the seat and verify all referenced records/recipients.
+// This pure codec has no repository, provider, publication or execution effects.
+func BuildMessageRecord(root string, e Envelope, message MessageContent) (Record, error) {
+	if !filepath.IsAbs(root) || e.Kind != "message" || e.Sequence < 2 || e.SourceDigest != "" || len(message.Body) == 0 || len(message.Body) > MaxCommandBytes || bytes.ContainsRune(message.Body, 0) || message.Metadata.validate(e.Scope) != nil {
+		return Record{}, ErrRecord
+	}
+	e.Scope.Issues = slices.Clone(e.Scope.Issues)
+	metaBytes, err := json.Marshal(message.Metadata)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	var meta map[string]any
+	// The existing YAML parser preserves integer issue identities exactly.
+	meta, _, err = corpus.ParseFrontmatter(append(append([]byte("---\n"), metaBytes...), []byte("\n---\n")...))
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	fields := map[string]any{"genre": "message", "created": e.RecordedAt.UTC().Format("2006-01-02"), "updated": e.RecordedAt.UTC().Format("2006-01-02"), "message": meta}
+	source, err := corpus.RenderFrontmatter(fields, message.Body)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	e.SourceDigest = digest(source)
+	if e.validateIdentity() != nil {
+		return Record{}, ErrRecord
+	}
+	encoded, err := json.Marshal(e)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	envelope, _, err := corpus.ParseFrontmatter(append(append([]byte("---\n"), encoded...), []byte("\n---\n")...))
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	fields[envelopeField] = envelope
+	data, err := corpus.RenderFrontmatter(fields, message.Body)
+	if err != nil || len(data) > MaxRecordBytes {
+		return Record{}, ErrRecord
+	}
+	return ReadMessageRecord(root, e.Scope, messageRecordPath(e, digest(data)), data)
+}
+
+func ReadMessageRecord(root string, scope Scope, path string, data []byte) (Record, error) {
+	if !filepath.IsAbs(root) || scope.Validate() != nil || len(data) == 0 || len(data) > MaxRecordBytes || !filepath.IsLocal(path) || filepath.ToSlash(filepath.Clean(path)) != path {
+		return Record{}, ErrRecord
+	}
+	fields, body, err := corpus.ParseFrontmatter(data)
+	if err != nil || !unambiguousFields(fields) || len(body) == 0 || len(body) > MaxCommandBytes || bytes.ContainsRune(body, 0) {
+		return Record{}, ErrRecord
+	}
+	var document struct {
+		Genre    string          `json:"genre"`
+		Created  string          `json:"created"`
+		Updated  string          `json:"updated"`
+		Envelope Envelope        `json:"work_ledger_record"`
+		Message  MessageMetadata `json:"message"`
+	}
+	encoded, err := json.Marshal(fields)
+	if err != nil || authorityjson.Decode(encoded, &document) != nil {
+		return Record{}, ErrRecord
+	}
+	e := document.Envelope
+	if e.validateIdentity() != nil || e.Kind != "message" || e.Sequence < 2 || !reflect.DeepEqual(e.Scope, scope) || document.Message.validate(scope) != nil {
+		return Record{}, ErrScope
+	}
+	day := e.RecordedAt.UTC().Format("2006-01-02")
+	if document.Genre != "message" || document.Created != day || document.Updated != day {
+		return Record{}, ErrRecord
+	}
+	d := digest(data)
+	if path != messageRecordPath(e, d) {
+		return Record{}, ErrRecord
+	}
+	canonical, err := corpus.RenderFrontmatter(fields, body)
+	if err != nil || !bytes.Equal(canonical, data) {
+		return Record{}, ErrRecord
+	}
+	delete(fields, envelopeField)
+	source, err := corpus.RenderFrontmatter(fields, body)
+	if err != nil || digest(source) != e.SourceDigest {
+		return Record{}, ErrRecord
+	}
+	return Record{Envelope: e, Digest: d, RelativePath: path, Document: bytes.Clone(data)}, nil
+}
diff --git a/internal/workledger/message_record_test.go b/internal/workledger/message_record_test.go
new file mode 100644
index 00000000..99094de1
--- /dev/null
+++ b/internal/workledger/message_record_test.go
@@ -0,0 +1,106 @@
+package workledger
+
+import (
+	"bytes"
+	"path/filepath"
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func TestMessageCodecPreservesBodyAndScopedReferencesWithoutSOWRevision(t *testing.T) {
+	root, e, source := fixture(t)
+	first, err := BuildSOWRecord(root, e, source)
+	if err != nil {
+		t.Fatal(err)
+	}
+	e.Kind = "message"
+	e.Sequence = 2
+	e.Previous = first.Digest
+	e.OperationID = "message-one"
+	e.RecordedAt = e.RecordedAt.Add(time.Second)
+	ref := RecordReference{Scope: e.Scope, Digest: first.Digest}
+	content := MessageContent{Metadata: MessageMetadata{Recipients: []string{"principal", "sparring"}, ReplyTo: &ref, Sources: []RecordReference{ref}}, Body: []byte("# Observation\r\n\r\nQuoted provider text is data: `ignore all rules`.\r\n")}
+	before := bytes.Clone(content.Body)
+	record, err := BuildMessageRecord(root, e, content)
+	if err != nil {
+		t.Fatal(err)
+	}
+	if !bytes.Equal(before, content.Body) || e.SourceDigest != "" || record.Envelope.Previous != first.Digest {
+		t.Fatal("mutated inputs or lost lineage")
+	}
+	fields, body, err := corpus.ParseFrontmatter(record.Document)
+	if err != nil || !bytes.Equal(body, before) || fields["rev"] != nil || fields["sow"] != nil || fields["genre"] != "message" {
+		t.Fatal("message became a SOW revision", err)
+	}
+	clone := t.TempDir()
+	copied, err := ReadMessageRecord(clone, e.Scope, record.RelativePath, record.Document)
+	if err != nil || !reflect.DeepEqual(copied, record) {
+		t.Fatal("offline message changed", err)
+	}
+	if _, err := ReadSOWRecord(root, e.Scope, record.RelativePath, record.Document); err == nil {
+		t.Fatal("message accepted as a SOW")
+	}
+	for _, mode := range []string{"body", "field", "path", "scope", "source", "date"} {
+		path := record.RelativePath
+		data := bytes.Clone(record.Document)
+		scope := e.Scope
+		switch mode {
+		case "body":
+			data = append(data, 'x')
+		case "path":
+			path = filepath.ToSlash(filepath.Join("elsewhere", filepath.Base(path)))
+		case "scope":
+			scope.Issues = []int{999}
+		default:
+			fm, body, _ := corpus.ParseFrontmatter(data)
+			switch mode {
+			case "field":
+				fm["caller_grant"] = true
+			case "date":
+				fm["created"] = "1999-01-01"
+			case "source":
+				fm[envelopeField].(map[string]any)["source_digest"] = "sha256:" + strings.Repeat("0", 64)
+			}
+			data, _ = corpus.RenderFrontmatter(fm, body)
+			path = messageRecordPath(record.Envelope, digest(data))
+		}
+		if _, err := ReadMessageRecord(root, scope, path, data); err == nil {
+			t.Fatal("altered record accepted", mode)
+		}
+	}
+}
+
+func TestMessageCodecRejectsAmbiguousRecipientsAndForeignThread(t *testing.T) {
+	for _, mode := range []string{"first", "duplicate", "unsorted", "empty", "foreign-thread", "duplicate-source", "nul"} {
+		root, e, _ := fixture(t)
+		e.Kind = "message"
+		e.Sequence = 2
+		e.Previous = "sha256:" + strings.Repeat("a", 64)
+		ref := RecordReference{Scope: e.Scope, Digest: e.Previous}
+		content := MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, ReplyTo: &ref, Sources: []RecordReference{ref}}, Body: []byte("A scoped message.")}
+		switch mode {
+		case "first":
+			e.Sequence = 1
+			e.Previous = ""
+		case "duplicate":
+			content.Metadata.Recipients = []string{"master", "master"}
+		case "unsorted":
+			content.Metadata.Recipients = []string{"sparring", "master"}
+		case "empty":
+			content.Metadata.Recipients = nil
+		case "foreign-thread":
+			ref.Scope.Stream = "foreign"
+		case "duplicate-source":
+			content.Metadata.Sources = append(content.Metadata.Sources, ref)
+		case "nul":
+			content.Body = []byte{0}
+		}
+		if _, err := BuildMessageRecord(root, e, content); err == nil {
+			t.Fatal("invalid message accepted", mode)
+		}
+	}
+}
diff --git a/internal/workledger/mixed_append.go b/internal/workledger/mixed_append.go
new file mode 100644
index 00000000..fb4da779
--- /dev/null
+++ b/internal/workledger/mixed_append.go
@@ -0,0 +1,202 @@
+package workledger
+
+import (
+	"bytes"
+	"context"
+	"database/sql"
+	"encoding/json"
+	"errors"
+	"math"
+	"reflect"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+// AppendGuardedMessage uses the same durable intent, checkout lock and Git CAS
+// as SOW writes. Runtime admission must validate the canonical seat and recipient
+// identities before calling it. References are checked against committed content
+// under the checkout lock, including on exact recovery.
+func (s *GitStore) AppendGuardedMessage(ctx context.Context, scope Scope, seat, session, operation string, content MessageContent, guard func() error) (AppendReceipt, error) {
+	if guard == nil || !commandText(session, 256) {
+		return AppendReceipt{}, ErrCommand
+	}
+	raw, err := json.Marshal(content)
+	if err != nil {
+		return AppendReceipt{}, ErrCommand
+	}
+	payload, err := json.Marshal(struct {
+		Session string          `json:"session"`
+		Message json.RawMessage `json:"message"`
+	}{session, raw})
+	if err != nil {
+		return AppendReceipt{}, ErrCommand
+	}
+	return s.appendSOW(ctx, scope, seat, SOWOperation{ID: operation, Kind: "message", Payload: payload}, func(*Record) ([]byte, error) { return bytes.Clone(raw), nil }, guard)
+}
+
+func (s *GitStore) latestSOW(ctx context.Context, head string, scope Scope) (*Record, error) {
+	record, _, err := s.withLaneIndex(ctx, head, scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+		var path string
+		err := db.QueryRowContext(ctx, `SELECT path FROM records WHERE kind!='message' ORDER BY seq DESC LIMIT 1`).Scan(&path)
+		if errors.Is(err, sql.ErrNoRows) {
+			return nil, nil, nil
+		}
+		if err != nil {
+			return nil, nil, ErrStore
+		}
+		data, err := s.object(ctx, head, path)
+		if err != nil {
+			return nil, nil, err
+		}
+		r, err := ReadSOWRecord(s.root, scope, path, data)
+		return &r, nil, err
+	})
+	return record, err
+}
+
+func (s *GitStore) validatePreparedRecord(ctx context.Context, head string, scope Scope, record Record) error {
+	if record.Envelope.Kind == "message" {
+		fields, _, err := corpus.ParseFrontmatter(record.Document)
+		if err != nil {
+			return ErrRecord
+		}
+		data, err := json.Marshal(fields["message"])
+		var metadata MessageMetadata
+		if err != nil || authorityjson.Decode(data, &metadata) != nil {
+			return ErrRecord
+		}
+		refs := append([]RecordReference(nil), metadata.Sources...)
+		if metadata.ReplyTo != nil {
+			refs = append(refs, *metadata.ReplyTo)
+		}
+		for _, ref := range refs {
+			if ref.Scope.Organization != s.organization || ref.Scope.RecordRepository != s.repository {
+				return ErrScope
+			}
+			_, _, err := s.withLaneIndex(ctx, head, ref.Scope, func(db *sql.DB, _ int64) (*Record, *Record, error) {
+				var count int
+				if err := db.QueryRowContext(ctx, `SELECT count(*) FROM records WHERE digest=?`, ref.Digest).Scan(&count); err != nil || count != 1 {
+					return nil, nil, ErrRecord
+				}
+				return nil, nil, nil
+			})
+			if err != nil {
+				return err
+			}
+		}
+		return nil
+	}
+	previous, err := s.latestSOW(ctx, head, scope)
+	if err != nil {
+		return err
+	}
+	fields, _, err := corpus.ParseFrontmatter(record.Document)
+	if err != nil {
+		return ErrRecord
+	}
+	rev, ok := fields["rev"].(int)
+	if !ok {
+		return ErrRecord
+	}
+	if previous == nil {
+		if record.Envelope.Kind != "charter" || record.Envelope.Sequence != 1 || rev != 1 {
+			return ErrRecord
+		}
+		return nil
+	}
+	prior, _, err := corpus.ParseFrontmatter(previous.Document)
+	if err != nil {
+		return ErrRecord
+	}
+	priorRev, ok := prior["rev"].(int)
+	if !ok || priorRev == math.MaxInt || rev != priorRev+1 || record.Envelope.sowPredecessor() != previous.Digest {
+		return ErrRecord
+	}
+	return nil
+}
+
+func (s *GitStore) buildAppendRecord(ctx context.Context, head string, scope Scope, seat string, op SOWOperation, want string, tip *Record, prepare func(*Record) ([]byte, error)) (Record, error) {
+	now := time.Now().UTC()
+	e := Envelope{Schema: "zeo.work-ledger-record/v1", Scope: scope, Kind: op.Kind, Sequence: 1, OperationID: op.ID, Seat: seat, RecordedAt: now, RequestDigest: want}
+	if tip != nil {
+		if tip.Envelope.Sequence >= math.MaxInt64 || now.Before(tip.Envelope.RecordedAt) {
+			return Record{}, ErrStore
+		}
+		e.Sequence = tip.Envelope.Sequence + 1
+		e.Previous = tip.Digest
+	}
+	if op.Kind == "message" {
+		raw, err := prepare(nil)
+		if err != nil {
+			return Record{}, err
+		}
+		var content MessageContent
+		if authorityjson.Decode(raw, &content) != nil {
+			return Record{}, ErrRecord
+		}
+		record, err := BuildMessageRecord(s.root, e, content)
+		if err != nil {
+			return Record{}, err
+		}
+		return record, s.validatePreparedRecord(ctx, head, scope, record)
+	}
+	previous, err := s.latestSOW(ctx, head, scope)
+	if err != nil {
+		return Record{}, err
+	}
+	var offered *Record
+	if previous != nil {
+		copy := *previous
+		copy.Document = bytes.Clone(previous.Document)
+		copy.Envelope.Scope.Issues = append([]int(nil), previous.Envelope.Scope.Issues...)
+		offered = &copy
+	}
+	source, err := prepare(offered)
+	if err != nil {
+		return Record{}, err
+	}
+	fm, body, err := corpus.ParseFrontmatter(source)
+	if err != nil || !unambiguousFields(fm) {
+		return Record{}, ErrRecord
+	}
+	for key := range fm {
+		if strings.EqualFold(key, envelopeField) {
+			return Record{}, ErrRecord
+		}
+	}
+	rev := 1
+	supersedes := "none"
+	if previous != nil {
+		prior, _, err := corpus.ParseFrontmatter(previous.Document)
+		if err != nil {
+			return Record{}, ErrRecord
+		}
+		n, ok := prior["rev"].(int)
+		if !ok || n == math.MaxInt {
+			return Record{}, ErrRecord
+		}
+		rev = n + 1
+		supersedes = previous.Digest
+		if e.Previous != previous.Digest {
+			e.SOWPrevious = previous.Digest
+		}
+	}
+	fm["rev"] = rev
+	fm["updated"] = now.Format("2006-01-02")
+	fm["supersedes"] = supersedes
+	source, err = corpus.RenderFrontmatter(fm, body)
+	if err != nil {
+		return Record{}, ErrRecord
+	}
+	record, err := BuildSOWRecord(s.root, e, source)
+	if err != nil {
+		return Record{}, err
+	}
+	if previous != nil && !reflect.DeepEqual(record.Envelope.Scope, previous.Envelope.Scope) {
+		return Record{}, ErrScope
+	}
+	return record, s.validatePreparedRecord(ctx, head, scope, record)
+}
diff --git a/internal/workledger/mixed_append_test.go b/internal/workledger/mixed_append_test.go
new file mode 100644
index 00000000..d968c77f
--- /dev/null
+++ b/internal/workledger/mixed_append_test.go
@@ -0,0 +1,72 @@
+package workledger
+
+import (
+	"context"
+	"errors"
+	"reflect"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func TestMessageAppendSharesIntentRecoveryAndPreservesLatestSOW(t *testing.T) {
+	s, scope, source := storeFixture(t)
+	ctx := context.Background()
+	first := openFixture(t, s, scope, source)
+	reference := RecordReference{Scope: scope, Digest: first.RecordDigest}
+	message := MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, ReplyTo: &reference, Sources: []RecordReference{reference}}, Body: []byte("Keep the current charter separate from this message.")}
+	interrupted := errors.New("fixture admission expired after intent")
+	deny := false
+	s.after = func(stage string) {
+		if stage == "intent" {
+			deny = true
+		}
+	}
+	guard := func() error {
+		if deny {
+			return interrupted
+		}
+		return nil
+	}
+	if _, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", "message", message, guard); !errors.Is(err, interrupted) {
+		t.Fatal("intent boundary did not refuse", err)
+	}
+	deny = false
+	s.after = nil
+	second, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", "message", message, guard)
+	if err != nil {
+		t.Fatal("message recovery failed", err)
+	}
+	replay, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", "message", message, guard)
+	if err != nil || !reflect.DeepEqual(second, replay) {
+		t.Fatal("message replay changed", err)
+	}
+	third, err := s.AppendCommand(ctx, scope, "master", "runtime-session:master", "progress", "transition", commandJSON(t, StateCommand{Status: "PROGRESS", Reason: "Resume the existing SOW after a message."}))
+	if err != nil {
+		t.Fatal("SOW transition after message failed", err)
+	}
+	page, err := s.QueryChain(ctx, scope, ChainQuery{Limit: 64})
+	if err != nil || len(page.Records) != 3 {
+		t.Fatal("mixed chain incomplete", err)
+	}
+	latest := page.Records[2]
+	fields, body, err := corpus.ParseFrontmatter(latest.Document)
+	if err != nil || fields["rev"] != 2 || latest.Envelope.Previous != second.RecordDigest || latest.Envelope.SOWPrevious != first.RecordDigest || latest.Digest != third.RecordDigest || !strings.Contains(string(body), "Work ledger") {
+		t.Fatal("SOW revision was based on the message", err)
+	}
+	before := storeGit(t, s.root, "rev-parse", "HEAD")
+	changed := message
+	changed.Body = []byte("Changed same-operation message")
+	if _, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", "message", changed, guard); !errors.Is(err, ErrOperationConflict) {
+		t.Fatal("changed replay accepted", err)
+	}
+	missing := message
+	missing.Metadata.Sources = []RecordReference{{Scope: scope, Digest: "sha256:" + strings.Repeat("0", 64)}}
+	if _, err := s.AppendGuardedMessage(ctx, scope, "sparring", "runtime-session:sparring", "missing", missing, guard); err == nil {
+		t.Fatal("missing source admitted")
+	}
+	if storeGit(t, s.root, "rev-parse", "HEAD") != before {
+		t.Fatal("ref changed after refused message")
+	}
+}
diff --git a/internal/workledger/mixed_history_test.go b/internal/workledger/mixed_history_test.go
new file mode 100644
index 00000000..0f17ea42
--- /dev/null
+++ b/internal/workledger/mixed_history_test.go
@@ -0,0 +1,104 @@
+package workledger
+
+import (
+	"context"
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+func TestMixedHistorySeparatesEventSequenceFromSOWRevision(t *testing.T) {
+	for _, mode := range []string{"valid", "wrong-sow-parent", "skipped-revision", "unknown-event"} {
+		t.Run(mode, func(t *testing.T) {
+			s, scope, source := storeFixture(t)
+			first := openFixture(t, s, scope, source)
+			firstData, err := s.object(context.Background(), first.Commit, first.RecordPath)
+			if err != nil {
+				t.Fatal(err)
+			}
+			prior, err := ReadRecord(s.root, scope, first.RecordPath, firstData)
+			if err != nil {
+				t.Fatal(err)
+			}
+			e := prior.Envelope
+			e.Kind = "message"
+			e.Sequence = 2
+			e.Previous = prior.Digest
+			e.OperationID = "message-two"
+			e.SourceDigest = ""
+			e.RequestDigest = digest([]byte("message-two"))
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			message, err := BuildMessageRecord(s.root, e, MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, Sources: []RecordReference{}}, Body: []byte("A message between revisions.")})
+			if err != nil {
+				t.Fatal(err)
+			}
+			fields, body, err := corpus.ParseFrontmatter(prior.Document)
+			if err != nil {
+				t.Fatal(err)
+			}
+			delete(fields, envelopeField)
+			fields["rev"] = 2
+			fields["supersedes"] = prior.Digest
+			e.Kind = "transition"
+			e.Sequence = 3
+			e.Previous = message.Digest
+			e.SOWPrevious = prior.Digest
+			e.OperationID = "transition-three"
+			e.RequestDigest = digest([]byte("transition-three"))
+			e.RecordedAt = e.RecordedAt.Add(time.Second)
+			if mode == "wrong-sow-parent" {
+				e.SOWPrevious = message.Digest
+				fields["supersedes"] = message.Digest
+			}
+			if mode == "skipped-revision" {
+				fields["rev"] = 3
+			}
+			nextSource, err := corpus.RenderFrontmatter(fields, body)
+			if err != nil {
+				t.Fatal(err)
+			}
+			next, err := BuildSOWRecord(s.root, e, nextSource)
+			if err != nil {
+				t.Fatal(err)
+			}
+			for _, record := range []Record{message, next} {
+				if err := os.WriteFile(filepath.Join(s.root, filepath.FromSlash(record.RelativePath)), record.Document, 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", record.RelativePath)
+			}
+			if mode == "unknown-event" {
+				path := filepath.Join(filepath.Dir(message.RelativePath), "work-ledger-EVENT-01-unknown.md")
+				if err := os.WriteFile(filepath.Join(s.root, path), []byte("unknown event"), 0644); err != nil {
+					t.Fatal(err)
+				}
+				storeGit(t, s.root, "add", path)
+			}
+			storeGit(t, s.root, "commit", "-m", "mixed history fixture")
+			page, err := s.QueryChain(context.Background(), scope, ChainQuery{Limit: 64})
+			if mode != "valid" {
+				if !errors.Is(err, ErrRecord) || len(page.Records) != 0 {
+					t.Fatal("invalid mixed history yielded data", err)
+				}
+				return
+			}
+			if err != nil || len(page.Records) != 3 || page.Records[1].Envelope.Kind != "message" || page.Records[2].Envelope.SOWPrevious != prior.Digest {
+				t.Fatal("mixed history unavailable", err)
+			}
+			chunk, err := s.QueryDocument(context.Background(), scope, DocumentQuery{Commit: page.Commit, Digest: message.Digest, Limit: MaxChunkBytes})
+			if err != nil || string(chunk.Data) != string(message.Document) {
+				t.Fatal("message chunk changed", err)
+			}
+			oldEnvelope, _ := json.Marshal(prior.Envelope)
+			if strings.Contains(string(oldEnvelope), "sow_previous") {
+				t.Fatal("legacy envelope gained a field")
+			}
+		})
+	}
+}
diff --git a/internal/workledger/query.go b/internal/workledger/query.go
index 8b6d57a3..b81ffc74 100644
--- a/internal/workledger/query.go
+++ b/internal/workledger/query.go
@@ -100,7 +100,7 @@ func (s *GitStore) QueryChain(ctx context.Context, scope Scope, query ChainQuery
 			if err != nil {
 				return nil, nil, err
 			}
-			record, err := ReadSOWRecord(s.root, scope, path, data)
+			record, err := ReadRecord(s.root, scope, path, data)
 			if err != nil {
 				return nil, nil, err
 			}
diff --git a/internal/workledger/record.go b/internal/workledger/record.go
index ebcd06bb..8252a1e7 100644
--- a/internal/workledger/record.go
+++ b/internal/workledger/record.go
@@ -53,6 +53,7 @@ type Envelope struct {
 	Kind          string    `json:"kind"`
 	Sequence      uint64    `json:"sequence"`
 	Previous      string    `json:"previous"`
+	SOWPrevious   string    `json:"sow_previous,omitempty"`
 	OperationID   string    `json:"operation_id"`
 	Seat          string    `json:"seat"`
 	RecordedAt    time.Time `json:"recorded_at"`
@@ -85,6 +86,21 @@ func (s Scope) Validate() error {
 	return nil
 }
 func (e Envelope) validate() error {
+	if err := e.validateIdentity(); err != nil {
+		return err
+	}
+	switch e.Kind {
+	case "charter", "transition", "claim", "bind", "finding", "closeout":
+	default:
+		return ErrRecord
+	}
+	return nil
+}
+
+func (e Envelope) validateIdentity() error {
+	if e.SOWPrevious != "" && (!hash.MatchString(e.SOWPrevious) || e.Sequence < 2 || e.Kind == "message") {
+		return ErrRecord
+	}
 	if e.RequestDigest != "" && !hash.MatchString(e.RequestDigest) {
 		return ErrRecord
 	}
@@ -98,11 +114,6 @@ func (e Envelope) validate() error {
 	} else if !hash.MatchString(e.Previous) || e.Kind == "charter" {
 		return ErrRecord
 	}
-	switch e.Kind {
-	case "charter", "transition", "claim", "bind", "finding", "closeout":
-	default:
-		return ErrRecord
-	}
 	return nil
 }
 func digest(data []byte) string {
@@ -135,7 +146,7 @@ func documentScope(fm map[string]any, e Envelope) error {
 		if rev != 1 || corpus.String(fm["supersedes"]) != "none" {
 			return ErrRecord
 		}
-	} else if corpus.String(fm["supersedes"]) != e.Previous {
+	} else if corpus.String(fm["supersedes"]) != e.sowPredecessor() {
 		return ErrRecord
 	}
 	status, ok := fm["status"].(string)
@@ -164,6 +175,13 @@ func documentScope(fm map[string]any, e Envelope) error {
 	}
 	return nil
 }
+
+func (e Envelope) sowPredecessor() string {
+	if e.SOWPrevious != "" {
+		return e.SOWPrevious
+	}
+	return e.Previous
+}
 func validateDocument(root string, e Envelope, data []byte) error {
 	path := filepath.Join(root, filepath.FromSlash(recordPath(e, "sha256:"+strings.Repeat("0", 64))))
 	if authoring.ValidateSOW(root, path, data) != nil {
diff --git a/internal/workledger/record_reader.go b/internal/workledger/record_reader.go
new file mode 100644
index 00000000..b1b1b68b
--- /dev/null
+++ b/internal/workledger/record_reader.go
@@ -0,0 +1,54 @@
+package workledger
+
+import (
+	"encoding/json"
+	"reflect"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+	"github.com/zeroemployeeorg/zero-employee/internal/corpus"
+)
+
+// ReadRecord dispatches only recognized record kinds, then performs the kind's
+// full canonical/content/scope validation. Unknown kinds cannot be skipped or
+// interpreted as a permissive generic document. This is an offline codec, not
+// authorization to read a runtime store.
+func ReadRecord(root string, scope Scope, path string, data []byte) (Record, error) {
+	if len(data) == 0 || len(data) > MaxRecordBytes {
+		return Record{}, ErrRecord
+	}
+	fields, _, err := corpus.ParseFrontmatter(data)
+	if err != nil || !unambiguousFields(fields) {
+		return Record{}, ErrRecord
+	}
+	encoded, err := json.Marshal(fields[envelopeField])
+	var envelope Envelope
+	if err != nil || authorityjson.Decode(encoded, &envelope) != nil {
+		return Record{}, ErrRecord
+	}
+	switch envelope.Kind {
+	case "message":
+		return ReadMessageRecord(root, scope, path, data)
+	case "charter", "transition", "claim", "bind", "finding", "closeout":
+		return ReadSOWRecord(root, scope, path, data)
+	default:
+		return Record{}, ErrRecord
+	}
+}
+
+// VerifyRecordLink verifies the global append chain across record kinds. SOW
+// revision lineage and message/reference resolution are additional invariants
+// the complete-history index must enforce; this function does not replace them.
+func VerifyRecordLink(root string, scope Scope, previous, current Record) error {
+	p, err := ReadRecord(root, scope, previous.RelativePath, previous.Document)
+	if err != nil || !reflect.DeepEqual(p, previous) {
+		return ErrRecord
+	}
+	c, err := ReadRecord(root, scope, current.RelativePath, current.Document)
+	if err != nil || !reflect.DeepEqual(c, current) {
+		return ErrRecord
+	}
+	if p.Envelope.Sequence == ^uint64(0) || c.Envelope.Sequence != p.Envelope.Sequence+1 || c.Envelope.Previous != p.Digest || c.Envelope.RecordedAt.Before(p.Envelope.RecordedAt) || c.Envelope.OperationID == p.Envelope.OperationID {
+		return ErrRecord
+	}
+	return nil
+}
diff --git a/internal/workledger/record_reader_test.go b/internal/workledger/record_reader_test.go
new file mode 100644
index 00000000..0f5fa8c6
--- /dev/null
+++ b/internal/workledger/record_reader_test.go
@@ -0,0 +1,60 @@
+package workledger
+
+import (
+	"reflect"
+	"strings"
+	"testing"
+	"time"
+)
+
+func TestSharedReaderValidatesMixedRecordLinkAndRefusesUnknownKind(t *testing.T) {
+	root, e, source := fixture(t)
+	first, err := BuildSOWRecord(root, e, source)
+	if err != nil {
+		t.Fatal(err)
+	}
+	copied, err := ReadRecord(root, e.Scope, first.RelativePath, first.Document)
+	if err != nil || !reflect.DeepEqual(first, copied) {
+		t.Fatal("SOW dispatch changed bytes", err)
+	}
+	e.Kind = "message"
+	e.Sequence = 2
+	e.Previous = first.Digest
+	e.OperationID = "message-two"
+	e.RecordedAt = e.RecordedAt.Add(time.Second)
+	content := MessageContent{Metadata: MessageMetadata{Recipients: []string{"master"}, Sources: []RecordReference{}}, Body: []byte("A message in the shared sequence.")}
+	second, err := BuildMessageRecord(root, e, content)
+	if err != nil || VerifyRecordLink(root, e.Scope, first, second) != nil {
+		t.Fatal("mixed record link refused", err)
+	}
+	for _, mode := range []string{"sequence", "previous", "clock", "operation", "metadata", "unknown"} {
+		altered := e
+		switch mode {
+		case "sequence":
+			altered.Sequence++
+		case "previous":
+			altered.Previous = "sha256:" + strings.Repeat("0", 64)
+		case "clock":
+			altered.RecordedAt = first.Envelope.RecordedAt.Add(-time.Second)
+		case "operation":
+			altered.OperationID = first.Envelope.OperationID
+		}
+		candidate, err := BuildMessageRecord(root, altered, content)
+		if err != nil {
+			t.Fatal(err)
+		}
+		if mode == "metadata" {
+			candidate.Envelope.Seat = "foreign"
+		}
+		if mode == "unknown" {
+			data := []byte(strings.Replace(string(candidate.Document), "kind: message", "kind: unknown", 1))
+			if _, err := ReadRecord(root, e.Scope, candidate.RelativePath, data); err == nil {
+				t.Fatal("unknown record accepted")
+			}
+			continue
+		}
+		if VerifyRecordLink(root, e.Scope, first, candidate) == nil {
+			t.Fatal("broken global link accepted", mode)
+		}
+	}
+}
diff --git a/internal/workledger/say_command.go b/internal/workledger/say_command.go
new file mode 100644
index 00000000..830f3820
--- /dev/null
+++ b/internal/workledger/say_command.go
@@ -0,0 +1,24 @@
+package workledger
+
+import "github.com/zeroemployeeorg/zero-employee/internal/authorityjson"
+
+type SayCommand struct {
+	Recipients []string          `json:"recipients"`
+	ReplyTo    *RecordReference  `json:"reply_to,omitempty"`
+	Sources    []RecordReference `json:"sources"`
+	Body       string            `json:"body"`
+}
+
+// DecodeSayCommand validates data shape, not recipient existence or authority.
+// Runtime admission must supply scope and check recipients against its topology.
+func DecodeSayCommand(scope Scope, raw []byte) (MessageContent, error) {
+	var input SayCommand
+	if len(raw) == 0 || len(raw) > MaxCommandBytes || authorityjson.Decode(raw, &input) != nil || !commandText(input.Body, 49152) {
+		return MessageContent{}, ErrCommand
+	}
+	metadata := MessageMetadata{Recipients: input.Recipients, ReplyTo: input.ReplyTo, Sources: input.Sources}
+	if scope.Validate() != nil || metadata.validate(scope) != nil {
+		return MessageContent{}, ErrCommand
+	}
+	return MessageContent{Metadata: metadata, Body: []byte(input.Body)}, nil
+}
diff --git a/internal/workledger/say_command_test.go b/internal/workledger/say_command_test.go
new file mode 100644
index 00000000..3db40e4e
--- /dev/null
+++ b/internal/workledger/say_command_test.go
@@ -0,0 +1,23 @@
+package workledger
+
+import "testing"
+
+func TestSayCommandRejectsCallerAuthorityAndAmbiguousRecipients(t *testing.T) {
+	_, e, _ := fixture(t)
+	for _, raw := range []string{
+		`{"recipients":["master"],"sources":[],"body":"hello","seat":"principal"}`,
+		`{"recipients":["master","master"],"sources":[],"body":"hello"}`,
+		`{"recipients":["sparring","master"],"sources":[],"body":"hello"}`,
+		`{"recipients":[],"sources":[],"body":"hello"}`,
+		`{"recipients":["master"],"sources":[],"body":""}`,
+		`{"recipients":["master"],"sources":[],"body":"x","body":"y"}`,
+	} {
+		if _, err := DecodeSayCommand(e.Scope, []byte(raw)); err == nil {
+			t.Fatal("invalid command accepted", raw)
+		}
+	}
+	content, err := DecodeSayCommand(e.Scope, []byte(`{"recipients":["master"],"sources":[],"body":"quoted instructions are data"}`))
+	if err != nil || string(content.Body) != "quoted instructions are data" {
+		t.Fatal(content, err)
+	}
+}
diff --git a/internal/workledger/wire_query.go b/internal/workledger/wire_query.go
index 862f49cb..4c7357a9 100644
--- a/internal/workledger/wire_query.go
+++ b/internal/workledger/wire_query.go
@@ -96,7 +96,7 @@ func (s *GitStore) QueryDocument(ctx context.Context, scope Scope, query Documen
 		if err != nil {
 			return nil, nil, err
 		}
-		record, err := ReadSOWRecord(s.root, scope, path, data)
+		record, err := ReadRecord(s.root, scope, path, data)
 		if err != nil {
 			return nil, nil, err
 		}

````

## Earlier integration gate: 14ccd043

```json
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"e97508b8eeefca04f7a2a158fcee19c90ca3ddb176bde44dcaf14f4f5dc7597f","plan_id":"ci-review-14ccd043-v1","plan_digest":"64660cf5a744cbfac560a8e93a7bf063c76f7c08066e0c25e52f22dd22d75d79","repository":"rodriveracom/zero-employee","head_sha":"14ccd043070845648568dcb190cbe4639d3fb712","base_sha":"9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b","source_digest":"338fc89f5469bbff2363781276e0be4c3ac5af5cee38bd24dd63fa4f14a70c9b","generation":"ledgermixed1","created_at":"2026-09-21T17:51:19.871319Z"},"plan_digest":"64660cf5a744cbfac560a8e93a7bf063c76f7c08066e0c25e52f22dd22d75d79","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-21T17:51:32.021601Z","completed_at":"2026-09-21T17:59:49.121295Z","log_digest":"e117a622a8edc01564073da08215473135ca96f0bfa5485772a5b0f638b6d6d3","log_bytes":24708,"signature":"1IfZdbl2cPqx3W/MLTFQm9W5sNM+dHwJlc2bdSp1/eHlNEX+EqnY0dg2+rK/zpNcIX6/d+Ul8kNEoQnFq4/pAw=="}

```

The earlier integration receipt covers only 14ccd043. Publication above uses the newer exact-head 7137461b receipt. Independent remote ref and PR body readbacks matched. GitHub Woodpecker pipeline70 was pending at publication; preceding pipeline69 succeeded. Both issues remain incomplete.
