# Issue717 — PR136 published and App-attested, independent review pending

Current verified status supersedes all older pending/publication instructions preserved below. The operator publication command is consumed; do not rerun it.

PR136 https://github.com/rodriveracom/zero-employee/pull/136 is OPEN, non-draft at f8569db91b5a4549426119846e43c754b4f79751, base/main71f15edf5d4bff7bf37e71aac8bba7a7efa303d2, author matorclawson, REVIEW_REQUIRED and mergeStateStatus BLOCKED; reviews are empty (pr.json:1). No approval or merge is claimed.

Fresh GitHub readback shows ci/zeo/runtime completed/success from App4796237, check105997703310 on that exact head (checks.json:1). Remote ref and main independently match (ref.json:1, main.json:1). The installed fourth workspace-bound policy exactly matches the prepared JSON, is not revoked, and expires2026-10-03T00:00:00Z (installed-policy.json). No expiry extension.

Trusted runtime receipt was re-read again: request51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db PASSED/0. Actual source bundle and executor log20821bytes SHA2560a2f5850ef3ffadc4bfc81f0422d07b0344050ce16fab75175e3966bceba7e2b independently match. The receipt covers20 race repetitions of the prior failing cutover case followed by full make verify. The prior failure was not reproduced; its cause remains UNKNOWN. No production guard or timeout was changed to obtain this result.

The operator installed/published/created the ready PR/App check. The agent performed readbacks and evidence publication only. Neither merged, transitioned the live worker, activated the standing controller, changed a ruleset or revoked a policy. Retain attempt.GYIHIL; its publication-claim is consumed.

## Elder review request

Please review exact PR136 headf8569db9 as the fourth R8 work item. W1 is first commitf60685ea; bounded labels migration and paused registration/recovery are ea0bb505; f8569db9 strengthens the runtimecutover fixture diagnostic. W2 retains the pool scheduling boundary and W3 adds the outgoing SUPERSEDED-BY link. Complete diffs, numbered source context, tests, qualification evidence and operator scripts are all in this one flat document. The prior disclosed host execution of an earlier discarded draft remains part of the record and was not used as qualification.

Independent review/approval is next. Merge must follow that approval and the exact-head App check. No merge command or live activation is requested in this packet. After merge, a separate reviewed operator procedure under the merged qualified binary remains necessary for live worker migration and standing-controller acceptance. All four bootstrap policies must be revoked when the standing controller is live, before their recorded expiries.

## Current independent readbacks

## pr.json

````````text
1: {"author":{"id":"U_kgDOD5Yq1w","is_bot":false,"login":"matorclawson","name":"Mator Clawson"},"baseRefOid":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","headRefOid":"f8569db91b5a4549426119846e43c754b4f79751","isDraft":false,"mergeStateStatus":"BLOCKED","reviewDecision":"REVIEW_REQUIRED","reviews":[],"state":"OPEN","url":"https://github.com/rodriveracom/zero-employee/pull/136"}
````````

## checks.json

````````text
1: {"total_count":1,"check_runs":[{"id":105997703310,"name":"ci/zeo/runtime","node_id":"CR_kwDOTyiKvc8AAAAYrfSYjg","head_sha":"f8569db91b5a4549426119846e43c754b4f79751","external_id":"zeo-ci-fe0932eddb671e18d7cc2f0e85c332eaf4b92aa001648e246613359c31e50f53","url":"https://api.github.com/repos/rodriveracom/zero-employee/check-runs/105997703310","html_url":"https://github.com/rodriveracom/zero-employee/runs/105997703310","details_url":"https://github.com/rodriveracom/zero-employee/commit/f8569db91b5a4549426119846e43c754b4f79751","status":"completed","conclusion":"success","started_at":"2026-09-20T01:09:19Z","completed_at":"2026-09-20T01:09:19Z","output":{"title":"Local verification PASSED","summary":"sha256:fb5fcf352ff9dcfc3353881090d242baf3004c3bd4c0a7d69ecf952fc5f5ffe4","text":null,"annotations_count":0,"annotations_url":"https://api.github.com/repos/rodriveracom/zero-employee/check-runs/105997703310/annotations"},"check_suite":{"id":96076997129},"app":{"id":4796237,"client_id":"Iv23lii3CU1YCtFYLllq","slug":"zeo-delivery","node_id":"A_kwDOAAGLyM4ASS9N","owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"name":"zeo-delivery","description":"","external_url":"https://zeroemployee.org","html_url":"https://github.com/apps/zeo-delivery","created_at":"2026-09-01T18:32:10Z","updated_at":"2026-09-06T17:37:09Z","permissions":{"checks":"write","contents":"write","metadata":"read","pull_requests":"write","statuses":"write"},"events":[]},"pull_requests":[{"url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/136","id":4581584168,"number":136,"head":{"ref":"principal/worker-v2-migration-20260920","sha":"f8569db91b5a4549426119846e43c754b4f79751","repo":{"id":1328057021,"url":"https://api.github.com/repos/rodriveracom/zero-employee","name":"zero-employee"}},"base":{"ref":"main","sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","repo":{"id":1328057021,"url":"https://api.github.com/repos/rodriveracom/zero-employee","name":"zero-employee"}}}]}]}
````````

## main.json

````````text
1: {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2"}}
````````

## ref.json

````````text
1: {"ref":"refs/heads/principal/worker-v2-migration-20260920","node_id":"REF_kwDOTyiKvdoAMXJlZnMvaGVhZHMvcHJpbmNpcGFsL3dvcmtlci12Mi1taWdyYXRpb24tMjAyNjA5MjA","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/principal/worker-v2-migration-20260920","object":{"sha":"f8569db91b5a4549426119846e43c754b4f79751","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/f8569db91b5a4549426119846e43c754b4f79751"}}
````````

## rules.json

````````text
1: [{"type":"deletion","ruleset_source_type":"Repository","ruleset_source":"rodriveracom/zero-employee","ruleset_id":21196807},{"type":"non_fast_forward","ruleset_source_type":"Repository","ruleset_source":"rodriveracom/zero-employee","ruleset_id":21196807},{"type":"required_status_checks","parameters":{"strict_required_status_checks_policy":true,"do_not_enforce_on_create":true,"required_status_checks":[{"context":"ci/zeo/runtime","integration_id":4796237}]},"ruleset_source_type":"Repository","ruleset_source":"rodriveracom/zero-employee","ruleset_id":21196807},{"type":"pull_request","parameters":{"required_approving_review_count":1,"dismiss_stale_reviews_on_push":true,"required_reviewers":[],"require_code_owner_review":false,"require_last_push_approval":false,"required_review_thread_resolution":false,"require_extra_approval_for_unattributed_changes":true,"allowed_merge_methods":["merge","squash","rebase"]},"ruleset_source_type":"Repository","ruleset_source":"rodriveracom/zero-employee","ruleset_id":21196807}]
````````

## installed-policy.json

````````text
1: {
2:   "id": "ci-worker-v2-migration-bootstrap-20260920-v1",
3:   "repository": "rodriveracom/zero-employee",
4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920",
5:   "base_branch": "main",
6:   "author_logins": [
7:     "profrod-principal",
8:     "matorclawson"
9:   ],
10:   "reviewer_logins": [
11:     "rodriveracom"
12:   ],
13:   "branch_prefixes": [
14:     "principal/",
15:     "codex/"
16:   ],
17:   "paths": [
18:     "**"
19:   ],
20:   "identity": {
21:     "app_id": "4796237",
22:     "installation_id": 158299297,
23:     "slug": "zeo-delivery",
24:     "api_base_url": "https://api.github.com",
25:     "expected_integration_id": 4796237
26:   },
27:   "keychain_service": "zeo-delivery",
28:   "keychain_account": "app-4796237",
29:   "ruleset_id": 21196807,
30:   "required_checks": [
31:     "ci/zeo/runtime"
32:   ],
33:   "check_publisher_id": 4796237,
34:   "check_publishers": {
35:     "ci/zeo/runtime": 4796237
36:   },
37:   "bypass_evidence_scope": "delivery_actor",
38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5745752401",
39:   "issued_at": "2026-09-20T01:06:01Z",
40:   "expires_at": "2026-10-03T00:00:00Z"
41: }
````````

## receipt.json

````````text
1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db","plan_id":"ci-worker-v2-migration-f8569db9-v1","plan_digest":"20f284dd88324a6fea8288a03b67f7a15b1cc89d1835ec034b2097ca721e5a74","repository":"rodriveracom/zero-employee","head_sha":"f8569db91b5a4549426119846e43c754b4f79751","base_sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","source_digest":"30cacebbdde1b2972ccb22a1481ee15f330bc64772b5d2d3ada7db160f631223","generation":"diagnosis1","created_at":"2026-09-20T00:55:56.40093Z"},"plan_digest":"20f284dd88324a6fea8288a03b67f7a15b1cc89d1835ec034b2097ca721e5a74","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-20T00:55:56.6104Z","completed_at":"2026-09-20T01:01:42.898072Z","log_digest":"0a2f5850ef3ffadc4bfc81f0422d07b0344050ce16fab75175e3966bceba7e2b","log_bytes":20821,"signature":"FJWkTfh1/k5pTHuoEOb77gnk2M8oK+Cy0XlpM79KdhzsUWo0hG8WAHf0I+zHMuwzbOFx/NhTRnTNWRvdy/iMAQ=="}
````````

## Retained attempt.GYIHIL/source-publication.json

````````json
{"receipt_digest":"sha256:fb5fcf352ff9dcfc3353881090d242baf3004c3bd4c0a7d69ecf952fc5f5ffe4","ref":"refs/heads/principal/worker-v2-migration-20260920","request_id":"51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db","sha":"f8569db91b5a4549426119846e43c754b4f79751","state":"PUBLISHED"}

````````

## Retained attempt.GYIHIL/app-publication.json

````````json
{"check":"ci/zeo/runtime","conclusion":"success","head_sha":"f8569db91b5a4549426119846e43c754b4f79751","publisher_app_id":4796237,"receipt_digest":"sha256:fb5fcf352ff9dcfc3353881090d242baf3004c3bd4c0a7d69ecf952fc5f5ffe4","request_id":"51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db"}

````````

## Retained attempt.GYIHIL/pr-final.json

````````json
{"headRefOid":"f8569db91b5a4549426119846e43c754b4f79751","isDraft":false,"reviewDecision":"REVIEW_REQUIRED","state":"OPEN","url":"https://github.com/rodriveracom/zero-employee/pull/136"}

````````

# Preserved full qualification/source packet — historical commands consumed
# Issue717 — worker-v2 slice2 qualified, publication prepared

This current result supersedes pending/failed status statements in the preserved historical review packet below. It does not erase the retained earlier failure or establish its root cause.

Exact head f8569db91b5a4549426119846e43c754b4f79751 passed request51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db on base71f15edf5d4bff7bf37e71aac8bba7a7efa303d2. The existing trusted runtime receipt reader reverified PASSED/0; actual source bundle SHA25630cacebbdde1b2972ccb22a1481ee15f330bc64772b5d2d3ada7db160f631223 and output log20821bytes SHA2560a2f5850ef3ffadc4bfc81f0422d07b0344050ce16fab75175e3966bceba7e2b independently match the signed receipt. The full log shows the20 race-enabled cutover repetitions and full make verify passing. Clock custody/NTP readbacks passed before and after (retained below).

The test-only diagnostic commit did not reproduce the earlier runtimecutover failure; its cause remains UNKNOWN. No production guard/timeout was relaxed. The old failed request was archived and rehash-verified before operator retirement. No candidate tests ran on the host during this continuation.

Current source worktree is clean at f8569db9. Main remains71f15edf; remote target branch/PR and fourth policy are absent. No source push, App publication, new policy install, merge, worker transition, controller activation or revocation has been performed by the agent.

## Concrete operator publication

The fourth and final R8 work item is covered by elder comment5745752401. Prepared policy ci-worker-v2-migration-bootstrap-20260920-v1 retains the approved App4796237, installation158299297, ruleset21196807, author/reviewer/path checks and local Keychain references. It is bound to /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920 and expires2026-10-03T00:00:00Z, less than14days and before the existing expiry boundary. Full exact JSON is below. Preparation is not installation; the trusted policy installer validates it during the operator command.

Script preflight verifies identity, exact source/base, receipt/digests, absent branch/PR/policy and expiry. It exclusively claims this publication attempt, installs the workspace-bound policy, uses the trusted receipt-gated publisher from a separate bare checkout, reads the exact branch, creates a non-draft PR, posts the App check through ci local publish, then independently reads App/main/PR. This follows the corrected elder order; no merge or activation is included. If main changes or any step fails, stop and reconcile retained records before retry. The consumed qualification script is not rerun.

Run from localhost; installation and source publication remain operator-only:

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-publish.sh"
'
```

Review/approval and merge remain required after App attestation. Live worker migration requires the merged qualified binary and a separately reviewed operator procedure. All four bootstrap policies must be revoked when the standing controller is live, before their expiries; this command does not revoke them.

## Evidence and exact operator files

Paths below identify numbered source-file lines. New publication files are under the publication directory; verified receipt/log/readbacks are in its parent. The full historical migration source and complete diffs remain included after current evidence, so this is one downloadable flat Markdown file.

## passed-verified-receipt.json

````````text
1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db","plan_id":"ci-worker-v2-migration-f8569db9-v1","plan_digest":"20f284dd88324a6fea8288a03b67f7a15b1cc89d1835ec034b2097ca721e5a74","repository":"rodriveracom/zero-employee","head_sha":"f8569db91b5a4549426119846e43c754b4f79751","base_sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","source_digest":"30cacebbdde1b2972ccb22a1481ee15f330bc64772b5d2d3ada7db160f631223","generation":"diagnosis1","created_at":"2026-09-20T00:55:56.40093Z"},"plan_digest":"20f284dd88324a6fea8288a03b67f7a15b1cc89d1835ec034b2097ca721e5a74","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-20T00:55:56.6104Z","completed_at":"2026-09-20T01:01:42.898072Z","log_digest":"0a2f5850ef3ffadc4bfc81f0422d07b0344050ce16fab75175e3966bceba7e2b","log_bytes":20821,"signature":"FJWkTfh1/k5pTHuoEOb77gnk2M8oK+Cy0XlpM79KdhzsUWo0hG8WAHf0I+zHMuwzbOFx/NhTRnTNWRvdy/iMAQ=="}
````````

## passed-verified-output.log

````````text
1: Note: switching to 'f8569db91b5a4549426119846e43c754b4f79751'.
2: 
3: You are in 'detached HEAD' state. You can look around, make experimental
4: changes and commit them, and you can discard any commits you make in this
5: state without impacting any branches by switching back to a branch.
6: 
7: If you want to create a new branch to retain commits you create, you may
8: do so (now or later) by using -c with the switch command. Example:
9: 
10:   git switch -c <new-branch-name>
11: 
12: Or undo this operation with:
13: 
14:   git switch -
15: 
16: Turn off this advice by setting config variable advice.detachedHead to false
17: 
18: # workflow
19: [verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
20: [verification:L1:0s] + test ! -e /var/run/docker.sock
21: [verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "f8569db91b5a4549426119846e43c754b4f79751"
23: [verification:L4:0s] + git update-ref refs/remotes/origin/main 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2; test -z "$(git status --porcelain)"'
27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
28: [verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
29: [verification:L10:10s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	1.716s
30: [verification:L11:10s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
31: [verification:L12:12s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
32: [verification:L13:12s] go: downloading modernc.org/sqlite v1.57.0
33: [verification:L14:12s] go: downloading github.com/mattn/go-isatty v0.0.24
34: [verification:L15:12s] go: downloading github.com/google/uuid v1.6.0
35: [verification:L16:12s] go: downloading golang.org/x/text v0.14.0
36: [verification:L17:19s] go: downloading modernc.org/libc v1.74.4
37: [verification:L18:23s] go: downloading github.com/dustin/go-humanize v1.0.1
38: [verification:L19:23s] go: downloading modernc.org/mathutil v1.7.1
39: [verification:L20:23s] go: downloading modernc.org/memory v1.11.0
40: [verification:L21:23s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
41: [verification:L22:41s] project registry valid
42: [verification:L23:41s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
43: [verification:L24:41s]   zeo-app: PLANNED (verify-app)
44: [verification:L25:41s] [34mRunning Go Unit 1 gate...(B[m
45: [verification:L26:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.336s
46: [verification:L27:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.017s
47: [verification:L28:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.026s
48: [verification:L29:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.020s
49: [verification:L30:102s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
50: [verification:L31:102s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
51: [verification:L32:102s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
52: [verification:L33:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.057s
53: [verification:L34:102s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
54: [verification:L35:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.019s
55: [verification:L36:102s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
56: [verification:L37:102s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
57: [verification:L38:102s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
58: [verification:L39:102s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.208s
59: [verification:L40:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.299s
60: [verification:L41:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.156s
61: [verification:L42:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.612s
62: [verification:L43:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.112s
63: [verification:L44:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.031s
64: [verification:L45:102s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.375s
65: [verification:L46:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.803s
66: [verification:L47:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.004s
67: [verification:L48:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
68: [verification:L49:108s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.554s
69: [verification:L50:108s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
70: [verification:L51:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	36.751s
71: [verification:L52:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	4.087s
72: [verification:L53:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.028s
73: [verification:L54:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.017s
74: [verification:L55:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.968s
75: [verification:L56:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.013s
76: [verification:L57:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.636s
77: [verification:L58:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.112s
78: [verification:L59:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.521s
79: [verification:L60:147s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	5.806s
80: [verification:L61:147s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.044s
81: [verification:L62:147s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.007s
82: [verification:L63:147s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.012s
83: [verification:L64:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.815s
84: [verification:L65:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.020s
85: [verification:L66:150s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.087s
86: [verification:L67:151s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.004s
87: [verification:L68:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	56.119s
88: [verification:L69:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	3.217s
89: [verification:L70:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.056s
90: [verification:L71:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.286s
91: [verification:L72:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.019s
92: [verification:L73:209s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.828s
93: [verification:L74:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	122.764s
94: [verification:L75:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.973s
95: [verification:L76:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.669s
96: [verification:L77:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.237s
97: [verification:L78:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.904s
98: [verification:L79:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.072s
99: [verification:L80:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.266s
100: [verification:L81:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.015s
101: [verification:L82:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.375s
102: [verification:L83:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.018s
103: [verification:L84:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.030s
104: [verification:L85:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.093s
105: [verification:L86:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.062s
106: [verification:L87:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
107: [verification:L88:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.013s
108: [verification:L89:329s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
109: [verification:L90:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
110: [verification:L91:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.491s
111: [verification:L92:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
112: [verification:L93:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.686s
113: [verification:L94:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.070s
114: [verification:L95:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.179s
115: [verification:L96:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.276s
116: [verification:L97:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.386s
117: [verification:L98:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	3.991s
118: [verification:L99:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.495s
119: [verification:L100:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.122s
120: [verification:L101:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.739s
121: [verification:L102:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.022s
122: [verification:L103:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.752s
123: [verification:L104:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.059s
124: [verification:L105:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.087s
125: [verification:L106:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	16.882s
126: [verification:L107:329s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.452s
127: [verification:L108:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.447s
128: [verification:L109:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.134s
129: [verification:L110:344s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.759s
130: [verification:L111:344s] [32m=== make verify-go GREEN ===(B[m
131: [verification:L112:344s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
132: [verification:L113:344s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
133: [verification:L114:344s] ADVISORY /woodpecker/src/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
134: [verification:L115:344s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
135: [verification:L116:344s] ADVISORY /woodpecker/src/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
136: [verification:L117:344s] ADVISORY /woodpecker/src/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
137: [verification:L118:344s] ADVISORY /woodpecker/src/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
138: [verification:L119:344s] ADVISORY /woodpecker/src/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
139: [verification:L120:344s] ADVISORY /woodpecker/src/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
140: [verification:L121:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
141: [verification:L122:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
142: [verification:L123:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
143: [verification:L124:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
144: [verification:L125:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
145: [verification:L126:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
146: [verification:L127:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
147: [verification:L128:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
148: [verification:L129:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
149: [verification:L130:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
150: [verification:L131:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
151: [verification:L132:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
152: [verification:L133:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
153: [verification:L134:344s] ADVISORY /woodpecker/src/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
154: [verification:L135:344s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
155: [verification:L136:344s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
156: [verification:L137:344s] ADVISORY /woodpecker/src/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
157: [verification:L138:344s] ADVISORY /woodpecker/src/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
158: [verification:L139:344s] ADVISORY /woodpecker/src/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
159: [verification:L140:344s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
160: [verification:L141:344s] ADVISORY /woodpecker/src/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
161: [verification:L142:344s] ADVISORY /woodpecker/src/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
162: [verification:L143:344s] ADVISORY /woodpecker/src/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
163: [verification:L144:344s] ADVISORY /woodpecker/src/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
164: [verification:L145:344s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
165: [verification:L146:344s] ADVISORY /woodpecker/src/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
166: [verification:L147:344s] ADVISORY /woodpecker/src/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
167: [verification:L148:344s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
168: [verification:L149:344s] ADVISORY /woodpecker/src/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
169: [verification:L150:344s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
170: [verification:L151:344s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
171: [verification:L152:344s] ADVISORY /woodpecker/src/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
172: [verification:L153:344s] ADVISORY /woodpecker/src/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
173: [verification:L154:344s] ADVISORY /woodpecker/src/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
174: [verification:L155:344s] ADVISORY /woodpecker/src/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
175: [verification:L156:344s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
176: [verification:L157:344s] ADVISORY /woodpecker/src/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
177: [verification:L158:344s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
178: [verification:L159:344s] ADVISORY /woodpecker/src/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
179: [verification:L160:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
180: [verification:L161:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
181: [verification:L162:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
182: [verification:L163:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
183: [verification:L164:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
184: [verification:L165:344s] ADVISORY /woodpecker/src/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
185: [verification:L166:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
186: [verification:L167:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
187: [verification:L168:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
188: [verification:L169:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
189: [verification:L170:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
190: [verification:L171:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
191: [verification:L172:344s] ADVISORY /woodpecker/src/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
192: [verification:L173:344s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
193: [verification:L174:344s] ADVISORY /woodpecker/src/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
194: [verification:L175:345s] 
195: [verification:L176:345s] [32m=== make verify GREEN (registry + active projects) ===(B[m
196: 
````````

## publish-main.json

````````text
1: {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2"}}
````````

## publish-prs.json

````````text
1: []
````````

## attempt.Xfz8w9/clock-preflight.txt

````````text
1: Clock-setting capability remains absent from lima-guestagent
2:        Server: 91.189.91.157 (ntp.ubuntu.com)
3: Poll interval: 34min 8s (min: 32s; max 34min 8s)
4:          Leap: normal
5:       Version: 4
6:       Stratum: 2
7:     Reference: 8E036402
8:     Precision: 1us (-24)
9: Root distance: 25.970ms (max: 5s)
10:        Offset: +12.814ms
11:         Delay: 92.826ms
12:        Jitter: 51.794ms
13:  Packet count: 1696
14:     Frequency: +1.719ppm
````````

## attempt.Xfz8w9/clock-after-gate.txt

````````text
1: Clock-setting capability remains absent from lima-guestagent
2:        Server: 91.189.91.157 (ntp.ubuntu.com)
3: Poll interval: 34min 8s (min: 32s; max 34min 8s)
4:          Leap: normal
5:       Version: 4
6:       Stratum: 2
7:     Reference: 8E036402
8:     Precision: 1us (-24)
9: Root distance: 25.970ms (max: 5s)
10:        Offset: +12.814ms
11:         Delay: 92.826ms
12:        Jitter: 51.794ms
13:  Packet count: 1696
14:     Frequency: +1.719ppm
````````

## capacity-result.json

````````text
1: [
2:   {
3:     "id": "08a3b701c79e92de6b80aa277ec89b9421d5b605a9d2573d48424344b577e7ee",
4:     "available_before_kib": 1247236,
5:     "available_after_kib": 1323768,
6:     "archive": "/Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/worker-v2-migration-f8569db9-capacity-recovery-20260920/08a3b701c79e92de6b80aa277ec89b9421d5b605a9d2573d48424344b577e7ee"
7:   }
8: ]
````````

## publication/operator-publish.sh

````````text
1: #!/bin/bash
2: set -Eeuo pipefail
3: umask 077
4: stage=preflight
5: trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records; reconcile before retry." >&2' ERR
6: unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
7: export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
8: PACKET=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication
9: WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920
10: ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
11: ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
12: GH=/opt/homebrew/bin/gh
13: SHA=f8569db91b5a4549426119846e43c754b4f79751
14: BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
15: REQUEST=51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db
16: PLAN=ci-worker-v2-migration-f8569db9-v1
17: DIGEST=20f284dd88324a6fea8288a03b67f7a15b1cc89d1835ec034b2097ca721e5a74
18: POLICY=ci-worker-v2-migration-bootstrap-20260920-v1
19: BRANCH=principal/worker-v2-migration-20260920
20: REF=refs/heads/$BRANCH
21: shasum -a 256 -c "$PACKET/prepared.sha256"
22: printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
23: test ! -e "$PACKET/publication-claim"
24: RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
25: exec > >(tee "$RUN/transcript.log") 2>&1
26: check_main() {
27:  "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
28:  jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
29: }
30: check_absent_ref() {
31:  "$GH" api "repos/rodriveracom/zero-employee/git/matching-refs/heads/$BRANCH" > "$RUN/refs-$1.json"
32:  jq -e --arg ref "$REF" '[.[]|select(.ref==$ref)]|length==0' "$RUN/refs-$1.json" >/dev/null
33: }
34: echo "[1/5] Verify identity, exact source, receipt, main and unused publication scope. Records: $RUN"
35: "$GH" api user > "$RUN/identity.json"
36: jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
37: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
38: test -z "$(git -C "$WORK" status --porcelain)"
39: git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
40: check_main before
41: check_absent_ref before
42: "$GH" pr list --repo rodriveracom/zero-employee --state all --head "$BRANCH" --json number > "$RUN/prs-before.json"
43: jq -e 'length==0' "$RUN/prs-before.json" >/dev/null
44: test ! -e "$ROOT/delivery-authority/policies/$POLICY.json"
45: test ! -e "$ROOT/delivery-authority/revocations/$POLICY.json"
46: "$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
47: jq -e --arg sha "$SHA" --arg base "$BASE" --arg req "$REQUEST" --arg digest "$DIGEST" --arg plan "$PLAN" '.state=="PASSED" and .exit_code==0 and .request.id==$req and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_id==$plan and .plan_digest==$digest and .request.plan_digest==$digest' "$RUN/receipt.json" >/dev/null
48: python3 - "$ROOT" "$RUN/receipt.json" "$PACKET/bootstrap-policy.json" "$WORK" <<'VERIFY'
49: import pathlib,json,hashlib,datetime,sys
50: r=json.loads(pathlib.Path(sys.argv[2]).read_text());d=pathlib.Path(sys.argv[1])/'local-ci/requests'/r['request']['id']
51: b=(d/'output.log').read_bytes();assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
52: assert hashlib.sha256((d/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
53: p=json.loads(pathlib.Path(sys.argv[3]).read_text());now=datetime.datetime.now(datetime.timezone.utc)
54: start=datetime.datetime.fromisoformat(p['issued_at'].replace('Z','+00:00'));end=datetime.datetime.fromisoformat(p['expires_at'].replace('Z','+00:00'))
55: assert start<=now<end and end-start<=datetime.timedelta(days=14)
56: assert p['expires_at']=='2026-10-03T00:00:00Z' and p['repository_path']==sys.argv[4]
57: assert p['id']=='ci-worker-v2-migration-bootstrap-20260920-v1' and p['check_publisher_id']==4796237
58: VERIFY
59: mkdir "$PACKET/publication-claim"
60: printf '%s\n' "$RUN" > "$PACKET/publication-claim/records"
61: stage=bootstrap-install
62: echo '[2/5] Install the fourth authorized workspace-bound bootstrap policy.'
63: "$ZEO" delivery policy install --runtime-root "$ROOT" --file "$PACKET/bootstrap-policy.json" | tee "$RUN/policy-install.json"
64: stage=source-publication
65: echo '[3/5] Publish the exact qualified source through the trusted publisher.'
66: check_main before-push
67: check_absent_ref before-push
68: git init --bare "$RUN/publisher.git"
69: git -C "$RUN/publisher.git" remote add origin https://github.com/rodriveracom/zero-employee.git
70: git -C "$RUN/publisher.git" fetch "$WORK" "$SHA:refs/heads/verified-source"
71: "$ZEO" publish --runtime-root "$ROOT" --required-plan "$PLAN" --required-plan-digest "$DIGEST" --id "$REQUEST" --sha "$SHA" --ref "$REF" --repository-path "$WORK" --publisher-checkout-path "$RUN/publisher.git" --remote origin --allowed-repository rodriveracom/zero-employee --allowed-push-url https://github.com/rodriveracom/zero-employee.git --home /Users/rodbot --gh-config-dir "$GH_CONFIG_DIR" --ssh-auth-sock '' --credential-helper '!/opt/homebrew/bin/gh auth git-credential' | tee "$RUN/source-publication.json"
72: "$GH" api "repos/rodriveracom/zero-employee/git/ref/heads/$BRANCH" > "$RUN/ref-after.json"
73: jq -e --arg sha "$SHA" '.object.sha==$sha' "$RUN/ref-after.json" >/dev/null
74: stage=pr-and-app
75: echo '[4/5] Create a non-draft PR, verify exact source, publish App check.'
76: check_main before-pr
77: "$GH" pr create --repo rodriveracom/zero-employee --base main --head "$BRANCH" --title 'Migrate pinned worker labels with paused registration and recovery' --body-file "$PACKET/pr-body.md" > "$RUN/pr-url.txt"
78: URL=$(cat "$RUN/pr-url.txt")
79: "$GH" pr view "$URL" --repo rodriveracom/zero-employee --json number,url,state,isDraft,headRefOid,baseRefOid,author > "$RUN/pr-created.json"
80: jq -e --arg sha "$SHA" --arg base "$BASE" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha and .baseRefOid==$base and .author.login=="matorclawson"' "$RUN/pr-created.json" >/dev/null
81: PR=$(jq -er .number "$RUN/pr-created.json")
82: check_main before-app
83: "$ZEO" ci local publish --runtime-root "$ROOT" --plan "$POLICY" --id "$REQUEST" --pull-request "$PR" | tee "$RUN/app-publication.json"
84: stage=readback
85: echo '[5/5] Independent App check and PR readback.'
86: "$GH" api "repos/rodriveracom/zero-employee/commits/$SHA/check-runs" > "$RUN/check-runs.json"
87: jq -e --arg sha "$SHA" '[.check_runs[]|select(.name=="ci/zeo/runtime" and .app.id==4796237 and .head_sha==$sha and .status=="completed" and .conclusion=="success")]|length>0' "$RUN/check-runs.json"
88: check_main final
89: "$GH" pr view "$PR" --repo rodriveracom/zero-employee --json url,state,isDraft,headRefOid,reviewDecision > "$RUN/pr-final.json"
90: jq -e --arg sha "$SHA" '.state=="OPEN" and .isDraft==false and .headRefOid==$sha' "$RUN/pr-final.json"
91: echo "COMPLETE: $URL head $SHA. Retain $RUN. Independent approval and merge remain."
92: echo "No merge or controller/worker activation. Revoke $POLICY when standing controller is live, before 2026-10-03T00:00:00Z."
````````

## publication/bootstrap-policy.json

````````text
1: {
2:   "id": "ci-worker-v2-migration-bootstrap-20260920-v1",
3:   "repository": "rodriveracom/zero-employee",
4:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920",
5:   "base_branch": "main",
6:   "author_logins": [
7:     "profrod-principal",
8:     "matorclawson"
9:   ],
10:   "reviewer_logins": [
11:     "rodriveracom"
12:   ],
13:   "branch_prefixes": [
14:     "principal/",
15:     "codex/"
16:   ],
17:   "paths": [
18:     "**"
19:   ],
20:   "identity": {
21:     "app_id": "4796237",
22:     "installation_id": 158299297,
23:     "slug": "zeo-delivery",
24:     "api_base_url": "https://api.github.com",
25:     "expected_integration_id": 4796237
26:   },
27:   "keychain_service": "zeo-delivery",
28:   "keychain_account": "app-4796237",
29:   "ruleset_id": 21196807,
30:   "required_checks": [
31:     "ci/zeo/runtime"
32:   ],
33:   "check_publisher_id": 4796237,
34:   "check_publishers": {
35:     "ci/zeo/runtime": 4796237
36:   },
37:   "bypass_evidence_scope": "delivery_actor",
38:   "evidence_url": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5745752401",
39:   "issued_at": "2026-09-20T01:06:01Z",
40:   "expires_at": "2026-10-03T00:00:00Z"
41: }
````````

## publication/pr-body.md

````````text
1: A worker profile transition previously changed ownership without migrating pinned guest labels or authenticating the new registration. Ordinary transitions now refuse changed guest inputs before fencing; explicit `--migrate-labels` permits only the exact pinned labels-line replacement, with durable intent and interrupted-run recovery. Registration stays paused and the one-shot operation stops the guest before completion, retaining the claim. No live activation is part of this PR.
2: 
3: W-1 is the first commit. W-2 retains the pool scheduling boundary; W-3 adds the outgoing SUPERSEDED-BY observation. A separate test-only change preserves the actual error when the runtime-cutover uncertainty fixture fails before its intended scenario; the prior failure's root cause remains unknown.
4: 
5: Validation: exact head f8569db91b5a4549426119846e43c754b4f79751 passed 20 isolated race-enabled repetitions of the cutover case and full isolated make verify on main71f15edf. Signed request51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db; actual executor log20821bytes SHA2560a2f5850ef3ffadc4bfc81f0422d07b0344050ce16fab75175e3966bceba7e2b. Physical worker migration remains subject to separate operator acceptance after merge. Evidence and downloadable flat Markdown are on org issue717.
````````

## publication/prepared.sha256

````````text
1: 0b504d6801b9c47116b99ff52d23ddca5527e373e291cd4019b10c7484ec26b0  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication/operator-publish.sh
2: e3eb32a165079b4eb3b87a61d68bdbc3cc9003a6c7790b42cd20835b028adf48  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication/bootstrap-policy.json
3: c293962935b77d56a5e0a9d43ef1e717d15aca1f8fdc47881bcb48bc6eeaad1e  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication/pr-body.md
````````

## publication/refs-before.json

````````text
1: []
````````

# Historical source and evidence, superseded status noted above
# Issue717 — failed gate reconciled; diagnostic candidate f8569db9

This opening record supersedes qualification-pending statements in the preserved prior source packet below. No source is published and no migration PR is ready.

The operator unlocked the login Keychain and identity succeeded. Attempt AN2ik1 archived/retired only completed PR135 request9daf98..., then installed and ran the migration gate. The trusted receipt reader independently verifies request08a3b701c79e92de6b80aa277ec89b9421d5b605a9d2573d48424344b577e7ee **FAILED / exit1**, headea0bb50580df468f469797059560217867cb6b87, main71f15edf5d4bff7bf37e71aac8bba7a7efa303d2. Source bundle SHA256d7ae285dc25feaab727a6e36083ee8be6ca2d7ad466ad2f0fc11777969cc65c8 and actual output log SHA2565e5d34eb777f35a8013d9485a01ac236161014724999267bec47397326466c0e /11495bytes match the signed receipt. The controller's own exit0 does not mean the gate passed: the receipt state/exit caused the operator script to stop as designed.

Actual failure: `internal/runtimecutover/transition_test.go:246`, TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward, message `candidate reverted` (executor output verification:L95-L98). The migration package internal/localci passed (verification:L68), as did cmd/zeo. The full gate remains failed. Clock-before evidence passed; script stopped before clock-after, so no new clock-after observation is claimed.

Root cause **UNKNOWN**. The original test accepts any Apply error, discards it, then interprets missing candidate effects as rollback. That hides earlier refusal. New commit f8569db91b5a4549426119846e43c754b4f79751 changes only that test: requires the intended uncertain-after-bootstrap error, retains all ownership/forward-recovery assertions, and prints the actual error, bootstrap count, writer, mutations and durable Status on failure. No production code, timeout, guard or expected ownership behavior changed. This improves diagnosis; it is not represented as a proven root-cause fix.

The new isolated plan repeats the exact case20times with race detection before full make verify. If it fails, the log now identifies the refusal and phase; if it passes, full verify still must pass before publication. No host candidate execution occurred in this continuation. Local formatting, whitespace and shell syntax checks passed. Behavioral status at the new head is UNKNOWN until execution.

## Operator command — localhost

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-qualify.sh"
'
```

This is a fresh immutable plan, request generation and dispatch claim. Do not rerun the consumed old packet. The only cleanup target is the completed FAILED request08a3b701..., which must be archived, rehashed and signed-receipt verified before supported retirement, and only if capacity requires it. FAILED terminal retirement is supported (`internal/localci/retirement.go:48`, retirement_binding_test.go:206). Original attempt and host evidence remain retained. The script installs the new gate plan and stops after qualification; it does not install bootstrap authority, push source, create a PR, activate a worker, merge or revoke anything. Operator execution is required by the standing installation restriction.

## Current evidence and exact changes

## previous-verified-receipt.json

````````text
1: {"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"08a3b701c79e92de6b80aa277ec89b9421d5b605a9d2573d48424344b577e7ee","plan_id":"ci-worker-v2-migration-ea0bb505-v1","plan_digest":"9a8fc2c8cdf8ec40d99c590a169cefd33a031f9e8f1a319e36f3162636d065a7","repository":"rodriveracom/zero-employee","head_sha":"ea0bb50580df468f469797059560217867cb6b87","base_sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","source_digest":"d7ae285dc25feaab727a6e36083ee8be6ca2d7ad466ad2f0fc11777969cc65c8","generation":"migration1","created_at":"2026-09-20T00:43:02.703262Z"},"plan_digest":"9a8fc2c8cdf8ec40d99c590a169cefd33a031f9e8f1a319e36f3162636d065a7","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"FAILED","exit_code":1,"started_at":"2026-09-20T00:43:02.960968Z","completed_at":"2026-09-20T00:48:42.002321Z","log_digest":"5e5d34eb777f35a8013d9485a01ac236161014724999267bec47397326466c0e","log_bytes":11495,"signature":"f4sQU5EG6R1Mol82ozQZj0c2bPG+JU8bTAzTBZe4GwumUBlJFntI3MBnQj9dQyGhEEDALVqDJmJXx5u9VnHmBg=="}
````````

## previous-verified-output.log

````````text
1: Note: switching to 'ea0bb50580df468f469797059560217867cb6b87'.
2: 
3: You are in 'detached HEAD' state. You can look around, make experimental
4: changes and commit them, and you can discard any commits you make in this
5: state without impacting any branches by switching back to a branch.
6: 
7: If you want to create a new branch to retain commits you create, you may
8: do so (now or later) by using -c with the switch command. Example:
9: 
10:   git switch -c <new-branch-name>
11: 
12: Or undo this operation with:
13: 
14:   git switch -
15: 
16: Turn off this advice by setting config variable advice.detachedHead to false
17: 
18: # workflow
19: [verification:L0:0s] + git config --global --add safe.directory /woodpecker/src
20: [verification:L1:0s] + test ! -e /var/run/docker.sock
21: [verification:L2:0s] + test -z "$SSH_AUTH_SOCK"
22: [verification:L3:0s] + test "$(git rev-parse HEAD)" = "ea0bb50580df468f469797059560217867cb6b87"
23: [verification:L4:0s] + git update-ref refs/remotes/origin/main 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
24: [verification:L5:0s] + mkdir -m 0777 /tmp/zeo-publication
25: [verification:L6:0s] + chown -R nobody:$(id -g nobody) /woodpecker/src
26: [verification:L7:0s] + su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; make verify RELEASE_BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2; test -z "$(git status --porcelain)"'
27: [verification:L8:0s] go: downloading golang.org/x/sys v0.47.0
28: [verification:L9:0s] go: downloading gopkg.in/yaml.v3 v3.0.1
29: [verification:L10:1s] go: downloading github.com/pelletier/go-toml/v2 v2.2.3
30: [verification:L11:1s] go: downloading github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
31: [verification:L12:1s] go: downloading modernc.org/sqlite v1.57.0
32: [verification:L13:1s] go: downloading github.com/mattn/go-isatty v0.0.24
33: [verification:L14:1s] go: downloading github.com/google/uuid v1.6.0
34: [verification:L15:1s] go: downloading golang.org/x/text v0.14.0
35: [verification:L16:7s] go: downloading modernc.org/libc v1.74.4
36: [verification:L17:11s] go: downloading modernc.org/mathutil v1.7.1
37: [verification:L18:11s] go: downloading github.com/dustin/go-humanize v1.0.1
38: [verification:L19:11s] go: downloading modernc.org/memory v1.11.0
39: [verification:L20:11s] go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
40: [verification:L21:29s] project registry valid
41: [verification:L22:29s]   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
42: [verification:L23:29s]   zeo-app: PLANNED (verify-app)
43: [verification:L24:29s] [34mRunning Go Unit 1 gate...(B[m
44: [verification:L25:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	36.184s
45: [verification:L26:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.013s
46: [verification:L27:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.007s
47: [verification:L28:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.011s
48: [verification:L29:97s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
49: [verification:L30:97s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
50: [verification:L31:97s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
51: [verification:L32:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.053s
52: [verification:L33:97s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
53: [verification:L34:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.010s
54: [verification:L35:97s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
55: [verification:L36:97s] ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.015s
56: [verification:L37:97s] ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
57: [verification:L38:97s] ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.206s
58: [verification:L39:97s] ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.368s
59: [verification:L40:97s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.064s
60: [verification:L41:97s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.568s
61: [verification:L42:97s] ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.106s
62: [verification:L43:97s] ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.033s
63: [verification:L44:98s] ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.308s
64: [verification:L45:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.795s
65: [verification:L46:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
66: [verification:L47:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
67: [verification:L48:103s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.620s
68: [verification:L49:103s] ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
69: [verification:L50:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	36.449s
70: [verification:L51:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	3.352s
71: [verification:L52:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.043s
72: [verification:L53:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.013s
73: [verification:L54:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.034s
74: [verification:L55:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.008s
75: [verification:L56:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.517s
76: [verification:L57:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.132s
77: [verification:L58:139s] ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	10.493s
78: [verification:L59:141s] ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	5.921s
79: [verification:L60:141s] ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.037s
80: [verification:L61:141s] ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.008s
81: [verification:L62:142s] ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.017s
82: [verification:L63:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.764s
83: [verification:L64:144s] ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.027s
84: [verification:L65:145s] ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.079s
85: [verification:L66:145s] ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
86: [verification:L67:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	55.948s
87: [verification:L68:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	3.139s
88: [verification:L69:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.049s
89: [verification:L70:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.268s
90: [verification:L71:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.018s
91: [verification:L72:203s] ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	45.785s
92: [verification:L73:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/money	122.042s
93: [verification:L74:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	2.902s
94: [verification:L75:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	2.629s
95: [verification:L76:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.227s
96: [verification:L77:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.883s
97: [verification:L78:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/operatorinteraction	1.080s
98: [verification:L79:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.285s
99: [verification:L80:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.012s
100: [verification:L81:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.387s
101: [verification:L82:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
102: [verification:L83:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.031s
103: [verification:L84:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.089s
104: [verification:L85:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.073s
105: [verification:L86:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.006s
106: [verification:L87:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.019s
107: [verification:L88:323s] ?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
108: [verification:L89:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
109: [verification:L90:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.470s
110: [verification:L91:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.008s
111: [verification:L92:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.632s
112: [verification:L93:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.076s
113: [verification:L94:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.206s
114: [verification:L95:323s] --- FAIL: TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward (0.02s)
115: [verification:L96:323s]     transition_test.go:246: candidate reverted
116: [verification:L97:323s] FAIL
117: [verification:L98:323s] FAIL	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	5.285s
118: [verification:L99:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.341s
119: [verification:L100:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.006s
120: [verification:L101:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.336s
121: [verification:L102:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.118s
122: [verification:L103:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.753s
123: [verification:L104:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
124: [verification:L105:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/standingrecovery	4.521s
125: [verification:L106:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.063s
126: [verification:L107:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
127: [verification:L108:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.103s
128: [verification:L109:323s] ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.456s
129: [verification:L110:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.493s
130: [verification:L111:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.141s
131: [verification:L112:337s] ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.741s
132: [verification:L113:337s] FAIL
133: [verification:L114:337s] make: *** [Makefile:201: verify-go] Error 1
134: uuid=01M2Y48EZMRGM8Z3ZBRN9QZVRD: exit code 2
135: 
136: {"level":"fatal","error":"uuid=01M2Y48EZMRGM8Z3ZBRN9QZVRD: exit code 2","time":"2026-09-20T01:48:41+01:00","message":"error running cli"}
````````

## main.json

````````text
1: {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2"}}
````````

## operator-qualify.sh

````````text
1: #!/bin/bash
2: set -Eeuo pipefail
3: umask 077
4: stage=preflight
5: trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records. Do not rerun before reconciliation." >&2' ERR
6: unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
7: export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
8: PACKET=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920
9: WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920
10: ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
11: ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
12: GH=/opt/homebrew/bin/gh
13: COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
14: SHA=f8569db91b5a4549426119846e43c754b4f79751
15: OLD=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
16: BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
17: PLAN=ci-worker-v2-migration-f8569db9-v1
18: test ! -e "$PACKET/dispatch-claim"
19: RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
20: exec > >(tee "$RUN/transcript.log") 2>&1
21: check_main() {
22:   "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
23:   jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
24: }
25: stage=clock-preflight
26: printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$COLIMA" | shasum -a 256 -c -
27: shasum -a 256 -c "$PACKET/prepared.sha256"
28: python3 - "$PACKET/clock-evidence.json" <<'CLOCK_EVIDENCE'
29: import hashlib,json,pathlib,sys
30: m=json.loads(pathlib.Path(sys.argv[1]).read_text())
31: for name,digest in m['sha256'].items():
32:     assert hashlib.sha256(pathlib.Path(name).read_bytes()).hexdigest()==digest, name
33: records=[json.loads(line) for line in pathlib.Path(m['trace']).read_text().splitlines()]
34: complete=[r for r in records if r.get('kind')=='complete']
35: assert len(complete)==1 and complete[0]['elapsed_seconds']>=900
36: assert complete[0]['realtime_regressions']==0 and complete[0]['monotonic_regressions']==0
37: print('Retained 900-second stability evidence verified; current guest checks follow')
38: CLOCK_EVIDENCE
39: /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-preflight.txt"
40: stage=preflight
41: echo "[1/4] Checking identity, exact source and main. Records: $RUN"
42: "$GH" api user > "$RUN/identity.json"
43: jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
44: printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
45: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
46: test -z "$(git -C "$WORK" status --porcelain)"
47: git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
48: git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
49: check_main before
50: stage=capacity
51: echo '[2/4] Checking staging; archive and retire only the previous completed worker gate if needed.'
52: python3 "$PACKET/archive-completed-worker.py"
53: /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -c 'set -eu; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; test -z "$(docker ps -q)"' | tee "$RUN/capacity.txt"
54: # Exclusive per-candidate dispatch claim persists on failure; reconciliation precedes any retry.
55: mkdir "$PACKET/dispatch-claim"
56: printf '%s\n' "$RUN" > "$PACKET/dispatch-claim/records"
57: stage=install-prepare
58: echo '[3/4] Installing exact plan and preparing retained request...'
59: "$ZEO" ci local install --runtime-root "$ROOT" --file "$PACKET/gate-plan.json" > "$RUN/plan-install.json"
60: DIGEST=$(jq -er .plan_digest "$RUN/plan-install.json")
61: "$ZEO" ci local prepare --runtime-root "$ROOT" --plan "$PLAN" --head "$SHA" --base "$BASE" --generation diagnosis1 > "$RUN/request.json"
62: REQUEST=$(jq -er .id "$RUN/request.json")
63: echo "Request: $REQUEST; plan digest: $DIGEST"
64: stage=full-isolated-gate
65: echo '[4/4] Running repeated isolated cutover regression, then full make verify. Output follows; up to 30 minutes.'
66: "$ZEO" ci local run --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/gate.log" 2>&1 &
67: job=$!
68: tail -f "$RUN/gate.log" &
69: viewer=$!
70: ( while kill -0 "$job" 2>/dev/null; do sleep 20; if kill -0 "$job" 2>/dev/null; then echo "Gate still running. Request $REQUEST; retained log $RUN/gate.log"; fi; done ) &
71: heartbeat=$!
72: set +e
73: wait "$job"
74: rc=$?
75: set -e
76: kill "$heartbeat" 2>/dev/null || true
77: wait "$heartbeat" 2>/dev/null || true
78: kill "$viewer" 2>/dev/null || true
79: wait "$viewer" 2>/dev/null || true
80: tail -n 25 "$RUN/gate.log"
81: echo "ISOLATED_CONTROLLER_EXIT=$rc"
82: test "$rc" = 0
83: "$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
84: jq -e --arg sha "$SHA" --arg base "$BASE" --arg digest "$DIGEST" '.state=="PASSED" and .exit_code==0 and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_digest==$digest' "$RUN/receipt.json"
85: python3 - "$ROOT" "$REQUEST" "$RUN/receipt.json" "$RUN/verified-full-gate.log" <<'LOG_CHECK'
86: import hashlib,json,pathlib,sys
87: r=json.loads(pathlib.Path(sys.argv[3]).read_text())
88: b=(pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'output.log').read_bytes()
89: assert hashlib.sha256((pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
90: assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
91: pathlib.Path(sys.argv[4]).write_bytes(b)
92: LOG_CHECK
93: /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-after-gate.txt"
94: check_main after-gate
95: test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
96: test -z "$(git -C "$WORK" status --porcelain)"
97: echo "QUALIFICATION COMPLETE: $SHA request $REQUEST. Retain $RUN."
98: echo 'No source publication, bootstrap policy install, PR, merge, worker transition, controller activation or revocation. Stop here for receipt reconciliation.'
````````

## gate-plan.json

````````text
1: {
2:   "schema": "zeo.ci-plan/v1",
3:   "id": "ci-worker-v2-migration-f8569db9-v1",
4:   "repository": "rodriveracom/zero-employee",
5:   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920",
6:   "check_name": "ci/zeo/runtime",
7:   "colima": {
8:     "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
9:     "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
10:   },
11:   "profile": "zeoci",
12:   "worker_binary": ".local/bin/woodpecker-cli",
13:   "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6",
14:   "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
15:   "commands": [
16:     "mkdir -m 0777 /tmp/zeo-publication",
17:     "chown -R nobody:$(id -g nobody) /woodpecker/src",
18:     "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; go test -race -count=20 ./internal/runtimecutover -run ^TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward$; make verify RELEASE_BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2; test -z \"$(git status --porcelain)\"'"
19:   ],
20:   "timeout_seconds": 1800
21: }
````````

## archive-completed-worker.py

````````text
1: import fcntl, hashlib, json, os, pathlib, shutil, subprocess, tarfile
2: 
3: os.umask(0o077)
4: root = pathlib.Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911')
5: packet = pathlib.Path('/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920')
6: archive = pathlib.Path('/Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/worker-v2-migration-f8569db9-capacity-recovery-20260920')
7: zeo = '/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64'
8: colima = '/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
9: helper_sha = '7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455'
10: helper = '/home/rodbot.guest/.local/lib/zeo-ci-guest/'+helper_sha+'/zeo-ci-guest'
11: ids = ['08a3b701c79e92de6b80aa277ec89b9421d5b605a9d2573d48424344b577e7ee']
12: 
13: def digest(path):
14:  with open(path,'rb') as f:
15:   h=hashlib.sha256()
16:   for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
17:  return h.hexdigest()
18: def run(args, timeout=30):
19:  return subprocess.run(args,check=True,capture_output=True,timeout=timeout).stdout
20: def guest(script):
21:  return run([colima,'ssh','--profile','zeoci','--','sh','-c',script])
22: def available():
23:  return int(guest('set -eu; test -z "$(docker ps -q)"; df -Pk "$HOME/zeo-ci-jobs"').splitlines()[-1].split()[3])
24: assert digest(zeo)=='98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8'
25: assert digest(colima)=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
26: assert guest('sha256sum '+helper).decode().split()[0]==helper_sha
27: assert pathlib.Path('/Volumes/AIPEMedia1').is_mount()
28: assert shutil.disk_usage('/Volumes/AIPEMedia1').free>2*1024**3
29: archive.mkdir(exist_ok=False)
30: results=[]
31: for id in ids:
32:  before=available()
33:  if before>=1310720: break
34:  d=root/'local-ci/requests'/id
35:  assert not (d/'retirement.json').exists() and not (d/'retirement-intent.json').exists()
36:  out=archive/id;out.mkdir()
37:  with open(d/'run.lock','r+b') as lock:
38:   fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
39:   raw=run([zeo,'ci','local','receipt','--runtime-root',str(root),'--id',id])
40:   r=json.loads(raw)
41:   assert r['request']['id']==id and r['request']['repository']=='rodriveracom/zero-employee'
42:   assert r['state']=='FAILED' and r['exit_code']==1
43:   assert r['request']['head_sha']=='ea0bb50580df468f469797059560217867cb6b87'
44:   assert r['request']['base_sha']=='71f15edf5d4bff7bf37e71aac8bba7a7efa303d2'
45:   (out/'verified-receipt.json').write_bytes(raw)
46:   for f in d.iterdir():
47:    assert not f.is_symlink() and f.is_file(), str(f)
48:    if f.name!='run.lock': shutil.copy2(f,out/f.name)
49:   plan=root/'local-ci/plans'/(r['request']['plan_id']+'.json')
50:   shutil.copy2(plan,out/'plan.json')
51:   assert digest(out/'source.bundle')==r['request']['source_digest']
52:   assert digest(out/'output.log')==r['log_digest']
53:   with open(out/'guest-workspace.tar.gz','xb') as f:
54:    subprocess.run([colima,'ssh','--profile','zeoci','--','tar','--numeric-owner','-C','/home/rodbot.guest/zeo-ci-jobs','-czf','-','--',id],stdout=f,stderr=subprocess.PIPE,check=True,timeout=120)
55:    f.flush();os.fsync(f.fileno())
56:   members={}
57:   with tarfile.open(out/'guest-workspace.tar.gz','r:gz') as tar:
58:    for entry in tar:
59:     assert entry.name==id or entry.name.startswith(id+'/')
60:     if entry.isfile():
61:      f=tar.extractfile(entry);h=hashlib.sha256()
62:      for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
63:      members[entry.name]={'size':entry.size,'sha256':h.hexdigest()}
64:    assert members[id+'/source.bundle']['sha256']==r['request']['source_digest']
65:    assert tar.extractfile(id+'/outcome').read().decode().strip()==str(r['exit_code'])
66:   manifest={'request_id':id,'files':{f.name:digest(f) for f in out.iterdir() if f.is_file()},'guest_files':members,'state':'ARCHIVED_AND_REHASHED_BEFORE_RETIREMENT'}
67:   (out/'archive-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
68:   assert all(digest(out/name)==sha for name,sha in manifest['files'].items())
69:  # The supported controller reacquires run.lock and revalidates signed evidence.
70:  print('Verified complete archive; retiring',id,flush=True)
71:  (out/'retirement-dispatched.json').write_text(json.dumps({'id':id,'helper':helper,'sha256':helper_sha})+'\n')
72:  proc=subprocess.run([zeo,'ci','local','retire','--runtime-root',str(root),'--id',id,'--retirement-helper-binary',helper,'--retirement-helper-sha256',helper_sha],capture_output=True,timeout=210)
73:  (out/'retirement.stdout').write_bytes(proc.stdout);(out/'retirement.stderr').write_bytes(proc.stderr)
74:  assert proc.returncode==0, 'Supported retirement refused; reconcile before any retry: '+str(out)
75:  retired=json.loads(proc.stdout);assert retired['request_id']==id
76:  after=available()
77:  results.append({'id':id,'available_before_kib':before,'available_after_kib':after,'archive':str(out)})
78:  (packet/'capacity-result.json').write_text(json.dumps(results,indent=2)+'\n')
79:  print('Available staging KiB:',after,flush=True)
80: assert available()>=1310720,'Selected scope exhausted; retain hold, do not expand cleanup'
81: print('CAPACITY_RESTORED; qualification has not been dispatched',flush=True)
````````

## check-clock.sh

````````text
1: #!/bin/sh
2: set -eu
3: test "$(hostname)" = colima-zeoci
4: systemctl is-active --quiet lima-guestagent
5: systemctl is-active --quiet systemd-timesyncd
6: test "$(cat /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf)" = "$(printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME')"
7: test "$(systemctl show lima-guestagent -p DropInPaths --value)" = /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
8: caps=$(systemctl show lima-guestagent -p CapabilityBoundingSet --value)
9: case " $caps " in *' cap_sys_time '*) exit 1;; esac
10: pid=$(systemctl show lima-guestagent -p MainPID --value)
11: python3 - "$pid" <<'CAP_CHECK'
12: import pathlib,sys
13: pid=int(sys.argv[1]); assert pid>0
14: fields=dict(line.split(':',1) for line in pathlib.Path(f'/proc/{pid}/status').read_text().splitlines() if ':' in line)
15: for name in ('CapEff','CapPrm','CapBnd'):
16:     assert not int(fields[name].strip(),16)&(1<<25), name
17: print('Clock-setting capability remains absent from lima-guestagent')
18: CAP_CHECK
19: test "$(timedatectl show -p NTPSynchronized --value)" = yes
20: timedatectl timesync-status
````````

## clock-evidence.json

````````text
1: {
2:   "trace": "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/trace.jsonl",
3:   "sha256": {
4:     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/trace.jsonl": "1ce226c71d1071d3adfa11f25ec020a94479abc7b1240d8b3fec45f1ef3d53ac",
5:     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/change.log": "138fef2e6e3a25936c0c63c7dc5127d6ebf5038eb31e090ec5cb885821f5aa23",
6:     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/readback.txt": "c69d493407ea3335ebd955276833e017ede674a13cce8f8faf91a6da9e1f56a5",
7:     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/stability-summary.json": "fc9b8747e9c41846ef452bac3d6cde49fa45d2c6f4b496a7b12376e08af8a919"
8:   },
9:   "limitation": "Observed stability interval; not proof that future time adjustments cannot occur. Guest-agent permission and NTP checked again before and after gate."
10: }
````````

## prepared.sha256

````````text
1: d77533b0a41a473a63b977f70d27cb733ed43b520db7706c35145ca9c669a3b1  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/operator-qualify.sh
2: c2276f45cb3fbb97c6b7c5a758eafd070903274fd5a057bee80be4ef2d64778f  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/archive-completed-worker.py
3: 786551e092e21855de8f335268067ffefc51473e76aac3338c39c4d6138c0d5e  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/check-clock.sh
4: 72e406408e3692878f89936a530450b5fb31316471e164b143493880dc648415  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/clock-evidence.json
5: c607ba01204798d5820855e6decbc315285ac81e1edd761f88d54a17f727289c  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/gate-plan.json
````````

## Complete new diff ea0bb50580df468f469797059560217867cb6b87..f8569db91b5a4549426119846e43c754b4f79751

````````text
1: diff --git a/internal/runtimecutover/transition_test.go b/internal/runtimecutover/transition_test.go
2: index d16a5291..eb6a6495 100644
3: --- a/internal/runtimecutover/transition_test.go
4: +++ b/internal/runtimecutover/transition_test.go
5: @@ -239,11 +239,16 @@ func TestInterruptAfterFenceRecoversWithoutRelayAndPreservesAcceptedWork(t *test
6:  func TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward(t *testing.T) {
7:  	p, e, h := fixture(t)
8:  	h.bootstrapUncertain = true
9: -	if err := e.Apply(context.Background(), p.Directory, p.Authority); err == nil {
10: +	applyErr := e.Apply(context.Background(), p.Directory, p.Authority)
11: +	if applyErr == nil {
12:  		t.Fatal("ambiguous bootstrap passed")
13:  	}
14: -	if len(h.bootstrapBytes) != 1 || h.writer != p.CandidateBinary {
15: -		t.Fatal("candidate reverted")
16: +	// A refusal before bootstrap is not the uncertain-after-effect scenario.
17: +	// Preserve the actual refusal and durable state instead of misreporting
18: +	// every earlier failure as a candidate rollback.
19: +	if applyErr.Error() != "candidate bootstrap failed or uncertain; automatic rollback is forbidden" || len(h.bootstrapBytes) != 1 || h.writer != p.CandidateBinary {
20: +		record, _, statusErr := Status(p.Directory)
21: +		t.Fatalf("uncertain bootstrap not established: apply=%v bootstraps=%d writer=%q mutations=%v status=%+v status_error=%v", applyErr, len(h.bootstrapBytes), h.writer, h.mutations, record, statusErr)
22:  	}
23:  	_, digest, err := Status(p.Directory)
24:  	if err != nil {
````````

## Current internal/runtimecutover/transition_test.go

````````text
1: package runtimecutover
2: 
3: import (
4: 	"context"
5: 	"encoding/json"
6: 	"errors"
7: 	"fmt"
8: 	"os"
9: 	"path/filepath"
10: 	"strconv"
11: 	"strings"
12: 	"testing"
13: 	"time"
14: )
15: 
16: type fakeHost struct {
17: 	t                     *testing.T
18: 	p                     Plan
19: 	writer                string
20: 	pid                   int
21: 	birth                 string
22: 	bootoutExit           int
23: 	registrationUncertain bool
24: 	uncertainAfterFence   bool
25: 	bootstrapUncertain    bool
26: 	mutations             [][]string
27: 	bootstrapBytes        [][]byte
28: 	delivered             map[string]bool
29: 	deliveries            int
30: }
31: 
32: func (h *fakeHost) Run(_ context.Context, args []string, _ []byte) Result {
33: 	ok := func(out string) Result { return Result{Stdout: out} }
34: 	if args[0] == "/usr/bin/codesign" {
35: 		switch args[1] {
36: 		case "--verify":
37: 			return ok("")
38: 		case "-dvvv":
39: 			return Result{Stderr: "TeamIdentifier=" + h.p.SigningTeam + "\nIdentifier=" + h.p.SigningIdentifier + "\n"}
40: 		case "-d":
41: 			if strings.HasPrefix(args[2], "--extract-certificates=") {
42: 				path := strings.TrimPrefix(args[2], "--extract-certificates=") + "0"
43: 				if err := os.WriteFile(path, []byte("cert"), 0600); err != nil {
44: 					h.t.Fatal(err)
45: 				}
46: 				return ok("")
47: 			}
48: 			return ok("designated => identifier signed and anchor apple generic")
49: 		}
50: 	}
51: 	if args[0] == "/usr/bin/openssl" {
52: 		return ok("SHA1 Fingerprint=" + h.p.SigningFingerprint)
53: 	}
54: 	if args[0] == "/usr/bin/plutil" {
55: 		b, err := os.ReadFile(args[len(args)-1])
56: 		if err != nil {
57: 			h.t.Fatal(err)
58: 		}
59: 		return ok(string(b))
60: 	}
61: 	if args[0] == h.p.Tmux {
62: 		return ok("%1 6001\n%2 6002\n")
63: 	}
64: 	if args[0] == "launchctl" {
65: 		switch args[1] {
66: 		case "print":
67: 			if h.registrationUncertain {
68: 				return Result{Exit: 5}
69: 			}
70: 			if h.writer == "" {
71: 				return Result{Exit: 113}
72: 			}
73: 			return ok(fmt.Sprintf("service = {\n pid = %d\n}\n", h.pid))
74: 		case "bootout":
75: 			h.mutations = append(h.mutations, append([]string(nil), args...))
76: 			h.writer = ""
77: 			h.pid = 0
78: 			h.registrationUncertain = h.uncertainAfterFence
79: 			return Result{Exit: h.bootoutExit}
80: 		case "bootstrap":
81: 			h.mutations = append(h.mutations, append([]string(nil), args...))
82: 			if h.writer != "" {
83: 				h.t.Fatal("attempted duplicate bootstrap")
84: 			}
85: 			b, err := os.ReadFile(h.p.Plist)
86: 			if err != nil {
87: 				h.t.Fatal(err)
88: 			}
89: 			h.bootstrapBytes = append(h.bootstrapBytes, b)
90: 			var plist struct{ ProgramArguments []string }
91: 			if err = json.Unmarshal(b, &plist); err != nil {
92: 				h.t.Fatal(err)
93: 			}
94: 			h.writer = plist.ProgramArguments[0]
95: 			h.pid = 7001
96: 			h.birth = "Tue Sep 15 10:00:00 2026"
97: 			if h.bootstrapUncertain {
98: 				return Result{Exit: -1, Uncertain: "timeout after effect"}
99: 			}
100: 			return ok("")
101: 		}
102: 	}
103: 	if args[0] == "ps" {
104: 		if args[1] == "-axo" {
105: 			rows := "1 /sbin/launchd\n6001 /bin/actor\n6002 /bin/actor\n"
106: 			if h.writer != "" {
107: 				rows += fmt.Sprintf("%d %s\n", h.pid, h.writer)
108: 			}
109: 			return ok(rows)
110: 		}
111: 		pid, _ := strconv.Atoi(args[2])
112: 		spec := args[4]
113: 		if pid == 6001 || pid == 6002 {
114: 			if spec == "lstart=" {
115: 				return ok("Mon Sep 14 10:00:00 2026")
116: 			}
117: 			if pid == 6001 {
118: 				return ok("claude --agent zeo-master")
119: 			}
120: 			return ok("claude --agent zeo-sparring")
121: 		}
122: 		if h.writer != "" && pid == h.pid {
123: 			switch spec {
124: 			case "comm=":
125: 				return ok(h.writer)
126: 			case "lstart=":
127: 				return ok(h.birth)
128: 			case "command=":
129: 				return ok(h.writer + " daemon run --runtime-root " + h.p.Root)
130: 			}
131: 		}
132: 		return Result{Exit: 1}
133: 	}
134: 	h.t.Fatalf("unexpected fake command: %v", args)
135: 	return Result{Exit: 99}
136: }
137: func fixture(t *testing.T) (Plan, *Engine, *fakeHost) {
138: 	t.Helper()
139: 	base := t.TempDir()
140: 	base, err := filepath.EvalSymlinks(base)
141: 	if err != nil {
142: 		t.Fatal(err)
143: 	}
144: 	root := filepath.Join(base, "runtime")
145: 	directory := filepath.Join(base, "cutover")
146: 	for _, dir := range []string{root, directory, filepath.Join(root, "bin"), filepath.Join(root, "accepted")} {
147: 		if err = os.MkdirAll(dir, 0700); err != nil {
148: 			t.Fatal(err)
149: 		}
150: 	}
151: 	pin := func(name, content string, mode os.FileMode) PinnedFile {
152: 		path := filepath.Join(base, name)
153: 		if err = os.WriteFile(path, []byte(content), mode); err != nil {
154: 			t.Fatal(err)
155: 		}
156: 		return PinnedFile{Path: path, SHA256: Digest([]byte(content))}
157: 	}
158: 	p := Plan{Schema: "zeo.runtime-cutover/v1", Authority: "operator-approved-rehearsal", Root: root, Directory: directory, UID: os.Geteuid(), Label: "test.zeo.cutover", Plist: filepath.Join(base, "installed.plist"), CandidateBinary: filepath.Join(root, "bin/candidate"), ExpectedHead: strings.Repeat("a", 40), SigningIdentifier: "test.zeo", SigningTeam: "TEAM", SigningFingerprint: strings.Repeat("B", 40), Tmux: "/test/tmux", TmuxSocket: filepath.Join(root, "tmux.sock"), State: []StateAnchor{{Path: "accepted", Mode: "append"}}}
159: 	p.OriginalBinary = pin("old-binary", "old signed executable", 0700)
160: 	p.CandidateSource = pin("candidate-signed", "candidate signed executable", 0700)
161: 	plist := func(exe string) string {
162: 		b, _ := json.Marshal(map[string]any{"Label": p.Label, "ProgramArguments": []string{exe, "daemon", "run", "--runtime-root", p.Root}})
163: 		return string(b)
164: 	}
165: 	p.OriginalPlist = pin("original.plist", plist(p.OriginalBinary.Path), 0600)
166: 	p.CandidatePlist = pin("candidate.plist", plist(p.CandidateBinary), 0600)
167: 	if err = os.WriteFile(p.Plist, []byte(plist(p.OriginalBinary.Path)), 0600); err != nil {
168: 		t.Fatal(err)
169: 	}
170: 	p.Protected = []ProtectedProcess{{PID: 5001, Birth: "Mon Sep 14 10:00:00 2026", Command: p.OriginalBinary.Path + " daemon run --runtime-root " + p.Root, Role: "daemon"}, {PID: 6001, Birth: "Mon Sep 14 10:00:00 2026", Command: "claude --agent zeo-master", Role: "master", Pane: "%1"}, {PID: 6002, Birth: "Mon Sep 14 10:00:00 2026", Command: "claude --agent zeo-sparring", Role: "sparring", Pane: "%2"}}
171: 	if err = os.WriteFile(filepath.Join(root, "accepted/requests.jsonl"), []byte("accepted-1\naccepted-2\n"), 0600); err != nil {
172: 		t.Fatal(err)
173: 	}
174: 	if err = Prepare(p); err != nil {
175: 		t.Fatal(err)
176: 	}
177: 	host := &fakeHost{t: t, p: p, writer: p.OriginalBinary.Path, pid: 5001, birth: "Mon Sep 14 10:00:00 2026", delivered: map[string]bool{"accepted-1": true}, deliveries: 1}
178: 	engine := &Engine{Runner: host, Timeout: 100 * time.Millisecond, Wait: time.Millisecond, Ready: func(_ context.Context, p Plan, output string) error {
179: 		if host.writer != p.CandidateBinary {
180: 			return errors.New("candidate not running")
181: 		}
182: 		b, err := os.ReadFile(filepath.Join(p.Root, "accepted/requests.jsonl"))
183: 		if err != nil {
184: 			return err
185: 		}
186: 		for _, id := range strings.Fields(string(b)) {
187: 			if !host.delivered[id] {
188: 				host.delivered[id] = true
189: 				host.deliveries++
190: 			}
191: 		}
192: 		return persist(output, map[string]any{"ready": true, "synthetic": true})
193: 	}}
194: 	authorizeFixture(t, p, engine)
195: 	return p, engine, host
196: }
197: func TestInterruptAfterFenceRecoversWithoutRelayAndPreservesAcceptedWork(t *testing.T) {
198: 	p, e, h := fixture(t)
199: 	e.AfterFence = func() error { return errors.New("simulated operator-process interruption") }
200: 	if err := e.Apply(context.Background(), p.Directory, p.Authority); err == nil {
201: 		t.Fatal("interruption did not stop")
202: 	}
203: 	if h.writer != "" || len(h.bootstrapBytes) != 0 {
204: 		t.Fatal("candidate started before interruption")
205: 	}
206: 	record, digest, err := Status(p.Directory)
207: 	if err != nil {
208: 		t.Fatal(err)
209: 	}
210: 	if record.CurrentWriter != "none" {
211: 		t.Fatal(record)
212: 	}
213: 	// A fresh coordinator process only needs the durable plan/events and OS probes.
214: 	recovered := Engine{Runner: h, Ready: e.Ready, Timeout: e.Timeout, Wait: e.Wait, OperatorApproval: e.OperatorApproval, TrustedOperatorKey: e.TrustedOperatorKey}
215: 	if err = recovered.Recover(context.Background(), p.Directory, p.Authority, digest, "resume-candidate"); err != nil {
216: 		t.Fatal(err)
217: 	}
218: 	if h.writer != p.CandidateBinary || h.deliveries != 2 || len(h.bootstrapBytes) != 1 {
219: 		t.Fatalf("writer=%s deliveries=%d bootstraps=%d", h.writer, h.deliveries, len(h.bootstrapBytes))
220: 	}
221: 	if err = recovered.Recover(context.Background(), p.Directory, p.Authority, digest, "resume-candidate"); err == nil {
222: 		t.Fatal("stale recovery authorization repeated effect")
223: 	}
224: 	_, fresh, err := Status(p.Directory)
225: 	if err != nil {
226: 		t.Fatal(err)
227: 	}
228: 	if err = recovered.Recover(context.Background(), p.Directory, p.Authority, fresh, "resume-candidate"); err != nil {
229: 		t.Fatal(err)
230: 	}
231: 	if h.deliveries != 2 || len(h.bootstrapBytes) != 1 {
232: 		t.Fatal("verified serving candidate replayed delivery or bootstrap")
233: 	}
234: 	b, _ := os.ReadFile(filepath.Join(p.Root, "accepted/requests.jsonl"))
235: 	if string(b) != "accepted-1\naccepted-2\n" {
236: 		t.Fatal("accepted work lost")
237: 	}
238: }
239: func TestUncertainCandidateNeverAutoRestoresAndRecoveryOnlyForward(t *testing.T) {
240: 	p, e, h := fixture(t)
241: 	h.bootstrapUncertain = true
242: 	applyErr := e.Apply(context.Background(), p.Directory, p.Authority)
243: 	if applyErr == nil {
244: 		t.Fatal("ambiguous bootstrap passed")
245: 	}
246: 	// A refusal before bootstrap is not the uncertain-after-effect scenario.
247: 	// Preserve the actual refusal and durable state instead of misreporting
248: 	// every earlier failure as a candidate rollback.
249: 	if applyErr.Error() != "candidate bootstrap failed or uncertain; automatic rollback is forbidden" || len(h.bootstrapBytes) != 1 || h.writer != p.CandidateBinary {
250: 		record, _, statusErr := Status(p.Directory)
251: 		t.Fatalf("uncertain bootstrap not established: apply=%v bootstraps=%d writer=%q mutations=%v status=%+v status_error=%v", applyErr, len(h.bootstrapBytes), h.writer, h.mutations, record, statusErr)
252: 	}
253: 	_, digest, err := Status(p.Directory)
254: 	if err != nil {
255: 		t.Fatal(err)
256: 	}
257: 	if err = e.Recover(context.Background(), p.Directory, p.Authority, digest, "restore-old"); err == nil {
258: 		t.Fatal("restored old after candidate effect")
259: 	}
260: 	if len(h.bootstrapBytes) != 1 {
261: 		t.Fatal("recovery created another writer")
262: 	}
263: 	if err = e.Recover(context.Background(), p.Directory, p.Authority, digest, "resume-candidate"); err != nil {
264: 		t.Fatal(err)
265: 	}
266: }
267: func TestBootoutFailureRestoresExactOriginalAndSecondApplyRefuses(t *testing.T) {
268: 	p, e, h := fixture(t)
269: 	h.bootoutExit = 2
270: 	if err := e.Apply(context.Background(), p.Directory, p.Authority); err == nil {
271: 		t.Fatal("failed bootout passed")
272: 	}
273: 	if len(h.bootstrapBytes) != 1 || Digest(h.bootstrapBytes[0]) != p.OriginalPlist.SHA256 || h.writer != p.OriginalBinary.Path {
274: 		t.Fatal("restoration did not use original plist bytes")
275: 	}
276: 	if err := e.Apply(context.Background(), p.Directory, p.Authority); err == nil {
277: 		t.Fatal("second invocation mutated stale baseline")
278: 	}
279: 	if len(h.bootstrapBytes) != 1 {
280: 		t.Fatal("duplicate restoration")
281: 	}
282: }
283: func TestRegistrationUnknownAfterFenceNeverBootstraps(t *testing.T) {
284: 	p, e, h := fixture(t)
285: 	h.uncertainAfterFence = true
286: 	if err := e.Apply(context.Background(), p.Directory, p.Authority); err == nil {
287: 		t.Fatal("unknown registration passed")
288: 	}
289: 	if h.writer != "" || len(h.bootstrapBytes) != 0 {
290: 		t.Fatal("unproven absence allowed bootstrap")
291: 	}
292: }
293: func TestRecoveryRefusesChangedAcceptedWorkOrSnapshot(t *testing.T) {
294: 	for _, what := range []string{"work", "snapshot", "work-old"} {
295: 		t.Run(what, func(t *testing.T) {
296: 			p, e, h := fixture(t)
297: 			e.AfterFence = func() error { return errors.New("interrupt") }
298: 			_ = e.Apply(context.Background(), p.Directory, p.Authority)
299: 			_, digest, err := Status(p.Directory)
300: 			if err != nil {
301: 				t.Fatal(err)
302: 			}
303: 			path := filepath.Join(p.Root, "accepted/requests.jsonl")
304: 			data := []byte("lost\n")
305: 			if what == "snapshot" {
306: 				path = filepath.Join(p.Directory, "accepted-work.json")
307: 				data = []byte("[]\n")
308: 			}
309: 			if err = os.WriteFile(path, data, 0600); err != nil {
310: 				t.Fatal(err)
311: 			}
312: 			action := "resume-candidate"
313: 			if what == "work-old" {
314: 				action = "restore-old"
315: 			}
316: 			if err = e.Recover(context.Background(), p.Directory, p.Authority, digest, action); err == nil {
317: 				t.Fatal("accepted tampered preservation state")
318: 			}
319: 			if len(h.bootstrapBytes) != 0 {
320: 				t.Fatal("bootstrapped with damaged state")
321: 			}
322: 		})
323: 	}
324: }
325: func TestSourceAndProtectedBirthDriftRefuseBeforeMutation(t *testing.T) {
326: 	for _, what := range []string{"source", "birth"} {
327: 		t.Run(what, func(t *testing.T) {
328: 			p, e, h := fixture(t)
329: 			if what == "source" {
330: 				if err := os.WriteFile(p.CandidateSource.Path, []byte("wrong"), 0700); err != nil {
331: 					t.Fatal(err)
332: 				}
333: 			} else {
334: 				h.birth = "Tue Sep 15 10:00:00 2026"
335: 			}
336: 			if err := e.Apply(context.Background(), p.Directory, p.Authority); err == nil {
337: 				t.Fatal("drift passed")
338: 			}
339: 			if len(h.mutations) != 0 {
340: 				t.Fatal("preflight drift caused process mutation")
341: 			}
342: 		})
343: 	}
344: }
````````

# Preserved prior source and context (historical status superseded above)
# Issue 717 — PR135 merged; worker-v2 migration candidate

Prepared 2026-09-19T23:45:23.374881+00:00.

PR135 is MERGED at 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2, from approved head67d049f93aeea0e6f1f74d29abe33e485e178747 (pr135-merged.json:1). GitHub main matches (main.json:1). The old principal/worker-v2-review-20260919 branch now returns HTTP404; its historical head is retained in merged PR135, not asserted to remain a remote ref (worker-v2-remote.txt:1). No migration PR exists (migration-prs.json:1).

Fourth R-8 item is implemented locally at ea0bb50580df468f469797059560217867cb6b87, branch ci/worker-v2-migration-20260920, in /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920. First commit f60685ea implements W-1 before the subsequent migration implementation. Worktree clean (status.txt empty). Elder comment5745752401 granted four work items and corrected publication order; these rulings are resolved, not open. Original rev8 sequencing is superseded by that ruling, reproduced below.

## Review map

- Fixed pre-Fence refusal and explicit opt-in: internal/localci/worker_transition.go:94; worker_transition_host.go:66; worker_migration.go:56; cmd/zeo/ci_worker.go:24.
- Bound the changes to labels/environment and admission membership: worker_migration.go:44. No credential-reference, executable, service, firewall or resource changes are accepted.
- Retained intent and interrupted guest-write recovery: worker_migration.go:86; worker_migration_guest.go:25. GNU/Linux shell/coreutils/awk replace one exact labels line, verify complete hashes and preserve private guest custody. No guest environment bytes are returned to the host.
- Paused registration and fresh authenticated heartbeat: worker_migration.go:117; worker_admission_host.go:811. Final check requires incoming labels; cleanup stops the worker before completion (worker_transition.go:118). No Enable.
- W-2 pool scheduling boundary retained; W-3 outgoing SUPERSEDED-BY link implemented (worker_migration.go:143).
- Tests and acceptance limitations: docs/acceptance/worker-v2-migration-20260920/review.md:53. Full changed files and package context, numbered by original source lines, follow the complete diff.

## Qualification status and correction

Current candidate full isolated gate: **NOT RUN / UNKNOWN**. App check: UNKNOWN / not published. Independent review: pending. Static scans through the already-qualified trusted binary passed no-python, test-host-safety and release-fragment; source formatting and whitespace checks passed. Existing host-safety advisories are retained in full.

Earlier fixture tests for a discarded interpreter-based draft were run on the host, contrary to CONTRIBUTING.md:17,40,60. They do not qualify this candidate and are not presented as passing evidence for the final implementation. The interpreter dependency was removed and no further candidate execution occurred on the host. All new behavior now awaits the isolated Linux gate. This procedural deviation is disclosed for elder review.

## Next operator act: qualification only, from localhost

The script and all referenced local files are on mac-mini. The command below executes there. The script verifies exact source/main and identity, retained clock evidence plus current guest clock custody, staging capacity, and trusted executable pins. If needed it archives and rehashes only completed request9daf98c304e0c45c6c88fad2e86fd5169f1bab10d5317a6151f72901160c3861 before supported retirement. It then installs the exact isolated gate plan, runs full make verify, verifies receipt/source/log and checks main/clock again. It stops on failure; do not rerun without reconciling retained records. The archive helper requires the existing AIPEMedia1 mount and will refuse if unavailable.

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-qualify.sh"
'
```

No source push, worker migration, bootstrap install, PR creation, merge, controller activation or revocation occurs in this command. No candidate code executes on the host: the trusted existing runtime dispatches to the pinned Woodpecker local executor in zeoci.

Your standing operator-only installation rule is why the agent cannot execute this prepared gate plan itself. This is an execution handoff, not a new request to decide the already-granted scope.

After a verified successful receipt: prepare the fourth workspace-bound bootstrap policy (expiry no later than the existing 2026-10-03 boundary), operator installation and exact-source publication, confirm ref, create/mark non-draft, App publication, independent check/PR readback, reviewer approval and merge. No bootstrap authorization is inferred from an unqualified candidate. Live worker transition remains held until merged qualified source and a separately reviewed operator procedure exist; controller activation and revocation follow the elder's sequence.

## Evidence and scripts

Filenames in this section are relative to /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920; each block is numbered by its source file line. Embedded source snapshots below are relative to the migration worktree at ea0bb50580df468f469797059560217867cb6b87. No local filesystem access or git fetch is required to read this flat review packet.

## pr135-merged.json

Original bytes: 237; SHA256 `6e41188e2f4235efdff74ac53f263645ea699e35ce2513ce9585280522f87408`.

````````text
    1 | {"headRefOid":"67d049f93aeea0e6f1f74d29abe33e485e178747","mergeCommit":{"oid":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2"},"mergedAt":"2026-09-19T23:20:29Z","state":"MERGED","url":"https://github.com/rodriveracom/zero-employee/pull/135"}
````````

## main.json

Original bytes: 350; SHA256 `71c636552bb101961a3251fbb80c3684af60a034ed2b85dee96e61ef2f0ceadf`.

````````text
    1 | {"ref":"refs/heads/main","node_id":"REF_kwDOTyiKva9yZWZzL2hlYWRzL21haW4","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/refs/heads/main","object":{"sha":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","type":"commit","url":"https://api.github.com/repos/rodriveracom/zero-employee/git/commits/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2"}}
````````

## worker-v2-remote.txt

Original bytes: 139; SHA256 `5d836c8f2f3c5cc392a67b3a5039aaf2037969bf66481d34ee4cc0496e78a863`.

````````text
    1 | {"message":"Not Found","documentation_url":"https://docs.github.com/rest/git/refs#get-a-reference","status":"404"}gh: Not Found (HTTP 404)
````````

## migration-prs.json

Original bytes: 3; SHA256 `37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570`.

````````text
    1 | []
````````

## head.txt

Original bytes: 41; SHA256 `6e75ac62b0765e1cacea718a7f4ce151e131366fdb660b0f1ce9d8513dc2cfe2`.

````````text
    1 | ea0bb50580df468f469797059560217867cb6b87
````````

## status.txt

Original bytes: 0; SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.

````````text
````````

## commits.txt

Original bytes: 228; SHA256 `48eb4ac9af9059799326bdf1a1677ab33b15e4c45854fc6cea3a21c37a828bd3`.

````````text
    1 | ea0bb505 Migrate pinned worker labels with paused registration and recovery
    2 | f60685ea Refuse worker input migration before transition fencing
    3 | 71f15edf Merge pull request #135 from rodriveracom/principal/worker-v2-review-20260919
````````

## no-python.txt

Original bytes: 8; SHA256 `0e606818852cc6d4e60902e87575d34ac32240a5d6906a692c9213d2c43e035c`.

````````text
    1 | 
    2 | EXIT=0
````````

## test-host-safety.txt

Original bytes: 11724; SHA256 `6d40fad2db104a6ffb83063372cf77e030c8fab61c129667915d225c97950107`.

````````text
    1 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
    2 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
    3 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
    4 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/cmd/zeo/principal_test.go:103: process-handle signal; verify test owns the child
    5 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/cmd/zeo/principal_test.go:104: process-handle signal; verify test owns the child
    6 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
    7 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
    8 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/custodianrecovery/process_continuity_test.go:49: process-handle signal; verify test owns the child
    9 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
   10 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_generation_test.go:154: process-handle signal; verify test owns the child
   11 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_host_pool_test.go:68: process-handle signal; verify test owns the child
   12 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
   13 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
   14 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
   15 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
   16 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
   17 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
   18 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
   19 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
   20 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_resources_test.go:84: process-handle signal; verify test owns the child
   21 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
   22 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
   23 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
   24 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/native_stop_boundary_test.go:37: process-handle signal; verify test owns the child
   25 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/native_stop_boundary_test.go:40: process-handle signal; verify test owns the child
   26 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/native_stop_boundary_test.go:61: process-handle signal; verify test owns the child
   27 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/lifecycle/provider_stop_fence_test.go:49: process-handle signal; verify test owns the child
   28 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
   29 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
   30 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
   31 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
   32 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
   33 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
   34 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
   35 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
   36 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
   37 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
   38 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
   39 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
   40 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
   41 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
   42 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
   43 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
   44 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
   45 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
   46 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
   47 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
   48 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
   49 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
   50 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
   51 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
   52 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
   53 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
   54 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
   55 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
   56 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
   57 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
   58 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
   59 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
   60 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
   61 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
   62 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
   63 | ADVISORY /Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
   64 | 
   65 | EXIT=0
````````

## release-fragment.txt

Original bytes: 8; SHA256 `0e606818852cc6d4e60902e87575d34ac32240a5d6906a692c9213d2c43e035c`.

````````text
    1 | 
    2 | EXIT=0
````````

## operator-qualify.sh

Original bytes: 6000; SHA256 `ef4bc16aa38fe4be65e658d1351fd6cd01466619c9e7bda5070199a4272fae3a`.

````````text
    1 | #!/bin/bash
    2 | set -Eeuo pipefail
    3 | umask 077
    4 | stage=preflight
    5 | trap 'rc=$?; echo "STOPPED at $stage exit=$rc. Retain records. Do not rerun before reconciliation." >&2' ERR
    6 | unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_DEBUG GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN
    7 | export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson GH_PROMPT_DISABLED=1
    8 | PACKET=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920
    9 | WORK=/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920
   10 | ROOT=/Users/rodbot/.local/share/zeo/go-only-migration-20260911
   11 | ZEO=/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64
   12 | GH=/opt/homebrew/bin/gh
   13 | COLIMA=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
   14 | SHA=ea0bb50580df468f469797059560217867cb6b87
   15 | OLD=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
   16 | BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2
   17 | PLAN=ci-worker-v2-migration-ea0bb505-v1
   18 | test ! -e "$PACKET/dispatch-claim"
   19 | RUN=$(mktemp -d "$PACKET/attempt.XXXXXX")
   20 | exec > >(tee "$RUN/transcript.log") 2>&1
   21 | check_main() {
   22 |   "$GH" api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main-$1.json"
   23 |   jq -e --arg base "$BASE" '.object.sha==$base' "$RUN/main-$1.json" >/dev/null
   24 | }
   25 | stage=clock-preflight
   26 | printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$COLIMA" | shasum -a 256 -c -
   27 | shasum -a 256 -c "$PACKET/prepared.sha256"
   28 | python3 - "$PACKET/clock-evidence.json" <<'CLOCK_EVIDENCE'
   29 | import hashlib,json,pathlib,sys
   30 | m=json.loads(pathlib.Path(sys.argv[1]).read_text())
   31 | for name,digest in m['sha256'].items():
   32 |     assert hashlib.sha256(pathlib.Path(name).read_bytes()).hexdigest()==digest, name
   33 | records=[json.loads(line) for line in pathlib.Path(m['trace']).read_text().splitlines()]
   34 | complete=[r for r in records if r.get('kind')=='complete']
   35 | assert len(complete)==1 and complete[0]['elapsed_seconds']>=900
   36 | assert complete[0]['realtime_regressions']==0 and complete[0]['monotonic_regressions']==0
   37 | print('Retained 900-second stability evidence verified; current guest checks follow')
   38 | CLOCK_EVIDENCE
   39 | /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-preflight.txt"
   40 | stage=preflight
   41 | echo "[1/4] Checking identity, exact source and main. Records: $RUN"
   42 | "$GH" api user > "$RUN/identity.json"
   43 | jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
   44 | printf '98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8  %s\n' "$ZEO" | shasum -a 256 -c -
   45 | test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
   46 | test -z "$(git -C "$WORK" status --porcelain)"
   47 | git -C "$WORK" merge-base --is-ancestor "$OLD" "$SHA"
   48 | git -C "$WORK" merge-base --is-ancestor "$BASE" "$SHA"
   49 | check_main before
   50 | stage=capacity
   51 | echo '[2/4] Checking staging; archive and retire only the previous completed worker gate if needed.'
   52 | python3 "$PACKET/archive-completed-worker.py"
   53 | /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -c 'set -eu; df -Pk "$HOME/zeo-ci-jobs" /var/lib/docker; test "$(df -Pk "$HOME/zeo-ci-jobs" | awk "NR==2 {print \$4}")" -ge 1310720; test "$(df -Pk /var/lib/docker | awk "NR==2 {print \$4}")" -ge 8388608; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; test -z "$(docker ps -q)"' | tee "$RUN/capacity.txt"
   54 | # Exclusive per-candidate dispatch claim persists on failure; reconciliation precedes any retry.
   55 | mkdir "$PACKET/dispatch-claim"
   56 | printf '%s\n' "$RUN" > "$PACKET/dispatch-claim/records"
   57 | stage=install-prepare
   58 | echo '[3/4] Installing exact plan and preparing retained request...'
   59 | "$ZEO" ci local install --runtime-root "$ROOT" --file "$PACKET/gate-plan.json" > "$RUN/plan-install.json"
   60 | DIGEST=$(jq -er .plan_digest "$RUN/plan-install.json")
   61 | "$ZEO" ci local prepare --runtime-root "$ROOT" --plan "$PLAN" --head "$SHA" --base "$BASE" --generation migration1 > "$RUN/request.json"
   62 | REQUEST=$(jq -er .id "$RUN/request.json")
   63 | echo "Request: $REQUEST; plan digest: $DIGEST"
   64 | stage=full-isolated-gate
   65 | echo '[4/4] Running full isolated make verify. Output follows; up to 30 minutes.'
   66 | "$ZEO" ci local run --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/gate.log" 2>&1 &
   67 | job=$!
   68 | tail -f "$RUN/gate.log" &
   69 | viewer=$!
   70 | ( while kill -0 "$job" 2>/dev/null; do sleep 20; if kill -0 "$job" 2>/dev/null; then echo "Gate still running. Request $REQUEST; retained log $RUN/gate.log"; fi; done ) &
   71 | heartbeat=$!
   72 | set +e
   73 | wait "$job"
   74 | rc=$?
   75 | set -e
   76 | kill "$heartbeat" 2>/dev/null || true
   77 | wait "$heartbeat" 2>/dev/null || true
   78 | kill "$viewer" 2>/dev/null || true
   79 | wait "$viewer" 2>/dev/null || true
   80 | tail -n 25 "$RUN/gate.log"
   81 | echo "ISOLATED_CONTROLLER_EXIT=$rc"
   82 | test "$rc" = 0
   83 | "$ZEO" ci local receipt --runtime-root "$ROOT" --id "$REQUEST" > "$RUN/receipt.json"
   84 | jq -e --arg sha "$SHA" --arg base "$BASE" --arg digest "$DIGEST" '.state=="PASSED" and .exit_code==0 and .request.head_sha==$sha and .request.base_sha==$base and .request.plan_digest==$digest' "$RUN/receipt.json"
   85 | python3 - "$ROOT" "$REQUEST" "$RUN/receipt.json" "$RUN/verified-full-gate.log" <<'LOG_CHECK'
   86 | import hashlib,json,pathlib,sys
   87 | r=json.loads(pathlib.Path(sys.argv[3]).read_text())
   88 | b=(pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'output.log').read_bytes()
   89 | assert hashlib.sha256((pathlib.Path(sys.argv[1])/'local-ci/requests'/sys.argv[2]/'source.bundle').read_bytes()).hexdigest()==r['request']['source_digest']
   90 | assert len(b)==r['log_bytes'] and hashlib.sha256(b).hexdigest()==r['log_digest']
   91 | pathlib.Path(sys.argv[4]).write_bytes(b)
   92 | LOG_CHECK
   93 | /usr/bin/perl -e 'alarm 30; exec @ARGV' "$COLIMA" ssh --profile zeoci -- sh -s < "$PACKET/check-clock.sh" | tee "$RUN/clock-after-gate.txt"
   94 | check_main after-gate
   95 | test "$(git -C "$WORK" rev-parse HEAD)" = "$SHA"
   96 | test -z "$(git -C "$WORK" status --porcelain)"
   97 | echo "QUALIFICATION COMPLETE: $SHA request $REQUEST. Retain $RUN."
   98 | echo 'No source publication, bootstrap policy install, PR, merge, worker transition, controller activation or revocation. Stop here for receipt reconciliation.'
````````

## archive-completed-worker.py

Original bytes: 5080; SHA256 `ab6c8ef93bdbb75d7c27c06a6ebb78b4a671a96abce4d9b027848ea714272cdb`.

````````text
    1 | import fcntl, hashlib, json, os, pathlib, shutil, subprocess, tarfile
    2 | 
    3 | os.umask(0o077)
    4 | root = pathlib.Path('/Users/rodbot/.local/share/zeo/go-only-migration-20260911')
    5 | packet = pathlib.Path('/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920')
    6 | archive = pathlib.Path('/Volumes/AIPEMedia1/zeo-independent/architect-native-20260917/worker-v2-migration-capacity-recovery-20260920')
    7 | zeo = '/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime/qualified-ci-integration/zeo-darwin-arm64'
    8 | colima = '/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
    9 | helper_sha = '7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455'
   10 | helper = '/home/rodbot.guest/.local/lib/zeo-ci-guest/'+helper_sha+'/zeo-ci-guest'
   11 | ids = ['9daf98c304e0c45c6c88fad2e86fd5169f1bab10d5317a6151f72901160c3861']
   12 | 
   13 | def digest(path):
   14 |  with open(path,'rb') as f:
   15 |   h=hashlib.sha256()
   16 |   for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
   17 |  return h.hexdigest()
   18 | def run(args, timeout=30):
   19 |  return subprocess.run(args,check=True,capture_output=True,timeout=timeout).stdout
   20 | def guest(script):
   21 |  return run([colima,'ssh','--profile','zeoci','--','sh','-c',script])
   22 | def available():
   23 |  return int(guest('set -eu; test -z "$(docker ps -q)"; df -Pk "$HOME/zeo-ci-jobs"').splitlines()[-1].split()[3])
   24 | assert digest(zeo)=='98e41bb475dfacd36e6d9c8bd9f2ce67be31c760129e8cdabcd2842629486ee8'
   25 | assert digest(colima)=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
   26 | assert guest('sha256sum '+helper).decode().split()[0]==helper_sha
   27 | assert pathlib.Path('/Volumes/AIPEMedia1').is_mount()
   28 | assert shutil.disk_usage('/Volumes/AIPEMedia1').free>2*1024**3
   29 | archive.mkdir(exist_ok=False)
   30 | results=[]
   31 | for id in ids:
   32 |  before=available()
   33 |  if before>=1310720: break
   34 |  d=root/'local-ci/requests'/id
   35 |  assert not (d/'retirement.json').exists() and not (d/'retirement-intent.json').exists()
   36 |  out=archive/id;out.mkdir()
   37 |  with open(d/'run.lock','r+b') as lock:
   38 |   fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
   39 |   raw=run([zeo,'ci','local','receipt','--runtime-root',str(root),'--id',id])
   40 |   r=json.loads(raw)
   41 |   assert r['request']['id']==id and r['request']['repository']=='rodriveracom/zero-employee'
   42 |   assert r['state']=='PASSED' and r['exit_code']==0
   43 |   assert r['request']['head_sha']=='67d049f93aeea0e6f1f74d29abe33e485e178747'
   44 |   assert r['request']['base_sha']=='3fde6b61d73b03b54840eadab07d7a5a37452e41'
   45 |   (out/'verified-receipt.json').write_bytes(raw)
   46 |   for f in d.iterdir():
   47 |    assert not f.is_symlink() and f.is_file(), str(f)
   48 |    if f.name!='run.lock': shutil.copy2(f,out/f.name)
   49 |   plan=root/'local-ci/plans'/(r['request']['plan_id']+'.json')
   50 |   shutil.copy2(plan,out/'plan.json')
   51 |   assert digest(out/'source.bundle')==r['request']['source_digest']
   52 |   assert digest(out/'output.log')==r['log_digest']
   53 |   with open(out/'guest-workspace.tar.gz','xb') as f:
   54 |    subprocess.run([colima,'ssh','--profile','zeoci','--','tar','--numeric-owner','-C','/home/rodbot.guest/zeo-ci-jobs','-czf','-','--',id],stdout=f,stderr=subprocess.PIPE,check=True,timeout=120)
   55 |    f.flush();os.fsync(f.fileno())
   56 |   members={}
   57 |   with tarfile.open(out/'guest-workspace.tar.gz','r:gz') as tar:
   58 |    for entry in tar:
   59 |     assert entry.name==id or entry.name.startswith(id+'/')
   60 |     if entry.isfile():
   61 |      f=tar.extractfile(entry);h=hashlib.sha256()
   62 |      for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
   63 |      members[entry.name]={'size':entry.size,'sha256':h.hexdigest()}
   64 |    assert members[id+'/source.bundle']['sha256']==r['request']['source_digest']
   65 |    assert tar.extractfile(id+'/outcome').read().decode().strip()==str(r['exit_code'])
   66 |   manifest={'request_id':id,'files':{f.name:digest(f) for f in out.iterdir() if f.is_file()},'guest_files':members,'state':'ARCHIVED_AND_REHASHED_BEFORE_RETIREMENT'}
   67 |   (out/'archive-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
   68 |   assert all(digest(out/name)==sha for name,sha in manifest['files'].items())
   69 |  # The supported controller reacquires run.lock and revalidates signed evidence.
   70 |  print('Verified complete archive; retiring',id,flush=True)
   71 |  (out/'retirement-dispatched.json').write_text(json.dumps({'id':id,'helper':helper,'sha256':helper_sha})+'\n')
   72 |  proc=subprocess.run([zeo,'ci','local','retire','--runtime-root',str(root),'--id',id,'--retirement-helper-binary',helper,'--retirement-helper-sha256',helper_sha],capture_output=True,timeout=210)
   73 |  (out/'retirement.stdout').write_bytes(proc.stdout);(out/'retirement.stderr').write_bytes(proc.stderr)
   74 |  assert proc.returncode==0, 'Supported retirement refused; reconcile before any retry: '+str(out)
   75 |  retired=json.loads(proc.stdout);assert retired['request_id']==id
   76 |  after=available()
   77 |  results.append({'id':id,'available_before_kib':before,'available_after_kib':after,'archive':str(out)})
   78 |  (packet/'capacity-result.json').write_text(json.dumps(results,indent=2)+'\n')
   79 |  print('Available staging KiB:',after,flush=True)
   80 | assert available()>=1310720,'Selected scope exhausted; retain hold, do not expand cleanup'
   81 | print('CAPACITY_RESTORED; qualification has not been dispatched',flush=True)
````````

## gate-plan.json

Original bytes: 1128; SHA256 `00a31e06cd51d8a8fdc16464705aab3704bc010f4fb48ec46161adb70da3c3f9`.

````````text
    1 | {
    2 |   "schema": "zeo.ci-plan/v1",
    3 |   "id": "ci-worker-v2-migration-ea0bb505-v1",
    4 |   "repository": "rodriveracom/zero-employee",
    5 |   "repository_path": "/Users/rodbot/code/zeroemployeeorg/zero-employee-worker-v2-migration-20260920",
    6 |   "check_name": "ci/zeo/runtime",
    7 |   "colima": {
    8 |     "path": "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima",
    9 |     "sha256": "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf"
   10 |   },
   11 |   "profile": "zeoci",
   12 |   "worker_binary": ".local/bin/woodpecker-cli",
   13 |   "worker_sha256": "576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6",
   14 |   "image": "sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a",
   15 |   "commands": [
   16 |     "mkdir -m 0777 /tmp/zeo-publication",
   17 |     "chown -R nobody:$(id -g nobody) /woodpecker/src",
   18 |     "su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=/tmp/zeo-publication GOCACHE=/tmp/zeo-publication/cache GOMODCACHE=/tmp/zeo-publication/mod GOMAXPROCS=2; test $(id -u) -ne 0; make verify RELEASE_BASE=71f15edf5d4bff7bf37e71aac8bba7a7efa303d2; test -z \"$(git status --porcelain)\"'"
   19 |   ],
   20 |   "timeout_seconds": 1800
   21 | }
````````

## check-clock.sh

Original bytes: 1082; SHA256 `786551e092e21855de8f335268067ffefc51473e76aac3338c39c4d6138c0d5e`.

````````text
    1 | #!/bin/sh
    2 | set -eu
    3 | test "$(hostname)" = colima-zeoci
    4 | systemctl is-active --quiet lima-guestagent
    5 | systemctl is-active --quiet systemd-timesyncd
    6 | test "$(cat /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf)" = "$(printf '[Service]\nCapabilityBoundingSet=~CAP_SYS_TIME')"
    7 | test "$(systemctl show lima-guestagent -p DropInPaths --value)" = /etc/systemd/system/lima-guestagent.service.d/90-zeo-clock-custody.conf
    8 | caps=$(systemctl show lima-guestagent -p CapabilityBoundingSet --value)
    9 | case " $caps " in *' cap_sys_time '*) exit 1;; esac
   10 | pid=$(systemctl show lima-guestagent -p MainPID --value)
   11 | python3 - "$pid" <<'CAP_CHECK'
   12 | import pathlib,sys
   13 | pid=int(sys.argv[1]); assert pid>0
   14 | fields=dict(line.split(':',1) for line in pathlib.Path(f'/proc/{pid}/status').read_text().splitlines() if ':' in line)
   15 | for name in ('CapEff','CapPrm','CapBnd'):
   16 |     assert not int(fields[name].strip(),16)&(1<<25), name
   17 | print('Clock-setting capability remains absent from lima-guestagent')
   18 | CAP_CHECK
   19 | test "$(timedatectl show -p NTPSynchronized --value)" = yes
   20 | timedatectl timesync-status
````````

## clock-evidence.json

Original bytes: 1110; SHA256 `72e406408e3692878f89936a530450b5fb31316471e164b143493880dc648415`.

````````text
    1 | {
    2 |   "trace": "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/trace.jsonl",
    3 |   "sha256": {
    4 |     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/trace.jsonl": "1ce226c71d1071d3adfa11f25ec020a94479abc7b1240d8b3fec45f1ef3d53ac",
    5 |     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/change.log": "138fef2e6e3a25936c0c63c7dc5127d6ebf5038eb31e090ec5cb885821f5aa23",
    6 |     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/readback.txt": "c69d493407ea3335ebd955276833e017ede674a13cce8f8faf91a6da9e1f56a5",
    7 |     "/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2/maintenance.BmFIHt/stability-summary.json": "fc9b8747e9c41846ef452bac3d6cde49fa45d2c6f4b496a7b12376e08af8a919"
    8 |   },
    9 |   "limitation": "Observed stability interval; not proof that future time adjustments cannot occur. Guest-agent permission and NTP checked again before and after gate."
   10 | }
````````

## prepared.sha256

Original bytes: 788; SHA256 `56a9f5959ad65cb6dd58f4db7d2464853223e32d99f2de5cd00f367dddd2a9e4`.

````````text
    1 | ef4bc16aa38fe4be65e658d1351fd6cd01466619c9e7bda5070199a4272fae3a  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920/operator-qualify.sh
    2 | ab6c8ef93bdbb75d7c27c06a6ebb78b4a671a96abce4d9b027848ea714272cdb  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920/archive-completed-worker.py
    3 | 786551e092e21855de8f335268067ffefc51473e76aac3338c39c4d6138c0d5e  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920/check-clock.sh
    4 | 72e406408e3692878f89936a530450b5fb31316471e164b143493880dc648415  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920/clock-evidence.json
    5 | 00a31e06cd51d8a8fdc16464705aab3704bc010f4fb48ec46161adb70da3c3f9  /Users/rodbot/.local/share/zeo-independent/worker-v2-migration-20260920/gate-plan.json
````````

## Elder ruling issue717 comment5745752401

Original bytes: 9784; SHA256 `b6ccdc9a5fd5cbd0e667dfef4442272e0dc6799c03beec5e18a4c7ab0ab1bfed`.

````````text
    1 | # Issue 717 — elder review of PR 133 at `c76c985e` and PR 135 at `8f0e4beb`, with rulings on R-8 count and publication ordering
    2 | 
    3 | **Created:** 2026-09-19 · **Status:** `FINDING` · **Basis:** the revision-2 packet (21,666,651 bytes, SHA-256 `a048cbcd…acf61`, verified here), read for the two review diffs, the executed PR 133 script, the candidate validator, the clock scripts and readbacks. No Go execution; no host claims; nothing here is a GitHub approval — that is the reviewer seat's act.
    4 | 
    5 | ## Verdict
    6 | 
    7 | **PR 133 at `c76c985e`: approve for merge, first.** Since the previously approved head `c2cfbfd1` the branch contains exactly two things: the merge of PR 134's main (`b696be62`), byte-identical to what was already reviewed and merged, and four `t.Fatal(err)` → `t.Fatalf("<stage>: %v", err)` messages in `internal/lifecycle/evidence_delivery_test.go:17-35`. No guard, assertion or production line changes. Full isolated gate PASSED/0 at the exact head on the repaired executor; App 4796237 posted `ci/zeo/runtime` success (check 105958998842); PR open, non-draft, `REVIEW_REQUIRED`.
    8 | 
    9 | **PR 135 at `8f0e4beb` (worker-v2 slice 1): approve for merge after PR 133, with one required first item for slice 2 and two recorded boundaries.** The schema v2 admission, the ownership-before-Fence correction, and the transition state machine are correct as written and well tested. The `transition` verb it adds is not runnable against the live worker until slice 2 exists, and the code currently says so only in prose; slice 2 must make that refusal mechanical (below).
   10 | 
   11 | **Ruling 3 (R-8 count): four work items, granted**, with the clarification that R-8 counts work items, not SHAs — re-qualifying PR 135 after PR 133 merges is the same item, not a fifth.
   12 | 
   13 | **Ruling 4 (ordering): the executed order is the accepted order.** My rev-8 text was wrong at the bytes; correction below.
   14 | 
   15 | ## PR 133 — disposition
   16 | 
   17 | | Item | Finding | Where |
   18 | | --- | --- | --- |
   19 | | Delta since approved head | Merge of `b696be62` (PR 134, already reviewed) plus four fixture-stage error messages; no behavior change | packet `PATCH PR133 since previously approved c2cfbfd1`; `internal/lifecycle/evidence_delivery_test.go:17-35` |
   20 | | Gate | request `5c821975…`, PASSED exit 0, log sha256 `0479b8e2…`, 20,569 bytes, receipt re-verified by the resumed agent against the runtime store | packet readbacks |
   21 | | App check | `ci/zeo/runtime`, app 4796237, head `c76c985e`, success, id 105958998842 | packet readbacks |
   22 | | Prior failure | `cd8227aa` FAILED at `TestCodexDispatchLegacyStatusTimerHoldSettlesOnlyTransport` fixture setup; root cause traced to the executor clock (below), not to the PR | packet reconciliation |
   23 | | Recommendation | Merge first (original objective; smallest re-qualification cost for the other PR) | — |
   24 | 
   25 | ## PR 135 — disposition
   26 | 
   27 | | Item | Finding | Where |
   28 | | --- | --- | --- |
   29 | | Schema v2 | Bounded set 1..2 unique repositories; v1 shape preserved byte-for-byte and refuses a smuggled list; v2 refuses the legacy pair; labels `platform=linux/arm64`, `repo=*`, required `!pool=<name>`; comma-joined and exact-repo forms refused. Every admitted repository revalidated exactly in `Check` and inventoried in `Quiescent` | `worker_admission_host.go:55-118, 140-171, 573-591, 835-856`; `worker_admission_multi_test.go` |
   30 | | Ownership before effects | `PriorOwnership` → `OwnershipCertain` → `Reserve` → `OwnershipCertain` again → `Fence` → `Quiescent` → durable `TRANSITIONING` → `ReplaceProfile` → `Check` → `TRANSITIONED`; refusals on absent, foreign, uncertain, unreadable ownership and on ownership loss during reservation, none of which reach Fence | `worker_transition.go:44-113`; `worker_transition_test.go` (order test expects exactly `prior, certain, reserve, certain, fence, quiescent, record, replace, check, record, unlock`) |
   31 | | ReplaceProfile | Venue pinned (agent, URL, storage, socket dir, guest root must be equal); owner record atomically rewritten, never created or deleted; idempotent re-run tested; real-process crash recovery at each stage tested | `worker_transition_host.go:17-116`; `worker_transition_host_test.go` |
   32 | | Gate | request `c3b66f13…`, PASSED exit 0, log sha256 `af7fb626…`, 19,384 bytes | packet readbacks |
   33 | | App check | `ci/zeo/runtime`, app 4796237, head `8f0e4beb`, success, id 105962160279 | packet readbacks |
   34 | 
   35 | **W-1 (required, first item of slice 2 — not a blocker for merging slice 1).** `ReplaceProfile` swaps the policy and owner record but does not migrate `agent.env` or registration; `Check` then requires the live agent to carry the new labels. Run against today's worker, `transition` would Fence (stop the agent), rewrite the owner to v5, and BLOCK at `Check` — a consistent held state, not corruption, but one the operator could only recognize from the release note. Make it mechanical: before `Fence`, refuse with a fixed code (`ci.worker_transition_migration_required`) when the incoming policy's labels or pinned environment digests differ from the live pins and no migration step is present. This turns the prose warning into a gate and is small enough that requiring it now would only cost another R-8 head cycle for no behavioral gain; it lands with slice 2, which touches the same code.
   36 | 
   37 | **W-2 (recorded boundary).** `repo=*` with a required `!pool` means the Woodpecker scheduler will assign to this agent any pipeline on the server that carries the pool label, not only the two admitted repositories. The runtime's per-repo revalidation and the server policies bound *attestation* to admitted repositories; they do not stop a third repository on the same private Woodpecker server from consuming executor time. Acceptable because the server is the org's own and repositories on it are operator-admitted, and the code comment says as much; recorded so nobody later reads the two-repo list as a scheduling boundary.
   38 | 
   39 | **W-3 (minor).** The transition's observations are recorded under the outgoing policy id up to `TRANSITIONING` and under the incoming id after recovery; the outgoing id never receives a terminal record. A single `SUPERSEDED-BY <next>` observation under the old id at completion would make the chain walkable from either end. Slice 2 or later.
   40 | 
   41 | ## Ruling 3 — R-8 heads
   42 | 
   43 | Granted: four work items — gate PR (done), PR 133, worker-v2 slice 1 (PR 135), worker-v2 slice 2 (migration). Each publishes through its own exact-source receipt and workspace-bound bootstrap policy. A re-qualification of an already-listed PR after main moves is the same item. The three installed bootstrap policies (`ci-woodpecker-gate-bootstrap-20260919-v1`, `ci-pr133-bootstrap-20260919-v1`, `ci-worker-v2-bootstrap-20260919-v1`) plus one for slice 2 are the complete set; all are revoked when the standing controller is live, before their 2026-10-03 expiries.
   44 | 
   45 | ## Ruling 4 — publication ordering (self-correction)
   46 | 
   47 | Rev 8 said "App readback before marking ready." The candidate validator refuses draft PRs (`receipt_candidate.go:26`, `current.Draft` → `ci.github_source_superseded`), so the check cannot be posted on a draft. The executed sequence — publish exact source → confirm ref → mark ready if draft → `ci local publish --pull-request` → independent check readback → PR readback — is the correct one and is the accepted future ordering. It is safe because a ready PR without the App check cannot merge under the ruleset, and review is still required. The executed script did not satisfy the literal rev-8 text; the text was wrong, the script was right, and the record says so.
   48 | 
   49 | ## Merge sequence
   50 | 
   51 | 1. Reviewer seat approves and merges PR 133 (`c76c985e`) on the current check.
   52 | 2. PR 135 integrates the new main through the supported non-rewriting route (merge main into the branch), fresh full isolated gate, receipt, publish, App check, readback; reviewer approves and merges. Same R-8 item.
   53 | 3. Slice 2 authored against `docs/acceptance/worker-v2-20260919/review.md:29-58` with W-1 as its first commit; fourth R-8 item.
   54 | 4. Worker transition under the merged, qualified binary; controller documents revalidated and installed; first unattended App check observed; bootstrap policies revoked.
   55 | 
   56 | ## Executor clock — accepted as resolved for the gate
   57 | 
   58 | Sixty-three realtime regressions in the original trace all correlated to `lima-guestagent` SyncTime at a 10.19 s cadence; the operator's change removed only `CAP_SYS_TIME` from the guest agent via a systemd drop-in (`CapabilityBoundingSet=~CAP_SYS_TIME`), leaving `systemd-timesyncd` running; a complete 900-second trace of 560,461 samples showed zero realtime or monotonic regressions; both subsequent full gates passed; readback shows the capability absent from effective, permitted and bounding sets and NTP synchronized (+9 ppm, +32.6 ms offset). The packet is right to say that causation of each earlier failed assertion is inferred, not proven, and that the earlier +500 ppm figure was a correction value. The change is minimal, reversible (remove the drop-in, restart the unit), and verified by a repeatable read-only check. Clock sanity in executor admission stays a SOW-02 item.
   59 | 
   60 | ## Evidence check
   61 | 
   62 | Packet hash matches the stated value. Both receipts, log hashes and byte lengths re-verified by the resumed agent against the runtime store (not the attempt directories' controller logs, which the packet correctly distinguishes). Live readbacks for PRs 133/134/135 and their check runs are consistent with each other and with the merge history. The executed PR 133 script (lines 1–126) pins identity, exact source, base, main at five points, clock evidence, capacity, an exclusive dispatch claim, receipt fields against plan digest, publisher checkout, and independent readbacks; nothing in it merges, activates or revokes.
````````

## Complete git diff 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2..ea0bb50580df468f469797059560217867cb6b87

Original bytes: 55191; SHA256 `23fb311f02de00c49b5a3430313144604b76ec0e55b179d0a741732525ab0c13`.

````````text
    1 | diff --git a/.release/worker-label-migration.md b/.release/worker-label-migration.md
    2 | new file mode 100644
    3 | index 00000000..24218485
    4 | --- /dev/null
    5 | +++ b/.release/worker-label-migration.md
    6 | @@ -0,0 +1,3 @@
    7 | +kind: minor
    8 | +
    9 | +Explicit `ci worker transition --migrate-labels` migrates the single pinned guest labels line after ownership, fencing and set-wide quiescence checks. Registration authenticates while paused, then stops before completion. Durable old/new policy identities support interrupted-run recovery without releasing the worker claim. Executable, unit, firewall, credentials and resource bounds cannot change through this operation.
   10 | diff --git a/.release/worker-transition-migration-guard.md b/.release/worker-transition-migration-guard.md
   11 | new file mode 100644
   12 | index 00000000..ed261e19
   13 | --- /dev/null
   14 | +++ b/.release/worker-transition-migration-guard.md
   15 | @@ -0,0 +1,3 @@
   16 | +kind: minor
   17 | +
   18 | +Worker transitions now refuse changed labels or pinned guest inputs before fencing when no migration step exists, preserving the live worker and its owner record.
   19 | diff --git a/cmd/zeo/ci_worker.go b/cmd/zeo/ci_worker.go
   20 | index 4885668a..0a977f29 100644
   21 | --- a/cmd/zeo/ci_worker.go
   22 | +++ b/cmd/zeo/ci_worker.go
   23 | @@ -20,6 +20,7 @@ func workerCICommand(args []string) error {
   24 |  	id := f.String("plan", "", "installed worker policy ID")
   25 |  	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
   26 |  	file := f.String("file", "", "private worker policy for installation")
   27 | +	migrateLabels := f.Bool("migrate-labels", false, "transition: atomically migrate the pinned guest labels and authenticate while paused")
   28 |  	restingExit := f.Bool("resting-exit", false, "serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite")
   29 |  	if err := f.Parse(args[1:]); err != nil {
   30 |  		return err
   31 | @@ -27,7 +28,7 @@ func workerCICommand(args []string) error {
   32 |  	if f.NArg() != 0 || *root == "" {
   33 |  		return errors.New("ci.worker_options_invalid")
   34 |  	}
   35 | -	if *restingExit && args[0] != "serve" {
   36 | +	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
   37 |  		return errors.New("ci.worker_options_invalid")
   38 |  	}
   39 |  	if (*next != "") != (args[0] == "transition") {
   40 | @@ -55,6 +56,9 @@ func workerCICommand(args []string) error {
   41 |  	case "reconcile":
   42 |  		return s.ReconcileWorker(ctx, *id)
   43 |  	case "transition":
   44 | +		if *migrateLabels {
   45 | +			return s.TransitionWorkerLabels(ctx, *id, *next)
   46 | +		}
   47 |  		return s.TransitionWorker(ctx, *id, *next)
   48 |  	default:
   49 |  		return errors.New("ci.worker_command_invalid")
   50 | diff --git a/docs/acceptance/worker-v2-migration-20260920/review.md b/docs/acceptance/worker-v2-migration-20260920/review.md
   51 | new file mode 100644
   52 | index 00000000..48d6c825
   53 | --- /dev/null
   54 | +++ b/docs/acceptance/worker-v2-migration-20260920/review.md
   55 | @@ -0,0 +1,75 @@
   56 | +# Worker v2 migration, fourth R-8 work item
   57 | +
   58 | +Base: merged PR135, 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2.
   59 | +Authority: org issue717 comment5745752401 (2026-09-19), W-1/W-2/W-3
   60 | +and four-work-item ruling. W-1 is first commit f60685ea.
   61 | +
   62 | +This supersedes the implementation gap in the slice1 review, not its activation
   63 | +hold. Qualification and independent review are pending. No live migration,
   64 | +installation, source publication, controller activation or revocation is authorized
   65 | +by this document. An exact-source isolated receipt is still required.
   66 | +
   67 | +## Behavior and custody
   68 | +
   69 | +An ordinary transition rejects differing labels or guest pins with
   70 | +`ci.worker_transition_migration_required` before Fence. The explicit
   71 | +`--migrate-labels` path permits only admission membership, policy identity and
   72 | +one exact labels line with its complete environment digest to change. It rejects
   73 | +changes to credential references, binary/unit/firewall pins, transport or resource
   74 | +limits. Both immutable policies must already exist.
   75 | +
   76 | +Under the venue reservation and certain existing ownership: verify old inputs,
   77 | +fence, inventory the union of old/new repositories and prove no active guest
   78 | +container, record TRANSITIONING, persist an immutable old/new-policy intent,
   79 | +replace the guest environment atomically, and rewrite the same owner record.
   80 | +GNU/Linux shell/coreutils and awk perform the guest replacement; no retired
   81 | +interpreter dependency is introduced. No environment content leaves the guest.
   82 | +Exact source/target whole-file hashes reject unplanned bytes and normalization.
   83 | +Guest temp files retain private permissions; an abrupt kill can leave a private
   84 | +temp file in the same guest directory. They are not adopted or deleted by recovery.
   85 | +
   86 | +Registration starts only while provider scheduling is paused. The intermediate
   87 | +check permits stale provider labels only until a fresh authenticated heartbeat;
   88 | +all other identity, repository, resource, executable, environment, service and
   89 | +firewall checks remain. The final ordinary Check requires exact incoming labels
   90 | +and pause. An independent cleanup context fences and stops the worker before
   91 | +recording completion. The claim remains incoming; no Enable occurs.
   92 | +
   93 | +The successful outgoing chain receives SUPERSEDED with a SUPERSEDED-BY link.
   94 | +`repo=*` plus `!pool` remains a pool scheduling boundary: another repository on
   95 | +the same operator-managed server can consume executor time if it names that pool.
   96 | +Repository admission and attestation remain separately bounded.
   97 | +
   98 | +## Recovery and limits
   99 | +
  100 | +A lost reply after guest replacement keeps old ownership and immutable intent.
  101 | +Explicit rerun of the same transition recognizes only the exact incoming bytes
  102 | +with matching intent. After an owner swap, Store reconstructs the incoming
  103 | +backend while retaining the original policy for recovery and union inventory.
  104 | +Unknown input bytes, missing/mismatched intent, foreign ownership, active work,
  105 | +registration failure or lost pause refuse. Failures retain custody. There is
  106 | +no automatic rollback or retry; reconcile the recorded phase first.
  107 | +
  108 | +The one-shot command leaves the guest stopped. Later reconcile/serve is a
  109 | +separate operator act under the merged, qualified binary and reviewed policies.
  110 | +Physical SSH/provider/VM behavior and real credential custody still require
  111 | +operator acceptance; fixture results cannot establish those live properties.
  112 | +
  113 | +## Validation status
  114 | +
  115 | +Source formatting and whitespace checks are available on the host. The final
  116 | +shell implementation and all new behavioral tests require the isolated Linux
  117 | +full gate. Status: NOT YET EXECUTED / UNKNOWN.
  118 | +
  119 | +During development, fixture tests for an earlier discarded interpreter-based
  120 | +implementation were executed on the host. That did not follow CONTRIBUTING.md's
  121 | +isolated-candidate rule and is not qualification evidence. The interpreter path
  122 | +was removed; no further candidate execution is planned on the host.
  123 | +
  124 | +Tests exercise actual guest rename with child process death before/after rename,
  125 | +whole-file pin and link/permission refusal, and host methods through a pinned
  126 | +fixture SSH executable and TLS provider. Only physical transport and live storage
  127 | +reservation are adapted. Cases cover lost guest reply, owner-swap recovery,
  128 | +wrong intent, foreign owner, active incoming repository, stale labels and transport
  129 | +failure; generic tests cover cancellation and cleanup refusal. The Linux-specific
  130 | +cases explicitly skip other operating systems and must run in the Linux gate.
  131 | diff --git a/internal/localci/worker_admission_host.go b/internal/localci/worker_admission_host.go
  132 | index 54daf8c4..0b70762a 100644
  133 | --- a/internal/localci/worker_admission_host.go
  134 | +++ b/internal/localci/worker_admission_host.go
  135 | @@ -164,7 +164,7 @@ func (p WorkerPolicy) validate() error {
  136 |  		// only assigns tasks whose pipeline config carries that exact pool
  137 |  		// label. Exact repository admission is enforced by the per-repo
  138 |  		// host revalidation loop and the bounded server repository set;
  139 | -		// the filter provides the scheduler-level fence.
  140 | +		// the filter provides a pool scheduling boundary, not a repository fence.
  141 |  		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
  142 |  			return errors.New("ci.worker_repository_filter_invalid")
  143 |  		}
  144 | @@ -223,7 +223,10 @@ type hostWorker struct {
  145 |  	transportOpened time.Time
  146 |  	// next is set ONLY by Store.TransitionWorker: the already-installed
  147 |  	// incoming policy a bounded profile transition replaces p with.
  148 | -	next *WorkerPolicy
  149 | +	next             *WorkerPolicy
  150 | +	previous         *WorkerPolicy
  151 | +	transitionInputs *WorkerPolicy
  152 | +	migrateLabels    bool
  153 |  }
  154 |  
  155 |  func (s Store) workerBackend(id string) (*hostWorker, error) {
  156 | @@ -443,7 +446,11 @@ func (b *hostWorker) Prepare(ctx context.Context) error {
  157 |  }
  158 |  
  159 |  func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
  160 | -	root := b.p.GuestRoot
  161 | +	inputs := b.p
  162 | +	if b.transitionInputs != nil {
  163 | +		inputs = *b.transitionInputs
  164 | +	}
  165 | +	root := inputs.GuestRoot
  166 |  	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
  167 |  	if err != nil {
  168 |  		return err
  169 | @@ -452,7 +459,7 @@ func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
  170 |  	if len(lines) != 3 {
  171 |  		return errors.New("ci.worker_guest_configuration_incomplete")
  172 |  	}
  173 | -	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
  174 | +	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
  175 |  		if !strings.HasPrefix(lines[i], pin+" ") {
  176 |  			return errors.New("ci.worker_guest_pin_mismatch")
  177 |  		}
  178 | @@ -480,7 +487,10 @@ func (b *hostWorker) ReleaseOwnership(context.Context) error {
  179 |  }
  180 |  func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
  181 |  	dir := b.s.dir("workers", b.p.ID, "observations")
  182 | -	return write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state)
  183 | +	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
  184 | +		return err
  185 | +	}
  186 | +	return b.recordSuperseded(state)
  187 |  }
  188 |  
  189 |  func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
  190 | @@ -557,7 +567,11 @@ func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
  191 |  	return strings.TrimSpace(out.String()), nil
  192 |  }
  193 |  
  194 | -func (b *hostWorker) Check(ctx context.Context) error {
  195 | +func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
  196 | +func (b *hostWorker) check(ctx context.Context, registration bool) error {
  197 | +	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
  198 | +}
  199 | +func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
  200 |  	b.mu.Lock()
  201 |  	reserved := b.reserved
  202 |  	b.mu.Unlock()
  203 | @@ -567,7 +581,7 @@ func (b *hostWorker) Check(ctx context.Context) error {
  204 |  	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
  205 |  		return errors.New("ci.worker_ownership_lost")
  206 |  	}
  207 | -	if err := b.p.Storage.validateLive(); err != nil {
  208 | +	if err := storageCheck(); err != nil {
  209 |  		return err
  210 |  	}
  211 |  	if err := b.checkHostFiles(); err != nil {
  212 | @@ -596,16 +610,20 @@ func (b *hostWorker) Check(ctx context.Context) error {
  213 |  		Backend  string            `json:"backend"`
  214 |  		Capacity int               `json:"capacity"`
  215 |  		Labels   map[string]string `json:"custom_labels"`
  216 | +		Paused   bool              `json:"no_schedule"`
  217 |  	}
  218 |  	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
  219 |  		return err
  220 |  	}
  221 | -	if agent.ID != b.p.AgentID || agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || len(agent.Labels) != 3 {
  222 | +	if agent.ID != b.p.AgentID || agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3) {
  223 |  		return errors.New("ci.worker_agent_mismatch")
  224 |  	}
  225 | +	if (registration || b.next != nil) && !agent.Paused {
  226 | +		return errors.New("ci.worker_authentication_pause_mismatch")
  227 | +	}
  228 |  	for _, label := range strings.Split(b.p.Labels, ",") {
  229 |  		kv := strings.SplitN(label, "=", 2)
  230 | -		if agent.Labels[kv[0]] != kv[1] {
  231 | +		if !registration && agent.Labels[kv[0]] != kv[1] {
  232 |  			return errors.New("ci.worker_repository_filter_mismatch")
  233 |  		}
  234 |  	}
  235 | @@ -837,7 +855,19 @@ func (b *hostWorker) Quiescent(ctx context.Context) error {
  236 |  	}
  237 |  	// Inventory covers EVERY admitted repository: quiescence of one member
  238 |  	// never proves quiescence of the set.
  239 | -	for _, admitted := range b.p.admittedRepositories() {
  240 | +	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
  241 | +	if b.next != nil {
  242 | +		repositories = append(repositories, b.next.admittedRepositories()...)
  243 | +	}
  244 | +	if b.previous != nil {
  245 | +		repositories = append(repositories, b.previous.admittedRepositories()...)
  246 | +	}
  247 | +	seen := map[WorkerRepository]bool{}
  248 | +	for _, admitted := range repositories {
  249 | +		if seen[admitted] {
  250 | +			continue
  251 | +		}
  252 | +		seen[admitted] = true
  253 |  		if err := b.repositoryInventory(ctx, admitted); err != nil {
  254 |  			return err
  255 |  		}
  256 | diff --git a/internal/localci/worker_migration.go b/internal/localci/worker_migration.go
  257 | new file mode 100644
  258 | index 00000000..44131934
  259 | --- /dev/null
  260 | +++ b/internal/localci/worker_migration.go
  261 | @@ -0,0 +1,151 @@
  262 | +package localci
  263 | +
  264 | +import (
  265 | +	"context"
  266 | +	"errors"
  267 | +	"os"
  268 | +	"time"
  269 | +)
  270 | +
  271 | +type workerMigrationRecord struct {
  272 | +	Schema string `json:"schema"`
  273 | +	From   string `json:"from_policy_digest"`
  274 | +	To     string `json:"to_policy_digest"`
  275 | +}
  276 | +
  277 | +func (b *hostWorker) transitionSource() WorkerPolicy {
  278 | +	if b.previous != nil {
  279 | +		return *b.previous
  280 | +	}
  281 | +	return b.p
  282 | +}
  283 | +func (b *hostWorker) migrationPath() string {
  284 | +	return b.s.dir("workers", b.transitionSource().ID, "migrations", b.next.ID+".json")
  285 | +}
  286 | +func (b *hostWorker) migrationRecord() workerMigrationRecord {
  287 | +	return workerMigrationRecord{"zeo.worker-label-migration/v1", Digest(b.transitionSource()), Digest(*b.next)}
  288 | +}
  289 | +func (b *hostWorker) migrationRecorded() (bool, error) {
  290 | +	path := b.migrationPath()
  291 | +	if _, err := os.Lstat(path); os.IsNotExist(err) {
  292 | +		return false, nil
  293 | +	}
  294 | +	var record workerMigrationRecord
  295 | +	if err := read(path, &record); err != nil || record != b.migrationRecord() {
  296 | +		return false, errors.New("ci.worker_migration_record_mismatch")
  297 | +	}
  298 | +	return true, nil
  299 | +}
  300 | +
  301 | +// A label migration may only change the admission set and the exact labels
  302 | +// line. Credential references, executable/unit/firewall pins, transport and
  303 | +// resource limits must remain identical. Other input migration needs its own
  304 | +// explicit implementation; it cannot inherit this permission.
  305 | +func workerLabelMigrationBounded(from, to WorkerPolicy) bool {
  306 | +	normalized := to
  307 | +	normalized.ID = from.ID
  308 | +	normalized.Schema = from.Schema
  309 | +	normalized.Repository = from.Repository
  310 | +	normalized.RepositoryID = from.RepositoryID
  311 | +	normalized.Repositories = from.Repositories
  312 | +	normalized.Labels = from.Labels
  313 | +	normalized.EnvironmentSHA256 = from.EnvironmentSHA256
  314 | +	return Digest(normalized) == Digest(from)
  315 | +}
  316 | +
  317 | +func (b *hostWorker) preflightLabelMigration(ctx context.Context) error {
  318 | +	from, to := b.transitionSource(), *b.next
  319 | +	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
  320 | +		return errors.New("ci.worker_transition_migration_required")
  321 | +	}
  322 | +	recorded, err := b.migrationRecorded()
  323 | +	if err != nil {
  324 | +		return err
  325 | +	}
  326 | +	state, err := b.ssh(ctx, workerMigrationScript(from, to, false))
  327 | +	if err != nil {
  328 | +		return err
  329 | +	}
  330 | +	switch state {
  331 | +	case "outgoing":
  332 | +		if Digest(b.p) != Digest(from) {
  333 | +			return errors.New("ci.worker_migration_owner_input_mismatch")
  334 | +		}
  335 | +		b.transitionInputs = &from
  336 | +	case "incoming":
  337 | +		if !recorded {
  338 | +			return errors.New("ci.worker_migration_unrecorded_inputs")
  339 | +		}
  340 | +		b.transitionInputs = &to
  341 | +	default:
  342 | +		return errors.New("ci.worker_migration_observation_invalid")
  343 | +	}
  344 | +	return b.verifyWorkerInputs(ctx)
  345 | +}
  346 | +
  347 | +func (b *hostWorker) migrateEnvironment(ctx context.Context) error {
  348 | +	from, to := b.transitionSource(), *b.next
  349 | +	if from.Labels == to.Labels && from.EnvironmentSHA256 == to.EnvironmentSHA256 {
  350 | +		return nil
  351 | +	}
  352 | +	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
  353 | +		return errors.New("ci.worker_transition_migration_required")
  354 | +	}
  355 | +	// Immutable intent precedes the first guest write. It binds both policies,
  356 | +	// survives an uncertain SSH response, and is never removed on failure.
  357 | +	if err := write(b.migrationPath(), b.migrationRecord()); err != nil {
  358 | +		return err
  359 | +	}
  360 | +	state, err := b.ssh(ctx, workerMigrationScript(from, to, true))
  361 | +	if err != nil {
  362 | +		return err
  363 | +	}
  364 | +	if state != "incoming" {
  365 | +		return errors.New("ci.worker_migration_observation_invalid")
  366 | +	}
  367 | +	b.transitionInputs = &to
  368 | +	return b.verifyWorkerInputs(ctx)
  369 | +}
  370 | +
  371 | +// RegisterTransition observes an authenticated registration while scheduling
  372 | +// stays paused. The temporary transport admits only checks that explicitly
  373 | +// require the provider pause; stale labels are permitted only until the new
  374 | +// heartbeat, and the final ordinary Check must see the incoming labels.
  375 | +func (b *hostWorker) RegisterTransition(ctx context.Context) error {
  376 | +	return b.registerTransition(ctx, func(c context.Context) error { return b.check(c, true) }, b.OpenTransport)
  377 | +}
  378 | +func (b *hostWorker) registerTransition(ctx context.Context, registrationCheck func(context.Context) error, open func(context.Context, func(context.Context) error) error) error {
  379 | +	if err := b.pause(ctx, true); err != nil {
  380 | +		return err
  381 | +	}
  382 | +	if err := b.Prepare(ctx); err != nil {
  383 | +		return err
  384 | +	}
  385 | +	if err := registrationCheck(ctx); err != nil {
  386 | +		return err
  387 | +	}
  388 | +	if err := open(ctx, registrationCheck); err != nil {
  389 | +		return err
  390 | +	}
  391 | +	return b.awaitAuthentication(ctx)
  392 | +}
  393 | +
  394 | +// The one-shot transition never hands an open transport to an exited process.
  395 | +// It finishes fenced and quiescent with the durable incoming claim retained.
  396 | +// A separate reconcile/serve operation governs subsequent scheduling.
  397 | +func (b *hostWorker) CloseTransition(ctx context.Context) error {
  398 | +	if err := b.Fence(ctx); err != nil {
  399 | +		return err
  400 | +	}
  401 | +	return b.Quiescent(ctx)
  402 | +}
  403 | +
  404 | +func (b *hostWorker) recordSuperseded(state WorkerAdmissionState) error {
  405 | +	if state.State != "TRANSITIONED" || b.previous == nil || b.previous.ID == b.p.ID {
  406 | +		return nil
  407 | +	}
  408 | +	old := *b.previous
  409 | +	record := WorkerAdmissionState{State: "SUPERSEDED", Reason: "SUPERSEDED-BY " + b.p.ID + " " + Digest(b.p), At: time.Now().UTC()}
  410 | +	oldBackend := &hostWorker{s: b.s, p: old}
  411 | +	return oldBackend.Record(context.Background(), record)
  412 | +}
  413 | diff --git a/internal/localci/worker_migration_guest.go b/internal/localci/worker_migration_guest.go
  414 | new file mode 100644
  415 | index 00000000..263ef9fb
  416 | --- /dev/null
  417 | +++ b/internal/localci/worker_migration_guest.go
  418 | @@ -0,0 +1,85 @@
  419 | +package localci
  420 | +
  421 | +import "strings"
  422 | +
  423 | +// All environment bytes stay in the guest. The fixed GNU/Linux script changes
  424 | +// one exact labels line and verifies both whole-file pins. Its output is a
  425 | +// state word. No credential value enters command arguments or host output.
  426 | +func workerMigrationScript(from, to WorkerPolicy, apply bool) string {
  427 | +	mode := "preview"
  428 | +	prefix := ""
  429 | +	if apply {
  430 | +		mode = "apply"
  431 | +		prefix = "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; test -z \"$(docker ps -q)\";\n"
  432 | +	}
  433 | +	args := []string{from.GuestRoot, from.EnvironmentSHA256, to.EnvironmentSHA256, from.Labels, to.Labels, mode}
  434 | +	for i := range args {
  435 | +		args[i] = workerQuote(args[i])
  436 | +	}
  437 | +	return prefix + "sudo /bin/sh -eu -c " + workerQuote(workerMigrationShell) + " zeo-migrate " + strings.Join(args, " ")
  438 | +}
  439 | +
  440 | +const workerMigrationShell = `
  441 | +export LC_ALL=C
  442 | +root=$1; before=$2; after=$3; old_labels=$4; new_labels=$5; mode=$6
  443 | +path=$root/agent.env
  444 | +# Canonical private venue; refuse links, aliases, special files and writable inputs.
  445 | +test "$(realpath -e -- "$root")" = "$root"
  446 | +test -d "$root"
  447 | +check_file() {
  448 | +    test ! -L "$path" && test -f "$path"
  449 | +    test "$(stat -c %h -- "$path")" = 1
  450 | +    perms=$(stat -c %a -- "$path")
  451 | +    test "$((0$perms & 022))" = 0
  452 | +    size=$(stat -c %s -- "$path")
  453 | +    test "$size" -gt 0 && test "$size" -le 65536
  454 | +}
  455 | +identity() { stat -c '%d:%i:%s:%y:%z:%a:%u:%g:%h' -- "$path"; }
  456 | +digest() { sha256sum -- "$1" | cut -d ' ' -f 1; }
  457 | +check_file
  458 | +original=$(identity)
  459 | +actual=$(digest "$path")
  460 | +# awk writes only into a hash pipe or a private same-directory temporary file.
  461 | +# Complete target hashing refuses all unintended changes, including newline normalization.
  462 | +transform() {
  463 | +    awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
  464 | +    /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41; $0=new }
  465 | +    { print }
  466 | +    END { if (count != 1) exit 42 }
  467 | +    ' "$path"
  468 | +}
  469 | +if test "$actual" = "$after"; then
  470 | +    awk -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
  471 | +    /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != new) exit 41 }
  472 | +    END { if (count != 1) exit 42 }
  473 | +    ' "$path"
  474 | +    check_file; test "$(identity)" = "$original"
  475 | +    echo incoming
  476 | +    exit 0
  477 | +fi
  478 | +test "$actual" = "$before"
  479 | +# Check uniqueness separately so a failed producer cannot hide behind a pipeline.
  480 | +awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" '
  481 | +/^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41 }
  482 | +END { if (count != 1) exit 42 }
  483 | +' "$path"
  484 | +test "$(transform | sha256sum | cut -d ' ' -f 1)" = "$after"
  485 | +check_file; test "$(identity)" = "$original"
  486 | +if test "$mode" = preview; then echo outgoing; exit 0; fi
  487 | +test "$mode" = apply
  488 | +umask 077
  489 | +tmp=$(mktemp "$root/.zeo-agent-env-XXXXXX")
  490 | +trap 'rm -f -- "$tmp"' EXIT HUP INT TERM
  491 | +transform > "$tmp"
  492 | +test "$(digest "$tmp")" = "$after"
  493 | +# Preserve guest custody; sync before the atomic same-filesystem rename.
  494 | +chown --reference="$path" -- "$tmp"
  495 | +chmod --reference="$path" -- "$tmp"
  496 | +sync -f "$tmp"
  497 | +check_file; test "$(identity)" = "$original"
  498 | +test "$(digest "$path")" = "$before"
  499 | +mv -fT -- "$tmp" "$path"
  500 | +sync -f "$root"
  501 | +check_file; test "$(digest "$path")" = "$after"
  502 | +echo incoming
  503 | +`
  504 | diff --git a/internal/localci/worker_migration_guest_test.go b/internal/localci/worker_migration_guest_test.go
  505 | new file mode 100644
  506 | index 00000000..e74d9c2a
  507 | --- /dev/null
  508 | +++ b/internal/localci/worker_migration_guest_test.go
  509 | @@ -0,0 +1,120 @@
  510 | +package localci
  511 | +
  512 | +import (
  513 | +	"context"
  514 | +	"os"
  515 | +	"os/exec"
  516 | +	"path/filepath"
  517 | +	"runtime"
  518 | +	"strings"
  519 | +	"testing"
  520 | +)
  521 | +
  522 | +func migrationEnvironment(t *testing.T) (WorkerPolicy, WorkerPolicy, []byte) {
  523 | +	t.Helper()
  524 | +	root, err := filepath.EvalSymlinks(t.TempDir())
  525 | +	if err != nil {
  526 | +		t.Fatal(err)
  527 | +	}
  528 | +	from := testWorkerPolicy()
  529 | +	from.GuestRoot = root
  530 | +	raw := []byte("WOODPECKER_AGENT_SECRET=fixture-secret-do-not-export\nWOODPECKER_AGENT_LABELS=" + from.Labels + "\nWOODPECKER_MAX_WORKFLOWS=1\n")
  531 | +	from.EnvironmentSHA256 = BytesDigest(raw)
  532 | +	to := from
  533 | +	to.Labels = "platform=linux/arm64,!pool=fixture,repo=*"
  534 | +	to.EnvironmentSHA256 = BytesDigest([]byte(strings.Replace(string(raw), from.Labels, to.Labels, 1)))
  535 | +	if err := os.WriteFile(filepath.Join(root, "agent.env"), raw, 0600); err != nil {
  536 | +		t.Fatal(err)
  537 | +	}
  538 | +	return from, to, raw
  539 | +}
  540 | +func runMigrationShell(t *testing.T, from, to WorkerPolicy, apply bool, source string) (string, error) {
  541 | +	t.Helper()
  542 | +	if runtime.GOOS != "linux" {
  543 | +		t.Skip("guest GNU/Linux behavior requires the isolated Linux gate")
  544 | +	}
  545 | +	mode := "preview"
  546 | +	if apply {
  547 | +		mode = "apply"
  548 | +	}
  549 | +	cmd := exec.CommandContext(context.Background(), "/bin/sh", "-eu", "-c", source, "zeo-migrate", from.GuestRoot, from.EnvironmentSHA256, to.EnvironmentSHA256, from.Labels, to.Labels, mode)
  550 | +	out, err := cmd.CombinedOutput()
  551 | +	if strings.Contains(string(out), "fixture-secret-do-not-export") {
  552 | +		t.Fatal("credential disclosed")
  553 | +	}
  554 | +	return strings.TrimSpace(string(out)), err
  555 | +}
  556 | +func TestWorkerMigrationGuestPreservesCredentialAndRecoversAcrossProcessDeath(t *testing.T) {
  557 | +	for _, point := range []string{"before-rename", "after-rename"} {
  558 | +		t.Run(point, func(t *testing.T) {
  559 | +			from, to, old := migrationEnvironment(t)
  560 | +			if state, err := runMigrationShell(t, from, to, false, workerMigrationShell); err != nil || state != "outgoing" {
  561 | +				t.Fatal(state, err)
  562 | +			}
  563 | +			raw, _ := os.ReadFile(filepath.Join(from.GuestRoot, "agent.env"))
  564 | +			if string(raw) != string(old) {
  565 | +				t.Fatal("preview mutated inputs")
  566 | +			}
  567 | +			source := workerMigrationShell
  568 | +			if point == "before-rename" {
  569 | +				source = strings.Replace(source, `mv -fT -- "$tmp" "$path"`, "kill -KILL $$", 1)
  570 | +			} else {
  571 | +				source = strings.Replace(source, `mv -fT -- "$tmp" "$path"`, `mv -fT -- "$tmp" "$path"; kill -KILL $$`, 1)
  572 | +			}
  573 | +			if _, err := runMigrationShell(t, from, to, true, source); err == nil {
  574 | +				t.Fatal("expected real child exit")
  575 | +			}
  576 | +			raw, _ = os.ReadFile(filepath.Join(from.GuestRoot, "agent.env"))
  577 | +			want := from.EnvironmentSHA256
  578 | +			if point == "after-rename" {
  579 | +				want = to.EnvironmentSHA256
  580 | +			}
  581 | +			if BytesDigest(raw) != want {
  582 | +				t.Fatal("torn environment")
  583 | +			}
  584 | +			if state, err := runMigrationShell(t, from, to, true, workerMigrationShell); err != nil || state != "incoming" {
  585 | +				t.Fatal(state, err)
  586 | +			}
  587 | +			raw, _ = os.ReadFile(filepath.Join(from.GuestRoot, "agent.env"))
  588 | +			if BytesDigest(raw) != to.EnvironmentSHA256 || !strings.Contains(string(raw), "fixture-secret-do-not-export") {
  589 | +				t.Fatal("credential bytes or complete pin changed")
  590 | +			}
  591 | +			if state, err := runMigrationShell(t, from, to, true, workerMigrationShell); err != nil || state != "incoming" {
  592 | +				t.Fatal("recovery not idempotent", state, err)
  593 | +			}
  594 | +		})
  595 | +	}
  596 | +}
  597 | +func TestWorkerMigrationGuestRefusesWrongDigestAndUnsafeFile(t *testing.T) {
  598 | +	for _, bad := range []string{"target-pin", "modified", "duplicate-label", "symlink", "hardlink", "writable"} {
  599 | +		t.Run(bad, func(t *testing.T) {
  600 | +			from, to, raw := migrationEnvironment(t)
  601 | +			path := filepath.Join(from.GuestRoot, "agent.env")
  602 | +			switch bad {
  603 | +			case "target-pin":
  604 | +				to.EnvironmentSHA256 = BytesDigest([]byte("wrong"))
  605 | +			case "modified":
  606 | +				os.WriteFile(path, append(raw, []byte("unknown=1\n")...), 0600)
  607 | +			case "duplicate-label":
  608 | +				raw = append(raw, []byte("WOODPECKER_AGENT_LABELS="+from.Labels+"\n")...)
  609 | +				os.WriteFile(path, raw, 0600)
  610 | +				from.EnvironmentSHA256 = BytesDigest(raw)
  611 | +			case "symlink":
  612 | +				os.Rename(path, path+".real")
  613 | +				os.Symlink(path+".real", path)
  614 | +			case "hardlink":
  615 | +				os.Link(path, path+".alias")
  616 | +			case "writable":
  617 | +				os.Chmod(path, 0666)
  618 | +			}
  619 | +			before, _ := os.ReadFile(path)
  620 | +			if _, err := runMigrationShell(t, from, to, true, workerMigrationShell); err == nil {
  621 | +				t.Fatal("unsafe mutation accepted")
  622 | +			}
  623 | +			after, _ := os.ReadFile(path)
  624 | +			if string(before) != string(after) {
  625 | +				t.Fatal("refusal changed environment")
  626 | +			}
  627 | +		})
  628 | +	}
  629 | +}
  630 | diff --git a/internal/localci/worker_migration_host_test.go b/internal/localci/worker_migration_host_test.go
  631 | new file mode 100644
  632 | index 00000000..f840e9db
  633 | --- /dev/null
  634 | +++ b/internal/localci/worker_migration_host_test.go
  635 | @@ -0,0 +1,377 @@
  636 | +package localci
  637 | +
  638 | +import (
  639 | +	"context"
  640 | +	"encoding/json"
  641 | +	"fmt"
  642 | +	"net/http"
  643 | +	"net/http/httptest"
  644 | +	"os"
  645 | +	"os/exec"
  646 | +	"path/filepath"
  647 | +	"runtime"
  648 | +	"strings"
  649 | +	"sync"
  650 | +	"testing"
  651 | +	"time"
  652 | +
  653 | +	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
  654 | +)
  655 | +
  656 | +// Hardware boundaries are a private fake SSH executable, fixture provider,
  657 | +// and reservation/transport adapters. Preflight, guest shell replacement,
  658 | +// owner rewrite, service preparation, checks, records and closure are the
  659 | +// production host implementations, in their real transition order.
  660 | +type migrationHostFixture struct {
  661 | +	*hostWorker
  662 | +	t                                               *testing.T
  663 | +	guest                                           string
  664 | +	mu                                              sync.Mutex
  665 | +	paused, registered, staleLabels, activePipeline bool
  666 | +	openFail                                        bool
  667 | +	reposSeen                                       map[int64]bool
  668 | +}
  669 | +
  670 | +func (b *migrationHostFixture) Reserve(context.Context) (func(), error) {
  671 | +	b.reserved = true
  672 | +	return func() { b.reserved = false }, nil
  673 | +}
  674 | +func (b *migrationHostFixture) Check(ctx context.Context) error {
  675 | +	return b.checkVenue(ctx, false, func() error { return nil })
  676 | +}
  677 | +func (b *migrationHostFixture) RegisterTransition(ctx context.Context) error {
  678 | +	check := func(c context.Context) error { return b.checkVenue(c, true, func() error { return nil }) }
  679 | +	open := func(c context.Context, verify func(context.Context) error) error {
  680 | +		if err := verify(c); err != nil {
  681 | +			return err
  682 | +		}
  683 | +		b.mu.Lock()
  684 | +		defer b.mu.Unlock()
  685 | +		if !b.paused {
  686 | +			return fmt.Errorf("registration was not paused")
  687 | +		}
  688 | +		if b.openFail {
  689 | +			return fmt.Errorf("fixture transport failure")
  690 | +		}
  691 | +		b.transportOpened = time.Now().Add(-2 * time.Second)
  692 | +		b.registered = true
  693 | +		return nil
  694 | +	}
  695 | +	return b.registerTransition(ctx, check, open)
  696 | +}
  697 | +
  698 | +func newMigrationHostFixture(t *testing.T) *migrationHostFixture {
  699 | +	t.Helper()
  700 | +	if runtime.GOOS != "linux" {
  701 | +		t.Skip("guest GNU/Linux behavior requires isolated Linux gate")
  702 | +	}
  703 | +	s, from, to := transitionFixture(t, t.TempDir())
  704 | +	guest, err := filepath.EvalSymlinks(t.TempDir())
  705 | +	if err != nil {
  706 | +		t.Fatal(err)
  707 | +	}
  708 | +	raw := fmt.Sprintf("WOODPECKER_AGENT_SECRET=fixture-secret-do-not-export\nWOODPECKER_MAX_WORKFLOWS=1\nWOODPECKER_AGENT_LABELS=%s\nWOODPECKER_BACKEND_DOCKER_LIMIT_MEM=%d\nWOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=%d\nWOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=%d\nWOODPECKER_SERVER=127.0.0.1:%d\n", from.Labels, from.MemoryBytes, from.MemoryBytes, from.CPUQuota, from.WorkerPort)
  709 | +	if err := os.WriteFile(filepath.Join(guest, "agent.env"), []byte(raw), 0600); err != nil {
  710 | +		t.Fatal(err)
  711 | +	}
  712 | +	from.EnvironmentSHA256 = BytesDigest([]byte(raw))
  713 | +	from.AgentSHA256 = BytesDigest([]byte("agent"))
  714 | +	from.ServiceSHA256 = BytesDigest([]byte("unit"))
  715 | +	from.FirewallSHA256 = BytesDigest([]byte("rules\n"))
  716 | +	socket, err := os.MkdirTemp("/tmp", "wmt-")
  717 | +	if err != nil {
  718 | +		t.Fatal(err)
  719 | +	}
  720 | +	t.Cleanup(func() { os.RemoveAll(socket) })
  721 | +	socket, err = filepath.EvalSymlinks(socket)
  722 | +	if err != nil {
  723 | +		t.Fatal(err)
  724 | +	}
  725 | +	from.SocketDirectory = socket
  726 | +	exe, err := os.Executable()
  727 | +	if err != nil {
  728 | +		t.Fatal(err)
  729 | +	}
  730 | +	driver := "#!/bin/sh\nexport GORACE=atexit_sleep_ms=0\nexport ZEO_MIGRATION_FIXTURE=" + workerQuote(guest) + "\nexec " + workerQuote(exe) + " -test.run '^TestWorkerMigrationSSHHelper$' -- \"$@\"\n"
  731 | +	ssh := filepath.Join(guest, "ssh")
  732 | +	if err := os.WriteFile(ssh, []byte(driver), 0700); err != nil {
  733 | +		t.Fatal(err)
  734 | +	}
  735 | +	from.SSH = seatprofile.FileReference{Path: ssh, SHA256: BytesDigest([]byte(driver))}
  736 | +	for _, ref := range []*seatprofile.FileReference{&from.SSHConfig, &from.ControlSSHConfig, &from.KnownHosts} {
  737 | +		name := filepath.Join(guest, fmt.Sprintf("config-%d", len(ref.Path)))
  738 | +		// Separate paths are not required; pins are exactly the same immutable fixture.
  739 | +		if err := os.WriteFile(name, []byte("fixture\n"), 0600); err != nil {
  740 | +			t.Fatal(err)
  741 | +		}
  742 | +		*ref = seatprofile.FileReference{Path: name, SHA256: BytesDigest([]byte("fixture\n"))}
  743 | +	}
  744 | +	for _, path := range []string{from.WorkerPortFile, from.ControlPortFile} {
  745 | +		os.MkdirAll(filepath.Dir(path), 0700)
  746 | +		if err := os.WriteFile(path, []byte("Port 2222\n"), 0600); err != nil {
  747 | +			t.Fatal(err)
  748 | +		}
  749 | +	}
  750 | +	b := &migrationHostFixture{t: t, guest: guest, paused: false, reposSeen: map[int64]bool{}}
  751 | +	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
  752 | +		b.mu.Lock()
  753 | +		defer b.mu.Unlock()
  754 | +		if r.URL.Path == "/api/agents/1" {
  755 | +			if r.Method == http.MethodPatch {
  756 | +				var v map[string]bool
  757 | +				json.NewDecoder(r.Body).Decode(&v)
  758 | +				if !v["no_schedule"] {
  759 | +					t.Error("transition enabled scheduling")
  760 | +				}
  761 | +				b.paused = v["no_schedule"]
  762 | +			}
  763 | +			labels := map[string]string{}
  764 | +			value := from.Labels
  765 | +			if b.registered && !b.staleLabels {
  766 | +				value = to.Labels
  767 | +			}
  768 | +			for _, part := range strings.Split(value, ",") {
  769 | +				kv := strings.SplitN(part, "=", 2)
  770 | +				labels[kv[0]] = kv[1]
  771 | +			}
  772 | +			json.NewEncoder(w).Encode(map[string]any{"id": 1, "version": "3.18.1", "platform": "linux/arm64", "backend": "docker", "capacity": 1, "custom_labels": labels, "no_schedule": b.paused, "last_contact": time.Now().Unix()})
  773 | +			return
  774 | +		}
  775 | +		var id int64
  776 | +		fmt.Sscanf(r.URL.Path, "/api/repos/%d", &id)
  777 | +		b.reposSeen[id] = true
  778 | +		if strings.Contains(r.URL.Path, "/pipelines") {
  779 | +			if b.activePipeline && id == 2 {
  780 | +				fmt.Fprint(w, `[{"status":"running"}]`)
  781 | +			} else {
  782 | +				fmt.Fprint(w, "[]")
  783 | +			}
  784 | +			return
  785 | +		}
  786 | +		name := "owner/repo"
  787 | +		if id == 2 {
  788 | +			name = "owner/runtime"
  789 | +		}
  790 | +		json.NewEncoder(w).Encode(map[string]any{"id": id, "full_name": name, "active": true, "trusted": map[string]bool{}})
  791 | +	}))
  792 | +	t.Cleanup(server.Close)
  793 | +	from.URL = server.URL
  794 | +	id, labels, repos := to.ID, to.Labels, to.Repositories
  795 | +	to = from
  796 | +	to.ID = id
  797 | +	to.Schema = workerPolicySchemaV2
  798 | +	to.Repository = ""
  799 | +	to.RepositoryID = 0
  800 | +	to.Repositories = repos
  801 | +	to.Labels = labels
  802 | +	to.EnvironmentSHA256 = BytesDigest([]byte(strings.Replace(raw, from.Labels, to.Labels, 1)))
  803 | +	b.hostWorker = &hostWorker{s: s, p: from, next: &to, previous: &from, migrateLabels: true, client: server.Client(), token: "fixture"}
  804 | +	if err := from.validate(); err != nil {
  805 | +		t.Fatal(err)
  806 | +	}
  807 | +	if err := to.validate(); err != nil {
  808 | +		t.Fatal(err)
  809 | +	}
  810 | +	if err := b.Claim(context.Background()); err != nil {
  811 | +		t.Fatal(err)
  812 | +	}
  813 | +	t.Cleanup(func() {
  814 | +		if t.Failed() {
  815 | +			for _, name := range []string{"calls", "errors"} {
  816 | +				raw, _ := os.ReadFile(filepath.Join(guest, name))
  817 | +				t.Log(name, string(raw))
  818 | +			}
  819 | +		}
  820 | +	})
  821 | +	return b
  822 | +}
  823 | +
  824 | +// The helper runs only with an explicit fixture path supplied by our pinned
  825 | +// wrapper. It never discovers a runtime or contacts a guest.
  826 | +func TestWorkerMigrationSSHHelper(t *testing.T) {
  827 | +	guest := os.Getenv("ZEO_MIGRATION_FIXTURE")
  828 | +	if guest == "" {
  829 | +		return
  830 | +	}
  831 | +	script := strings.TrimPrefix(os.Args[len(os.Args)-1], "sh -eu -c ")
  832 | +	script = strings.ReplaceAll(strings.TrimSuffix(strings.TrimPrefix(script, "'"), "'"), "'\"'\"'", "'")
  833 | +	active := filepath.Join(guest, "active")
  834 | +	exists := func(path string) bool { _, err := os.Stat(path); return err == nil }
  835 | +	log, err := os.OpenFile(filepath.Join(guest, "calls"), os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0600)
  836 | +	if err != nil {
  837 | +		os.Exit(2)
  838 | +	}
  839 | +	fmt.Fprintln(log, strings.Split(script, "\n")[0])
  840 | +	log.Close()
  841 | +	agent, unit := BytesDigest([]byte("agent")), BytesDigest([]byte("unit"))
  842 | +	switch {
  843 | +	case strings.Contains(script, "zeo-migrate"):
  844 | +		apply := strings.HasPrefix(script, "test ")
  845 | +		if apply && exists(active) {
  846 | +			os.Exit(3)
  847 | +		}
  848 | +		script = script[strings.Index(script, "sudo /bin/sh"):]
  849 | +		script = strings.Replace(script, "sudo /bin/sh", "/bin/sh", 1)
  850 | +		script = strings.ReplaceAll(script, "/home/worker/agent", guest)
  851 | +		cmd := exec.Command("/bin/sh", "-eu", "-c", script)
  852 | +		out, err := cmd.CombinedOutput()
  853 | +		if apply && exists(filepath.Join(guest, "lost-response")) {
  854 | +			os.Exit(4)
  855 | +		}
  856 | +		if err != nil {
  857 | +			os.WriteFile(filepath.Join(guest, "errors"), out, 0600)
  858 | +			os.Exit(5)
  859 | +		}
  860 | +		fmt.Print(string(out))
  861 | +	case strings.HasPrefix(script, "sha256sum "):
  862 | +		data, err := os.ReadFile(filepath.Join(guest, "agent.env"))
  863 | +		if err != nil {
  864 | +			os.Exit(6)
  865 | +		}
  866 | +		fmt.Printf("%s  agent\n%s  env\n%s  service\n", agent, BytesDigest(data), unit)
  867 | +		if strings.Contains(script, "MemoryMax") {
  868 | +			fmt.Println("MemoryMax=536870912\nCPUQuotaPerSecUSec=500ms\nTasksMax=128")
  869 | +			for _, line := range strings.Split(strings.TrimSuffix(string(data), "\n"), "\n") {
  870 | +				if !strings.HasPrefix(line, "WOODPECKER_AGENT_SECRET=") {
  871 | +					fmt.Println(line)
  872 | +				}
  873 | +			}
  874 | +		}
  875 | +	case strings.Contains(script, "systemctl stop"):
  876 | +		if exists(active) {
  877 | +			if os.Remove(active) != nil {
  878 | +				os.Exit(7)
  879 | +			}
  880 | +		}
  881 | +	case strings.Contains(script, "systemctl start"):
  882 | +		if os.WriteFile(active, nil, 0600) != nil {
  883 | +			os.Exit(8)
  884 | +		}
  885 | +	case strings.Contains(script, "is-active --quiet"):
  886 | +		if !exists(active) {
  887 | +			os.Exit(9)
  888 | +		}
  889 | +		fmt.Println(agent + "  process")
  890 | +	case strings.Contains(script, "docker ps -q"):
  891 | +		if exists(active) {
  892 | +			os.Exit(10)
  893 | +		}
  894 | +	case strings.HasPrefix(script, "sudo iptables -S"):
  895 | +		fmt.Println("rules")
  896 | +	case strings.Contains(script, "iptables"):
  897 | +	default:
  898 | +		os.Exit(11)
  899 | +	}
  900 | +	os.Exit(0)
  901 | +}
  902 | +
  903 | +func TestWorkerMigrationHostSequenceKeepsPausedCustody(t *testing.T) {
  904 | +	b := newMigrationHostFixture(t)
  905 | +	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err != nil {
  906 | +		t.Fatal(err)
  907 | +	}
  908 | +	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(*b.next) {
  909 | +		t.Fatal("incoming claim not retained")
  910 | +	}
  911 | +	if !b.paused || !b.registered || !b.reposSeen[1] || !b.reposSeen[2] {
  912 | +		t.Fatal("missing paused registration or union inventory")
  913 | +	}
  914 | +	if _, err := os.Stat(filepath.Join(b.guest, "active")); !os.IsNotExist(err) {
  915 | +		t.Fatal("one-shot transition left service running")
  916 | +	}
  917 | +	records, _ := filepath.Glob(b.s.dir("workers", b.previous.ID, "observations", "*-SUPERSEDED.json"))
  918 | +	if len(records) != 1 {
  919 | +		t.Fatal("outgoing chain has no terminal link")
  920 | +	}
  921 | +	raw, _ := os.ReadFile(filepath.Join(b.guest, "agent.env"))
  922 | +	if BytesDigest(raw) != b.next.EnvironmentSHA256 || !strings.Contains(string(raw), "fixture-secret-do-not-export") {
  923 | +		t.Fatal("guest bytes not retained")
  924 | +	}
  925 | +}
  926 | +
  927 | +func TestWorkerMigrationLostGuestReplyRecoversWithoutAdoptingUnknownBytes(t *testing.T) {
  928 | +	b := newMigrationHostFixture(t)
  929 | +	flag := filepath.Join(b.guest, "lost-response")
  930 | +	os.WriteFile(flag, []byte("fixture"), 0600)
  931 | +	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err == nil {
  932 | +		t.Fatal("unknown reply reported complete")
  933 | +	}
  934 | +	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(*b.previous) {
  935 | +		t.Fatal("owner moved on unknown reply")
  936 | +	}
  937 | +	recorded, err := b.migrationRecorded()
  938 | +	if err != nil || !recorded {
  939 | +		t.Fatal("intent lost", err)
  940 | +	}
  941 | +	raw, _ := os.ReadFile(filepath.Join(b.guest, "agent.env"))
  942 | +	if BytesDigest(raw) != b.next.EnvironmentSHA256 {
  943 | +		t.Fatal("guest write did not precede lost reply")
  944 | +	}
  945 | +	os.Remove(flag)
  946 | +	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err != nil {
  947 | +		t.Fatal("recovery refused", err)
  948 | +	}
  949 | +}
  950 | +
  951 | +func TestWorkerMigrationHostFailuresNeverEnableOrLoseClaim(t *testing.T) {
  952 | +	for _, failure := range []string{"transport", "stale-labels", "incoming-active", "unrecorded-incoming", "wrong-record", "foreign-owner"} {
  953 | +		t.Run(failure, func(t *testing.T) {
  954 | +			b := newMigrationHostFixture(t)
  955 | +			switch failure {
  956 | +			case "transport":
  957 | +				b.openFail = true
  958 | +			case "stale-labels":
  959 | +				b.staleLabels = true
  960 | +			case "incoming-active":
  961 | +				b.activePipeline = true
  962 | +			case "unrecorded-incoming":
  963 | +				raw, _ := os.ReadFile(filepath.Join(b.guest, "agent.env"))
  964 | +				os.WriteFile(filepath.Join(b.guest, "agent.env"), []byte(strings.Replace(string(raw), b.previous.Labels, b.next.Labels, 1)), 0600)
  965 | +			case "wrong-record":
  966 | +				write(b.migrationPath(), workerMigrationRecord{Schema: "wrong"})
  967 | +			case "foreign-owner":
  968 | +				os.Remove(b.ownerPath())
  969 | +				writeBlob(b.ownerPath(), mustWorkerJSON(workerOwner{Schema: "foreign"}))
  970 | +			}
  971 | +			before, _ := os.ReadFile(b.ownerPath())
  972 | +			if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err == nil {
  973 | +				t.Fatal("accepted", failure)
  974 | +			}
  975 | +			after, err := os.ReadFile(b.ownerPath())
  976 | +			if err != nil {
  977 | +				t.Fatal("claim lost", err)
  978 | +			}
  979 | +			if failure != "transport" && failure != "stale-labels" && string(before) != string(after) {
  980 | +				t.Fatal("pre-replacement refusal changed owner")
  981 | +			}
  982 | +			if _, err := os.Stat(filepath.Join(b.guest, "active")); !os.IsNotExist(err) {
  983 | +				t.Fatal("failure left service running")
  984 | +			}
  985 | +			done, _ := filepath.Glob(b.s.dir("workers", b.next.ID, "observations", "*-TRANSITIONED.json"))
  986 | +			if len(done) > 0 {
  987 | +				t.Fatal("failure recorded complete")
  988 | +			}
  989 | +		})
  990 | +	}
  991 | +}
  992 | +
  993 | +func TestWorkerMigrationHostRecoveryAfterOwnerSwap(t *testing.T) {
  994 | +	b := newMigrationHostFixture(t)
  995 | +	b.openFail = true
  996 | +	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err == nil {
  997 | +		t.Fatal("expected interrupted registration")
  998 | +	}
  999 | +	if !transitionAlreadySwapped(b.ownerPath(), b.s.Root, *b.next) {
 1000 | +		t.Fatal("incoming claim not retained")
 1001 | +	}
 1002 | +	// Reconstruct the backend as Store.transitionWorker does after process loss:
 1003 | +	// incoming owner and original source, with only persisted intent to recover.
 1004 | +	b.hostWorker = &hostWorker{s: b.s, p: *b.next, next: b.next, previous: b.previous, migrateLabels: true, client: b.client, token: "fixture"}
 1005 | +	b.openFail = false
 1006 | +	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err != nil {
 1007 | +		t.Fatal(err)
 1008 | +	}
 1009 | +	if _, err := os.Stat(filepath.Join(b.guest, "active")); !os.IsNotExist(err) {
 1010 | +		t.Fatal("recovery left service active")
 1011 | +	}
 1012 | +}
 1013 | diff --git a/internal/localci/worker_transition.go b/internal/localci/worker_transition.go
 1014 | index b5540140..9db75d02 100644
 1015 | --- a/internal/localci/worker_transition.go
 1016 | +++ b/internal/localci/worker_transition.go
 1017 | @@ -3,6 +3,7 @@ package localci
 1018 |  import (
 1019 |  	"context"
 1020 |  	"errors"
 1021 | +	"time"
 1022 |  )
 1023 |  
 1024 |  // WorkerTransitionBackend extends the admission backend for a bounded
 1025 | @@ -17,7 +18,10 @@ import (
 1026 |  type WorkerTransitionBackend interface {
 1027 |  	WorkerAdmissionBackend
 1028 |  	OwnershipCertain(context.Context) (bool, error)
 1029 | +	TransitionPreflight(context.Context) error
 1030 |  	ReplaceProfile(context.Context) error
 1031 | +	RegisterTransition(context.Context) error
 1032 | +	CloseTransition(context.Context) error
 1033 |  }
 1034 |  
 1035 |  // Transition replaces the worker's installed profile under the recorded
 1036 | @@ -30,9 +34,9 @@ type WorkerTransitionBackend interface {
 1037 |  //   - Foreign or uncertain ownership is never disturbed: no mutation runs
 1038 |  //     unless OwnershipCertain proves the claim is ours.
 1039 |  //   - Paused registration: Fence closes scheduling FIRST; ReplaceProfile
 1040 | -//     only runs after set-wide Quiescent proof (label registration happens
 1041 | -//     later, while still paused, via the bounded registration transport in
 1042 | -//     the serve path - never from here).
 1043 | +//     only runs after set-wide Quiescent proof. Registration then runs with
 1044 | +//     scheduling paused. Its transport is closed and the guest stopped before
 1045 | +//     terminal completion; only a separate Serve may enable scheduling.
 1046 |  //   - Interrupted-transition recovery: a durable TRANSITIONING record is
 1047 |  //     written BEFORE the profile swap; a crash between record and completion
 1048 |  //     re-runs Transition, whose steps are idempotent.
 1049 | @@ -41,7 +45,7 @@ type WorkerTransitionBackend interface {
 1050 |  //     here; enabling remains Serve's decision under its own checks.
 1051 |  //   - No transition inside Check's mutex: this is a standalone operation,
 1052 |  //     never invoked from the serve loop's check closure.
 1053 | -func (a WorkerAdmission) Transition(ctx context.Context) error {
 1054 | +func (a WorkerAdmission) Transition(ctx context.Context) (result error) {
 1055 |  	if a.Backend == nil {
 1056 |  		return errors.New("ci.worker_admission_options_invalid")
 1057 |  	}
 1058 | @@ -87,6 +91,10 @@ func (a WorkerAdmission) Transition(ctx context.Context) error {
 1059 |  		_ = a.record(ctx, "BLOCKED", err)
 1060 |  		return err
 1061 |  	}
 1062 | +	if err := b.TransitionPreflight(ctx); err != nil {
 1063 | +		_ = a.record(ctx, "BLOCKED", err)
 1064 | +		return err
 1065 | +	}
 1066 |  	if err := b.Fence(ctx); err != nil {
 1067 |  		_ = a.record(ctx, "BLOCKED", err)
 1068 |  		return err
 1069 | @@ -105,9 +113,20 @@ func (a WorkerAdmission) Transition(ctx context.Context) error {
 1070 |  		_ = a.record(ctx, "BLOCKED", err)
 1071 |  		return err
 1072 |  	}
 1073 | -	if err = b.Check(ctx); err != nil {
 1074 | -		_ = a.record(ctx, "BLOCKED", err)
 1075 | +	// Registration may open transport or start a service. On every result,
 1076 | +	// close it under an independent context before recording completion.
 1077 | +	defer func() {
 1078 | +		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
 1079 | +		defer cancel()
 1080 | +		result = errors.Join(result, b.CloseTransition(cleanup))
 1081 | +		if result != nil {
 1082 | +			_ = a.record(cleanup, "BLOCKED", result)
 1083 | +		} else {
 1084 | +			result = a.record(cleanup, "TRANSITIONED", nil)
 1085 | +		}
 1086 | +	}()
 1087 | +	if err = b.RegisterTransition(ctx); err != nil {
 1088 |  		return err
 1089 |  	}
 1090 | -	return a.record(ctx, "TRANSITIONED", nil)
 1091 | +	return b.Check(ctx)
 1092 |  }
 1093 | diff --git a/internal/localci/worker_transition_host.go b/internal/localci/worker_transition_host.go
 1094 | index 019845ee..5378d026 100644
 1095 | --- a/internal/localci/worker_transition_host.go
 1096 | +++ b/internal/localci/worker_transition_host.go
 1097 | @@ -60,10 +60,34 @@ func (b *hostWorker) OwnershipCertain(context.Context) (bool, error) {
 1098 |  	return old == b.owner(), nil
 1099 |  }
 1100 |  
 1101 | +// TransitionPreflight proves the installed guest inputs before any fence. A
 1102 | +// policy-only swap cannot migrate labels or executable inputs; refuse rather
 1103 | +// than stop the worker and discover that gap after rewriting its owner.
 1104 | +func (b *hostWorker) TransitionPreflight(ctx context.Context) error {
 1105 | +	if b.next == nil {
 1106 | +		return errors.New("ci.worker_transition_target_missing")
 1107 | +	}
 1108 | +	n := *b.next
 1109 | +	if err := n.validate(); err != nil {
 1110 | +		return err
 1111 | +	}
 1112 | +	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
 1113 | +		return errors.New("ci.worker_transition_unbounded")
 1114 | +	}
 1115 | +	from := b.transitionSource()
 1116 | +	if n.Labels != from.Labels || n.EnvironmentSHA256 != from.EnvironmentSHA256 || n.AgentSHA256 != from.AgentSHA256 || n.ServiceSHA256 != from.ServiceSHA256 || n.FirewallSHA256 != from.FirewallSHA256 {
 1117 | +		return b.preflightLabelMigration(ctx)
 1118 | +	}
 1119 | +	if !workerLabelMigrationBounded(from, n) {
 1120 | +		return errors.New("ci.worker_transition_unbounded")
 1121 | +	}
 1122 | +	return b.verifyWorkerInputs(ctx)
 1123 | +}
 1124 | +
 1125 |  // ReplaceProfile performs the bounded v(N) -> v(N+1) swap while the caller
 1126 |  // (WorkerAdmission.Transition) has already fenced scheduling, proven our
 1127 |  // exact claim and proven set-wide quiescence. The venue identity is pinned:
 1128 | -// only the admission set, labels and pins may change. The owner record is
 1129 | +// only the admission set and exact labels/environment pin may change. The owner record is
 1130 |  // atomically REWRITTEN to the incoming policy digest — the one global claim
 1131 |  // continues, it is never deleted or duplicated. Idempotent: re-running after
 1132 |  // a crash rewrites the same bytes and reinstalls the same immutable policy.
 1133 | @@ -78,10 +102,19 @@ func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
 1134 |  	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
 1135 |  		return errors.New("ci.worker_transition_unbounded")
 1136 |  	}
 1137 | +	certain, err := b.OwnershipCertain(ctx)
 1138 | +	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
 1139 | +	if err != nil || !certain {
 1140 | +		return errors.New("ci.worker_foreign_ownership")
 1141 | +	}
 1142 | +	if b.migrateLabels {
 1143 | +		if err := b.migrateEnvironment(ctx); err != nil {
 1144 | +			return err
 1145 | +		}
 1146 | +	}
 1147 |  	if err := b.s.InstallWorker(n); err != nil {
 1148 |  		return err
 1149 |  	}
 1150 | -	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
 1151 |  	raw := mustWorkerJSON(incoming)
 1152 |  	var current workerOwner
 1153 |  	if err := read(b.ownerPath(), &current); err != nil {
 1154 | @@ -124,6 +157,14 @@ func transitionAlreadySwapped(ownerPath, root string, next WorkerPolicy) bool {
 1155 |  // completion), the transition re-runs UNDER the incoming policy — same one
 1156 |  // claim, idempotent completion, no new admission.
 1157 |  func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
 1158 | +	return s.transitionWorker(ctx, id, nextID, false)
 1159 | +}
 1160 | +
 1161 | +// TransitionWorkerLabels explicitly opts into the bounded guest label migration.
 1162 | +func (s Store) TransitionWorkerLabels(ctx context.Context, id, nextID string) error {
 1163 | +	return s.transitionWorker(ctx, id, nextID, true)
 1164 | +}
 1165 | +func (s Store) transitionWorker(ctx context.Context, id, nextID string, migrate bool) error {
 1166 |  	if id == nextID {
 1167 |  		return errors.New("ci.worker_transition_target_invalid")
 1168 |  	}
 1169 | @@ -137,6 +178,9 @@ func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
 1170 |  	}
 1171 |  	defer func() { current.token = "" }()
 1172 |  	current.next = &next
 1173 | +	original := current.p
 1174 | +	current.previous = &original
 1175 | +	current.migrateLabels = migrate
 1176 |  	if transitionAlreadySwapped(current.ownerPath(), s.Root, next) {
 1177 |  		recovered, err := s.workerBackend(nextID)
 1178 |  		if err != nil {
 1179 | @@ -144,6 +188,8 @@ func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
 1180 |  		}
 1181 |  		defer func() { recovered.token = "" }()
 1182 |  		recovered.next = &next
 1183 | +		recovered.previous = &original
 1184 | +		recovered.migrateLabels = migrate
 1185 |  		return (WorkerAdmission{Backend: recovered, Interval: time.Second}).Transition(ctx)
 1186 |  	}
 1187 |  	return (WorkerAdmission{Backend: current, Interval: time.Second}).Transition(ctx)
 1188 | diff --git a/internal/localci/worker_transition_preflight_test.go b/internal/localci/worker_transition_preflight_test.go
 1189 | new file mode 100644
 1190 | index 00000000..7824e315
 1191 | --- /dev/null
 1192 | +++ b/internal/localci/worker_transition_preflight_test.go
 1193 | @@ -0,0 +1,62 @@
 1194 | +package localci
 1195 | +
 1196 | +import (
 1197 | +	"context"
 1198 | +	"os"
 1199 | +	"testing"
 1200 | +)
 1201 | +
 1202 | +type preflightHostProbe struct {
 1203 | +	*hostWorker
 1204 | +	effects int
 1205 | +}
 1206 | +
 1207 | +func (b *preflightHostProbe) Reserve(context.Context) (func(), error) { return func() {}, nil }
 1208 | +func (b *preflightHostProbe) Fence(context.Context) error             { b.effects++; return nil }
 1209 | +func (b *preflightHostProbe) Quiescent(context.Context) error         { b.effects++; return nil }
 1210 | +func (b *preflightHostProbe) ReplaceProfile(context.Context) error    { b.effects++; return nil }
 1211 | +func (b *preflightHostProbe) Check(context.Context) error             { b.effects++; return nil }
 1212 | +
 1213 | +func TestHostTransitionRequiresMigrationBeforeFenceOrOwnerRewrite(t *testing.T) {
 1214 | +	for _, field := range []string{"labels", "environment", "service", "agent", "firewall"} {
 1215 | +		t.Run(field, func(t *testing.T) {
 1216 | +			s, current, _ := transitionFixture(t, t.TempDir())
 1217 | +			next := current
 1218 | +			next.ID = "fixture-incoming"
 1219 | +			switch field {
 1220 | +			case "labels":
 1221 | +				next.Labels = "platform=linux/arm64,pool=another,repo=owner/repo"
 1222 | +			case "environment":
 1223 | +				next.EnvironmentSHA256 = BytesDigest([]byte("new env"))
 1224 | +			case "service":
 1225 | +				next.ServiceSHA256 = BytesDigest([]byte("new unit"))
 1226 | +			case "agent":
 1227 | +				next.AgentSHA256 = BytesDigest([]byte("new agent"))
 1228 | +			case "firewall":
 1229 | +				next.FirewallSHA256 = BytesDigest([]byte("new rules"))
 1230 | +			}
 1231 | +			b := &preflightHostProbe{hostWorker: &hostWorker{s: s, p: current, next: &next}}
 1232 | +			if err := b.Claim(context.Background()); err != nil {
 1233 | +				t.Fatal(err)
 1234 | +			}
 1235 | +			before, err := os.ReadFile(b.ownerPath())
 1236 | +			if err != nil {
 1237 | +				t.Fatal(err)
 1238 | +			}
 1239 | +			err = (WorkerAdmission{Backend: b}).Transition(context.Background())
 1240 | +			if err == nil || err.Error() != "ci.worker_transition_migration_required" {
 1241 | +				t.Fatalf("got %v", err)
 1242 | +			}
 1243 | +			if b.effects != 0 {
 1244 | +				t.Fatal("shared worker effects before migration admission")
 1245 | +			}
 1246 | +			after, err := os.ReadFile(b.ownerPath())
 1247 | +			if err != nil || string(before) != string(after) {
 1248 | +				t.Fatal("owner changed", err)
 1249 | +			}
 1250 | +			if _, err := os.Stat(s.dir("workers", next.ID, "policy.json")); !os.IsNotExist(err) {
 1251 | +				t.Fatal("incoming policy installed")
 1252 | +			}
 1253 | +		})
 1254 | +	}
 1255 | +}
 1256 | diff --git a/internal/localci/worker_transition_test.go b/internal/localci/worker_transition_test.go
 1257 | index b4df8865..79f0af0f 100644
 1258 | --- a/internal/localci/worker_transition_test.go
 1259 | +++ b/internal/localci/worker_transition_test.go
 1260 | @@ -7,10 +7,13 @@ import (
 1261 |  
 1262 |  type transitionProbe struct {
 1263 |  	admissionProbe
 1264 | -	certain       bool
 1265 | -	certainErr    error
 1266 | -	loseOnReserve bool
 1267 | -	replaceFails  bool
 1268 | +	certain            bool
 1269 | +	certainErr         error
 1270 | +	loseOnReserve      bool
 1271 | +	replaceFails       bool
 1272 | +	preflightErr       error
 1273 | +	cancelRegistration context.CancelFunc
 1274 | +	closeContextErr    error
 1275 |  }
 1276 |  
 1277 |  func (p *transitionProbe) OwnershipCertain(context.Context) (bool, error) {
 1278 | @@ -24,6 +27,10 @@ func (p *transitionProbe) Reserve(ctx context.Context) (func(), error) {
 1279 |  	}
 1280 |  	return release, err
 1281 |  }
 1282 | +func (p *transitionProbe) TransitionPreflight(context.Context) error {
 1283 | +	p.calls = append(p.calls, "preflight")
 1284 | +	return p.preflightErr
 1285 | +}
 1286 |  func (p *transitionProbe) ReplaceProfile(context.Context) error {
 1287 |  	if p.replaceFails {
 1288 |  		p.calls = append(p.calls, "replace")
 1289 | @@ -32,6 +39,18 @@ func (p *transitionProbe) ReplaceProfile(context.Context) error {
 1290 |  	return p.call("replace")
 1291 |  }
 1292 |  
 1293 | +func (p *transitionProbe) RegisterTransition(ctx context.Context) error {
 1294 | +	if p.cancelRegistration != nil {
 1295 | +		p.cancelRegistration()
 1296 | +		return ctx.Err()
 1297 | +	}
 1298 | +	return p.call("register")
 1299 | +}
 1300 | +func (p *transitionProbe) CloseTransition(ctx context.Context) error {
 1301 | +	p.closeContextErr = ctx.Err()
 1302 | +	return p.call("close")
 1303 | +}
 1304 | +
 1305 |  func (p *transitionProbe) stateNames() []string {
 1306 |  	names := make([]string, 0, len(p.states))
 1307 |  	for _, s := range p.states {
 1308 | @@ -46,7 +65,7 @@ func TestTransitionHappyPathKeepsSingleClaimAndOrder(t *testing.T) {
 1309 |  	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err != nil {
 1310 |  		t.Fatalf("transition failed: %v", err)
 1311 |  	}
 1312 | -	want := []string{"prior", "certain", "reserve", "certain", "fence", "quiescent", "record", "replace", "check", "record", "unlock"}
 1313 | +	want := []string{"prior", "certain", "reserve", "certain", "preflight", "fence", "quiescent", "record", "replace", "register", "check", "close", "record", "unlock"}
 1314 |  	if len(p.calls) != len(want) {
 1315 |  		t.Fatalf("calls %v", p.calls)
 1316 |  	}
 1317 | @@ -166,3 +185,57 @@ func TestTransitionOwnershipReadErrorDoesNotFence(t *testing.T) {
 1318 |  		}
 1319 |  	}
 1320 |  }
 1321 | +
 1322 | +func TestTransitionPreflightRefusalPrecedesAllWorkerEffects(t *testing.T) {
 1323 | +	p := &transitionProbe{certain: true, preflightErr: context.DeadlineExceeded}
 1324 | +	p.prior = true
 1325 | +	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err != context.DeadlineExceeded {
 1326 | +		t.Fatalf("got %v", err)
 1327 | +	}
 1328 | +	for _, call := range p.calls {
 1329 | +		if call == "fence" || call == "quiescent" || call == "replace" || call == "check" {
 1330 | +			t.Fatalf("worker effect after refusal: %v", p.calls)
 1331 | +		}
 1332 | +	}
 1333 | +	if p.calls[len(p.calls)-1] != "unlock" {
 1334 | +		t.Fatal(p.calls)
 1335 | +	}
 1336 | +}
 1337 | +
 1338 | +func TestTransitionClosesBeforeTerminalResultOnFailureOrCancellation(t *testing.T) {
 1339 | +	for _, failure := range []string{"register", "check", "close", "cancel"} {
 1340 | +		t.Run(failure, func(t *testing.T) {
 1341 | +			ctx, cancel := context.WithCancel(context.Background())
 1342 | +			defer cancel()
 1343 | +			p := &transitionProbe{certain: true}
 1344 | +			p.prior = true
 1345 | +			p.fail = failure
 1346 | +			if failure == "cancel" {
 1347 | +				p.cancelRegistration = cancel
 1348 | +			}
 1349 | +			if err := (WorkerAdmission{Backend: p}).Transition(ctx); err == nil {
 1350 | +				t.Fatal("expected refusal")
 1351 | +			}
 1352 | +			if p.closeContextErr != nil {
 1353 | +				t.Fatal("cleanup inherited cancellation")
 1354 | +			}
 1355 | +			seen := false
 1356 | +			for _, call := range p.calls {
 1357 | +				if call == "close" {
 1358 | +					seen = true
 1359 | +				}
 1360 | +				if call == "enable" {
 1361 | +					t.Fatal("enabled")
 1362 | +				}
 1363 | +			}
 1364 | +			if !seen {
 1365 | +				t.Fatal("cleanup omitted")
 1366 | +			}
 1367 | +			for _, state := range p.states {
 1368 | +				if state.State == "TRANSITIONED" {
 1369 | +					t.Fatal("false completion")
 1370 | +				}
 1371 | +			}
 1372 | +		})
 1373 | +	}
 1374 | +}
````````

## SOURCE .release/worker-label-migration.md

Original bytes: 436; SHA256 `4c397b13e44ccb691c5d54322205f1b2b14e2710286ba8f0e04d3a80ab915807`.

````````text
    1 | kind: minor
    2 | 
    3 | Explicit `ci worker transition --migrate-labels` migrates the single pinned guest labels line after ownership, fencing and set-wide quiescence checks. Registration authenticates while paused, then stops before completion. Durable old/new policy identities support interrupted-run recovery without releasing the worker claim. Executable, unit, firewall, credentials and resource bounds cannot change through this operation.
````````

## SOURCE .release/worker-transition-migration-guard.md

Original bytes: 176; SHA256 `084eebb3111d0b5fd60d9a46e7491e2e98ec72df1d5300c1dd9efef9692b50ba`.

````````text
    1 | kind: minor
    2 | 
    3 | Worker transitions now refuse changed labels or pinned guest inputs before fencing when no migration step exists, preserving the live worker and its owner record.
````````

## SOURCE CONTRIBUTING.md

Original bytes: 4618; SHA256 `288633d3ad41169b0f60fe1a349231c4ef2d58f97e13c005b9fbddcf470bbcd0`.

````````text
    1 | <!-- Documentation revision: 2026-09-11-GO-1 · Doctrine: CLAUDE.md Rev 18
    2 |      Last-reviewed: 2026-09-11 · Replaces package installation and host-test guidance
    3 |      with Go development and the isolated qualification boundary. -->
    4 | 
    5 | # Contributing to zero-employee
    6 | 
    7 | The runtime has one Go implementation. The native application remains Swift.
    8 | Keep changes scoped, preserve the governed command contracts, and make the
    9 | result independently reviewable.
   10 | 
   11 | ## Before you start
   12 | 
   13 | - Open an issue for a new feature or behavior change so maintainers can review
   14 |   its scope before implementation.
   15 | - Small fixes can start with a PR. Explain the trigger and the resulting behavior.
   16 | - Report security issues through [SECURITY.md](SECURITY.md).
   17 | - Read the applicable repository instructions and current stream decisions.
   18 |   Candidate execution belongs in the approved isolated worker.
   19 | 
   20 | ## Development setup
   21 | 
   22 | Use the toolchain pinned by `go.mod` and `go.sum`:
   23 | 
   24 | ```bash
   25 | git clone https://github.com/zeroemployeeorg/zero-employee.git
   26 | cd zero-employee
   27 | make setup
   28 | ```
   29 | 
   30 | Setup resolves locked modules and activates `.githooks/`. The tracked pre-commit
   31 | hook inspects staged bytes, checks whitespace, rejects retired source artifacts,
   32 | and checks Go formatting with the installed formatter. It never builds or runs
   33 | candidate code. The tracked pre-push hook refuses direct publication. A separate
   34 | trusted publisher verifies the signed isolated-worker receipt and publishes the
   35 | exact approved commit.
   36 | 
   37 | ## Verification
   38 | 
   39 | Run this in an approved isolated worker against the committed source revision:
   40 | 
   41 | ```bash
   42 | make verify
   43 | ```
   44 | 
   45 | The complete gate includes:
   46 | 
   47 | - Project registry and path ownership validation.
   48 | - Go formatting, static analysis, and race-enabled tests across all packages.
   49 | - A release fragment for changed public behavior.
   50 | - Static inspection for tests that reach destructive host operations.
   51 | - The complete repository and nested-artifact retirement scan.
   52 | 
   53 | The retirement scan intentionally fails while historical implementation files
   54 | remain in the active tree. Archive verification and the final removal are part
   55 | of migration acceptance; a partial filename scan does not replace the gate.
   56 | 
   57 | For focused work, use these commands in the same isolated environment:
   58 | 
   59 | ```bash
   60 | make lint
   61 | make typecheck
   62 | make test
   63 | go test -count=1 ./internal/corpus
   64 | ```
   65 | 
   66 | `make format` only parses and formats source, so it can run on the development
   67 | host. Native app builds, tests, signed-window probes, service tests, and runtime
   68 | candidate execution require the approved venue. `make verify-app`,
   69 | `make verify-console`, `make verify-operator-window`, and
   70 | `make go-unit1-gate-macos` retain their distinct native requirements. GitHub Actions is retired from automatic execution. See [CI gate and publication](docs/ci-gate.md) for the Woodpecker gate and the outstanding native migration.
   71 | 
   72 | ## Style and regression tests
   73 | 
   74 | Use `gofmt`, explicit error handling, and concrete types for stable contracts.
   75 | Keep incident comments when they explain why a guard exists. Errors should
   76 | preserve refusal semantics and avoid including credentials or sensitive values.
   77 | 
   78 | Go tests live next to the implementation in `*_test.go`; shared data belongs in
   79 | `testdata/`. Use isolated temporary roots for filesystem, Git, and process tests.
   80 | Never let a test discover a production runtime root, keychain, relay, or daemon
   81 | through ambient defaults. A regression test should expose the previous failure,
   82 | including the relevant boundary or refusal, rather than mirror the implementation.
   83 | Swift tests remain under the native app's existing test targets.
   84 | 
   85 | ## Commits and pull requests
   86 | 
   87 | Keep subjects concise and explain why the behavior changes. Stage and commit
   88 | explicit owned paths so another contributor's staged work cannot be included.
   89 | Preserve others' edits and the append-only governance record.
   90 | 
   91 | Before a PR is ready for review:
   92 | 
   93 | - The exact commit has passing isolated verification evidence.
   94 | - Meaningful behavior changes have regression coverage.
   95 | - Public CLI, schema, resource, protocol, or runtime changes carry a `.release/`
   96 |   fragment with `kind: patch`, `minor`, `breaking`, or `no-user-change`.
   97 | - Documentation describes the actual command behavior and its qualification limits.
   98 | - The diff contains no secrets or retired implementation code.
   99 | 
  100 | See [Releasing](docs/releasing.md) for artifact qualification, signing, receiving
  101 | checks, and the separate trusted publication boundary. Building an archive does
  102 | not complete release acceptance or authorize installation on an operator machine.
  103 | 
  104 | ## Code of Conduct
  105 | 
  106 | This project follows the [Contributor Covenant](CODE_OF_CONDUCT.md).
````````

## SOURCE cmd/zeo/ci.go

Original bytes: 2206; SHA256 `4491f3e264e07aea8fb44771e6178b34eb19dd8ce0015a0d1a677715960f4ba7`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"encoding/json"
    5 | 	"errors"
    6 | 	"flag"
    7 | 	"fmt"
    8 | 	"os"
    9 | 	"time"
   10 | 
   11 | 	"github.com/zeroemployeeorg/zero-employee/internal/ciusage"
   12 | )
   13 | 
   14 | func ciCommand(args []string) error {
   15 | 	if len(args) > 0 && args[0] == "server" {
   16 | 		return serverCICommand(args[1:])
   17 | 	}
   18 | 	if len(args) > 0 && args[0] == "worker" {
   19 | 		return workerCICommand(args[1:])
   20 | 	}
   21 | 	if len(args) > 0 && args[0] == "policy-gate" {
   22 | 		return ciPolicyGateCommand(args[1:])
   23 | 	}
   24 | 	if len(args) > 0 && args[0] == "local" {
   25 | 		return localCICommand(args[1:])
   26 | 	}
   27 | 	if len(args) > 0 && args[0] == "fleet" {
   28 | 		return fleetCICommand(args[1:])
   29 | 	}
   30 | 	if len(args) < 2 || args[0] != "usage" {
   31 | 		return errors.New("usage: zeo ci usage <record|show>")
   32 | 	}
   33 | 	switch args[1] {
   34 | 	case "record":
   35 | 		flags := flag.NewFlagSet("ci usage record", flag.ContinueOnError)
   36 | 		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
   37 | 		file := flags.String("file", "", "provider-neutral CI usage snapshot JSON")
   38 | 		if err := flags.Parse(args[2:]); err != nil {
   39 | 			return err
   40 | 		}
   41 | 		if *file == "" {
   42 | 			return errors.New("ci usage record requires --file")
   43 | 		}
   44 | 		var snapshot ciusage.Snapshot
   45 | 		if err := readSingleJSON(*file, &snapshot); err != nil {
   46 | 			return err
   47 | 		}
   48 | 		receipt, err := ciusage.Build(snapshot)
   49 | 		if err != nil {
   50 | 			return err
   51 | 		}
   52 | 		persisted, err := (ciusage.Store{Root: *root}).Persist(receipt)
   53 | 		if err != nil {
   54 | 			return err
   55 | 		}
   56 | 		return writeBufferedJSON(map[string]any{"receipt": receipt, "persisted": persisted})
   57 | 	case "show":
   58 | 		flags := flag.NewFlagSet("ci usage show", flag.ContinueOnError)
   59 | 		root := flags.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
   60 | 		date := flags.String("date", "", "UTC day as YYYY-MM-DD")
   61 | 		if err := flags.Parse(args[2:]); err != nil {
   62 | 			return err
   63 | 		}
   64 | 		if *date == "" {
   65 | 			return errors.New("ci usage show requires --date")
   66 | 		}
   67 | 		day, err := time.Parse("2006-01-02", *date)
   68 | 		if err != nil {
   69 | 			return fmt.Errorf("invalid CI usage date: %w", err)
   70 | 		}
   71 | 		receipts, err := (ciusage.Store{Root: *root}).LoadDay(day)
   72 | 		if err != nil {
   73 | 			return err
   74 | 		}
   75 | 		return json.NewEncoder(os.Stdout).Encode(receipts)
   76 | 	default:
   77 | 		return fmt.Errorf("unknown ci usage command %q", args[1])
   78 | 	}
   79 | }
````````

## SOURCE cmd/zeo/ci_fleet.go

Original bytes: 5835; SHA256 `5fda1d5c1112bc77d7b6256b5abdba7ad89e251457960d84ac18e4ce1a5ffa0c`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"flag"
    7 | 	"time"
    8 | 
    9 | 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
   10 | 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
   11 | )
   12 | 
   13 | // fleetCICommand wires the structured enroll/install/discover/status/probe/
   14 | // revoke/recover operations the fleet CI enrollment/publisher policy
   15 | // commissions, extending "zeo ci" (ci.go) rather than forking a parallel
   16 | // entry point. Real daemon invocation is via callActor (main.go), the same
   17 | // mechanism cmd/zeo/delivery_policy.go's "status"/"probe" verbs already use.
   18 | func fleetCICommand(args []string) error {
   19 | 	if len(args) == 0 {
   20 | 		return errors.New("usage: zeo ci fleet <enroll|install|discover|status|probe|promote|stage|revoke|recover|publish> --runtime-root ROOT")
   21 | 	}
   22 | 	f := flag.NewFlagSet("ci fleet "+args[0], flag.ContinueOnError)
   23 | 	root := f.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
   24 | 	file := f.String("file", "", "operator-authored non-secret fleet CI policy file")
   25 | 	id := f.String("id", "", "installed immutable fleet CI policy ID")
   26 | 	checkName := f.String("check", "", "enrolled check name")
   27 | 	requestID := f.String("request", "", "durable local-CI request ID")
   28 | 	if err := f.Parse(args[1:]); err != nil {
   29 | 		return err
   30 | 	}
   31 | 	if f.NArg() != 0 {
   32 | 		return errors.New("unexpected ci fleet arguments")
   33 | 	}
   34 | 	store := delivery.FleetCIStore{Root: *root}
   35 | 	switch args[0] {
   36 | 	case "install":
   37 | 		if *file == "" {
   38 | 			return errors.New("ci fleet install requires --file")
   39 | 		}
   40 | 		var p delivery.FleetCIPolicy
   41 | 		if err := readSingleJSON(*file, &p); err != nil {
   42 | 			return err
   43 | 		}
   44 | 		if err := store.Install(p); err != nil {
   45 | 			return err
   46 | 		}
   47 | 		return writeBufferedJSON(map[string]string{"policy_id": p.ID, "state": "INSTALLED"})
   48 | 	case "enroll":
   49 | 		// enroll = install, then an immediate live congruence check
   50 | 		// (Sparring omission A run "at enrollment time"). A policy that fails
   51 | 		// congruence is still installed (Install's own structural/uniqueness
   52 | 		// refusal is the hard gate; congruence against LIVE provider state is
   53 | 		// reported, not silently used to reject an otherwise-valid policy,
   54 | 		// since the operator may be enrolling ahead of a ruleset edit).
   55 | 		if *file == "" {
   56 | 			return errors.New("ci fleet enroll requires --file")
   57 | 		}
   58 | 		var p delivery.FleetCIPolicy
   59 | 		if err := readSingleJSON(*file, &p); err != nil {
   60 | 			return err
   61 | 		}
   62 | 		if err := store.Install(p); err != nil {
   63 | 			return err
   64 | 		}
   65 | 		ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
   66 | 		defer cancel()
   67 | 		client, err := delivery.OpenFleetDiscoveryClient(ctx, p)
   68 | 		if err != nil {
   69 | 			return writeBufferedJSON(map[string]any{"policy_id": p.ID, "state": "INSTALLED", "congruence": "UNREACHABLE", "error": err.Error()})
   70 | 		}
   71 | 		defer func() { client.Token = "" }()
   72 | 		report, err := delivery.VerifyFleetCongruence(ctx, client, p)
   73 | 		if err != nil {
   74 | 			return writeBufferedJSON(map[string]any{"policy_id": p.ID, "state": "INSTALLED", "congruence": "UNREACHABLE", "error": err.Error()})
   75 | 		}
   76 | 		return writeBufferedJSON(map[string]any{"policy_id": p.ID, "state": "INSTALLED", "congruent": report.Congruent(), "congruence": report})
   77 | 	case "revoke":
   78 | 		if *id == "" {
   79 | 			return errors.New("ci fleet revoke requires --id")
   80 | 		}
   81 | 		return store.Revoke(*id)
   82 | 	case "recover":
   83 | 		if *id == "" {
   84 | 			return errors.New("ci fleet recover requires --id")
   85 | 		}
   86 | 		return store.RetryDiscovery(*id)
   87 | 	case "probe":
   88 | 		if *id == "" {
   89 | 			return errors.New("ci fleet probe requires --id")
   90 | 		}
   91 | 		p, err := store.Policy(*id)
   92 | 		if err != nil {
   93 | 			return err
   94 | 		}
   95 | 		ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
   96 | 		defer cancel()
   97 | 		client, err := delivery.OpenFleetDiscoveryClient(ctx, p)
   98 | 		if err != nil {
   99 | 			return err
  100 | 		}
  101 | 		defer func() { client.Token = "" }()
  102 | 		report, err := delivery.VerifyFleetCongruence(ctx, client, p)
  103 | 		if err != nil {
  104 | 			return err
  105 | 		}
  106 | 		return writeBufferedJSON(map[string]any{"policy_id": p.ID, "congruent": report.Congruent(), "congruence": report})
  107 | 	case "promote":
  108 | 		// The sole STAGED -> ACTIVE transition (fleet_promotion.go). Refuses
  109 | 		// unless a FRESH live congruence read is fully Congruent(); there is no
  110 | 		// force/bypass flag.
  111 | 		if *id == "" {
  112 | 			return errors.New("ci fleet promote requires --id")
  113 | 		}
  114 | 		p, err := store.Policy(*id)
  115 | 		if err != nil {
  116 | 			return err
  117 | 		}
  118 | 		ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
  119 | 		defer cancel()
  120 | 		client, err := delivery.OpenFleetDiscoveryClient(ctx, p)
  121 | 		if err != nil {
  122 | 			return err
  123 | 		}
  124 | 		defer func() { client.Token = "" }()
  125 | 		report, err := store.Promote(ctx, localci.Store{Root: *root}, client, *id)
  126 | 		if err != nil {
  127 | 			return writeBufferedJSON(map[string]any{"policy_id": p.ID, "state": "NOT_PROMOTED", "error": err.Error(), "congruence": report})
  128 | 		}
  129 | 		return writeBufferedJSON(map[string]any{"policy_id": p.ID, "state": "ACTIVE", "congruence": report})
  130 | 	case "stage":
  131 | 		if *id == "" {
  132 | 			return errors.New("ci fleet stage requires --id")
  133 | 		}
  134 | 		stage, err := store.Stage(*id)
  135 | 		if err != nil {
  136 | 			return err
  137 | 		}
  138 | 		return writeBufferedJSON(map[string]string{"policy_id": *id, "stage": string(stage)})
  139 | 	case "discover":
  140 | 		return callActor(*root, "fleetci.discover", map[string]any{})
  141 | 	case "status":
  142 | 		return callActor(*root, "fleetci.status", map[string]any{})
  143 | 	case "publish":
  144 | 		if *id == "" || *checkName == "" || *requestID == "" {
  145 | 			return errors.New("ci fleet publish requires --id --check --request")
  146 | 		}
  147 | 		p, err := store.Policy(*id)
  148 | 		if err != nil {
  149 | 			return err
  150 | 		}
  151 | 		ciStore := localci.Store{Root: *root}
  152 | 		ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
  153 | 		defer cancel()
  154 | 		result, err := delivery.PublishFleetCIReceipt(ctx, ciStore, p, *checkName, *requestID)
  155 | 		if err != nil {
  156 | 			return err
  157 | 		}
  158 | 		return writeBufferedJSON(result)
  159 | 	default:
  160 | 		return errors.New("unknown ci fleet operation")
  161 | 	}
  162 | }
````````

## SOURCE cmd/zeo/ci_local.go

Original bytes: 3919; SHA256 `724977b066e00c895f2d743141237621adda64435740e9bd53c0d8b5f28cdf86`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"errors"
    7 | 	"flag"
    8 | 	"os"
    9 | 	"time"
   10 | 
   11 | 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
   12 | 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
   13 | )
   14 | 
   15 | func localCICommand(args []string) error {
   16 | 	if len(args) == 0 {
   17 | 		return errors.New("usage: zeo ci local <install|prepare|run|observe-server|recover|retire|receipt|list|status|public-key|publish|retry-publication> --runtime-root ROOT")
   18 | 	}
   19 | 	flags := flag.NewFlagSet("ci local", flag.ContinueOnError)
   20 | 	root := flags.String("runtime-root", "", "host runtime root")
   21 | 	file := flags.String("file", "", "host-installed executor plan")
   22 | 	plan := flags.String("plan", "", "installed plan ID")
   23 | 	pull := flags.Int("pull-request", -1, "publish only: exact pull request, or zero for main")
   24 | 	head := flags.String("head", "", "exact frozen commit")
   25 | 	base := flags.String("base", "", "exact integration base")
   26 | 	generation := flags.String("generation", "frozen1", "explicit verification generation")
   27 | 	id := flags.String("id", "", "durable request ID")
   28 | 	repository := flags.String("repository", "", "repository for bounded CI observations")
   29 | 	serverToken := flags.String("server-token-file", "", "private host file containing the Woodpecker API token")
   30 | 	pipelineNumber := flags.Int64("pipeline-number", 0, "existing Woodpecker pipeline number")
   31 | 	helperBinary := flags.String("retirement-helper-binary", "", "separately admitted absolute guest helper path for retirement only")
   32 | 	helperSHA256 := flags.String("retirement-helper-sha256", "", "separately admitted guest helper SHA256 for retirement only")
   33 | 	if err := flags.Parse(args[1:]); err != nil {
   34 | 		return err
   35 | 	}
   36 | 	if flags.NArg() != 0 || *pull < -1 || (args[0] != "publish" && *pull != -1) {
   37 | 		return errors.New("ci.options_invalid")
   38 | 	}
   39 | 	helperSupplied := false
   40 | 	flags.Visit(func(f *flag.Flag) {
   41 | 		if f.Name == "retirement-helper-binary" || f.Name == "retirement-helper-sha256" {
   42 | 			helperSupplied = true
   43 | 		}
   44 | 	})
   45 | 	if helperSupplied && (args[0] != "retire" || *helperBinary == "" || *helperSHA256 == "") {
   46 | 		return errors.New("ci.retirement_helper_options_invalid")
   47 | 	}
   48 | 	store := localci.Store{Root: *root}
   49 | 	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Hour+time.Minute)
   50 | 	defer cancel()
   51 | 	var result any
   52 | 	var err error
   53 | 	switch args[0] {
   54 | 	case "install":
   55 | 		var p localci.Plan
   56 | 		if err := readSingleJSON(*file, &p); err != nil {
   57 | 			return err
   58 | 		}
   59 | 		err = store.Install(p)
   60 | 		result = map[string]string{"id": p.ID, "state": "CONFIGURED", "plan_digest": localci.Digest(p)}
   61 | 	case "prepare":
   62 | 		result, err = store.Prepare(ctx, *plan, *head, *base, *generation)
   63 | 	case "retire":
   64 | 		if helperSupplied {
   65 | 			result, err = store.RetireWithHelper(ctx, *id, localci.RetirementHelper{Binary: *helperBinary, SHA256: *helperSHA256})
   66 | 		} else {
   67 | 			result, err = store.Retire(ctx, *id)
   68 | 		}
   69 | 	case "recover":
   70 | 		result, err = store.Recover(ctx, *id)
   71 | 	case "run":
   72 | 		result, err = store.Run(ctx, *id)
   73 | 	case "observe-server":
   74 | 		result, err = store.ObserveServer(ctx, *id, *serverToken, *pipelineNumber)
   75 | 	case "publish":
   76 | 		var p delivery.DeliveryPolicy
   77 | 		p, err = (delivery.DeliveryAuthorityStore{Root: *root}).Policy(*plan)
   78 | 		if err == nil {
   79 | 			if *pull >= 0 {
   80 | 				result, err = delivery.PublishCandidateCIReceipt(ctx, store, p, *id, *pull)
   81 | 			} else {
   82 | 				result, err = delivery.PublishCIReceipt(ctx, store, p, *id)
   83 | 			}
   84 | 		}
   85 | 
   86 | 	case "retry-publication":
   87 | 		err = delivery.CIRetryPublication(*root, *id)
   88 | 		result = map[string]string{"state": "READY", "request_id": *id}
   89 | 	case "receipt":
   90 | 		result, err = store.Receipt(*id)
   91 | 	case "status":
   92 | 		result, err = store.Observations(*repository, 20)
   93 | 	case "list":
   94 | 		result, err = store.Requests()
   95 | 	case "public-key":
   96 | 		var key []byte
   97 | 		key, err = store.PublicKey()
   98 | 		result = map[string]any{"public_key": key}
   99 | 	default:
  100 | 		return errors.New("ci.command_invalid")
  101 | 	}
  102 | 	if err != nil {
  103 | 		return err
  104 | 	}
  105 | 	return json.NewEncoder(os.Stdout).Encode(result)
  106 | }
````````

## SOURCE cmd/zeo/ci_local_retirement_test.go

Original bytes: 1613; SHA256 `96c7eabeb2887ba9669df713da17031f4b5dbd8082f733765b5e3a866a692157`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"os"
    5 | 	"path/filepath"
    6 | 	"strings"
    7 | 	"testing"
    8 | )
    9 | 
   10 | func TestRetirementHelperFlagsArePairedAndRetirementOnly(t *testing.T) {
   11 | 	for _, args := range [][]string{
   12 | 		{"retire", "--retirement-helper-binary", "/fixture/zeo-ci-guest"},
   13 | 		{"retire", "--retirement-helper-sha256", strings.Repeat("a", 64)},
   14 | 		{"retire", "--retirement-helper-binary=", "--retirement-helper-sha256="},
   15 | 		{"run", "--retirement-helper-binary", "/fixture/zeo-ci-guest", "--retirement-helper-sha256", strings.Repeat("a", 64)},
   16 | 		{"install", "--retirement-helper-binary", "/fixture/zeo-ci-guest", "--retirement-helper-sha256", strings.Repeat("a", 64)},
   17 | 	} {
   18 | 		root := filepath.Join(t.TempDir(), "must-not-exist")
   19 | 		args = append(args, "--runtime-root", root)
   20 | 		if err := localCICommand(args); err == nil || err.Error() != "ci.retirement_helper_options_invalid" {
   21 | 			t.Fatalf("args=%v error=%v", args, err)
   22 | 		}
   23 | 		if _, err := os.Lstat(root); !os.IsNotExist(err) {
   24 | 			t.Fatal("invalid flag combination created runtime state", err)
   25 | 		}
   26 | 	}
   27 | }
   28 | 
   29 | func TestRetirementHelperFlagsReachPinnedReferenceValidation(t *testing.T) {
   30 | 	root := filepath.Join(t.TempDir(), "must-not-exist")
   31 | 	err := localCICommand([]string{"retire", "--runtime-root", root, "--id", strings.Repeat("a", 64), "--retirement-helper-binary", "relative/zeo-ci-guest", "--retirement-helper-sha256", strings.Repeat("b", 64)})
   32 | 	if err == nil || err.Error() != "ci.guest_helper_reference_invalid" {
   33 | 		t.Fatal("retirement-only pin was ignored by dispatch", err)
   34 | 	}
   35 | 	if _, err := os.Lstat(root); !os.IsNotExist(err) {
   36 | 		t.Fatal("invalid helper created runtime state", err)
   37 | 	}
   38 | }
````````

## SOURCE cmd/zeo/ci_native.go

Original bytes: 3628; SHA256 `b9a5483fbea3d3f14f371f4c6c77ad3905dde4055b4995457c36c4c11350eb2d`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"errors"
    7 | 	"flag"
    8 | 	"os"
    9 | 	"time"
   10 | 
   11 | 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
   12 | 	"github.com/zeroemployeeorg/zero-employee/internal/nativeci"
   13 | )
   14 | 
   15 | // Native execution and publication share the established receipt adapter.
   16 | // Publication requires an explicit current PR or main source and uses the
   17 | // restricted checks-write, contents-read, pulls-read App token.
   18 | func nativeCICommand(args []string) error {
   19 | 	if len(args) > 0 && args[0] == "bootstrap-proof" {
   20 | 		return nativeBootstrapCommand(args[1:])
   21 | 	}
   22 | 	if len(args) > 0 && args[0] == "custody" {
   23 | 		return nativeCustodyCommand(args[1:])
   24 | 	}
   25 | 	if len(args) == 0 {
   26 | 		return errors.New("usage: zeo ci-native <install|prepare|run|recover|retire|force-retire|receipt|list|status|public-key|publish> --runtime-root ROOT")
   27 | 	}
   28 | 	flags := flag.NewFlagSet("ci-native", flag.ContinueOnError)
   29 | 	root := flags.String("runtime-root", "", "host runtime root")
   30 | 	file := flags.String("file", "", "host-installed native plan")
   31 | 	plan := flags.String("plan", "", "installed plan ID")
   32 | 	policy := flags.String("policy", "", "installed publication policy ID")
   33 | 	pull := flags.Int("pull", -1, "current PR number; zero publishes current main")
   34 | 	head := flags.String("head", "", "exact frozen commit")
   35 | 	base := flags.String("base", "", "exact integration base")
   36 | 	baseRef := flags.String("base-ref", "main", "base branch name (R4: never hardcode; profrod-site verifies on master)")
   37 | 	generation := flags.String("generation", "frozen1", "explicit verification generation")
   38 | 	id := flags.String("id", "", "durable request ID")
   39 | 	reason := flags.String("reason", "", "operator-explicit reason for force-retire (R3)")
   40 | 	repository := flags.String("repository", "", "repository for bounded CI observations")
   41 | 	if err := flags.Parse(args[1:]); err != nil {
   42 | 		return err
   43 | 	}
   44 | 	if flags.NArg() != 0 {
   45 | 		return errors.New("nativeci.options_invalid")
   46 | 	}
   47 | 	store := nativeci.Store{Root: *root}
   48 | 	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Hour+time.Minute)
   49 | 	defer cancel()
   50 | 	var result any
   51 | 	var err error
   52 | 	switch args[0] {
   53 | 	case "install":
   54 | 		var p nativeci.Plan
   55 | 		if err := readSingleJSON(*file, &p); err != nil {
   56 | 			return err
   57 | 		}
   58 | 		err = store.Install(p)
   59 | 		result = map[string]string{"id": p.ID, "state": "CONFIGURED", "plan_digest": nativeci.Digest(p)}
   60 | 	case "prepare":
   61 | 		result, err = store.Prepare(ctx, *plan, *head, *base, *baseRef, *generation)
   62 | 	case "retire":
   63 | 		result, err = store.Retire(ctx, *id)
   64 | 	case "force-retire":
   65 | 		result, err = store.ForceRetire(ctx, *id, *reason)
   66 | 	case "recover":
   67 | 		result, err = store.Recover(ctx, *id)
   68 | 	case "run":
   69 | 		result, err = store.Run(ctx, *id)
   70 | 	case "receipt":
   71 | 		result, err = store.Receipt(*id)
   72 | 	case "status":
   73 | 		result, err = store.Observations(*repository, 20)
   74 | 	case "list":
   75 | 		result, err = store.Requests()
   76 | 	case "publish":
   77 | 		if *policy == "" || *pull < 0 {
   78 | 			return errors.New("nativeci.publication_candidate_required")
   79 | 		}
   80 | 		var p delivery.DeliveryPolicy
   81 | 		p, err = (delivery.DeliveryAuthorityStore{Root: *root}).Policy(*policy)
   82 | 		if err == nil {
   83 | 			_, err = store.Retire(ctx, *id)
   84 | 		}
   85 | 		if err == nil {
   86 | 			result, err = delivery.PublishCandidateCIReceipt(ctx, nativeci.DeliveryAdapter{Store: store, DefaultBaseRef: p.BaseBranch}, p, *id, *pull)
   87 | 		}
   88 | 		if err == nil {
   89 | 			err = nativeci.RecordNativeCIPublication(*root, *id, result)
   90 | 		}
   91 | 	case "public-key":
   92 | 		var key []byte
   93 | 		key, err = store.PublicKey()
   94 | 		result = map[string]any{"public_key": key}
   95 | 	default:
   96 | 		return errors.New("nativeci.command_invalid")
   97 | 	}
   98 | 	if err != nil {
   99 | 		return err
  100 | 	}
  101 | 	return json.NewEncoder(os.Stdout).Encode(result)
  102 | }
````````

## SOURCE cmd/zeo/ci_native_bootstrap.go

Original bytes: 1911; SHA256 `3e07719600075ceea6951daa84c157a9661f237cd75a49195585e7a88672f56b`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"flag"
    7 | 	"github.com/zeroemployeeorg/zero-employee/internal/nativeci"
    8 | )
    9 | 
   10 | func nativeBootstrapCommand(args []string) error {
   11 | 	if len(args) == 0 {
   12 | 		return errors.New("usage: zeo ci-native bootstrap-proof <export|sign|run|observe>")
   13 | 	}
   14 | 	f := flag.NewFlagSet("bootstrap-proof "+args[0], flag.ContinueOnError)
   15 | 	file := f.String("file", "", "exact private bootstrap proof approval JSON")
   16 | 	out := f.String("out", "", "new private offline output file")
   17 | 	source := f.String("source", "", "exact proof bundle; never ordinary candidate CI")
   18 | 	key := f.String("private-key", "", "Operator offline signing key; sign only")
   19 | 	payload := f.String("payload-sha256", "", "independently reviewed payload digest")
   20 | 	public := f.String("key-sha256", "", "independently reviewed public-key digest")
   21 | 	if e := f.Parse(args[1:]); e != nil {
   22 | 		return e
   23 | 	}
   24 | 	if f.NArg() != 0 {
   25 | 		return errors.New("nativeci.bootstrap_options_invalid")
   26 | 	}
   27 | 	var p nativeci.BootstrapProof
   28 | 	if e := readSingleJSON(*file, &p); e != nil {
   29 | 		return e
   30 | 	}
   31 | 	var result any
   32 | 	var err error
   33 | 	switch args[0] {
   34 | 	case "export":
   35 | 		if *key != "" || *payload != "" || *public != "" || *source != "" {
   36 | 			return errors.New("nativeci.bootstrap_options_invalid")
   37 | 		}
   38 | 		result, err = nativeci.ExportBootstrapProof(p, *out)
   39 | 	case "sign":
   40 | 		if *source != "" {
   41 | 			return errors.New("nativeci.bootstrap_options_invalid")
   42 | 		}
   43 | 		result, err = nativeci.SignBootstrapProof(p, *key, *payload, *public, *out)
   44 | 	case "run", "observe":
   45 | 		if *out != "" || *key != "" || *payload != "" || *public != "" || (args[0] == "observe" && *source != "") {
   46 | 			return errors.New("nativeci.bootstrap_options_invalid")
   47 | 		}
   48 | 		result, err = nativeci.RunBootstrapProof(context.Background(), p, *source, args[0] == "observe")
   49 | 	default:
   50 | 		return errors.New("nativeci.bootstrap_command_invalid")
   51 | 	}
   52 | 	if err != nil {
   53 | 		return err
   54 | 	}
   55 | 	return writeBufferedJSON(result)
   56 | }
````````

## SOURCE cmd/zeo/ci_native_custody.go

Original bytes: 2749; SHA256 `e4d2207ee5c2bd27a5f4a4aedf6c703320d20193446e381e479b342b3ab226e5`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"flag"
    6 | 
    7 | 	"github.com/zeroemployeeorg/zero-employee/internal/nativeci"
    8 | )
    9 | 
   10 | func nativeCustodyCommand(args []string) error {
   11 | 	if len(args) == 0 {
   12 | 		return errors.New("usage: zeo ci-native custody <export|sign|verify|keygen>")
   13 | 	}
   14 | 	f := flag.NewFlagSet("ci-native custody", flag.ContinueOnError)
   15 | 	qualification := f.String("qualification", "", "reviewed qualification JSON")
   16 | 	planFile := f.String("plan-file", "", "exact reviewed native plan JSON")
   17 | 	privateKey := f.String("private-key", "", "private offline signing key")
   18 | 	publicKey := f.String("public-key", "", "private local copy of review public key")
   19 | 	payloadDigest := f.String("payload-sha256", "", "independently reviewed signing bytes digest")
   20 | 	keyDigest := f.String("key-sha256", "", "independently reviewed raw public key digest")
   21 | 	output := f.String("out", "", "new private output file")
   22 | 	reference := f.String("enrollment-reference", "", "operator initial-enrollment authorization reference")
   23 | 	if err := f.Parse(args[1:]); err != nil {
   24 | 		return err
   25 | 	}
   26 | 	if f.NArg() != 0 {
   27 | 		return errors.New("nativeci.custody_options_invalid")
   28 | 	}
   29 | 	if args[0] == "keygen" {
   30 | 		if *qualification != "" || *planFile != "" || *payloadDigest != "" || *keyDigest != "" || *output != "" {
   31 | 			return errors.New("nativeci.custody_options_invalid")
   32 | 		}
   33 | 		digest, err := nativeci.GenerateCustodyKey(*privateKey, *publicKey, *reference)
   34 | 		if err != nil {
   35 | 			return err
   36 | 		}
   37 | 		return writeBufferedJSON(map[string]string{"state": "UNENROLLED", "public_key_sha256": digest, "reference": *reference})
   38 | 	}
   39 | 	if *reference != "" {
   40 | 		return errors.New("nativeci.custody_options_invalid")
   41 | 	}
   42 | 	var q nativeci.CustodyQualification
   43 | 	var p nativeci.Plan
   44 | 	if err := readSingleJSON(*qualification, &q); err != nil {
   45 | 		return err
   46 | 	}
   47 | 	if err := readSingleJSON(*planFile, &p); err != nil {
   48 | 		return err
   49 | 	}
   50 | 	var digest string
   51 | 	var err error
   52 | 	switch args[0] {
   53 | 	case "export":
   54 | 		if *privateKey != "" || *publicKey != "" || *payloadDigest != "" || *keyDigest != "" {
   55 | 			return errors.New("nativeci.custody_options_invalid")
   56 | 		}
   57 | 		digest, err = nativeci.ExportCustodyPayload(q, p, *output)
   58 | 	case "sign":
   59 | 		if *publicKey != "" {
   60 | 			return errors.New("nativeci.custody_options_invalid")
   61 | 		}
   62 | 		digest, err = nativeci.SignCustody(q, p, *privateKey, *payloadDigest, *keyDigest, *output)
   63 | 	case "verify":
   64 | 		if *privateKey != "" || *payloadDigest != "" || *output != "" {
   65 | 			return errors.New("nativeci.custody_options_invalid")
   66 | 		}
   67 | 		err = nativeci.VerifyCustodyOffline(q, p, *publicKey, *keyDigest)
   68 | 	default:
   69 | 		return errors.New("nativeci.custody_command_invalid")
   70 | 	}
   71 | 	if err != nil {
   72 | 		return err
   73 | 	}
   74 | 	return writeBufferedJSON(map[string]string{"operation": args[0], "state": "OFFLINE_VERIFIED", "sha256": digest})
   75 | }
````````

## SOURCE cmd/zeo/ci_policy_gate.go

Original bytes: 9336; SHA256 `7eb47ba2fb631b3e2ce4a3a35fd05187991191fd51a501f5fdfbe1ee23fb7ce3`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"flag"
    7 | 	"os"
    8 | 	"time"
    9 | 
   10 | 	"github.com/zeroemployeeorg/zero-employee/internal/cipolicygate"
   11 | 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
   12 | 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
   13 | 	"github.com/zeroemployeeorg/zero-employee/internal/runtimecutover"
   14 | )
   15 | 
   16 | func ciPolicyGateCommand(args []string) error {
   17 | 	if len(args) == 0 {
   18 | 		return errors.New("usage: zeo ci policy-gate <resolve|verify|register-preparation|publish|publish-receipt|coordinate|render-workflow>")
   19 | 	}
   20 | 	flags := flag.NewFlagSet("ci policy-gate", flag.ContinueOnError)
   21 | 	source := flags.String("source", "", "exact candidate source SHA")
   22 | 	root := flags.String("runtime-root", "", "trusted live receipt inventory root")
   23 | 	deliveryID := flags.String("delivery-policy", "", "installed publisher policy ID")
   24 | 	fleetID := flags.String("fleet-policy", "", "installed fleet publisher policy ID")
   25 | 	file := flags.String("file", "", "signed approval or reviewed workflow deployment specification")
   26 | 	digest := flags.String("sha256", "", "exact signed approval artifact SHA256")
   27 | 	expectAdmission := flags.String("expect-admission-sha256", "", "assert the independently qualified caller-policy digest")
   28 | 	name := flags.String("context", "", "admitted inner receipt context")
   29 | 	repository := flags.String("repository", "", "exact repository assertion for signed hosted installation")
   30 | 	runID := flags.Int64("run-id", 0, "exact qualified current hosted producer run")
   31 | 	if err := flags.Parse(args[1:]); err != nil {
   32 | 		return err
   33 | 	}
   34 | 	if flags.NArg() != 0 || *deliveryID != "" && *fleetID != "" {
   35 | 		return errors.New("ci.policy_gate_options_invalid")
   36 | 	}
   37 | 	if args[0] == "render-workflow" {
   38 | 		var spec cipolicygate.WorkflowDeployment
   39 | 		if err := readSingleJSON(*file, &spec); err != nil {
   40 | 			return err
   41 | 		}
   42 | 		rendered, err := cipolicygate.RenderCoordinator(spec)
   43 | 		if err != nil {
   44 | 			return err
   45 | 		}
   46 | 		_, err = os.Stdout.Write(rendered)
   47 | 		return err
   48 | 	}
   49 | 	if args[0] == "render-reusable" {
   50 | 		var spec cipolicygate.ReusableDeployment
   51 | 		if err := readSingleJSON(*file, &spec); err != nil {
   52 | 			return err
   53 | 		}
   54 | 		raw, err := cipolicygate.RenderReusable(spec)
   55 | 		if err != nil {
   56 | 			return err
   57 | 		}
   58 | 		_, err = os.Stdout.Write(raw)
   59 | 		return err
   60 | 	}
   61 | 	if args[0] == "render-inner" {
   62 | 		var spec cipolicygate.InnerDeployment
   63 | 		if err := readSingleJSON(*file, &spec); err != nil {
   64 | 			return err
   65 | 		}
   66 | 		raw, err := cipolicygate.RenderInnerReusable(spec)
   67 | 		if err != nil {
   68 | 			return err
   69 | 		}
   70 | 		_, err = os.Stdout.Write(raw)
   71 | 		return err
   72 | 	}
   73 | 	if args[0] == "render-adoption" {
   74 | 		var spec cipolicygate.WorkflowAdoption
   75 | 		if err := readSingleJSON(*file, &spec); err != nil {
   76 | 			return err
   77 | 		}
   78 | 		patches, err := cipolicygate.RenderWorkflowAdoption(spec)
   79 | 		if err != nil {
   80 | 			return err
   81 | 		}
   82 | 		return writeBufferedJSON(patches)
   83 | 	}
   84 | 	if args[0] == "install-hosted" {
   85 | 		raw, err := runtimecutover.ReadRegular(*file)
   86 | 		if err != nil {
   87 | 			return err
   88 | 		}
   89 | 		pin, err := cipolicygate.InstallHostedAdmission(raw, *repository, os.Getenv("ZEO_POLICY_READER_TOKEN"), os.Getenv("ZEO_POLICY_PROOF_TOKEN"))
   90 | 		if err != nil {
   91 | 			return err
   92 | 		}
   93 | 		return writeBufferedJSON(map[string]any{"state": "INSTALLED", "caller_policy": pin})
   94 | 	}
   95 | 	if args[0] == "install-hosted-anchor" {
   96 | 		return cipolicygate.InstallHostedAnchor(os.Getenv("ZEO_POLICY_ANCHOR"))
   97 | 	}
   98 | 	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Minute)
   99 | 	defer cancel()
  100 | 	installed, err := cipolicygate.LoadInstalled(nil)
  101 | 	if err != nil {
  102 | 		return err
  103 | 	}
  104 | 	if *expectAdmission != "" && *expectAdmission != installed.Pin.SHA256 {
  105 | 		return errors.New("ci.policy_gate_qualified_admission_mismatch")
  106 | 	}
  107 | 	if args[0] == "restore-state" {
  108 | 		report, err := installed.RestoreArtifactState(ctx)
  109 | 		if err != nil {
  110 | 			return err
  111 | 		}
  112 | 		return writeBufferedJSON(report)
  113 | 	}
  114 | 	if args[0] == "reserve-hosted" {
  115 | 		ticket, err := installed.ReserveHostedProofs(ctx, *runID)
  116 | 		if err != nil {
  117 | 			return err
  118 | 		}
  119 | 		return writeBufferedJSON(ticket)
  120 | 	}
  121 | 	if args[0] == "submit-hosted" {
  122 | 		results, err := installed.SubmitHostedProofs(ctx, *runID)
  123 | 		if outErr := writeBufferedJSON(map[string]any{"proofs": results}); outErr != nil {
  124 | 			return outErr
  125 | 		}
  126 | 		return err
  127 | 	}
  128 | 	if args[0] == "seed-state" {
  129 | 		if err := installed.SeedArtifactState(ctx); err != nil {
  130 | 			return err
  131 | 		}
  132 | 		return writeBufferedJSON(map[string]string{"state": "EMPTY_GENESIS_SEEDED"})
  133 | 	}
  134 | 	if args[0] == "export-state" {
  135 | 		raw, err := installed.ExportSnapshot()
  136 | 		if err != nil {
  137 | 			return err
  138 | 		}
  139 | 		_, err = os.Stdout.Write(raw)
  140 | 		return err
  141 | 	}
  142 | 	if args[0] == "stage-preparation" {
  143 | 		status, err := installed.StagePendingProof(ctx, *source)
  144 | 		if err != nil {
  145 | 			return err
  146 | 		}
  147 | 		return writeBufferedJSON(status)
  148 | 	}
  149 | 	if args[0] == "stage-pending" {
  150 | 		sources, err := installed.PendingSources()
  151 | 		if err != nil {
  152 | 			return err
  153 | 		}
  154 | 		results := []runtimecutover.CIPolicyProofStatus{}
  155 | 		var failures error
  156 | 		for _, source := range sources {
  157 | 			s, e := installed.StagePendingProof(ctx, source)
  158 | 			results = append(results, s)
  159 | 			if e != nil {
  160 | 				failures = errors.Join(failures, e)
  161 | 			} else if s.State != "STAGED" {
  162 | 				failures = errors.Join(failures, errors.New("ci.policy_gate_proof_not_staged"))
  163 | 			}
  164 | 		}
  165 | 		if err := writeBufferedJSON(map[string]any{"proofs": results}); err != nil {
  166 | 			return err
  167 | 		}
  168 | 		return failures
  169 | 	}
  170 | 	var inventory cipolicygate.ReceiptInventory
  171 | 	if *root != "" && *root != installed.Admission.Config.LiveReceiptRoot {
  172 | 		return errors.New("ci.policy_gate_live_root_unadmitted")
  173 | 	}
  174 | 	if installed.Admission.Config.LiveReceiptRoot != "" {
  175 | 		inventory = cipolicygate.LiveInventory{Store: localci.Store{Root: installed.Admission.Config.LiveReceiptRoot}, Config: installed.Admission.Config}
  176 | 		installed, err = cipolicygate.LoadInstalled(inventory)
  177 | 		if err != nil {
  178 | 			return err
  179 | 		}
  180 | 	}
  181 | 	if args[0] == "register-preparation" {
  182 | 		record, err := installed.RegisterPending(ctx, runtimecutover.PinnedFile{Path: *file, SHA256: *digest})
  183 | 		if err != nil {
  184 | 			return err
  185 | 		}
  186 | 		return writeBufferedJSON(map[string]any{"state": "REGISTERED", "source_oid": record.SourceOID, "approval_sha256": record.ApprovalSHA256})
  187 | 	}
  188 | 	if args[0] == "resolve" {
  189 | 		approval, err := installed.PendingApproval(ctx, *source)
  190 | 		if err != nil {
  191 | 			return err
  192 | 		}
  193 | 		if approval != nil {
  194 | 			checks, err := installed.Gate.Policy.PreparationRequirements(ctx, approval.Plan, *approval)
  195 | 			if err != nil {
  196 | 				return err
  197 | 			}
  198 | 			return writeBufferedJSON(map[string]any{"phase": "prepared", "policy": approval.Plan.Policy, "checks": checks})
  199 | 		}
  200 | 		p, err := installed.Gate.Resolve(ctx, *source)
  201 | 		if err != nil {
  202 | 			return err
  203 | 		}
  204 | 		return writeBufferedJSON(map[string]any{"phase": "accepted", "policy": p, "checks": p.Body.Checks})
  205 | 	}
  206 | 	if args[0] == "verify" {
  207 | 		approval, err := installed.PendingApproval(ctx, *source)
  208 | 		if err != nil {
  209 | 			return err
  210 | 		}
  211 | 		var b cipolicygate.Binding
  212 | 		if approval == nil {
  213 | 			b, err = installed.Gate.VerifyAccepted(ctx, *source)
  214 | 		} else {
  215 | 			b, err = installed.Gate.VerifyPrepared(ctx, *source, approval.Plan, *approval)
  216 | 		}
  217 | 		if err != nil {
  218 | 			return err
  219 | 		}
  220 | 		return writeBufferedJSON(b)
  221 | 	}
  222 | 	if args[0] != "publish" && args[0] != "publish-receipt" && args[0] != "coordinate" {
  223 | 		return errors.New("ci.policy_gate_command_invalid")
  224 | 	}
  225 | 	publisher := delivery.GitHubAppClient{BaseURL: "https://api.github.com", Token: os.Getenv("ZEO_CI_POLICY_PUBLISHER_TOKEN"), AppID: int64(installed.Admission.Config.PublisherID), Repository: installed.Admission.Config.Trust.Repository}
  226 | 	if args[0] == "publish-receipt" {
  227 | 		publisher.AppID = 4796237
  228 | 	}
  229 | 	if *deliveryID != "" {
  230 | 		p, e := (delivery.DeliveryAuthorityStore{Root: *root}).Policy(*deliveryID)
  231 | 		if e != nil {
  232 | 			return e
  233 | 		}
  234 | 		if p.CIPolicyAdmission == nil || *p.CIPolicyAdmission != installed.Pin {
  235 | 			return errors.New("ci.policy_gate_publisher_not_enrolled")
  236 | 		}
  237 | 		publisher, err = delivery.OpenPolicyClient(ctx, p)
  238 | 	} else if *fleetID != "" {
  239 | 		p, e := (delivery.FleetCIStore{Root: *root}).Policy(*fleetID)
  240 | 		if e != nil {
  241 | 			return e
  242 | 		}
  243 | 		if p.CIPolicyAdmission == nil || *p.CIPolicyAdmission != installed.Pin {
  244 | 			return errors.New("ci.policy_gate_publisher_not_enrolled")
  245 | 		}
  246 | 		publisher, err = delivery.OpenFleetPublishClient(ctx, p)
  247 | 	}
  248 | 	if err != nil {
  249 | 		return err
  250 | 	}
  251 | 	defer func() { publisher.Token = "" }()
  252 | 	if publisher.Token == "" {
  253 | 		return errors.New("ci.policy_gate_publisher_credential_unavailable")
  254 | 	}
  255 | 	if args[0] == "publish-receipt" {
  256 | 		result, err := delivery.PublishPolicyReceipt(ctx, publisher, installed.Admission, inventory, *source, *name, nil)
  257 | 		if err != nil {
  258 | 			return err
  259 | 		}
  260 | 		return writeBufferedJSON(result)
  261 | 	}
  262 | 	sources := []string{*source}
  263 | 	if args[0] == "coordinate" {
  264 | 		if *source != "" {
  265 | 			return errors.New("ci.policy_gate_coordinate_discovers_sources")
  266 | 		}
  267 | 		sources, err = installed.Sources(ctx)
  268 | 		if err != nil {
  269 | 			return err
  270 | 		}
  271 | 	}
  272 | 	results := []map[string]any{}
  273 | 	var failures error
  274 | 	for _, head := range sources {
  275 | 		result, e := delivery.PublishPolicyGate(ctx, publisher, installed.Admission, inventory, head, nil)
  276 | 		if e != nil {
  277 | 			failures = errors.Join(failures, e)
  278 | 			results = append(results, map[string]any{"source_oid": head, "state": "REFUSED", "diagnostic": e.Error()})
  279 | 		} else {
  280 | 			results = append(results, result)
  281 | 		}
  282 | 	}
  283 | 	if err := writeBufferedJSON(map[string]any{"results": results}); err != nil {
  284 | 		return err
  285 | 	}
  286 | 	return failures
  287 | }
````````

## SOURCE cmd/zeo/ci_policy_gate_test.go

Original bytes: 381; SHA256 `b486fc19ebfbd6ec23283d8139395184784916a6752cc268809a403a568f18b4`.

````````text
    1 | package main
    2 | 
    3 | import "testing"
    4 | 
    5 | func TestCIPolicyCallerCannotSelectTrustKeyOrExecutable(t *testing.T) {
    6 | 	for _, flag := range []string{"--trust-file", "--operator-key", "--verifier", "--github-binary", "--admission"} {
    7 | 		if err := ciPolicyGateCommand([]string{"resolve", flag, "/candidate/substitution"}); err == nil {
    8 | 			t.Fatalf("authority override accepted: %s", flag)
    9 | 		}
   10 | 	}
   11 | }
````````

## SOURCE cmd/zeo/ci_server.go

Original bytes: 2423; SHA256 `a73c186cace873b557718acff6b800c7d1353c1f4d7ef4b59e9998a7aeb10725`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"flag"
    7 | 	"os"
    8 | 	"os/signal"
    9 | 	"syscall"
   10 | 	"time"
   11 | 
   12 | 	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
   13 | )
   14 | 
   15 | func serverCICommand(args []string) error {
   16 | 	if len(args) == 0 {
   17 | 		return errors.New("usage: zeo ci server <install|tick|serve> --runtime-root ROOT --policy ID")
   18 | 	}
   19 | 	flags := flag.NewFlagSet("ci server", flag.ContinueOnError)
   20 | 	root := flags.String("runtime-root", "", "private CI runtime root")
   21 | 	id := flags.String("policy", "", "installed lifecycle policy ID")
   22 | 	file := flags.String("file", "", "private lifecycle policy JSON")
   23 | 	interval := flags.Int("interval", 15, "seconds between lifecycle reconciliations")
   24 | 	pull := flags.Int("pull", -1, "current PR number; zero requests current main")
   25 | 	generation := flags.String("generation", "", "explicit manual attempt name")
   26 | 	if err := flags.Parse(args[1:]); err != nil {
   27 | 		return err
   28 | 	}
   29 | 	if flags.NArg() != 0 || *root == "" || *interval < 5 || *interval > 300 {
   30 | 		return errors.New("ci.server_options_invalid")
   31 | 	}
   32 | 	if args[0] == "install" {
   33 | 		var p delivery.ServerLifecyclePolicy
   34 | 		if err := readSingleJSON(*file, &p); err != nil {
   35 | 			return err
   36 | 		}
   37 | 		if err := delivery.InstallServerLifecycle(*root, p); err != nil {
   38 | 			return err
   39 | 		}
   40 | 		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED"})
   41 | 	}
   42 | 	if args[0] == "retry" {
   43 | 		return delivery.RetryServerLifecycle(*root, *id)
   44 | 	}
   45 | 	if args[0] == "request" {
   46 | 		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
   47 | 		defer cancel()
   48 | 		result, err := delivery.RequestServerQualification(ctx, *root, *id, *pull, *generation)
   49 | 		if err != nil {
   50 | 			return err
   51 | 		}
   52 | 		return writeBufferedJSON(result)
   53 | 	}
   54 | 	if args[0] != "tick" && args[0] != "serve" {
   55 | 		return errors.New("ci.server_command_invalid")
   56 | 	}
   57 | 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
   58 | 	defer cancel()
   59 | 	for {
   60 | 		report, err := delivery.TickServerLifecycle(ctx, *root, *id)
   61 | 		if ctx.Err() != nil {
   62 | 			return nil
   63 | 		}
   64 | 		if err != nil {
   65 | 			if args[0] == "serve" {
   66 | 				return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "policy_id": *id})
   67 | 			}
   68 | 			return err
   69 | 		}
   70 | 		if err := writeBufferedJSON(report); err != nil {
   71 | 			return err
   72 | 		}
   73 | 		if args[0] == "tick" {
   74 | 			return nil
   75 | 		}
   76 | 		select {
   77 | 		case <-ctx.Done():
   78 | 			return nil
   79 | 		case <-time.After(time.Duration(*interval) * time.Second):
   80 | 		}
   81 | 	}
   82 | }
````````

## SOURCE cmd/zeo/ci_worker.go

Original bytes: 2265; SHA256 `f6e81afd888affc865446b57c981218e8ab350c8b7f3d6e21acf93bcd9b3e057`.

````````text
    1 | package main
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"flag"
    7 | 	"os"
    8 | 	"os/signal"
    9 | 	"syscall"
   10 | 
   11 | 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
   12 | )
   13 | 
   14 | func workerCICommand(args []string) error {
   15 | 	if len(args) == 0 {
   16 | 		return errors.New("usage: zeo ci worker <install|serve|reconcile|transition> --runtime-root ROOT --plan ID")
   17 | 	}
   18 | 	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
   19 | 	root := f.String("runtime-root", "", "private host runtime root")
   20 | 	id := f.String("plan", "", "installed worker policy ID")
   21 | 	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
   22 | 	file := f.String("file", "", "private worker policy for installation")
   23 | 	migrateLabels := f.Bool("migrate-labels", false, "transition: atomically migrate the pinned guest labels and authenticate while paused")
   24 | 	restingExit := f.Bool("resting-exit", false, "serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite")
   25 | 	if err := f.Parse(args[1:]); err != nil {
   26 | 		return err
   27 | 	}
   28 | 	if f.NArg() != 0 || *root == "" {
   29 | 		return errors.New("ci.worker_options_invalid")
   30 | 	}
   31 | 	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
   32 | 		return errors.New("ci.worker_options_invalid")
   33 | 	}
   34 | 	if (*next != "") != (args[0] == "transition") {
   35 | 		return errors.New("ci.worker_options_invalid")
   36 | 	}
   37 | 	s := localci.Store{Root: *root}
   38 | 	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
   39 | 	defer cancel()
   40 | 	switch args[0] {
   41 | 	case "install":
   42 | 		var p localci.WorkerPolicy
   43 | 		if err := readSingleJSON(*file, &p); err != nil {
   44 | 			return err
   45 | 		}
   46 | 		if err := s.InstallWorker(p); err != nil {
   47 | 			return err
   48 | 		}
   49 | 		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED", "policy_digest": localci.Digest(p)})
   50 | 	case "serve":
   51 | 		err := s.ServeWorker(ctx, *id)
   52 | 		if err != nil && *restingExit {
   53 | 			return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "plan_id": *id})
   54 | 		}
   55 | 		return err
   56 | 	case "reconcile":
   57 | 		return s.ReconcileWorker(ctx, *id)
   58 | 	case "transition":
   59 | 		if *migrateLabels {
   60 | 			return s.TransitionWorkerLabels(ctx, *id, *next)
   61 | 		}
   62 | 		return s.TransitionWorker(ctx, *id, *next)
   63 | 	default:
   64 | 		return errors.New("ci.worker_command_invalid")
   65 | 	}
   66 | }
````````

## SOURCE docs/acceptance/worker-v2-20260919/review.md

Original bytes: 3528; SHA256 `94a0712fc554fad9f25bea67ac810ad74dd37e782d37526371879de903797a04`.

````````text
    1 | # Worker v2 review after PR134
    2 | 
    3 | Base: b696be62a61561ee78a5d6e13ffbc6478fc7a31d, the merged PR134.
    4 | Authority: issue717 comment5743571507, R-7. Reuse cf1bdfd6,
    5 | 56fc04ea, 2dabe07c and df83defb; bounded repositories org3 and runtime2.
    6 | No worker installation or transition is authorized by this document.
    7 | 
    8 | ## Ownership before effects
    9 | 
   10 | The imported Transition called Fence before checking ownership. The actual
   11 | host Fence pauses provider scheduling and stops the guest service, so refusing
   12 | later did not preserve a foreign worker. Transition now checks ownership,
   13 | reserves the venue, rechecks ownership under that reservation, and only then
   14 | fences. Regression cases reject missing, uncertain and unreadable ownership,
   15 | and ownership loss during reservation, without calling Fence or ReplaceProfile.
   16 | 
   17 | Focused validation on this worktree:
   18 | 
   19 |     GOMAXPROCS=2 go test -p 2 ./internal/localci -run 'Test(Transition|HostTransition|HostReplaceProfile|WorkerPolicyV[12])' -count=1 -v
   20 | 
   21 | Exit0, PASS, package0.747s. These are local fixture tests, including subprocess
   22 | crash recovery, not isolated full-gate qualification or a live worker exercise.
   23 | The crash helper skips its ordinary invocation and runs under the crash test.
   24 | Full make verify and independent review remain outstanding for the final head.
   25 | 
   26 | ## SPLIT RECOMMENDED: guest environment migration
   27 | 
   28 | The imported host ReplaceProfile installs an immutable policy and rewrites the
   29 | owner record; it does not change agent.env or the service inputs. Fence stops
   30 | the agent. Transition then calls Check, which requires both new provider labels
   31 | and an active service with matching executable/environment/service pins. No
   32 | Prepare or registration step occurs between replacement and Check. Therefore
   33 | this path cannot establish the claimed completed v1-to-v2 transition from the
   34 | observed stopped/org-only worker.
   35 | 
   36 | Host replacement tests exercise the record swap directly; their success does
   37 | not validate live environment replacement or registration. Do not prescribe
   38 | install followed by serve as a complete migration, edit labels manually, or
   39 | weaken Check to make the incomplete path pass.
   40 | 
   41 | Proposed separate implementation slice within this review:
   42 | 
   43 | 1. Specify immutable incoming non-secret label/environment inputs and exact
   44 |    expected hashes, preserving credential custody and the bounded repo set.
   45 | 2. While exact ownership and venue reservation are held, fence and prove
   46 |    set-wide quiescence before any guest change.
   47 | 3. Implement bounded atomic guest input replacement with retained old/new
   48 |    identities and a durable recovery phase. Never expose secret environment
   49 |    content to the caller or adopt a mismatching file after interruption.
   50 | 4. Start and authenticate the new registration with scheduling still paused;
   51 |    validate actual executable, environment, labels and all admission bounds.
   52 | 5. Define recovery at each boundary including interrupted file replacement,
   53 |    owner-record change, registration and final acknowledgement. Unknown results
   54 |    retain custody; no automatic replay or scheduling enablement.
   55 | 6. Add tests of the actual host sequence and failure boundaries, then isolated
   56 |    full gate and independent review before an Operator transition procedure.
   57 | 
   58 | This is an explicit remaining design/implementation split, not shipped behavior.
   59 | The existing transition command is not ready for live use. No activation command
   60 | is included. The bootstrap App publisher remains temporary and must be revoked
   61 | when the standing controller is live; R-8 does not qualify this new source head.
````````

## SOURCE docs/acceptance/worker-v2-migration-20260920/review.md

Original bytes: 4438; SHA256 `f99a8f1f92cc28ad208920640f472447249e0e78eaeeb477a6b7fc486664df44`.

````````text
    1 | # Worker v2 migration, fourth R-8 work item
    2 | 
    3 | Base: merged PR135, 71f15edf5d4bff7bf37e71aac8bba7a7efa303d2.
    4 | Authority: org issue717 comment5745752401 (2026-09-19), W-1/W-2/W-3
    5 | and four-work-item ruling. W-1 is first commit f60685ea.
    6 | 
    7 | This supersedes the implementation gap in the slice1 review, not its activation
    8 | hold. Qualification and independent review are pending. No live migration,
    9 | installation, source publication, controller activation or revocation is authorized
   10 | by this document. An exact-source isolated receipt is still required.
   11 | 
   12 | ## Behavior and custody
   13 | 
   14 | An ordinary transition rejects differing labels or guest pins with
   15 | `ci.worker_transition_migration_required` before Fence. The explicit
   16 | `--migrate-labels` path permits only admission membership, policy identity and
   17 | one exact labels line with its complete environment digest to change. It rejects
   18 | changes to credential references, binary/unit/firewall pins, transport or resource
   19 | limits. Both immutable policies must already exist.
   20 | 
   21 | Under the venue reservation and certain existing ownership: verify old inputs,
   22 | fence, inventory the union of old/new repositories and prove no active guest
   23 | container, record TRANSITIONING, persist an immutable old/new-policy intent,
   24 | replace the guest environment atomically, and rewrite the same owner record.
   25 | GNU/Linux shell/coreutils and awk perform the guest replacement; no retired
   26 | interpreter dependency is introduced. No environment content leaves the guest.
   27 | Exact source/target whole-file hashes reject unplanned bytes and normalization.
   28 | Guest temp files retain private permissions; an abrupt kill can leave a private
   29 | temp file in the same guest directory. They are not adopted or deleted by recovery.
   30 | 
   31 | Registration starts only while provider scheduling is paused. The intermediate
   32 | check permits stale provider labels only until a fresh authenticated heartbeat;
   33 | all other identity, repository, resource, executable, environment, service and
   34 | firewall checks remain. The final ordinary Check requires exact incoming labels
   35 | and pause. An independent cleanup context fences and stops the worker before
   36 | recording completion. The claim remains incoming; no Enable occurs.
   37 | 
   38 | The successful outgoing chain receives SUPERSEDED with a SUPERSEDED-BY link.
   39 | `repo=*` plus `!pool` remains a pool scheduling boundary: another repository on
   40 | the same operator-managed server can consume executor time if it names that pool.
   41 | Repository admission and attestation remain separately bounded.
   42 | 
   43 | ## Recovery and limits
   44 | 
   45 | A lost reply after guest replacement keeps old ownership and immutable intent.
   46 | Explicit rerun of the same transition recognizes only the exact incoming bytes
   47 | with matching intent. After an owner swap, Store reconstructs the incoming
   48 | backend while retaining the original policy for recovery and union inventory.
   49 | Unknown input bytes, missing/mismatched intent, foreign ownership, active work,
   50 | registration failure or lost pause refuse. Failures retain custody. There is
   51 | no automatic rollback or retry; reconcile the recorded phase first.
   52 | 
   53 | The one-shot command leaves the guest stopped. Later reconcile/serve is a
   54 | separate operator act under the merged, qualified binary and reviewed policies.
   55 | Physical SSH/provider/VM behavior and real credential custody still require
   56 | operator acceptance; fixture results cannot establish those live properties.
   57 | 
   58 | ## Validation status
   59 | 
   60 | Source formatting and whitespace checks are available on the host. The final
   61 | shell implementation and all new behavioral tests require the isolated Linux
   62 | full gate. Status: NOT YET EXECUTED / UNKNOWN.
   63 | 
   64 | During development, fixture tests for an earlier discarded interpreter-based
   65 | implementation were executed on the host. That did not follow CONTRIBUTING.md's
   66 | isolated-candidate rule and is not qualification evidence. The interpreter path
   67 | was removed; no further candidate execution is planned on the host.
   68 | 
   69 | Tests exercise actual guest rename with child process death before/after rename,
   70 | whole-file pin and link/permission refusal, and host methods through a pinned
   71 | fixture SSH executable and TLS provider. Only physical transport and live storage
   72 | reservation are adapted. Cases cover lost guest reply, owner-swap recovery,
   73 | wrong intent, foreign owner, active incoming repository, stale labels and transport
   74 | failure; generic tests cover cancellation and cleanup refusal. The Linux-specific
   75 | cases explicitly skip other operating systems and must run in the Linux gate.
````````

## SOURCE go.mod

Original bytes: 726; SHA256 `8e492b97264d4c553dc8e95184bd0caf2c81d1bb90c70927389843202e08ff98`.

````````text
    1 | module github.com/zeroemployeeorg/zero-employee
    2 | 
    3 | go 1.27
    4 | 
    5 | toolchain go1.27.0
    6 | 
    7 | require (
    8 | 	github.com/santhosh-tekuri/jsonschema/v6 v6.0.3
    9 | 	golang.org/x/sys v0.47.0
   10 | 	modernc.org/sqlite v1.57.0
   11 | )
   12 | 
   13 | require (
   14 | 	github.com/dustin/go-humanize v1.0.1 // indirect
   15 | 	github.com/google/uuid v1.6.0 // indirect
   16 | 	github.com/mattn/go-isatty v0.0.24 // indirect
   17 | 	github.com/ncruces/go-strftime v1.0.0 // indirect
   18 | 	github.com/pelletier/go-toml/v2 v2.2.3 // indirect
   19 | 	github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec // indirect
   20 | 	golang.org/x/text v0.14.0 // indirect
   21 | 	gopkg.in/yaml.v3 v3.0.1 // indirect
   22 | 	modernc.org/libc v1.74.4 // indirect
   23 | 	modernc.org/mathutil v1.7.1 // indirect
   24 | 	modernc.org/memory v1.11.0 // indirect
   25 | )
````````

## SOURCE go.sum

Original bytes: 5102; SHA256 `dc28342a2cc3799617c5ec722c6b083132225cafcca5c112bd0dc9db47f65ad9`.

````````text
    1 | github.com/dlclark/regexp2 v1.11.0 h1:G/nrcoOa7ZXlpoa/91N3X7mM3r8eIlMBBJZvsz/mxKI=
    2 | github.com/dlclark/regexp2 v1.11.0/go.mod h1:DHkYz0B9wPfa6wondMfaivmHpzrQ3v9q8cnmRbL6yW8=
    3 | github.com/dustin/go-humanize v1.0.1 h1:GzkhY7T5VNhEkwH0PVJgjz+fX1rhBrR7pRT3mDkpeCY=
    4 | github.com/dustin/go-humanize v1.0.1/go.mod h1:Mu1zIs6XwVuF/gI1OepvI0qD18qycQx+mFykh5fBlto=
    5 | github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3 h1:LMLX+LgTNWpfvCBdFebv6EsYotImrt/Ppc5cXIriCSo=
    6 | github.com/google/pprof v0.0.0-20260802141513-ef3492d7dac3/go.mod h1:jl5iWTm0/hd5PjEYEOuwAJ57L/CibdZfrqZ5XA5GrCk=
    7 | github.com/google/uuid v1.6.0 h1:NIvaJDMOsjHA8n1jAhLSgzrAzy1Hgr+hNrb57e+94F0=
    8 | github.com/google/uuid v1.6.0/go.mod h1:TIyPZe4MgqvfeYDBFedMoGGpEw/LqOeaOT+nhxU+yHo=
    9 | github.com/hashicorp/golang-lru/v2 v2.0.7 h1:a+bsQ5rvGLjzHuww6tVxozPZFVghXaHOwFs4luLUK2k=
   10 | github.com/hashicorp/golang-lru/v2 v2.0.7/go.mod h1:QeFd9opnmA6QUJc5vARoKUSoFhyfM2/ZepoAG6RGpeM=
   11 | github.com/mattn/go-isatty v0.0.24 h1:tGZZoVgT/KiqK1c8ocVLeDS8BSWMRd47J3Lbz7vsReI=
   12 | github.com/mattn/go-isatty v0.0.24/go.mod h1:nMCL3Zebbrt45jsMDgnfIwz6ydEQApk5oEI3HqDio6A=
   13 | github.com/ncruces/go-strftime v1.0.0 h1:HMFp8mLCTPp341M/ZnA4qaf7ZlsbTc+miZjCLOFAw7w=
   14 | github.com/ncruces/go-strftime v1.0.0/go.mod h1:Fwc5htZGVVkseilnfgOVb9mKy6w1naJmn9CehxcKcls=
   15 | github.com/pelletier/go-toml/v2 v2.2.3 h1:YmeHyLY8mFWbdkNWwpr+qIL2bEqT0o95WSdkNHvL12M=
   16 | github.com/pelletier/go-toml/v2 v2.2.3/go.mod h1:MfCQTFTvCcUyyvvwm1+G6H/jORL20Xlb6rzQu9GuUkc=
   17 | github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec h1:W09IVJc94icq4NjY3clb7Lk8O1qJ8BdBEF8z0ibU0rE=
   18 | github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec/go.mod h1:qqbHyh8v60DhA7CoWK5oRCqLrMHRGoxYCSS9EjAz6Eo=
   19 | github.com/santhosh-tekuri/jsonschema/v6 v6.0.3 h1:1EYB5IzjZawrrnELUi78f9fPu57HuXjmddZPjrls/28=
   20 | github.com/santhosh-tekuri/jsonschema/v6 v6.0.3/go.mod h1:JXeL+ps8p7/KNMjDQk3TCwPpBy0wYklyWTfbkIzdIFU=
   21 | golang.org/x/mod v0.37.0 h1:vF1DjpVEshcIqoEaauuHebaLk1O1forxjxBaVn884JQ=
   22 | golang.org/x/mod v0.37.0/go.mod h1:m8S8VeM9r4dzDwjrKO0a1sZP3YjeMamRRlD+fmR2Q/0=
   23 | golang.org/x/sync v0.21.0 h1:HLII4xRRTtCRkxYp4HNFF0Js/Og6q2i++KXbg0gHCwM=
   24 | golang.org/x/sync v0.21.0/go.mod h1:9xrNwdLfx4jkKbNva9FpL6vEN7evnE43NNNJQ2LF3+0=
   25 | golang.org/x/sys v0.47.0 h1:o7XGOvZQCADBQQ4Y7VNq2dRWQR7JmOUW8Kxx4ZsNgWs=
   26 | golang.org/x/sys v0.47.0/go.mod h1:4GL1E5IUh+htKOUEOaiffhrAeqysfVGipDYzABqnCmw=
   27 | golang.org/x/text v0.14.0 h1:ScX5w1eTa3QqT8oi6+ziP7dTV1S2+ALU0bI+0zXKWiQ=
   28 | golang.org/x/text v0.14.0/go.mod h1:18ZOQIKpY8NJVqYksKHtTdi31H5itFRjB5/qKTNYzSU=
   29 | golang.org/x/tools v0.47.0 h1:7Kn5x/d1svx/PzryTsqeoZN4TZwqeH5pGWjefhLi/1Q=
   30 | golang.org/x/tools v0.47.0/go.mod h1:dFHnyTvFWY212G+h7ZY4Vsp/K3U4/7W9TyVaAul8uCA=
   31 | gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405/go.mod h1:Co6ibVJAznAaIkqp8huTwlJQCZ016jof/cbN4VW5Yz0=
   32 | gopkg.in/yaml.v3 v3.0.1 h1:fxVm/GzAzEWqLHuvctI91KS9hhNmmWOoWu0XTYJS7CA=
   33 | gopkg.in/yaml.v3 v3.0.1/go.mod h1:K4uyk7z7BCEPqu6E+C64Yfv1cQ7kz7rIZviUmN+EgEM=
   34 | modernc.org/cc/v4 v4.29.1 h1:MKgdCV3WykTSPqpVrnxdEDS0HEd2FHpKZDzxzU5LyeI=
   35 | modernc.org/cc/v4 v4.29.1/go.mod h1:OnovgIhbbMXMu1aISnJ0wvVD1KnW+cAUJkIrAWh+kVI=
   36 | modernc.org/ccgo/v4 v4.34.6 h1:sBgfIwyN0TQ9C5hwIeuqyeAKyMWnbvj2fvpF4L11uzU=
   37 | modernc.org/ccgo/v4 v4.34.6/go.mod h1:SZ8YcN9NG7XVsQYdm6jYBvi8PQP1qi+kqB6OhjqI3Fk=
   38 | modernc.org/fileutil v1.4.0 h1:j6ZzNTftVS054gi281TyLjHPp6CPHr2KCxEXjEbD6SM=
   39 | modernc.org/fileutil v1.4.0/go.mod h1:EqdKFDxiByqxLk8ozOxObDSfcVOv/54xDs/DUHdvCUU=
   40 | modernc.org/gc/v2 v2.6.5 h1:nyqdV8q46KvTpZlsw66kWqwXRHdjIlJOhG6kxiV/9xI=
   41 | modernc.org/gc/v2 v2.6.5/go.mod h1:YgIahr1ypgfe7chRuJi2gD7DBQiKSLMPgBQe9oIiito=
   42 | modernc.org/gc/v3 v3.1.4 h1:2g65LGVSmFQrXeITAw97x7hCRvZFcyE1uDP+7Vng7JI=
   43 | modernc.org/gc/v3 v3.1.4/go.mod h1:HFK/6AGESC7Ex+EZJhJ2Gni6cTaYpSMmU/cT9RmlfYY=
   44 | modernc.org/goabi0 v0.2.0 h1:HvEowk7LxcPd0eq6mVOAEMai46V+i7Jrj13t4AzuNks=
   45 | modernc.org/goabi0 v0.2.0/go.mod h1:CEFRnnJhKvWT1c1JTI3Avm+tgOWbkOu5oPA8eH8LnMI=
   46 | modernc.org/libc v1.74.4 h1:fX1Omw4o2/1C2iRkkIsrQTasJQldLhRmuPreXLoWs9k=
   47 | modernc.org/libc v1.74.4/go.mod h1:eeQAS9W3sZeKYMFubydxJpII9ybHWshk+7or7bLG9co=
   48 | modernc.org/mathutil v1.7.1 h1:GCZVGXdaN8gTqB1Mf/usp1Y/hSqgI2vAGGP4jZMCxOU=
   49 | modernc.org/mathutil v1.7.1/go.mod h1:4p5IwJITfppl0G4sUEDtCr4DthTaT47/N3aT6MhfgJg=
   50 | modernc.org/memory v1.11.0 h1:o4QC8aMQzmcwCK3t3Ux/ZHmwFPzE6hf2Y5LbkRs+hbI=
   51 | modernc.org/memory v1.11.0/go.mod h1:/JP4VbVC+K5sU2wZi9bHoq2MAkCnrt2r98UGeSK7Mjw=
   52 | modernc.org/opt v0.2.0 h1:tGyef5ApycA7FSEOMraay9SaTk5zmbx7Tu+cJs4QKZg=
   53 | modernc.org/opt v0.2.0/go.mod h1:03fq9lsNfvkYSfxrfUhZCWPk1lm4cq4N+Bh//bEtgns=
   54 | modernc.org/sortutil v1.2.1 h1:+xyoGf15mM3NMlPDnFqrteY07klSFxLElE2PVuWIJ7w=
   55 | modernc.org/sortutil v1.2.1/go.mod h1:7ZI3a3REbai7gzCLcotuw9AC4VZVpYMjDzETGsSMqJE=
   56 | modernc.org/sqlite v1.57.0 h1:qNQP6xnx5M0ISNtlnxoOX0+cD5bJ0/gr9aMmndFczzg=
   57 | modernc.org/sqlite v1.57.0/go.mod h1:yCJ2cmAaIkHQ25oXWrF8H4O1lIfPYPR26yCEDj2P3pQ=
   58 | modernc.org/strutil v1.2.1 h1:UneZBkQA+DX2Rp35KcM69cSsNES9ly8mQWD71HKlOA0=
   59 | modernc.org/strutil v1.2.1/go.mod h1:EHkiggD70koQxjVdSBM3JKM7k6L0FbGE5eymy9i3B9A=
   60 | modernc.org/token v1.1.0 h1:Xl7Ap9dKaEs5kLoOQeQmPWevfnk/DM5qcLcYlA8ys6Y=
   61 | modernc.org/token v1.1.0/go.mod h1:UGzOrNV1mAFSEB63lOFHIpNRUVMvYTc6yu1SMY/XTDM=
````````

## SOURCE internal/localci/blob.go

Original bytes: 2107; SHA256 `cc222fa484695e9994e83f7daf0494587b99db58d6bcf64c481b05c3349aa3db`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"errors"
    6 | 	"io"
    7 | 	"os"
    8 | 	"path/filepath"
    9 | 
   10 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   11 | 	"golang.org/x/sys/unix"
   12 | )
   13 | 
   14 | const maxSourceBytes = 256 << 20
   15 | 
   16 | func readBlob(path string, limit int64) ([]byte, error) {
   17 | 	if !filepath.IsAbs(path) || filepath.Clean(path) != path || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
   18 | 		return nil, errors.New("ci.blob_path_unsafe")
   19 | 	}
   20 | 	file, err := os.OpenFile(path, os.O_RDONLY|unix.O_NOFOLLOW, 0)
   21 | 	if err != nil {
   22 | 		return nil, err
   23 | 	}
   24 | 	defer file.Close()
   25 | 	info, err := file.Stat()
   26 | 	if err != nil {
   27 | 		return nil, err
   28 | 	}
   29 | 	// FileInfo.Sys is syscall.Stat_t on supported Go Unix platforms; use Fstat
   30 | 	// directly to keep the ownership check portable across Darwin and Linux.
   31 | 	var stat unix.Stat_t
   32 | 	if err := unix.Fstat(int(file.Fd()), &stat); err != nil {
   33 | 		return nil, err
   34 | 	}
   35 | 	if !info.Mode().IsRegular() || info.Mode().Perm()&0077 != 0 || stat.Uid != uint32(os.Getuid()) || info.Size() > limit {
   36 | 		return nil, errors.New("ci.blob_unsafe")
   37 | 	}
   38 | 	b, err := io.ReadAll(io.LimitReader(file, limit+1))
   39 | 	if err != nil || int64(len(b)) > limit {
   40 | 		return nil, errors.New("ci.blob_limit")
   41 | 	}
   42 | 	after, err := os.Lstat(path)
   43 | 	if err != nil || !os.SameFile(info, after) {
   44 | 		return nil, errors.New("ci.blob_changed")
   45 | 	}
   46 | 	return b, nil
   47 | }
   48 | func writeBlob(path string, b []byte) error {
   49 | 	if len(b) > maxSourceBytes || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
   50 | 		return errors.New("ci.blob_unsafe")
   51 | 	}
   52 | 	f, err := os.CreateTemp(filepath.Dir(path), ".ci-blob-*")
   53 | 	if err != nil {
   54 | 		return err
   55 | 	}
   56 | 	defer os.Remove(f.Name())
   57 | 	defer f.Close()
   58 | 	if _, err := f.Write(b); err != nil {
   59 | 		return err
   60 | 	}
   61 | 	if err := f.Sync(); err != nil {
   62 | 		return err
   63 | 	}
   64 | 	if err := f.Close(); err != nil {
   65 | 		return err
   66 | 	}
   67 | 	if err := os.Link(f.Name(), path); err != nil {
   68 | 		old, readErr := readBlob(path, maxSourceBytes)
   69 | 		if readErr != nil || !bytes.Equal(old, b) {
   70 | 			return errors.New("ci.blob_conflict")
   71 | 		}
   72 | 	}
   73 | 	dir, err := os.Open(filepath.Dir(path))
   74 | 	if err != nil {
   75 | 		return err
   76 | 	}
   77 | 	defer dir.Close()
   78 | 	return dir.Sync()
   79 | }
````````

## SOURCE internal/localci/external_storage.go

Original bytes: 6434; SHA256 `92523532dadcb77ae557bd85de5d0b57b1b0ad99c012a4eb8a92a41fd26e9b35`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"encoding/xml"
    7 | 	"errors"
    8 | 	"io"
    9 | 	"math"
   10 | 	"os"
   11 | 	"os/exec"
   12 | 	"path/filepath"
   13 | 	"regexp"
   14 | 	"runtime"
   15 | 	"strings"
   16 | 	"time"
   17 | 
   18 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   19 | 	"golang.org/x/sys/unix"
   20 | )
   21 | 
   22 | // ExternalStorage makes the executor's storage location an explicit signed
   23 | // plan input. An absent or substituted volume never falls back to the production
   24 | // default Colima root. Both the private image and its parent backing filesystem
   25 | // retain a twenty-percent floor in addition to their admitted growth reserves.
   26 | type ExternalStorage struct {
   27 | 	ColimaHome          string `json:"colima_home"`
   28 | 	MountPoint          string `json:"mount_point"`
   29 | 	VolumeUUID          string `json:"volume_uuid"`
   30 | 	ReservedBytes       uint64 `json:"reserved_bytes"`
   31 | 	ParentMountPoint    string `json:"parent_mount_point"`
   32 | 	ParentVolumeUUID    string `json:"parent_volume_uuid"`
   33 | 	ParentReservedBytes uint64 `json:"parent_reserved_bytes"`
   34 | }
   35 | 
   36 | var volumeUUIDPattern = regexp.MustCompile(`^[A-Fa-f0-9]{8}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{12}$`)
   37 | 
   38 | func (s ExternalStorage) validate() error {
   39 | 	for _, path := range []string{s.ColimaHome, s.MountPoint, s.ParentMountPoint} {
   40 | 		if !filepath.IsAbs(path) || filepath.Clean(path) != path || strings.ContainsAny(path, "\r\n\x00") {
   41 | 			return errors.New("ci.storage_path_invalid")
   42 | 		}
   43 | 	}
   44 | 	if !strings.HasPrefix(s.ColimaHome, s.MountPoint+string(filepath.Separator)) || s.MountPoint == "/" || s.ParentMountPoint == "/" || s.MountPoint == s.ParentMountPoint || !volumeUUIDPattern.MatchString(s.VolumeUUID) || !volumeUUIDPattern.MatchString(s.ParentVolumeUUID) || strings.EqualFold(s.VolumeUUID, s.ParentVolumeUUID) || s.ReservedBytes < 8<<30 || s.ParentReservedBytes < s.ReservedBytes || s.ParentReservedBytes > 1<<40 {
   45 | 		return errors.New("ci.storage_policy_invalid")
   46 | 	}
   47 | 	return nil
   48 | }
   49 | 
   50 | func storageCapacity(total, free, reserve uint64) error {
   51 | 	if total == 0 || free > total || reserve > total {
   52 | 		return errors.New("ci.storage_measurement_invalid")
   53 | 	}
   54 | 	floor := total / 5
   55 | 	if total%5 != 0 {
   56 | 		floor++
   57 | 	}
   58 | 	if free < floor || free-floor < reserve {
   59 | 		return errors.New("ci.storage_capacity_refused")
   60 | 	}
   61 | 	return nil
   62 | }
   63 | 
   64 | // Only the needed plist strings are accepted. Duplicate keys and malformed
   65 | // documents refuse instead of choosing an ambiguous volume identity.
   66 | func volumeStrings(raw []byte) (map[string]string, error) {
   67 | 	d := xml.NewDecoder(bytes.NewReader(raw))
   68 | 	values := map[string]string{}
   69 | 	key := ""
   70 | 	for {
   71 | 		token, err := d.Token()
   72 | 		if err == io.EOF {
   73 | 			break
   74 | 		}
   75 | 		if err != nil {
   76 | 			return nil, errors.New("ci.storage_identity_unavailable")
   77 | 		}
   78 | 		start, ok := token.(xml.StartElement)
   79 | 		if !ok {
   80 | 			continue
   81 | 		}
   82 | 		if start.Name.Local == "key" {
   83 | 			if err := d.DecodeElement(&key, &start); err != nil {
   84 | 				return nil, err
   85 | 			}
   86 | 		} else if start.Name.Local == "string" && (key == "VolumeUUID" || key == "MountPoint") {
   87 | 			if _, exists := values[key]; exists {
   88 | 				return nil, errors.New("ci.storage_identity_ambiguous")
   89 | 			}
   90 | 			var value string
   91 | 			if err := d.DecodeElement(&value, &start); err != nil {
   92 | 				return nil, err
   93 | 			}
   94 | 			values[key] = value
   95 | 			key = ""
   96 | 		}
   97 | 	}
   98 | 	if len(values) != 2 {
   99 | 		return nil, errors.New("ci.storage_identity_unavailable")
  100 | 	}
  101 | 	return values, nil
  102 | }
  103 | 
  104 | func validateVolume(path, uuid string, reserve uint64) error {
  105 | 	if runtime.GOOS != "darwin" {
  106 | 		return errors.New("ci.storage_platform_unsupported")
  107 | 	}
  108 | 	if info, err := os.Lstat(path); err != nil || !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
  109 | 		return errors.New("ci.storage_mount_unavailable")
  110 | 	}
  111 | 	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
  112 | 	defer cancel()
  113 | 	cmd := exec.CommandContext(ctx, "/usr/sbin/diskutil", "info", "-plist", path)
  114 | 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
  115 | 	raw, err := cmd.Output()
  116 | 	if err != nil || len(raw) > 1<<20 {
  117 | 		return errors.New("ci.storage_identity_unavailable")
  118 | 	}
  119 | 	values, err := volumeStrings(raw)
  120 | 	if err != nil || values["MountPoint"] != path || !strings.EqualFold(values["VolumeUUID"], uuid) {
  121 | 		return errors.New("ci.storage_volume_mismatch")
  122 | 	}
  123 | 	var stat unix.Statfs_t
  124 | 	if err := unix.Statfs(path, &stat); err != nil || stat.Bsize <= 0 {
  125 | 		return errors.New("ci.storage_measurement_unavailable")
  126 | 	}
  127 | 	unit := uint64(stat.Bsize)
  128 | 	if uint64(stat.Blocks) > math.MaxUint64/unit || uint64(stat.Bavail) > math.MaxUint64/unit {
  129 | 		return errors.New("ci.storage_measurement_overflow")
  130 | 	}
  131 | 	return storageCapacity(uint64(stat.Blocks)*unit, uint64(stat.Bavail)*unit, reserve)
  132 | }
  133 | 
  134 | func (s ExternalStorage) validateLive() error {
  135 | 	if err := s.validate(); err != nil {
  136 | 		return err
  137 | 	}
  138 | 	// No MkdirAll occurs before these checks: a missing mount stays missing.
  139 | 	if err := validateVolume(s.MountPoint, s.VolumeUUID, s.ReservedBytes); err != nil {
  140 | 		return err
  141 | 	}
  142 | 	if err := validateVolume(s.ParentMountPoint, s.ParentVolumeUUID, s.ParentReservedBytes); err != nil {
  143 | 		return err
  144 | 	}
  145 | 	if err := seatprofile.ValidatePrivateDirectory(s.ColimaHome); err != nil {
  146 | 		return errors.New("ci.storage_root_unsafe")
  147 | 	}
  148 | 	return nil
  149 | }
  150 | 
  151 | func reserveExternalStorage(s *ExternalStorage) (func(), error) {
  152 | 	return reserveExternalStorageForOwner(s, nil)
  153 | }
  154 | 
  155 | func reserveExternalStorageForOwner(s *ExternalStorage, owner *workerOwner) (func(), error) {
  156 | 	if s == nil {
  157 | 		return func() {}, nil
  158 | 	}
  159 | 	if err := s.validateLive(); err != nil {
  160 | 		return nil, err
  161 | 	}
  162 | 	file, err := os.OpenFile(filepath.Join(s.ColimaHome, ".zeo-ci-capacity.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
  163 | 	if err != nil {
  164 | 		return nil, err
  165 | 	}
  166 | 	if err := unix.Flock(int(file.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
  167 | 		file.Close()
  168 | 		return nil, errors.New("ci.storage_capacity_reserved")
  169 | 	}
  170 | 	release := func() { unix.Flock(int(file.Fd()), unix.LOCK_UN); file.Close() }
  171 | 	// A crashed admission process loses its OS lock, but not the resources
  172 | 	// owned by its uncertain jobs. Only its explicit reconciliation may take
  173 | 	// the lock while this durable claim remains. Ordinary local CI refuses.
  174 | 	claim := filepath.Join(s.ColimaHome, workerOwnerName)
  175 | 	if _, err := os.Lstat(claim); !os.IsNotExist(err) {
  176 | 		var actual workerOwner
  177 | 		if err != nil || owner == nil || read(claim, &actual) != nil || actual != *owner {
  178 | 			release()
  179 | 			return nil, errors.New("ci.storage_worker_ownership_unreconciled")
  180 | 		}
  181 | 	}
  182 | 	if err := s.validateLive(); err != nil {
  183 | 		release()
  184 | 		return nil, err
  185 | 	}
  186 | 	return release, nil
  187 | }
````````

## SOURCE internal/localci/external_storage_test.go

Original bytes: 2299; SHA256 `28ffcbe701b06de1fd4f413f51427c8073cf3d462beae10551149ac18ba8fa0d`.

````````text
    1 | package localci
    2 | 
    3 | import "testing"
    4 | 
    5 | func TestStorageCapacityKeepsFloorAndReservedGrowth(t *testing.T) {
    6 | 	for _, tc := range []struct {
    7 | 		total, free, reserve uint64
    8 | 		allowed              bool
    9 | 	}{
   10 | 		{100, 50, 30, true}, {100, 49, 30, false}, {101, 51, 30, true}, {101, 50, 30, false},
   11 | 		{0, 0, 0, false}, {100, 101, 30, false}, {100, 100, 101, false}, {100, 19, 0, false},
   12 | 	} {
   13 | 		if err := storageCapacity(tc.total, tc.free, tc.reserve); (err == nil) != tc.allowed {
   14 | 			t.Fatalf("%+v: %v", tc, err)
   15 | 		}
   16 | 	}
   17 | }
   18 | 
   19 | func TestStorageVolumeIdentityRefusesAmbiguousOrMissingValues(t *testing.T) {
   20 | 	valid := `<plist><dict><key>VolumeUUID</key><string>0CACC66A-796E-415E-9DA4-96EABE85136E</string><key>MountPoint</key><string>/Volumes/Private</string></dict></plist>`
   21 | 	values, err := volumeStrings([]byte(valid))
   22 | 	if err != nil || values["MountPoint"] != "/Volumes/Private" {
   23 | 		t.Fatal(values, err)
   24 | 	}
   25 | 	for _, raw := range []string{
   26 | 		`<plist><dict><key>MountPoint</key><string>/Volumes/Private</string></dict></plist>`,
   27 | 		`<plist><dict><key>VolumeUUID</key><string>a</string><key>VolumeUUID</key><string>b</string><key>MountPoint</key><string>/Volumes/Private</string></dict></plist>`,
   28 | 		`<plist><dict>`,
   29 | 	} {
   30 | 		if _, err := volumeStrings([]byte(raw)); err == nil {
   31 | 			t.Fatal("ambiguous volume accepted")
   32 | 		}
   33 | 	}
   34 | }
   35 | 
   36 | func TestStoragePolicyCannotSelectDefaultOrUnboundedRoots(t *testing.T) {
   37 | 	s := ExternalStorage{ColimaHome: "/Volumes/Private/runtime-ci/colima", MountPoint: "/Volumes/Private", VolumeUUID: "0CACC66A-796E-415E-9DA4-96EABE85136E", ReservedBytes: 72 << 30, ParentMountPoint: "/Volumes/Media", ParentVolumeUUID: "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85", ParentReservedBytes: 128 << 30}
   38 | 	if err := s.validate(); err != nil {
   39 | 		t.Fatal(err)
   40 | 	}
   41 | 	for _, mutate := range []func(*ExternalStorage){
   42 | 		func(v *ExternalStorage) { v.ColimaHome = "/Users/operator/.colima" },
   43 | 		func(v *ExternalStorage) { v.ColimaHome = "/Volumes/Private/../default" },
   44 | 		func(v *ExternalStorage) { v.ReservedBytes = 0 },
   45 | 		func(v *ExternalStorage) { v.ParentReservedBytes = 1 },
   46 | 		func(v *ExternalStorage) { v.ParentVolumeUUID = v.VolumeUUID },
   47 | 		func(v *ExternalStorage) { v.MountPoint = "/" },
   48 | 	} {
   49 | 		changed := s
   50 | 		mutate(&changed)
   51 | 		if err := changed.validate(); err == nil {
   52 | 			t.Fatal("unsafe storage accepted")
   53 | 		}
   54 | 	}
   55 | }
````````

## SOURCE internal/localci/frozen.go

Original bytes: 7258; SHA256 `9e326be7e4c4feb851c6606ec90adc6f50833773231b5cd4f570db5df2ec5157`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"crypto/sha256"
    6 | 	"encoding/hex"
    7 | 	"errors"
    8 | 	"io"
    9 | 	"os"
   10 | 	"path/filepath"
   11 | 	"time"
   12 | 
   13 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   14 | )
   15 | 
   16 | // fleetFreezeHardCeiling is RULING-432's own per-request hard ceiling
   17 | // (1 GiB), enforced here independently of whatever a caller's policy
   18 | // configuration claims: a compromised or misconfigured FleetCIPolicy cannot
   19 | // push this store past the ruled number.
   20 | const fleetFreezeHardCeiling = 1 << 30
   21 | 
   22 | // PrepareFrozen durably freezes an ALREADY-fetched-and-verified remote
   23 | // source, read from src, into the identical Request/bundle schema Prepare
   24 | // (store.go) uses, without requiring the plan's RepositoryPath working tree
   25 | // to be checked out at head. Prepare's local-checkout-equality requirement
   26 | // is exactly the coupling that made fleet-wide discovery impossible (a PR
   27 | // could only be verified when an actor's worktree happened to sit clean at
   28 | // that PR's head); PrepareFrozen is the controller-owned-acquisition
   29 | // alternative: the caller (fleet CI discovery) fetches head and base
   30 | // directly from the remote, verifies the fetched objects, and hands the
   31 | // resulting bundle here as a stream, not a pre-loaded []byte.
   32 | //
   33 | // maxBytes is the caller's own configured per-request cap
   34 | // (FleetBounds.MaxSourceBytes, RULING-432) and is enforced DURING the copy
   35 | // via writeFleetSourceStream — src is never buffered whole in memory, and an
   36 | // oversized source is an explicit refusal (ci.source_too_large), never a
   37 | // silent truncation. This is deliberately a SEPARATE path from the legacy
   38 | // Prepare/writeBlob (blob.go) — that path's fixed 256 MiB maxSourceBytes
   39 | // ceiling is untouched; this path enforces its own, larger,
   40 | // caller-configured ceiling instead.
   41 | //
   42 | // Unlike Prepare, base is never required to be an ancestor of head — a
   43 | // behind-base PR is recorded as-is; the caller decides how to treat that
   44 | // (verify head-as-is, or hold with an explicit reason) rather than this
   45 | // store silently dropping the candidate the way Prepare's
   46 | // "ci.base_not_ancestor" refusal effectively did.
   47 | //
   48 | // Once written, the resulting Request is indistinguishable in shape from one
   49 | // Prepare would have produced: Run, Recover, Retire and Receipt all operate
   50 | // on it completely unmodified.
   51 | func (s Store) PrepareFrozen(ctx context.Context, planID, head, base, generation string, src io.Reader, maxBytes int64) (Request, error) {
   52 | 	var r Request
   53 | 	p, err := s.Plan(planID)
   54 | 	if err != nil {
   55 | 		return r, err
   56 | 	}
   57 | 	if !shaPattern.MatchString(head) || !shaPattern.MatchString(base) || !namePattern.MatchString(generation) {
   58 | 		return r, errors.New("ci.candidate_invalid")
   59 | 	}
   60 | 	if src == nil || maxBytes <= 0 || maxBytes > fleetFreezeHardCeiling {
   61 | 		return r, errors.New("ci.source_invalid")
   62 | 	}
   63 | 	if ctx.Err() != nil {
   64 | 		return r, ctx.Err()
   65 | 	}
   66 | 	r = Request{Schema: "zeo.ci-request/v1", PlanID: p.ID, PlanDigest: Digest(p), Repository: p.Repository, HeadSHA: head, BaseSHA: base, Generation: generation, CreatedAt: time.Now().UTC()}
   67 | 	r.ID = r.Key()
   68 | 	dir := s.dir("requests", r.ID)
   69 | 	path := filepath.Join(dir, "request.json")
   70 | 	if old, err := s.Request(r.ID); err == nil {
   71 | 		// Idempotent dedup: an identical (plan, repo, head, base, generation)
   72 | 		// tuple was already frozen — a repeated discovery tick for the same
   73 | 		// candidate is a no-op, not a second source acquisition. src is left
   74 | 		// unread; the caller (fleet_discovery.go) is responsible for not
   75 | 		// having spent a real fetch before this call when a dedup hit was
   76 | 		// already knowable from the request key alone.
   77 | 		return old, nil
   78 | 	} else if _, statErr := os.Lstat(path); !os.IsNotExist(statErr) {
   79 | 		return r, errors.New("ci.request_unreadable")
   80 | 	}
   81 | 	if err := os.MkdirAll(dir, 0700); err != nil {
   82 | 		return r, err
   83 | 	}
   84 | 	digest, err := writeFleetSourceStream(filepath.Join(dir, "source.bundle"), src, maxBytes)
   85 | 	if err != nil {
   86 | 		return r, err
   87 | 	}
   88 | 	r.SourceDigest = digest
   89 | 	if err := r.Validate(); err != nil {
   90 | 		return r, err
   91 | 	}
   92 | 	return r, write(path, r)
   93 | }
   94 | 
   95 | // writeFleetSourceStream copies src into path with the byte bound enforced
   96 | // DURING the read (an io.Reader contract, RULING-432's "streaming abort"
   97 | // requirement) rather than after a full in-memory load, computing the
   98 | // SHA-256 digest incrementally in the same pass. It mirrors writeBlob's
   99 | // (blob.go) on-disk safety properties — a private temp file in the same
  100 | // directory, fsync, atomic hardlink into place, directory fsync — without
  101 | // reusing writeBlob itself, since writeBlob's own fixed 256 MiB ceiling is
  102 | // legacy and deliberately left untouched by this package's amendment-7 path.
  103 | //
  104 | // The digest is returned WITHOUT a "sha256:" prefix, matching this
  105 | // package's own Request.SourceDigest convention (digestPattern,
  106 | // model.go) — internal/delivery's "sha256:"-prefixed convention is a
  107 | // different package's own choice and is not this file's to follow.
  108 | func writeFleetSourceStream(path string, src io.Reader, limit int64) (digest string, err error) {
  109 | 	if !filepath.IsAbs(path) || filepath.Clean(path) != path || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
  110 | 		return "", errors.New("ci.blob_path_unsafe")
  111 | 	}
  112 | 	f, err := os.CreateTemp(filepath.Dir(path), ".ci-blob-*")
  113 | 	if err != nil {
  114 | 		return "", err
  115 | 	}
  116 | 	defer os.Remove(f.Name())
  117 | 	defer f.Close()
  118 | 	hasher := sha256.New()
  119 | 	// limit+1 lets the copy read one byte past the bound so oversized input
  120 | 	// is DETECTED (written > limit below) rather than silently accepted as
  121 | 	// exactly-at-the-limit because the reader was cut off first.
  122 | 	limited := io.LimitReader(src, limit+1)
  123 | 	written, copyErr := io.Copy(io.MultiWriter(f, hasher), limited)
  124 | 	if copyErr != nil {
  125 | 		return "", copyErr
  126 | 	}
  127 | 	if written > limit {
  128 | 		return "", errors.New("ci.source_too_large")
  129 | 	}
  130 | 	if err := f.Sync(); err != nil {
  131 | 		return "", err
  132 | 	}
  133 | 	if err := f.Close(); err != nil {
  134 | 		return "", err
  135 | 	}
  136 | 	if err := os.Link(f.Name(), path); err != nil {
  137 | 		// Unlike writeBlob, this does not attempt a bounded read-back
  138 | 		// byte-compare for the identical-content-already-present case: the
  139 | 		// caller-level request-id dedup in PrepareFrozen above already
  140 | 		// short-circuits before this function is ever reached for a
  141 | 		// genuinely repeated (plan,head,base,generation) tuple, so reaching
  142 | 		// here on link failure is a real conflict (a stale file, or a true
  143 | 		// concurrent-write race), not the common case. Fail closed.
  144 | 		return "", errors.New("ci.blob_conflict")
  145 | 	}
  146 | 	dir, err := os.Open(filepath.Dir(path))
  147 | 	if err != nil {
  148 | 		return "", err
  149 | 	}
  150 | 	defer dir.Close()
  151 | 	if err := dir.Sync(); err != nil {
  152 | 		return "", err
  153 | 	}
  154 | 	return hex.EncodeToString(hasher.Sum(nil)), nil
  155 | }
  156 | 
  157 | // SourceSize reports the on-disk size of one request's frozen source blob,
  158 | // for callers (fleet_discovery.go's aggregate pending-bytes bound,
  159 | // RULING-432) that need to reason about disk usage without duplicating this
  160 | // package's own directory layout (s.dir is unexported by design — this is
  161 | // the sanctioned accessor, not a layering violation from the caller's side).
  162 | func (s Store) SourceSize(id string) (int64, error) {
  163 | 	if !digestPattern.MatchString(id) {
  164 | 		return 0, errors.New("ci.request_invalid")
  165 | 	}
  166 | 	info, err := os.Stat(s.dir("requests", id, "source.bundle"))
  167 | 	if err != nil {
  168 | 		return 0, err
  169 | 	}
  170 | 	return info.Size(), nil
  171 | }
````````

## SOURCE internal/localci/localci_test.go

Original bytes: 5636; SHA256 `9b41057b621e09b036390425ea8bd4a399bd89343497c8aa83ffc8d3d43499f1`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"crypto/ed25519"
    6 | 	"crypto/rand"
    7 | 	"encoding/json"
    8 | 	"errors"
    9 | 	"io"
   10 | 	"os"
   11 | 	"os/exec"
   12 | 	"path/filepath"
   13 | 	"strings"
   14 | 	"testing"
   15 | 
   16 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   17 | )
   18 | 
   19 | func fixture(t *testing.T) (Store, Plan, Request) {
   20 | 	return fixtureWithPlan(t, nil)
   21 | }
   22 | func fixtureWithPlan(t *testing.T, configure func(*Plan)) (Store, Plan, Request) {
   23 | 	t.Helper()
   24 | 	root, err := filepath.EvalSymlinks(t.TempDir())
   25 | 	if err != nil {
   26 | 		t.Fatal(err)
   27 | 	}
   28 | 	if err := os.Chmod(root, 0700); err != nil {
   29 | 		t.Fatal(err)
   30 | 	}
   31 | 	source := filepath.Join(root, "source")
   32 | 	if err := os.Mkdir(source, 0700); err != nil {
   33 | 		t.Fatal(err)
   34 | 	}
   35 | 	run := func(args ...string) string {
   36 | 		t.Helper()
   37 | 		cmd := exec.Command("git", append([]string{"-C", source}, args...)...)
   38 | 		b, err := cmd.CombinedOutput()
   39 | 		if err != nil {
   40 | 			t.Fatalf("git: %v %s", err, b)
   41 | 		}
   42 | 		return strings.TrimSpace(string(b))
   43 | 	}
   44 | 	run("init", "-b", "main")
   45 | 	run("config", "user.name", "Fixture")
   46 | 	run("config", "user.email", "fixture@example.invalid")
   47 | 	run("remote", "add", "origin", "https://github.com/fixture/repo.git")
   48 | 	if err := os.WriteFile(filepath.Join(source, "README"), []byte("fixture"), 0600); err != nil {
   49 | 		t.Fatal(err)
   50 | 	}
   51 | 	run("add", "README")
   52 | 	run("commit", "-m", "Fixture")
   53 | 	head := run("rev-parse", "HEAD")
   54 | 	binary, err := filepath.EvalSymlinks("/usr/bin/true")
   55 | 	if err != nil {
   56 | 		t.Fatal(err)
   57 | 	}
   58 | 	b, err := os.ReadFile(binary)
   59 | 	if err != nil {
   60 | 		t.Fatal(err)
   61 | 	}
   62 | 	p := Plan{Schema: "zeo.ci-plan/v1", ID: "go", Repository: "fixture/repo", RepositoryPath: source, CheckName: "ci/zeo/go", Colima: seatprofile.FileReference{Path: binary, SHA256: BytesDigest(b)}, Profile: "zeoci", WorkerBinary: ".local/bin/woodpecker-cli", WorkerSHA256: strings.Repeat("a", 64), Image: "sha256:" + strings.Repeat("b", 64), Commands: []string{"go test ./..."}, TimeoutSeconds: 1}
   63 | 	if configure != nil {
   64 | 		configure(&p)
   65 | 	}
   66 | 	s := Store{Root: root}
   67 | 	if err := s.Install(p); err != nil {
   68 | 		t.Fatal(err)
   69 | 	}
   70 | 	r, err := s.Prepare(context.Background(), p.ID, head, head, "frozen1")
   71 | 	if err != nil {
   72 | 		t.Fatal(err)
   73 | 	}
   74 | 	return s, p, r
   75 | }
   76 | func TestCIExactHeadReceiptAndIdempotentReplay(t *testing.T) {
   77 | 	s, p, r := fixture(t)
   78 | 	calls := 0
   79 | 	execute := func(_ context.Context, _ Plan, _ Request, b []byte, out io.Writer) error {
   80 | 		calls++
   81 | 		if BytesDigest(b) != r.SourceDigest {
   82 | 			t.Fatal("wrong source")
   83 | 		}
   84 | 		io.WriteString(out, "actual process output\n")
   85 | 		return &completedExecution{Code: 0}
   86 | 	}
   87 | 	receipt, err := s.run(context.Background(), r.ID, execute)
   88 | 	if err != nil || receipt.State != "PASSED" {
   89 | 		t.Fatalf("%+v %v", receipt, err)
   90 | 	}
   91 | 	restarted := Store{Root: s.Root}
   92 | 	again, err := restarted.run(context.Background(), r.ID, execute)
   93 | 	if err != nil || Digest(receipt) != Digest(again) || calls != 1 {
   94 | 		t.Fatal("execution repeated", err, calls)
   95 | 	}
   96 | 	public, err := s.PublicKey()
   97 | 	if err != nil {
   98 | 		t.Fatal(err)
   99 | 	}
  100 | 	changed := receipt
  101 | 	changed.Request.HeadSHA = strings.Repeat("d", 40)
  102 | 	if changed.Verify(public, p) == nil {
  103 | 		t.Fatal("changed subject accepted")
  104 | 	}
  105 | 	other, _, _ := ed25519.GenerateKey(rand.Reader)
  106 | 	if receipt.Verify(other, p) == nil {
  107 | 		t.Fatal("untrusted signer accepted")
  108 | 	}
  109 | 	if err := os.WriteFile(s.dir("requests", r.ID, "output.log"), []byte("tampered"), 0600); err != nil {
  110 | 		t.Fatal(err)
  111 | 	}
  112 | 	if _, err := s.Receipt(r.ID); err == nil {
  113 | 		t.Fatal("changed log accepted")
  114 | 	}
  115 | }
  116 | func TestCIKnownFailureAndLostOutcomeAreDistinct(t *testing.T) {
  117 | 	for _, tc := range []struct {
  118 | 		name  string
  119 | 		err   error
  120 | 		state string
  121 | 	}{{"failure", &completedExecution{Code: 2}, "FAILED"}, {"lost reply", errors.New("transport disconnected"), "UNKNOWN"}, {"no typed outcome", nil, "UNKNOWN"}} {
  122 | 		t.Run(tc.name, func(t *testing.T) {
  123 | 			s, _, r := fixture(t)
  124 | 			receipt, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return tc.err })
  125 | 			if err != nil || receipt.State != tc.state {
  126 | 				t.Fatalf("%+v %v", receipt, err)
  127 | 			}
  128 | 		})
  129 | 	}
  130 | }
  131 | func TestCIInterruptedIntentNeverSilentlyReruns(t *testing.T) {
  132 | 	s, _, r := fixture(t)
  133 | 	if err := write(s.dir("requests", r.ID, "intent.json"), r); err != nil {
  134 | 		t.Fatal(err)
  135 | 	}
  136 | 	calls := 0
  137 | 	_, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error {
  138 | 		calls++
  139 | 		return &completedExecution{Code: 0}
  140 | 	})
  141 | 	if err == nil || calls != 0 {
  142 | 		t.Fatal("ambiguous job reran", err, calls)
  143 | 	}
  144 | }
  145 | func TestCISourceTamperingAndDirtyPreparationRefused(t *testing.T) {
  146 | 	s, p, r := fixture(t)
  147 | 	if err := os.WriteFile(s.dir("requests", r.ID, "source.bundle"), []byte("changed"), 0600); err != nil {
  148 | 		t.Fatal(err)
  149 | 	}
  150 | 	if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error {
  151 | 		t.Fatal("tampered source executed")
  152 | 		return nil
  153 | 	}); err == nil {
  154 | 		t.Fatal("tamper accepted")
  155 | 	}
  156 | 	if err := os.WriteFile(filepath.Join(p.RepositoryPath, "dirty"), []byte("actor work"), 0600); err != nil {
  157 | 		t.Fatal(err)
  158 | 	}
  159 | 	if _, err := s.Prepare(context.Background(), p.ID, r.HeadSHA, r.BaseSHA, "frozen2"); err == nil {
  160 | 		t.Fatal("dirty candidate admitted")
  161 | 	}
  162 | }
  163 | func TestCIWorkflowCannotInjectStructure(t *testing.T) {
  164 | 	_, p, r := fixture(t)
  165 | 	p.Commands = []string{`echo "quoted: [privileged]"`}
  166 | 	var decoded map[string]any
  167 | 	if err := json.Unmarshal(workflow(p, r), &decoded); err != nil {
  168 | 		t.Fatal(err)
  169 | 	}
  170 | 	steps := decoded["steps"].([]any)
  171 | 	if len(steps) != 1 {
  172 | 		t.Fatal("new step injected")
  173 | 	}
  174 | 	step := steps[0].(map[string]any)
  175 | 	if _, ok := step["privileged"]; ok {
  176 | 		t.Fatal("privilege injected")
  177 | 	}
  178 | 	p.Profile = "coolify"
  179 | 	if p.Validate() == nil {
  180 | 		t.Fatal("business VM admitted")
  181 | 	}
  182 | }
````````

## SOURCE internal/localci/model.go

Original bytes: 8088; SHA256 `7e68b0c2cde528ecb21da3f7895312941dd9824654d8dd1ceea1f00e197465f1`.

````````text
    1 | // Package localci runs frozen verification requests through an isolated executor.
    2 | // The host records process outcomes and signs receipts; workers receive no forge
    3 | // or receipt-signing credentials. A CI receipt never grants merge authority.
    4 | package localci
    5 | 
    6 | import (
    7 | 	"crypto/ed25519"
    8 | 	"crypto/sha256"
    9 | 	"encoding/hex"
   10 | 	"encoding/json"
   11 | 	"errors"
   12 | 	"path/filepath"
   13 | 	"regexp"
   14 | 	"strings"
   15 | 	"time"
   16 | 
   17 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   18 | )
   19 | 
   20 | var namePattern = regexp.MustCompile(`^[a-z][a-z0-9_-]{0,63}$`)
   21 | var shaPattern = regexp.MustCompile(`^[a-f0-9]{40}$`)
   22 | var digestPattern = regexp.MustCompile(`^[a-f0-9]{64}$`)
   23 | var repoPattern = regexp.MustCompile(`^[a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+$`)
   24 | 
   25 | // Plan is host-installed policy, independent of Woodpecker's unstable metadata
   26 | // format. Each plan runs one required check and is pinned to its toolchain image.
   27 | type Plan struct {
   28 | 	Schema         string                    `json:"schema"`
   29 | 	ID             string                    `json:"id"`
   30 | 	Repository     string                    `json:"repository"`
   31 | 	RepositoryPath string                    `json:"repository_path"`
   32 | 	CheckName      string                    `json:"check_name"`
   33 | 	Colima         seatprofile.FileReference `json:"colima"`
   34 | 	Profile        string                    `json:"profile"`
   35 | 	WorkerBinary   string                    `json:"worker_binary"`
   36 | 	WorkerSHA256   string                    `json:"worker_sha256"`
   37 | 	Image          string                    `json:"image"`
   38 | 	Commands       []string                  `json:"commands"`
   39 | 	TimeoutSeconds int                       `json:"timeout_seconds"`
   40 | 	// Omitted on historical plans so their canonical digest and signed receipts
   41 | 	// remain byte-identical. New guest retirement requires both explicit pins.
   42 | 	GuestHelperBinary string           `json:"guest_helper_binary,omitempty"`
   43 | 	GuestHelperSHA256 string           `json:"guest_helper_sha256,omitempty"`
   44 | 	Server            *ServerPolicy    `json:"server,omitempty"`
   45 | 	Storage           *ExternalStorage `json:"storage,omitempty"`
   46 | }
   47 | 
   48 | func (p Plan) Validate() error {
   49 | 	if err := p.validateShape(); err != nil {
   50 | 		return err
   51 | 	}
   52 | 	if p.Server != nil {
   53 | 		return nil
   54 | 	}
   55 | 	if p.Storage != nil {
   56 | 		if err := p.Storage.validateLive(); err != nil {
   57 | 			return err
   58 | 		}
   59 | 	}
   60 | 	return seatprofile.ValidateExecutable(p.Colima)
   61 | }
   62 | 
   63 | func (p Plan) validateShape() error {
   64 | 	if p.Storage != nil {
   65 | 		if p.Server != nil {
   66 | 			return errors.New("ci.server_storage_requires_admission_controller")
   67 | 		}
   68 | 		if err := p.Storage.validate(); err != nil {
   69 | 			return err
   70 | 		}
   71 | 	}
   72 | 	if p.Server != nil {
   73 | 		return p.validateServerPlan()
   74 | 	}
   75 | 	if p.Schema != "zeo.ci-plan/v1" || !namePattern.MatchString(p.ID) || !repoPattern.MatchString(p.Repository) || !filepath.IsAbs(p.RepositoryPath) || filepath.Clean(p.RepositoryPath) != p.RepositoryPath || !strings.HasPrefix(p.CheckName, "ci/zeo/") || len(p.CheckName) > 120 || strings.ContainsAny(p.CheckName, "\r\n\x00") || !validCIProfile(p.Profile) || p.WorkerBinary != ".local/bin/woodpecker-cli" || !digestPattern.MatchString(p.WorkerSHA256) || !strings.HasPrefix(p.Image, "sha256:") || !digestPattern.MatchString(strings.TrimPrefix(p.Image, "sha256:")) || len(p.Commands) == 0 || len(p.Commands) > 20 || p.TimeoutSeconds < 1 || p.TimeoutSeconds > 7200 {
   76 | 		return errors.New("ci.plan_invalid")
   77 | 	}
   78 | 	for _, c := range p.Commands {
   79 | 		if c == "" || len(c) > 8192 || strings.ContainsAny(c, "\x00\r\n") {
   80 | 			return errors.New("ci.command_invalid")
   81 | 		}
   82 | 	}
   83 | 	if !filepath.IsAbs(p.Colima.Path) || filepath.Clean(p.Colima.Path) != p.Colima.Path || !digestPattern.MatchString(p.Colima.SHA256) {
   84 | 		return errors.New("ci.executor_reference_invalid")
   85 | 	}
   86 | 	if p.GuestHelperBinary != "" || p.GuestHelperSHA256 != "" {
   87 | 		if err := p.validateGuestHelper(); err != nil {
   88 | 			return err
   89 | 		}
   90 | 	}
   91 | 	return nil
   92 | }
   93 | func (p Plan) validateGuestHelper() error {
   94 | 	if !filepath.IsAbs(p.GuestHelperBinary) || filepath.Clean(p.GuestHelperBinary) != p.GuestHelperBinary || filepath.Base(p.GuestHelperBinary) != "zeo-ci-guest" || strings.ContainsAny(p.GuestHelperBinary, "\r\n\x00") || !digestPattern.MatchString(p.GuestHelperSHA256) {
   95 | 		return errors.New("ci.guest_helper_reference_invalid")
   96 | 	}
   97 | 	// The helper is installed outside the guest candidate checkout hierarchy.
   98 | 	for _, part := range strings.Split(filepath.ToSlash(p.GuestHelperBinary), "/") {
   99 | 		if part == "zeo-ci-jobs" {
  100 | 			return errors.New("ci.guest_helper_in_candidate_tree")
  101 | 		}
  102 | 	}
  103 | 	return nil
  104 | }
  105 | func Digest(v any) string {
  106 | 	b, _ := json.Marshal(v)
  107 | 	sum := sha256.Sum256(b)
  108 | 	return hex.EncodeToString(sum[:])
  109 | }
  110 | func BytesDigest(b []byte) string { sum := sha256.Sum256(b); return hex.EncodeToString(sum[:]) }
  111 | 
  112 | type Request struct {
  113 | 	Schema       string    `json:"schema"`
  114 | 	ID           string    `json:"id"`
  115 | 	PlanID       string    `json:"plan_id"`
  116 | 	PlanDigest   string    `json:"plan_digest"`
  117 | 	Repository   string    `json:"repository"`
  118 | 	HeadSHA      string    `json:"head_sha"`
  119 | 	BaseSHA      string    `json:"base_sha"`
  120 | 	SourceDigest string    `json:"source_digest"`
  121 | 	Generation   string    `json:"generation"`
  122 | 	CreatedAt    time.Time `json:"created_at"`
  123 | }
  124 | 
  125 | func (r Request) Key() string {
  126 | 	return Digest(struct{ Plan, Repository, Head, Base, Generation string }{r.PlanDigest, r.Repository, r.HeadSHA, r.BaseSHA, r.Generation})
  127 | }
  128 | func (r Request) Validate() error {
  129 | 	if r.Schema != "zeo.ci-request/v1" || !digestPattern.MatchString(r.ID) || r.ID != r.Key() || !namePattern.MatchString(r.PlanID) || !digestPattern.MatchString(r.PlanDigest) || !repoPattern.MatchString(r.Repository) || !shaPattern.MatchString(r.HeadSHA) || !shaPattern.MatchString(r.BaseSHA) || !digestPattern.MatchString(r.SourceDigest) || !namePattern.MatchString(r.Generation) || r.CreatedAt.IsZero() {
  130 | 		return errors.New("ci.request_invalid")
  131 | 	}
  132 | 	return nil
  133 | }
  134 | 
  135 | type Receipt struct {
  136 | 	Schema       string    `json:"schema"`
  137 | 	Request      Request   `json:"request"`
  138 | 	PlanDigest   string    `json:"plan_digest"`
  139 | 	Executor     string    `json:"executor"`
  140 | 	Image        string    `json:"image"`
  141 | 	WorkerSHA256 string    `json:"worker_sha256"`
  142 | 	State        string    `json:"state"`
  143 | 	ExitCode     *int      `json:"exit_code,omitempty"`
  144 | 	StartedAt    time.Time `json:"started_at"`
  145 | 	CompletedAt  time.Time `json:"completed_at"`
  146 | 	LogDigest    string    `json:"log_digest"`
  147 | 	LogBytes     int64     `json:"log_bytes"`
  148 | 	Signature    []byte    `json:"signature"`
  149 | }
  150 | 
  151 | func (r Receipt) signingBytes() []byte { r.Signature = nil; b, _ := json.Marshal(r); return b }
  152 | func (r Receipt) Verify(public ed25519.PublicKey, p Plan) error {
  153 | 	if len(public) != ed25519.PublicKeySize || !ed25519.Verify(public, r.signingBytes(), r.Signature) || r.Schema != "zeo.ci-receipt/v1" || r.Request.Validate() != nil || r.PlanDigest != Digest(p) || r.Request.PlanDigest != r.PlanDigest || r.Request.PlanID != p.ID || r.Request.Repository != p.Repository || r.Image != p.Image || r.WorkerSHA256 != p.WorkerSHA256 || r.Executor != p.executorIdentity() || !digestPattern.MatchString(r.LogDigest) || r.LogBytes < 0 || r.StartedAt.IsZero() || r.CompletedAt.Before(r.StartedAt) {
  154 | 		return errors.New("ci.receipt_invalid")
  155 | 	}
  156 | 	switch r.State {
  157 | 	case "PASSED":
  158 | 		if r.ExitCode == nil || *r.ExitCode != 0 {
  159 | 			return errors.New("ci.receipt_invalid")
  160 | 		}
  161 | 	case "FAILED":
  162 | 		if r.ExitCode == nil || *r.ExitCode == 0 {
  163 | 			return errors.New("ci.receipt_invalid")
  164 | 		}
  165 | 	case "UNKNOWN":
  166 | 		if r.ExitCode != nil {
  167 | 			return errors.New("ci.receipt_invalid")
  168 | 		}
  169 | 	default:
  170 | 		return errors.New("ci.receipt_invalid")
  171 | 	}
  172 | 	return nil
  173 | }
  174 | 
  175 | // Dedicated CI profiles must remain in the CI namespace. Business/application
  176 | // VMs cannot be selected by installing a verification plan. The exact profile
  177 | // is already bound by the plan digest; historical zeoci receipts stay identical.
  178 | func validCIProfile(profile string) bool {
  179 | 	return profile == "zeoci" || (strings.HasPrefix(profile, "zeoci-") && len(profile) > len("zeoci-") && namePattern.MatchString(profile))
  180 | }
  181 | 
  182 | func (p Plan) executorIdentity() string {
  183 | 	if p.Server != nil {
  184 | 		return "woodpecker-server-" + Digest(p.Server)
  185 | 	}
  186 | 	return "woodpecker-local-colima-" + p.Profile
  187 | }
````````

## SOURCE internal/localci/observations.go

Original bytes: 2875; SHA256 `3b7701fe218aa77a2d060cdd75c2813c50d8bdb9d13532fbdf750f9f8055a272`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"os"
    6 | 	"sort"
    7 | 	"time"
    8 | )
    9 | 
   10 | type Observation struct {
   11 | 	RequestID          string     `json:"request_id"`
   12 | 	Repository         string     `json:"repository"`
   13 | 	HeadSHA            string     `json:"head_sha"`
   14 | 	CheckName          string     `json:"check_name,omitempty"`
   15 | 	State              string     `json:"state"`
   16 | 	RequestedAt        time.Time  `json:"requested_at"`
   17 | 	ObservedAt         time.Time  `json:"observed_at"`
   18 | 	CompletedAt        *time.Time `json:"completed_at,omitempty"`
   19 | 	OutcomeWallSeconds *float64   `json:"outcome_wall_seconds,omitempty"`
   20 | 	GuestRetired       bool       `json:"guest_retired"`
   21 | 	Error              string     `json:"error,omitempty"`
   22 | }
   23 | 
   24 | // Observations are bounded per repository. Durations are time to a verified
   25 | // outcome, including recovery delay; they are never called billed minutes.
   26 | func (s Store) Observations(repository string, limit int) ([]Observation, error) {
   27 | 	if !repoPattern.MatchString(repository) || limit < 1 || limit > 100 {
   28 | 		return nil, errors.New("ci.observation_query_invalid")
   29 | 	}
   30 | 	requests, err := s.Requests()
   31 | 	if err != nil {
   32 | 		return nil, err
   33 | 	}
   34 | 	sort.Slice(requests, func(i, j int) bool {
   35 | 		if requests[i].CreatedAt.Equal(requests[j].CreatedAt) {
   36 | 			return requests[i].ID < requests[j].ID
   37 | 		}
   38 | 		return requests[i].CreatedAt.After(requests[j].CreatedAt)
   39 | 	})
   40 | 	rows := []Observation{}
   41 | 	for _, r := range requests {
   42 | 		if r.Repository != repository {
   43 | 			continue
   44 | 		}
   45 | 		row := Observation{RequestID: r.ID, Repository: r.Repository, HeadSHA: r.HeadSHA, State: "QUEUED", RequestedAt: r.CreatedAt, ObservedAt: time.Now().UTC()}
   46 | 		if p, err := s.Plan(r.PlanID); err == nil && Digest(p) == r.PlanDigest {
   47 | 			row.CheckName = p.CheckName
   48 | 		} else {
   49 | 			row.Error = "ci.plan_unavailable"
   50 | 		}
   51 | 		if receipt, err := s.Receipt(r.ID); err == nil {
   52 | 			row.State = receipt.State
   53 | 			row.CompletedAt = &receipt.CompletedAt
   54 | 			if receipt.State != "UNKNOWN" {
   55 | 				elapsed := receipt.CompletedAt.Sub(receipt.StartedAt).Seconds()
   56 | 				row.OutcomeWallSeconds = &elapsed
   57 | 			}
   58 | 			var retired Retirement
   59 | 			if read(s.dir("requests", r.ID, "retirement.json"), &retired) == nil && retired.RequestID == r.ID && retired.ReceiptDigest == Digest(receipt) && !retired.RetiredAt.IsZero() {
   60 | 				row.GuestRetired = true
   61 | 			}
   62 | 		} else {
   63 | 			if _, e := os.Lstat(s.dir("requests", r.ID, "intent.json")); e == nil {
   64 | 				row.State = "IN_FLIGHT_OR_UNKNOWN"
   65 | 			} else if !os.IsNotExist(e) {
   66 | 				row.State = "UNVERIFIED"
   67 | 				row.Error = "ci.intent_unreadable"
   68 | 			}
   69 | 			for _, file := range []string{"receipt.json", "recovery.json"} {
   70 | 				if _, e := os.Lstat(s.dir("requests", r.ID, file)); !os.IsNotExist(e) {
   71 | 					row.State = "UNVERIFIED"
   72 | 					row.Error = "ci.receipt_unreadable"
   73 | 				}
   74 | 			}
   75 | 		}
   76 | 		if row.Error != "" {
   77 | 			row.State = "UNVERIFIED"
   78 | 		}
   79 | 		rows = append(rows, row)
   80 | 		if len(rows) == limit {
   81 | 			break
   82 | 		}
   83 | 	}
   84 | 	return rows, nil
   85 | }
````````

## SOURCE internal/localci/observations_test.go

Original bytes: 1046; SHA256 `797d289312d508f3e71401516ab08f663bbe378e0d1fda348c2187e82173ce03`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"io"
    6 | 	"os"
    7 | 	"testing"
    8 | )
    9 | 
   10 | func TestObservationsTraceActualQueueReceiptAndCorruption(t *testing.T) {
   11 | 	s, _, r := fixture(t)
   12 | 	rows, err := s.Observations(r.Repository, 20)
   13 | 	if err != nil || len(rows) != 1 || rows[0].State != "QUEUED" {
   14 | 		t.Fatal(rows, err)
   15 | 	}
   16 | 	other, err := s.Observations("other/repo", 20)
   17 | 	if err != nil || len(other) != 0 {
   18 | 		t.Fatal("repository scope leaked", other, err)
   19 | 	}
   20 | 	if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return &completedExecution{Code: 0} }); err != nil {
   21 | 		t.Fatal(err)
   22 | 	}
   23 | 	rows, err = s.Observations(r.Repository, 20)
   24 | 	if err != nil || rows[0].State != "PASSED" || rows[0].OutcomeWallSeconds == nil {
   25 | 		t.Fatal(rows, err)
   26 | 	}
   27 | 	if err := os.WriteFile(s.dir("requests", r.ID, "output.log"), []byte("corrupt"), 0600); err != nil {
   28 | 		t.Fatal(err)
   29 | 	}
   30 | 	rows, err = s.Observations(r.Repository, 20)
   31 | 	if err != nil || rows[0].State != "UNVERIFIED" || rows[0].OutcomeWallSeconds != nil {
   32 | 		t.Fatal(rows, err)
   33 | 	}
   34 | }
````````

## SOURCE internal/localci/profile_test.go

Original bytes: 2366; SHA256 `5f8c89823c68248f10f51b90b015c0599c426a8b6ba0fba683655c3721f17349`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"io"
    7 | 	"strings"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestCISeparateVenueBindsRunRecoveryAndReplay(t *testing.T) {
   12 | 	for _, recoverLost := range []bool{false, true} {
   13 | 		t.Run(map[bool]string{false: "completed", true: "recovered"}[recoverLost], func(t *testing.T) {
   14 | 			s, p, r := fixtureWithPlan(t, func(p *Plan) { p.Profile = "zeoci-qwen-test" })
   15 | 			receipt, err := s.run(context.Background(), r.ID, func(_ context.Context, actual Plan, _ Request, _ []byte, out io.Writer) error {
   16 | 				if actual.Profile != p.Profile {
   17 | 					t.Fatal("wrong selected venue")
   18 | 				}
   19 | 				if recoverLost {
   20 | 					return errors.New("lost transport")
   21 | 				}
   22 | 				io.WriteString(out, "completed on selected fixture venue\n")
   23 | 				return &completedExecution{Code: 0}
   24 | 			})
   25 | 			if err != nil {
   26 | 				t.Fatal(err)
   27 | 			}
   28 | 			if recoverLost {
   29 | 				receipt, err = s.recover(context.Background(), r.ID, func(_ context.Context, actual Plan, _ Request) (recoveredOutcome, error) {
   30 | 					if actual.Profile != p.Profile {
   31 | 						t.Fatal("recovered from wrong venue")
   32 | 					}
   33 | 					return recoveredOutcome{Code: 0, Log: []byte("completed on selected fixture venue\n")}, nil
   34 | 				})
   35 | 			}
   36 | 			if err != nil || receipt.State != "PASSED" || receipt.Executor != "woodpecker-local-colima-zeoci-qwen-test" {
   37 | 				t.Fatal(receipt, err)
   38 | 			}
   39 | 			stored, err := (Store{Root: s.Root}).Receipt(r.ID)
   40 | 			if err != nil || Digest(stored) != Digest(receipt) {
   41 | 				t.Fatal("reopen changed receipt", err)
   42 | 			}
   43 | 			public, err := s.PublicKey()
   44 | 			if err != nil {
   45 | 				t.Fatal(err)
   46 | 			}
   47 | 			changed := p
   48 | 			changed.Profile = "zeoci-other-test"
   49 | 			if receipt.Verify(public, changed) == nil {
   50 | 				t.Fatal("cross-venue receipt accepted")
   51 | 			}
   52 | 			receipt.Executor = "woodpecker-local-colima-zeoci"
   53 | 			if receipt.Verify(public, p) == nil {
   54 | 				t.Fatal("rewritten venue identity accepted")
   55 | 			}
   56 | 		})
   57 | 	}
   58 | }
   59 | 
   60 | func TestCIProfileNamespaceRefusesBusinessAndMalformedVenues(t *testing.T) {
   61 | 	_, p, _ := fixture(t)
   62 | 	for _, profile := range []string{"", "default", "coolify", "zeoci-", "zeoci/other", "zeoci-../other", "zeoci-test\n", "zeoci-" + strings.Repeat("x", 59)} {
   63 | 		p.Profile = profile
   64 | 		if p.Validate() == nil {
   65 | 			t.Errorf("accepted forbidden profile %q", profile)
   66 | 		}
   67 | 	}
   68 | 	p.Profile = "zeoci"
   69 | 	if p.Validate() != nil || p.executorIdentity() != "woodpecker-local-colima-zeoci" {
   70 | 		t.Fatal("historical identity changed")
   71 | 	}
   72 | }
````````

## SOURCE internal/localci/publication_lock.go

Original bytes: 1819; SHA256 `117c3f6dd9867af1219d0bf071398f8e7e408b4118ccd2ccd7dde45b83a67d66`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"os"
    7 | 	"path/filepath"
    8 | 	"time"
    9 | 
   10 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   11 | 	"golang.org/x/sys/unix"
   12 | )
   13 | 
   14 | // LockPublication serializes provider lookup/create/readback across processes
   15 | // using this admitted root. The lock inode persists across process failures.
   16 | func (s Store) LockPublication(ctx context.Context, repository, head, check string) (func(), error) {
   17 | 	if !repoPattern.MatchString(repository) || !shaPattern.MatchString(head) || check == "" {
   18 | 		return nil, errors.New("ci.publication_lock_identity_invalid")
   19 | 	}
   20 | 	if err := seatprofile.ValidatePrivateDirectory(s.Root); err != nil {
   21 | 		return nil, err
   22 | 	}
   23 | 	dir := s.dir("publication-locks")
   24 | 	if err := os.MkdirAll(dir, 0700); err != nil {
   25 | 		return nil, err
   26 | 	}
   27 | 	if err := seatprofile.ValidatePrivateDirectory(dir); err != nil {
   28 | 		return nil, err
   29 | 	}
   30 | 	path := filepath.Join(dir, Digest(struct{ Repository, Head, Check string }{repository, head, check})+".lock")
   31 | 	fd, err := unix.Open(path, unix.O_RDWR|unix.O_CREAT|unix.O_NOFOLLOW|unix.O_CLOEXEC, 0600)
   32 | 	if err != nil {
   33 | 		return nil, err
   34 | 	}
   35 | 	var stat unix.Stat_t
   36 | 	if err = unix.Fstat(fd, &stat); err != nil || stat.Mode&unix.S_IFMT != unix.S_IFREG || stat.Mode&077 != 0 || int(stat.Uid) != os.Getuid() {
   37 | 		unix.Close(fd)
   38 | 		return nil, errors.New("ci.publication_lock_unsafe")
   39 | 	}
   40 | 	for {
   41 | 		if err = ctx.Err(); err != nil {
   42 | 			unix.Close(fd)
   43 | 			return nil, err
   44 | 		}
   45 | 		err = unix.Flock(fd, unix.LOCK_EX|unix.LOCK_NB)
   46 | 		if err == nil {
   47 | 			return func() { unix.Flock(fd, unix.LOCK_UN); unix.Close(fd) }, nil
   48 | 		}
   49 | 		if !errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN) {
   50 | 			unix.Close(fd)
   51 | 			return nil, err
   52 | 		}
   53 | 		select {
   54 | 		case <-ctx.Done():
   55 | 			unix.Close(fd)
   56 | 			return nil, ctx.Err()
   57 | 		case <-time.After(25 * time.Millisecond):
   58 | 		}
   59 | 	}
   60 | }
````````

## SOURCE internal/localci/publication_lock_test.go

Original bytes: 1287; SHA256 `ae1b74f5611a2a26a933172ab2e348668b67ec4916405a2b4d0ea1f99480b655`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"os"
    7 | 	"strings"
    8 | 	"sync"
    9 | 	"sync/atomic"
   10 | 	"testing"
   11 | 	"time"
   12 | )
   13 | 
   14 | func TestPublicationLockSerializesInitialCreationAndHonorsCancellation(t *testing.T) {
   15 | 	root := t.TempDir()
   16 | 	if err := os.Chmod(root, 0700); err != nil {
   17 | 		t.Fatal(err)
   18 | 	}
   19 | 	store := Store{Root: root}
   20 | 	head := strings.Repeat("a", 40)
   21 | 	unlock, err := store.LockPublication(context.Background(), "owner/repo", head, "ci/zeo/org")
   22 | 	if err != nil {
   23 | 		t.Fatal(err)
   24 | 	}
   25 | 	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Millisecond)
   26 | 	defer cancel()
   27 | 	if _, err := store.LockPublication(ctx, "owner/repo", head, "ci/zeo/org"); !errors.Is(err, context.DeadlineExceeded) {
   28 | 		t.Fatal(err)
   29 | 	}
   30 | 	unlock()
   31 | 	var active atomic.Int32
   32 | 	var created atomic.Int32
   33 | 	var exists bool
   34 | 	var wg sync.WaitGroup
   35 | 	for range 8 {
   36 | 		wg.Go(func() {
   37 | 			release, err := store.LockPublication(context.Background(), "owner/repo", head, "ci/zeo/org")
   38 | 			if err != nil {
   39 | 				t.Error(err)
   40 | 				return
   41 | 			}
   42 | 			defer release()
   43 | 			if active.Add(1) != 1 {
   44 | 				t.Error("lookup/create overlap")
   45 | 			}
   46 | 			defer active.Add(-1)
   47 | 			if !exists {
   48 | 				time.Sleep(time.Millisecond)
   49 | 				exists = true
   50 | 				created.Add(1)
   51 | 			}
   52 | 		})
   53 | 	}
   54 | 	wg.Wait()
   55 | 	if created.Load() != 1 {
   56 | 		t.Fatalf("created %d checks", created.Load())
   57 | 	}
   58 | }
````````

## SOURCE internal/localci/read_only_receipt.go

Original bytes: 718; SHA256 `e68ca085033065a3148ce2299c37fba7b48a9386627e8f9b4d50e7bd7b37eb12`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"crypto/ed25519"
    5 | 	"errors"
    6 | )
    7 | 
    8 | // ReceiptWithPublicKey verifies existing receipt, request, original/recovered
    9 | // evidence and log bytes using an externally admitted key. Unlike PublicKey it
   10 | // never initializes the store or reads/creates a private signing key.
   11 | func (s Store) ReceiptWithPublicKey(id string, public ed25519.PublicKey) (Receipt, string, error) {
   12 | 	if len(public) != ed25519.PublicKeySize {
   13 | 		return Receipt{}, "", errors.New("ci.receipt_public_key_invalid")
   14 | 	}
   15 | 	key := append(ed25519.PublicKey(nil), public...)
   16 | 	r, err := s.receiptWithKey(id, func() (ed25519.PublicKey, error) { return key, nil })
   17 | 	if err != nil {
   18 | 		return r, "", err
   19 | 	}
   20 | 	return r, "sha256:" + Digest(r), nil
   21 | }
````````

## SOURCE internal/localci/read_only_receipt_test.go

Original bytes: 2144; SHA256 `527af51d8f31ae6565ba83aad9007d9115a2f9d68c57500dbb0e209b76e17574`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"io"
    7 | 	"os"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestExternallyKeyedReceiptNeverCreatesOrReadsSigningKey(t *testing.T) {
   12 | 	s, id := receiptDigestFixture(t)
   13 | 	public, err := s.PublicKey()
   14 | 	if err != nil {
   15 | 		t.Fatal(err)
   16 | 	}
   17 | 	want, err := s.Receipt(id)
   18 | 	if err != nil {
   19 | 		t.Fatal(err)
   20 | 	}
   21 | 	if err := os.Remove(s.dir("receipt-signing-key")); err != nil {
   22 | 		t.Fatal(err)
   23 | 	}
   24 | 	for i := 0; i < 2; i++ {
   25 | 		got, digest, err := s.ReceiptWithPublicKey(id, public)
   26 | 		if err != nil || Digest(got) != Digest(want) || digest != "sha256:"+Digest(want) {
   27 | 			t.Fatalf("%+v %s %v", got, digest, err)
   28 | 		}
   29 | 	}
   30 | 	if _, err := os.Lstat(s.dir("receipt-signing-key")); !os.IsNotExist(err) {
   31 | 		t.Fatal("read created private key")
   32 | 	}
   33 | 	public[0] ^= 1
   34 | 	if _, _, err := s.ReceiptWithPublicKey(id, public); err == nil {
   35 | 		t.Fatal("wrong external signer accepted")
   36 | 	}
   37 | 	if _, err := os.Lstat(s.dir("receipt-signing-key")); !os.IsNotExist(err) {
   38 | 		t.Fatal("refusal created private key")
   39 | 	}
   40 | }
   41 | 
   42 | func TestExternallyKeyedRecoveryPreservesOriginalAndLogValidation(t *testing.T) {
   43 | 	s, _, request := fixture(t)
   44 | 	if _, err := s.run(context.Background(), request.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return errors.New("lost transport") }); err != nil {
   45 | 		t.Fatal(err)
   46 | 	}
   47 | 	if _, err := s.recover(context.Background(), request.ID, func(context.Context, Plan, Request) (recoveredOutcome, error) {
   48 | 		return recoveredOutcome{Code: 0, Log: []byte("complete")}, nil
   49 | 	}); err != nil {
   50 | 		t.Fatal(err)
   51 | 	}
   52 | 	public, err := s.PublicKey()
   53 | 	if err != nil {
   54 | 		t.Fatal(err)
   55 | 	}
   56 | 	if err := os.Remove(s.dir("receipt-signing-key")); err != nil {
   57 | 		t.Fatal(err)
   58 | 	}
   59 | 	if r, _, err := s.ReceiptWithPublicKey(request.ID, public); err != nil || r.State != "PASSED" {
   60 | 		t.Fatal(r, err)
   61 | 	}
   62 | 	if err := os.WriteFile(s.dir("requests", request.ID, "recovered.log"), []byte("changed"), 0600); err != nil {
   63 | 		t.Fatal(err)
   64 | 	}
   65 | 	if _, _, err := s.ReceiptWithPublicKey(request.ID, public); err == nil {
   66 | 		t.Fatal("tampered recovery passed")
   67 | 	}
   68 | 	if _, err := os.Lstat(s.dir("receipt-signing-key")); !os.IsNotExist(err) {
   69 | 		t.Fatal("recovery read created private key")
   70 | 	}
   71 | }
````````

## SOURCE internal/localci/receipt_digest.go

Original bytes: 3632; SHA256 `16de4b2aafe9793acc4ef7ffbc996597278996b5149ed615564315654631e1b4`.

````````text
    1 | package localci
    2 | 
    3 | // ReceiptWithDigest reads a Receipt AND its authoritative digest from a
    4 | // SINGLE verified read — the digest is computed from the EXACT struct value
    5 | // this method also returns, never from a second, independent read of the
    6 | // same id. Callers that need both a Receipt's fields and its digest in one
    7 | // flow (internal/delivery's PublishCIReceipt, PublishFleetCIReceipt) should
    8 | // prefer this method over calling Receipt and ReceiptDigest separately: the
    9 | // single-read form makes "the digest describes the same bytes as the body"
   10 | // true by construction, with no dependency on any invariant enforced
   11 | // elsewhere.
   12 | func (s Store) ReceiptWithDigest(id string) (Receipt, string, error) {
   13 | 	r, err := s.Receipt(id)
   14 | 	if err != nil {
   15 | 		return Receipt{}, "", err
   16 | 	}
   17 | 	return r, "sha256:" + Digest(r), nil
   18 | }
   19 | 
   20 | // ReceiptDigest is the AUTHORITATIVE identity of the signed artifact a
   21 | // Receipt represents, computed by this store from the receipt IT verified —
   22 | // never by a caller re-hashing a copy or a conversion of a Receipt value.
   23 | //
   24 | // This is a structural fix, not merely a documented convention: it is a
   25 | // STORE METHOD, reachable only by calling into a store's own verified read
   26 | // (Receipt below), so a caller can never obtain "the artifact's digest" for
   27 | // an id this store did not itself verify by constructing a fake/converted
   28 | // Receipt and hashing it directly — there is no such shortcut in this
   29 | // contract. A second store implementation (e.g. a native macOS adapter,
   30 | // RULING-431 §2) with its own signing scheme must implement its own
   31 | // ReceiptDigest, sourced from whatever IT verified, and can never satisfy
   32 | // this by converting its receipt into a localci.Receipt and calling this
   33 | // same method on borrowed data — that would still be "recompute from a
   34 | // converted struct," the exact failure this method exists to close.
   35 | //
   36 | // For THIS store, the value is defined as "sha256:" + Digest(r) for the
   37 | // SAME Receipt value Receipt(id) returns — byte-for-byte the computation
   38 | // internal/delivery/local_ci.go's PublishCIReceipt/publishCI already
   39 | // performed inline before this method existed, so every already-published
   40 | // digest, every ci.receipt_superseded comparison, and every publication
   41 | // record filed under it are UNCHANGED. This is a refactor of WHERE the
   42 | // computation lives (into the store that verified the artifact), never a
   43 | // change to WHAT it computes for this store.
   44 | //
   45 | // LOAD-BEARING DEPENDENCY (Master's verified finding, 2026-09-10): calling
   46 | // this method AFTER a caller's own, separate Receipt(id) call — rather than
   47 | // using ReceiptWithDigest above — is correct ONLY because receipt.json is
   48 | // write-once, enforced in code at runner.go:73 (Run refuses to execute when
   49 | // a receipt.json already exists) and recovery.go:120 (Recover will not
   50 | // overwrite an existing receipt). Those two guards are what makes two
   51 | // independent reads of the same id return byte-identical structs. If either
   52 | // guard is ever relaxed — for a plausible reason like repairing a corrupt
   53 | // receipt — a caller holding an older separately-read Receipt could publish
   54 | // a body whose fields describe a DIFFERENT read than this method's digest,
   55 | // and nothing in this package or internal/delivery would notice. Prefer
   56 | // ReceiptWithDigest wherever a caller needs both values from one id in one
   57 | // flow; this method exists for callers that only ever need the digest
   58 | // alone, where that dependency is the accepted cost of a narrower call.
   59 | func (s Store) ReceiptDigest(id string) (string, error) {
   60 | 	r, err := s.Receipt(id)
   61 | 	if err != nil {
   62 | 		return "", err
   63 | 	}
   64 | 	return "sha256:" + Digest(r), nil
   65 | }
````````

## SOURCE internal/localci/receipt_digest_test.go

Original bytes: 5786; SHA256 `8f10d4965249c54ca5515594553a87daeda7475972ca464468981af220f1abea`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"crypto/ed25519"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"strings"
    8 | 	"testing"
    9 | 	"time"
   10 | )
   11 | 
   12 | // EXECUTION BOUNDARY (RULING-435): this file is a pure in-process Go unit
   13 | // test. It writes only inside t.TempDir(), sends no signal to any process,
   14 | // kills nothing, and mutates no host account, group, or launchd domain.
   15 | // Written and gofmt/go-vet-checked this session but NOT executed here — per
   16 | // the post-incident execution boundary, `go test` runs only in Principal's
   17 | // isolated worker.
   18 | 
   19 | // receiptDigestFixture builds a store with one real, signed, disk-persisted
   20 | // receipt, using only this package's own exported surface plus the same
   21 | // portable Colima-reference trick localci_test.go's own fixture() helper
   22 | // uses (a real, always-present system binary as the Plan's executor
   23 | // reference) so Store.Install/Store.Receipt's real validation path runs
   24 | // unmodified.
   25 | func receiptDigestFixture(t *testing.T) (Store, string) {
   26 | 	t.Helper()
   27 | 	root, err := filepath.EvalSymlinks(t.TempDir())
   28 | 	if err != nil {
   29 | 		t.Fatal(err)
   30 | 	}
   31 | 	if err := os.Chmod(root, 0700); err != nil {
   32 | 		t.Fatal(err)
   33 | 	}
   34 | 	s := Store{Root: root}
   35 | 	binary, err := filepath.EvalSymlinks("/usr/bin/true")
   36 | 	if err != nil {
   37 | 		t.Fatal(err)
   38 | 	}
   39 | 	contents, err := os.ReadFile(binary)
   40 | 	if err != nil {
   41 | 		t.Fatal(err)
   42 | 	}
   43 | 	digest := strings.Repeat("a", 64)
   44 | 	plan := Plan{Schema: "zeo.ci-plan/v1", ID: "go", Repository: "fixture/repo", RepositoryPath: root, CheckName: "ci/zeo/go", Profile: "zeoci", WorkerBinary: ".local/bin/woodpecker-cli", WorkerSHA256: digest, Image: "sha256:" + digest, Commands: []string{"true"}, TimeoutSeconds: 1}
   45 | 	plan.Colima.Path = binary
   46 | 	plan.Colima.SHA256 = BytesDigest(contents)
   47 | 	if err := s.Install(plan); err != nil {
   48 | 		t.Fatal(err)
   49 | 	}
   50 | 	// Fixture repair (Principal's real isolated gate, request 08fe4d65...,
   51 | 	// falsified the ORIGINAL fixture here): HeadSHA must be lowercase hex
   52 | 	// (shaPattern, model.go:21) -- "h" is not a hex digit, and it must
   53 | 	// differ from BaseSHA's own valid "b" repeat to actually exercise two
   54 | 	// distinct SHA fields rather than coincide with one by accident.
   55 | 	// CreatedAt must be non-zero (Request.Validate, model.go:87) -- calling
   56 | 	// .UTC() on a zero time.Time returns a zero time.Time, it does not
   57 | 	// mint a real timestamp. Fixed timestamp, not time.Now(), for
   58 | 	// determinism.
   59 | 	fixtureTime := time.Date(2026, 1, 1, 0, 0, 0, 0, time.UTC)
   60 | 	request := Request{Schema: "zeo.ci-request/v1", PlanID: plan.ID, PlanDigest: Digest(plan), Repository: plan.Repository, HeadSHA: strings.Repeat("c", 40), BaseSHA: strings.Repeat("b", 40), Generation: "frozen1", CreatedAt: fixtureTime}
   61 | 	request.ID = request.Key()
   62 | 	dir := s.dir("requests", request.ID)
   63 | 	if err := os.MkdirAll(dir, 0700); err != nil {
   64 | 		t.Fatal(err)
   65 | 	}
   66 | 	request.SourceDigest = BytesDigest([]byte("fixture-source"))
   67 | 	if err := request.Validate(); err != nil {
   68 | 		t.Fatal(err)
   69 | 	}
   70 | 	if err := write(filepath.Join(dir, "request.json"), request); err != nil {
   71 | 		t.Fatal(err)
   72 | 	}
   73 | 	if err := writeBlob(filepath.Join(dir, "source.bundle"), []byte("fixture-source")); err != nil {
   74 | 		t.Fatal(err)
   75 | 	}
   76 | 	// StartedAt must be non-zero and CompletedAt must not be before
   77 | 	// StartedAt (Receipt.Verify, model.go:111) -- the original fixture set
   78 | 	// neither, leaving both zero, which also made CompletedAt.Before(StartedAt)
   79 | 	// trivially false only because IsZero() was already going to refuse
   80 | 	// first. Ordered, non-zero, deterministic: CompletedAt one minute after
   81 | 	// StartedAt.
   82 | 	code := 0
   83 | 	receipt := Receipt{Schema: "zeo.ci-receipt/v1", Request: request, PlanDigest: Digest(plan), Executor: "woodpecker-local-colima-zeoci", Image: plan.Image, WorkerSHA256: plan.WorkerSHA256, State: "PASSED", ExitCode: &code, StartedAt: fixtureTime, CompletedAt: fixtureTime.Add(time.Minute)}
   84 | 	receipt.LogDigest = BytesDigest([]byte("fixture-log"))
   85 | 	if err := writeBlob(filepath.Join(dir, "output.log"), []byte("fixture-log")); err != nil {
   86 | 		t.Fatal(err)
   87 | 	}
   88 | 	receipt.LogBytes = int64(len("fixture-log"))
   89 | 	key, err := s.key()
   90 | 	if err != nil {
   91 | 		t.Fatal(err)
   92 | 	}
   93 | 	receipt.Signature = ed25519.Sign(key, receipt.signingBytes())
   94 | 	if err := receipt.Verify(key.Public().(ed25519.PublicKey), plan); err != nil {
   95 | 		t.Fatal(err)
   96 | 	}
   97 | 	if err := write(filepath.Join(dir, "receipt.json"), receipt); err != nil {
   98 | 		t.Fatal(err)
   99 | 	}
  100 | 	return s, request.ID
  101 | }
  102 | 
  103 | // TestReceiptDigestMatchesLegacyInlineComputation is the byte-equality proof
  104 | // Master's ruling demanded: ReceiptDigest's value for a real, signed,
  105 | // disk-persisted receipt must equal EXACTLY what
  106 | // internal/delivery/local_ci.go's publishCI computed inline before this
  107 | // method existed ("sha256:" + Digest(r), for the SAME Receipt value
  108 | // Receipt(id) returns) — a pure refactor of WHERE the computation lives,
  109 | // never a change to WHAT it computes for this store. Two SEPARATE calls to
  110 | // Receipt(id) are compared against a SEPARATE call to ReceiptDigest(id) to
  111 | // prove the value is reproducible across calls, not merely self-consistent
  112 | // within one.
  113 | func TestReceiptDigestMatchesLegacyInlineComputation(t *testing.T) {
  114 | 	s, id := receiptDigestFixture(t)
  115 | 	r1, err := s.Receipt(id)
  116 | 	if err != nil {
  117 | 		t.Fatal(err)
  118 | 	}
  119 | 	legacyStyle := "sha256:" + Digest(r1)
  120 | 
  121 | 	got, err := s.ReceiptDigest(id)
  122 | 	if err != nil {
  123 | 		t.Fatal(err)
  124 | 	}
  125 | 	if got != legacyStyle {
  126 | 		t.Fatalf("ReceiptDigest changed the published value: got %s, want the legacy inline computation %s", got, legacyStyle)
  127 | 	}
  128 | 
  129 | 	// A second, fully independent Receipt(id) call (rather than reusing r1)
  130 | 	// must still agree, proving the value is reproducible from disk, not an
  131 | 	// artifact of one particular in-memory struct.
  132 | 	r2, err := s.Receipt(id)
  133 | 	if err != nil {
  134 | 		t.Fatal(err)
  135 | 	}
  136 | 	if "sha256:"+Digest(r2) != got {
  137 | 		t.Fatal("Receipt(id) is not deterministic across calls -- the byte-equality proof's own precondition failed")
  138 | 	}
  139 | }
````````

## SOURCE internal/localci/recovery.go

Original bytes: 6323; SHA256 `8afa31a8fcfe14ba62a6c837f3a7b2670b3737fb7a8a47e224585c7099e108f6`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"crypto/ed25519"
    7 | 	"errors"
    8 | 	"os"
    9 | 	"strconv"
   10 | 	"strings"
   11 | 	"time"
   12 | 
   13 | 	"golang.org/x/sys/unix"
   14 | )
   15 | 
   16 | // Recovery retains the original uncertain receipt and names the independently
   17 | // observed terminal outcome. A retry is observation only, never execution.
   18 | type Recovery struct {
   19 | 	Schema         string  `json:"schema"`
   20 | 	OriginalDigest string  `json:"original_digest"`
   21 | 	Receipt        Receipt `json:"receipt"`
   22 | }
   23 | 
   24 | type recoveredOutcome struct {
   25 | 	Code int
   26 | 	Log  []byte
   27 | }
   28 | type recoveryObserver func(context.Context, Plan, Request) (recoveredOutcome, error)
   29 | 
   30 | func (s Store) Recover(ctx context.Context, id string) (Receipt, error) {
   31 | 	return s.recover(ctx, id, observeWoodpecker)
   32 | }
   33 | func (s Store) recover(ctx context.Context, id string, observe recoveryObserver) (Receipt, error) {
   34 | 	var empty Receipt
   35 | 	r, err := s.Request(id)
   36 | 	if err != nil {
   37 | 		return empty, err
   38 | 	}
   39 | 	p, err := s.Plan(r.PlanID)
   40 | 	if err != nil {
   41 | 		return empty, err
   42 | 	}
   43 | 	lock, err := os.OpenFile(s.dir("requests", id, "run.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
   44 | 	if err != nil {
   45 | 		return empty, err
   46 | 	}
   47 | 	defer lock.Close()
   48 | 	if unix.Flock(int(lock.Fd()), unix.LOCK_EX|unix.LOCK_NB) != nil {
   49 | 		return empty, errors.New("ci.already_running")
   50 | 	}
   51 | 	defer unix.Flock(int(lock.Fd()), unix.LOCK_UN)
   52 | 	current, currentErr := s.Receipt(id)
   53 | 	if currentErr == nil && current.State != "UNKNOWN" {
   54 | 		return current, nil
   55 | 	}
   56 | 	var intent Request
   57 | 	if read(s.dir("requests", id, "intent.json"), &intent) != nil || Digest(intent) != Digest(r) {
   58 | 		return empty, errors.New("ci.recovery_intent_invalid")
   59 | 	}
   60 | 	original := "intent:" + Digest(intent)
   61 | 	started := r.CreatedAt
   62 | 	if currentErr == nil {
   63 | 		original = "receipt:" + Digest(current)
   64 | 		started = current.StartedAt
   65 | 	} else {
   66 | 		// A malformed receipt is not an interrupted write to be silently replaced.
   67 | 		for _, name := range []string{"receipt.json", "recovery.json"} {
   68 | 			if _, e := os.Lstat(s.dir("requests", id, name)); !os.IsNotExist(e) {
   69 | 				return empty, errors.New("ci.recovery_evidence_unreadable")
   70 | 			}
   71 | 		}
   72 | 	}
   73 | 	observed, err := observe(ctx, p, r)
   74 | 	if err != nil {
   75 | 		return empty, err
   76 | 	}
   77 | 	if observed.Code < 0 || observed.Code > 255 || len(observed.Log) > maxLogBytes {
   78 | 		return empty, errors.New("ci.recovery_outcome_invalid")
   79 | 	}
   80 | 	state := "FAILED"
   81 | 	if observed.Code == 0 {
   82 | 		state = "PASSED"
   83 | 	}
   84 | 	result := Receipt{Schema: "zeo.ci-receipt/v1", Request: r, PlanDigest: r.PlanDigest, Executor: p.executorIdentity(), Image: p.Image, WorkerSHA256: p.WorkerSHA256, State: state, ExitCode: &observed.Code, StartedAt: started, CompletedAt: time.Now().UTC(), LogDigest: BytesDigest(observed.Log), LogBytes: int64(len(observed.Log))}
   85 | 	key, err := s.key()
   86 | 	if err != nil {
   87 | 		return empty, err
   88 | 	}
   89 | 	result.Signature = ed25519.Sign(key, result.signingBytes())
   90 | 	if err := result.Verify(key.Public().(ed25519.PublicKey), p); err != nil {
   91 | 		return empty, err
   92 | 	}
   93 | 	if err := writeBlob(s.dir("requests", id, "recovered.log"), observed.Log); err != nil {
   94 | 		return empty, err
   95 | 	}
   96 | 	if err := write(s.dir("requests", id, "recovery.json"), Recovery{Schema: "zeo.ci-recovery/v1", OriginalDigest: original, Receipt: result}); err != nil {
   97 | 		return empty, err
   98 | 	}
   99 | 	return s.Receipt(id)
  100 | }
  101 | 
  102 | func (s Store) recoveredReceipt(id string, request Request, p Plan) (Receipt, error) {
  103 | 	return s.recoveredReceiptWithKey(id, request, p, s.PublicKey)
  104 | }
  105 | 
  106 | func (s Store) recoveredReceiptWithKey(id string, request Request, p Plan, publicKey func() (ed25519.PublicKey, error)) (Receipt, error) {
  107 | 	var recovery Recovery
  108 | 	if err := read(s.dir("requests", id, "recovery.json"), &recovery); err != nil {
  109 | 		return Receipt{}, err
  110 | 	}
  111 | 	original := ""
  112 | 	var old Receipt
  113 | 	if err := read(s.dir("requests", id, "receipt.json"), &old); err == nil {
  114 | 		pub, e := publicKey()
  115 | 		if e != nil || old.Verify(pub, p) != nil || old.State != "UNKNOWN" || Digest(old.Request) != Digest(request) {
  116 | 			return Receipt{}, errors.New("ci.recovery_original_invalid")
  117 | 		}
  118 | 		data, e := readBlob(s.dir("requests", id, "output.log"), maxLogBytes)
  119 | 		if e != nil || BytesDigest(data) != old.LogDigest || int64(len(data)) != old.LogBytes {
  120 | 			return Receipt{}, errors.New("ci.recovery_original_log_changed")
  121 | 		}
  122 | 		original = "receipt:" + Digest(old)
  123 | 	} else {
  124 | 		if _, e := os.Lstat(s.dir("requests", id, "receipt.json")); !os.IsNotExist(e) {
  125 | 			return Receipt{}, errors.New("ci.recovery_original_unreadable")
  126 | 		}
  127 | 		var intent Request
  128 | 		if read(s.dir("requests", id, "intent.json"), &intent) != nil || Digest(intent) != Digest(request) {
  129 | 			return Receipt{}, errors.New("ci.recovery_intent_invalid")
  130 | 		}
  131 | 		original = "intent:" + Digest(intent)
  132 | 	}
  133 | 	pub, err := publicKey()
  134 | 	if err != nil {
  135 | 		return Receipt{}, err
  136 | 	}
  137 | 	r := recovery.Receipt
  138 | 	if recovery.Schema != "zeo.ci-recovery/v1" || recovery.OriginalDigest != original || Digest(r.Request) != Digest(request) || r.State == "UNKNOWN" || r.Verify(pub, p) != nil {
  139 | 		return Receipt{}, errors.New("ci.recovery_invalid")
  140 | 	}
  141 | 	data, err := readBlob(s.dir("requests", id, "recovered.log"), maxLogBytes)
  142 | 	if err != nil || BytesDigest(data) != r.LogDigest || int64(len(data)) != r.LogBytes {
  143 | 		return Receipt{}, errors.New("ci.recovery_log_changed")
  144 | 	}
  145 | 	return r, nil
  146 | }
  147 | 
  148 | func observeWoodpecker(ctx context.Context, p Plan, r Request) (recoveredOutcome, error) {
  149 | 	var result recoveredOutcome
  150 | 	if err := p.Validate(); err != nil {
  151 | 		return result, err
  152 | 	}
  153 | 	// The outcome is created only after the controller closes worker.log. Neither
  154 | 	// file is mounted into the candidate container. Never interpret its stdout.
  155 | 	raw, err := vmCommand(ctx, p, `set -eu
  156 |  job="$HOME/zeo-ci-jobs/$1"
  157 |  test ! -L "$job"
  158 |  test -f "$job/outcome"
  159 |  test ! -L "$job/outcome"
  160 |  test "$(sha256sum "$job/source.bundle" | cut -d ' ' -f1)" = "$2"
  161 |  test ! -L "$job/worker.log"
  162 |  test "$(wc -c < "$job/worker.log")" -le 67108864
  163 |  cat "$job/outcome"
  164 |  cat "$job/worker.log"`, r.ID, r.SourceDigest).Output()
  165 | 	if err != nil {
  166 | 		return result, errors.New("ci.recovery_outcome_unavailable")
  167 | 	}
  168 | 	first, log, ok := bytes.Cut(raw, []byte("\n"))
  169 | 	if !ok {
  170 | 		return result, errors.New("ci.recovery_outcome_invalid")
  171 | 	}
  172 | 	code, err := strconv.Atoi(strings.TrimSpace(string(first)))
  173 | 	if err != nil || code < 0 || code > 255 || len(log) > maxLogBytes {
  174 | 		return result, errors.New("ci.recovery_outcome_invalid")
  175 | 	}
  176 | 	return recoveredOutcome{Code: code, Log: log}, nil
  177 | }
````````

## SOURCE internal/localci/recovery_test.go

Original bytes: 3988; SHA256 `53ef3d6a6aea5eebc6520986f8d1cb994044de2756d89e285a05f631e19e8ab9`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"io"
    7 | 	"os"
    8 | 	"strings"
    9 | 	"testing"
   10 | )
   11 | 
   12 | func TestRecoveryObservesOnceAndPreservesOriginalUncertainty(t *testing.T) {
   13 | 	for _, intentOnly := range []bool{false, true} {
   14 | 		t.Run(map[bool]string{false: "uncertain receipt", true: "interrupted host"}[intentOnly], func(t *testing.T) {
   15 | 			s, _, r := fixture(t)
   16 | 			if intentOnly {
   17 | 				if err := write(s.dir("requests", r.ID, "intent.json"), r); err != nil {
   18 | 					t.Fatal(err)
   19 | 				}
   20 | 			} else {
   21 | 				if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return errors.New("lost transport") }); err != nil {
   22 | 					t.Fatal(err)
   23 | 				}
   24 | 			}
   25 | 			original, _ := os.ReadFile(s.dir("requests", r.ID, "receipt.json"))
   26 | 			calls := 0
   27 | 			observe := func(context.Context, Plan, Request) (recoveredOutcome, error) {
   28 | 				calls++
   29 | 				return recoveredOutcome{Code: 0, Log: []byte("controller completed\n")}, nil
   30 | 			}
   31 | 			for i := 0; i < 2; i++ {
   32 | 				receipt, err := s.recover(context.Background(), r.ID, observe)
   33 | 				if err != nil || receipt.State != "PASSED" {
   34 | 					t.Fatal(receipt, err)
   35 | 				}
   36 | 			}
   37 | 			if calls != 1 {
   38 | 				t.Fatal("completed outcome observed twice", calls)
   39 | 			}
   40 | 			after, _ := os.ReadFile(s.dir("requests", r.ID, "receipt.json"))
   41 | 			if string(after) != string(original) {
   42 | 				t.Fatal("original replaced")
   43 | 			}
   44 | 			if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error {
   45 | 				t.Fatal("recovered job rerun")
   46 | 				return nil
   47 | 			}); err != nil {
   48 | 				t.Fatal(err)
   49 | 			}
   50 | 			if err := os.WriteFile(s.dir("requests", r.ID, "recovered.log"), []byte("changed"), 0600); err != nil {
   51 | 				t.Fatal(err)
   52 | 			}
   53 | 			if _, err := s.Receipt(r.ID); err == nil {
   54 | 				t.Fatal("tampered recovery accepted")
   55 | 			}
   56 | 		})
   57 | 	}
   58 | }
   59 | func TestRecoveryUnavailableDoesNotExecuteOrEraseEvidence(t *testing.T) {
   60 | 	s, _, r := fixture(t)
   61 | 	if err := write(s.dir("requests", r.ID, "intent.json"), r); err != nil {
   62 | 		t.Fatal(err)
   63 | 	}
   64 | 	_, err := s.recover(context.Background(), r.ID, func(context.Context, Plan, Request) (recoveredOutcome, error) {
   65 | 		return recoveredOutcome{}, errors.New("still running")
   66 | 	})
   67 | 	if err == nil {
   68 | 		t.Fatal("missing outcome accepted")
   69 | 	}
   70 | 	if _, err := os.Stat(s.dir("requests", r.ID, "recovery.json")); !os.IsNotExist(err) {
   71 | 		t.Fatal("invented recovery")
   72 | 	}
   73 | 	if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error {
   74 | 		t.Fatal("uncertain job rerun")
   75 | 		return nil
   76 | 	}); err == nil {
   77 | 		t.Fatal("lost intent forgotten")
   78 | 	}
   79 | }
   80 | func TestHistoricalReceiptDoesNotRequireInstalledExecutor(t *testing.T) {
   81 | 	s, p, r := fixture(t)
   82 | 	receipt, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return &completedExecution{Code: 0} })
   83 | 	if err != nil {
   84 | 		t.Fatal(err)
   85 | 	}
   86 | 	// Shape validation permits historical pins; execution still verifies bytes.
   87 | 	p.Colima.Path = "/definitely-not-an-installed-colima"
   88 | 	if p.validateShape() != nil || p.Validate() == nil {
   89 | 		t.Fatal("shape and execution validation not separated")
   90 | 	}
   91 | 	stored, err := s.Receipt(r.ID)
   92 | 	if err != nil || Digest(stored) != Digest(receipt) {
   93 | 		t.Fatal(err)
   94 | 	}
   95 | }
   96 | func TestRecoveryMalformedOriginalAndOutcomeFailClosed(t *testing.T) {
   97 | 	for _, kind := range []string{"receipt", "outcome"} {
   98 | 		t.Run(kind, func(t *testing.T) {
   99 | 			s, _, r := fixture(t)
  100 | 			if err := write(s.dir("requests", r.ID, "intent.json"), r); err != nil {
  101 | 				t.Fatal(err)
  102 | 			}
  103 | 			if kind == "receipt" {
  104 | 				if err := os.WriteFile(s.dir("requests", r.ID, "receipt.json"), []byte("{"), 0600); err != nil {
  105 | 					t.Fatal(err)
  106 | 				}
  107 | 			}
  108 | 			_, err := s.recover(context.Background(), r.ID, func(context.Context, Plan, Request) (recoveredOutcome, error) {
  109 | 				if kind == "receipt" {
  110 | 					t.Fatal("observed through corrupted evidence")
  111 | 				}
  112 | 				return recoveredOutcome{Code: 256, Log: []byte(strings.Repeat("x", 2))}, nil
  113 | 			})
  114 | 			if err == nil {
  115 | 				t.Fatal("invalid recovery accepted")
  116 | 			}
  117 | 		})
  118 | 	}
  119 | }
````````

## SOURCE internal/localci/retirement.go

Original bytes: 5988; SHA256 `73e9ef402937ed25ae173544d473f59c6362cbdd090e105397d7c966535582f6`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"os"
    7 | 	"path/filepath"
    8 | 	"strconv"
    9 | 	"time"
   10 | 
   11 | 	"golang.org/x/sys/unix"
   12 | )
   13 | 
   14 | // Retire removes only the completed guest checkout. Signed host receipts,
   15 | // source bundles, original logs and recovery history remain available.
   16 | type Retirement struct {
   17 | 	RequestID     string    `json:"request_id"`
   18 | 	ReceiptDigest string    `json:"receipt_digest"`
   19 | 	RetiredAt     time.Time `json:"retired_at"`
   20 | 	// Absent on historical completions, preserving their canonical bytes.
   21 | 	Helper *RetirementHelper `json:"retirement_helper,omitempty"`
   22 | }
   23 | 
   24 | func (s Store) Retire(ctx context.Context, id string) (Retirement, error) {
   25 | 	return s.retireWithHelper(ctx, id, nil, retireGuestWithHelper)
   26 | }
   27 | 
   28 | // RetireWithHelper binds an independently admitted helper to this retirement.
   29 | // It is useful for terminal jobs whose original plans predate helper pins.
   30 | func (s Store) RetireWithHelper(ctx context.Context, id string, helper RetirementHelper) (Retirement, error) {
   31 | 	return s.retireWithHelper(ctx, id, &helper, retireGuestWithHelper)
   32 | }
   33 | 
   34 | func (s Store) retire(ctx context.Context, id string, remove func(context.Context, Plan, Receipt) error) (Retirement, error) {
   35 | 	return s.retireWithHelper(ctx, id, nil, func(ctx context.Context, p Plan, r Receipt, _ RetirementHelper) error {
   36 | 		return remove(ctx, p, r)
   37 | 	})
   38 | }
   39 | 
   40 | func (s Store) retireWithHelper(ctx context.Context, id string, supplied *RetirementHelper, remove func(context.Context, Plan, Receipt, RetirementHelper) error) (Retirement, error) {
   41 | 	var result Retirement
   42 | 	if supplied != nil {
   43 | 		if err := supplied.validate(); err != nil {
   44 | 			return result, err
   45 | 		}
   46 | 	}
   47 | 	receipt, err := s.Receipt(id)
   48 | 	if err != nil || receipt.State == "UNKNOWN" || receipt.ExitCode == nil {
   49 | 		return result, errors.New("ci.retirement_requires_terminal_receipt")
   50 | 	}
   51 | 	lock, err := os.OpenFile(s.dir("requests", id, "run.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
   52 | 	if err != nil {
   53 | 		return result, err
   54 | 	}
   55 | 	defer lock.Close()
   56 | 	if unix.Flock(int(lock.Fd()), unix.LOCK_EX|unix.LOCK_NB) != nil {
   57 | 		return result, errors.New("ci.already_running")
   58 | 	}
   59 | 	defer unix.Flock(int(lock.Fd()), unix.LOCK_UN)
   60 | 	// Revalidate signed request/plan/receipt/log evidence while holding the same
   61 | 	// exclusion lock as run/recovery. A helper reference grants no evidence bypass.
   62 | 	receipt, err = s.Receipt(id)
   63 | 	if err != nil || receipt.State == "UNKNOWN" || receipt.ExitCode == nil {
   64 | 		return result, errors.New("ci.retirement_requires_terminal_receipt")
   65 | 	}
   66 | 	p, err := s.Plan(receipt.Request.PlanID)
   67 | 	if err != nil || Digest(p) != receipt.PlanDigest {
   68 | 		return result, errors.New("ci.retirement_plan_changed")
   69 | 	}
   70 | 	path := s.dir("requests", id, "retirement.json")
   71 | 	if err := read(path, &result); err == nil {
   72 | 		if result.RequestID != id || result.ReceiptDigest != Digest(receipt) || result.RetiredAt.IsZero() {
   73 | 			return Retirement{}, errors.New("ci.retirement_changed")
   74 | 		}
   75 | 		if err := retirementIntentMatches(filepath.Join(filepath.Dir(path), "retirement-intent.json"), id, result.ReceiptDigest, result.Helper); err != nil {
   76 | 			return Retirement{}, err
   77 | 		}
   78 | 		if result.Helper != nil {
   79 | 			if err := result.Helper.validate(); err != nil {
   80 | 				return Retirement{}, errors.New("ci.retirement_changed")
   81 | 			}
   82 | 			if p.GuestHelperBinary != "" || p.GuestHelperSHA256 != "" {
   83 | 				return Retirement{}, errors.New("ci.retirement_changed")
   84 | 			}
   85 | 			if supplied != nil && *supplied != *result.Helper {
   86 | 				return Retirement{}, errors.New("ci.retirement_helper_mismatch")
   87 | 			}
   88 | 		} else if supplied != nil {
   89 | 			// A historical completion without a recorded helper cannot attest a
   90 | 			// newly supplied pin. Omit the pin to replay it without any execution.
   91 | 			if planRetirementHelper(p) != *supplied {
   92 | 				return Retirement{}, errors.New("ci.retirement_helper_mismatch")
   93 | 			}
   94 | 		}
   95 | 		return result, nil
   96 | 	} else if _, statErr := os.Lstat(path); !os.IsNotExist(statErr) {
   97 | 		return result, errors.New("ci.retirement_unreadable")
   98 | 	}
   99 | 	helper, separate, err := resolveRetirementHelper(p, supplied)
  100 | 	if err != nil {
  101 | 		return result, err
  102 | 	}
  103 | 	intent := map[string]any{"request_id": id, "receipt_digest": Digest(receipt)}
  104 | 	if separate {
  105 | 		intent["retirement_helper"] = helper
  106 | 	}
  107 | 	if err := write(filepath.Join(filepath.Dir(path), "retirement-intent.json"), intent); err != nil {
  108 | 		return result, err
  109 | 	}
  110 | 	if err := remove(ctx, p, receipt, helper); err != nil {
  111 | 		return result, err
  112 | 	}
  113 | 	result = Retirement{RequestID: id, ReceiptDigest: Digest(receipt), RetiredAt: time.Now().UTC()}
  114 | 	if separate {
  115 | 		result.Helper = &helper
  116 | 	}
  117 | 	return result, write(path, result)
  118 | }
  119 | 
  120 | // The installed Go helper owns evidence, mount-overlap and removal checks.
  121 | // Verify the open executable's bytes, then execute that same descriptor; a
  122 | // concurrent atomic installer rename cannot substitute a different executable.
  123 | const retireGuestScript = `set -eu
  124 |  test -f "$1"
  125 |  test ! -L "$1"
  126 |  test -x "$1"
  127 |  exec 3< "$1"
  128 |  test -f /proc/self/fd/3
  129 |  test "$(sha256sum /proc/self/fd/3 | cut -d ' ' -f1)" = "$2"
  130 |  exec /proc/self/fd/3 retire "$3" "$4" "$5"
  131 | `
  132 | 
  133 | func retireGuest(ctx context.Context, p Plan, receipt Receipt) error {
  134 | 	return retireGuestWithHelper(ctx, p, receipt, planRetirementHelper(p))
  135 | }
  136 | 
  137 | func retireGuestWithHelper(ctx context.Context, p Plan, receipt Receipt, helper RetirementHelper) error {
  138 | 	if err := p.Validate(); err != nil {
  139 | 		return err
  140 | 	}
  141 | 	if _, _, err := resolveRetirementHelper(p, &helper); err != nil {
  142 | 		return err
  143 | 	}
  144 | 	if !digestPattern.MatchString(receipt.Request.ID) || !digestPattern.MatchString(receipt.Request.SourceDigest) || receipt.ExitCode == nil || *receipt.ExitCode < 0 || *receipt.ExitCode > 255 {
  145 | 		return errors.New("ci.retirement_invalid")
  146 | 	}
  147 | 	retireCtx, cancel := context.WithTimeout(ctx, 180*time.Second)
  148 | 	defer cancel()
  149 | 	cmd := vmCommand(retireCtx, p, retireGuestScript, helper.Binary, helper.SHA256, receipt.Request.ID, receipt.Request.SourceDigest, strconv.Itoa(*receipt.ExitCode))
  150 | 	if err := cmd.Run(); err != nil {
  151 | 		return errors.New("ci.guest_retirement_refused")
  152 | 	}
  153 | 	return nil
  154 | }
````````

## SOURCE internal/localci/retirement_binding.go

Original bytes: 2225; SHA256 `265848c7ae5614cff7d8158202ab2d706fb34c583fb2d7e88437f08ac4a8dc70`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"os"
    6 | )
    7 | 
    8 | // RetirementHelper is an explicitly admitted executable reference for retirement
    9 | // only. It does not amend the immutable execution plan or its signed receipt.
   10 | type RetirementHelper struct {
   11 | 	Binary string `json:"binary"`
   12 | 	SHA256 string `json:"sha256"`
   13 | }
   14 | 
   15 | func (h RetirementHelper) validate() error {
   16 | 	return (Plan{GuestHelperBinary: h.Binary, GuestHelperSHA256: h.SHA256}).validateGuestHelper()
   17 | }
   18 | 
   19 | func planRetirementHelper(p Plan) RetirementHelper {
   20 | 	return RetirementHelper{Binary: p.GuestHelperBinary, SHA256: p.GuestHelperSHA256}
   21 | }
   22 | 
   23 | // Resolve the helper without modifying p. Existing plan pins cannot be replaced.
   24 | func resolveRetirementHelper(p Plan, supplied *RetirementHelper) (RetirementHelper, bool, error) {
   25 | 	if supplied != nil {
   26 | 		if err := supplied.validate(); err != nil {
   27 | 			return RetirementHelper{}, false, err
   28 | 		}
   29 | 	}
   30 | 	pinned := planRetirementHelper(p)
   31 | 	if pinned.Binary != "" || pinned.SHA256 != "" {
   32 | 		if err := pinned.validate(); err != nil {
   33 | 			return RetirementHelper{}, false, err
   34 | 		}
   35 | 		if supplied != nil && *supplied != pinned {
   36 | 			return RetirementHelper{}, false, errors.New("ci.retirement_helper_mismatch")
   37 | 		}
   38 | 		return pinned, false, nil
   39 | 	}
   40 | 	if supplied == nil {
   41 | 		return RetirementHelper{}, false, errors.New("ci.guest_helper_reference_invalid")
   42 | 	}
   43 | 	return *supplied, true, nil
   44 | }
   45 | 
   46 | func retirementIntentMatches(path, id, receiptDigest string, helper *RetirementHelper) error {
   47 | 	var intent struct {
   48 | 		RequestID     string            `json:"request_id"`
   49 | 		ReceiptDigest string            `json:"receipt_digest"`
   50 | 		Helper        *RetirementHelper `json:"retirement_helper,omitempty"`
   51 | 	}
   52 | 	if err := read(path, &intent); err != nil {
   53 | 		if _, statErr := os.Lstat(path); os.IsNotExist(statErr) && helper == nil {
   54 | 			// Historical completions may predate a retained intent. Replaying
   55 | 			// those records performs no guest operation and adds no new pin.
   56 | 			return nil
   57 | 		}
   58 | 		return errors.New("ci.retirement_intent_changed")
   59 | 	}
   60 | 	if intent.RequestID != id || intent.ReceiptDigest != receiptDigest || (intent.Helper == nil) != (helper == nil) || (helper != nil && *intent.Helper != *helper) {
   61 | 		return errors.New("ci.retirement_intent_changed")
   62 | 	}
   63 | 	return nil
   64 | }
````````

## SOURCE internal/localci/retirement_binding_test.go

Original bytes: 10413; SHA256 `5938b0bd0b99b2b16ebb77db8c5bfe188e0dd5ab4ade5ed113fbc7dd655e5fa0`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"encoding/json"
    7 | 	"errors"
    8 | 	"io"
    9 | 	"os"
   10 | 	"strings"
   11 | 	"testing"
   12 | 	"time"
   13 | 
   14 | 	"golang.org/x/sys/unix"
   15 | )
   16 | 
   17 | func TestSeparateRetirementPinPreservesLegacyEvidenceAndFreezesRetries(t *testing.T) {
   18 | 	s, p, request := fixture(t)
   19 | 	receipt, err := s.run(context.Background(), request.ID, func(_ context.Context, _ Plan, _ Request, _ []byte, w io.Writer) error {
   20 | 		_, _ = io.WriteString(w, "retained execution evidence\n")
   21 | 		return &completedExecution{Code: 0}
   22 | 	})
   23 | 	if err != nil {
   24 | 		t.Fatal(err)
   25 | 	}
   26 | 	paths := []string{s.dir("plans", p.ID+".json"), s.dir("requests", request.ID, "request.json"), s.dir("requests", request.ID, "receipt.json"), s.dir("requests", request.ID, "source.bundle"), s.dir("requests", request.ID, "output.log")}
   27 | 	before := make(map[string][]byte)
   28 | 	for _, path := range paths {
   29 | 		before[path], err = os.ReadFile(path)
   30 | 		if err != nil {
   31 | 			t.Fatal(err)
   32 | 		}
   33 | 	}
   34 | 	helper := RetirementHelper{Binary: "/home/fixture/.local/bin/zeo-ci-guest", SHA256: strings.Repeat("c", 64)}
   35 | 	calls := 0
   36 | 	remove := func(_ context.Context, original Plan, originalReceipt Receipt, h RetirementHelper) error {
   37 | 		calls++
   38 | 		if Digest(original) != Digest(p) || original.GuestHelperBinary != "" || Digest(originalReceipt) != Digest(receipt) || h != helper {
   39 | 			t.Fatal("retirement mutated original authority or lost the explicit pin")
   40 | 		}
   41 | 		if calls == 1 {
   42 | 			return errors.New("cleanup reply lost")
   43 | 		}
   44 | 		return nil
   45 | 	}
   46 | 	if _, err := s.retireWithHelper(context.Background(), request.ID, &helper, remove); err == nil {
   47 | 		t.Fatal("lost reply marked completed")
   48 | 	}
   49 | 	changed := helper
   50 | 	changed.SHA256 = strings.Repeat("d", 64)
   51 | 	if _, err := s.retireWithHelper(context.Background(), request.ID, &changed, remove); err == nil || calls != 1 {
   52 | 		t.Fatal("retry changed the immutable helper pin", err, calls)
   53 | 	}
   54 | 	first, err := s.retireWithHelper(context.Background(), request.ID, &helper, remove)
   55 | 	if err != nil || first.Helper == nil || *first.Helper != helper || first.ReceiptDigest != Digest(receipt) {
   56 | 		t.Fatal(first, err)
   57 | 	}
   58 | 	for _, supplied := range []*RetirementHelper{nil, &helper} {
   59 | 		again, err := s.retireWithHelper(context.Background(), request.ID, supplied, remove)
   60 | 		if err != nil || Digest(again) != Digest(first) || calls != 2 {
   61 | 			t.Fatal("stable replay repeated cleanup or changed evidence", again, err, calls)
   62 | 		}
   63 | 	}
   64 | 	if _, err := s.RetireWithHelper(context.Background(), request.ID, changed); err == nil {
   65 | 		t.Fatal("completed replay accepted a different admitted pin")
   66 | 	}
   67 | 	for _, path := range paths {
   68 | 		after, err := os.ReadFile(path)
   69 | 		if err != nil || !bytes.Equal(before[path], after) {
   70 | 			t.Fatal("historical bytes changed", path, err)
   71 | 		}
   72 | 	}
   73 | 	if got, err := s.Receipt(request.ID); err != nil || Digest(got) != Digest(receipt) {
   74 | 		t.Fatal("historical signed receipt no longer verifies", err)
   75 | 	}
   76 | }
   77 | 
   78 | func TestSeparateRetirementRefusesInvalidPinsEvidenceAndConcurrentRun(t *testing.T) {
   79 | 	for _, failure := range []string{"missing", "partial", "relative", "digest", "plan-pin", "unknown", "log", "receipt", "plan", "run-lock"} {
   80 | 		t.Run(failure, func(t *testing.T) {
   81 | 			s, p, r := fixtureWithPlan(t, func(p *Plan) {
   82 | 				if failure == "plan-pin" {
   83 | 					p.GuestHelperBinary = "/home/fixture/.local/bin/zeo-ci-guest"
   84 | 					p.GuestHelperSHA256 = strings.Repeat("a", 64)
   85 | 				}
   86 | 			})
   87 | 			_, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error {
   88 | 				if failure == "unknown" {
   89 | 					return errors.New("unknown execution outcome")
   90 | 				}
   91 | 				return &completedExecution{Code: 0}
   92 | 			})
   93 | 			if err != nil {
   94 | 				t.Fatal(err)
   95 | 			}
   96 | 			h := &RetirementHelper{Binary: "/home/fixture/.local/bin/zeo-ci-guest", SHA256: strings.Repeat("c", 64)}
   97 | 			switch failure {
   98 | 			case "missing":
   99 | 				h = nil
  100 | 			case "partial":
  101 | 				h.SHA256 = ""
  102 | 			case "relative":
  103 | 				h.Binary = ".local/bin/zeo-ci-guest"
  104 | 			case "digest":
  105 | 				h.SHA256 = "unproven"
  106 | 			case "log", "receipt", "plan":
  107 | 				path := s.dir("requests", r.ID, "output.log")
  108 | 				if failure == "receipt" {
  109 | 					path = s.dir("requests", r.ID, "receipt.json")
  110 | 				} else if failure == "plan" {
  111 | 					path = s.dir("plans", p.ID+".json")
  112 | 				}
  113 | 				if err := os.WriteFile(path, []byte("tampered"), 0600); err != nil {
  114 | 					t.Fatal(err)
  115 | 				}
  116 | 			case "run-lock":
  117 | 				f, err := os.OpenFile(s.dir("requests", r.ID, "run.lock"), os.O_CREATE|os.O_RDWR, 0600)
  118 | 				if err != nil {
  119 | 					t.Fatal(err)
  120 | 				}
  121 | 				defer f.Close()
  122 | 				if err := unix.Flock(int(f.Fd()), unix.LOCK_EX|unix.LOCK_NB); err != nil {
  123 | 					t.Fatal(err)
  124 | 				}
  125 | 				defer unix.Flock(int(f.Fd()), unix.LOCK_UN)
  126 | 			}
  127 | 			_, err = s.retireWithHelper(context.Background(), r.ID, h, func(context.Context, Plan, Receipt, RetirementHelper) error {
  128 | 				t.Fatal("refusal reached guest effects")
  129 | 				return nil
  130 | 			})
  131 | 			if err == nil {
  132 | 				t.Fatal("unsafe retirement accepted")
  133 | 			}
  134 | 			if _, err := os.Lstat(s.dir("requests", r.ID, "retirement-intent.json")); !os.IsNotExist(err) {
  135 | 				t.Fatal("refusal wrote a retirement intent", err)
  136 | 			}
  137 | 		})
  138 | 	}
  139 | }
  140 | 
  141 | func TestSeparateRetirementReplayRejectsTamperedRecordedPin(t *testing.T) {
  142 | 	for _, failure := range []string{"changed", "removed", "intent-changed", "intent-missing"} {
  143 | 		t.Run(failure, func(t *testing.T) {
  144 | 			s, _, r := fixture(t)
  145 | 			if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return &completedExecution{Code: 0} }); err != nil {
  146 | 				t.Fatal(err)
  147 | 			}
  148 | 			h := RetirementHelper{Binary: "/home/fixture/.local/bin/zeo-ci-guest", SHA256: strings.Repeat("c", 64)}
  149 | 			result, err := s.retireWithHelper(context.Background(), r.ID, &h, func(context.Context, Plan, Receipt, RetirementHelper) error { return nil })
  150 | 			if err != nil {
  151 | 				t.Fatal(err)
  152 | 			}
  153 | 			path := s.dir("requests", r.ID, "retirement.json")
  154 | 			switch failure {
  155 | 			case "changed":
  156 | 				result.Helper.SHA256 = strings.Repeat("d", 64)
  157 | 			case "removed":
  158 | 				result.Helper = nil
  159 | 			case "intent-changed", "intent-missing":
  160 | 				path = s.dir("requests", r.ID, "retirement-intent.json")
  161 | 			}
  162 | 			if failure == "intent-missing" {
  163 | 				err = os.Remove(path)
  164 | 			} else {
  165 | 				b, marshalErr := json.Marshal(result)
  166 | 				if marshalErr != nil {
  167 | 					t.Fatal(marshalErr)
  168 | 				}
  169 | 				if failure == "intent-changed" {
  170 | 					b = []byte(`{"request_id":"changed"}`)
  171 | 				}
  172 | 				err = os.WriteFile(path, b, 0600)
  173 | 			}
  174 | 			if err != nil {
  175 | 				t.Fatal(err)
  176 | 			}
  177 | 			if _, err := s.retireWithHelper(context.Background(), r.ID, nil, func(context.Context, Plan, Receipt, RetirementHelper) error {
  178 | 				t.Fatal("tampered replay executed")
  179 | 				return nil
  180 | 			}); err == nil {
  181 | 				t.Fatal("tampered replay accepted")
  182 | 			}
  183 | 		})
  184 | 	}
  185 | }
  186 | 
  187 | func TestHistoricalRetirementCanonicalBytesUnchanged(t *testing.T) {
  188 | 	const original = `{"request_id":"old","receipt_digest":"receipt","retired_at":"2026-09-11T00:00:00Z"}`
  189 | 	b, err := json.Marshal(Retirement{RequestID: "old", ReceiptDigest: "receipt", RetiredAt: time.Date(2026, 9, 11, 0, 0, 0, 0, time.UTC)})
  190 | 	if err != nil || string(b) != original {
  191 | 		t.Fatal("historical retirement canonical bytes changed", string(b), err)
  192 | 	}
  193 | }
  194 | 
  195 | func TestMatchingPlanPinKeepsLegacyIntentAndFailedJobRetirement(t *testing.T) {
  196 | 	h := RetirementHelper{Binary: "/home/fixture/.local/bin/zeo-ci-guest", SHA256: strings.Repeat("c", 64)}
  197 | 	s, _, r := fixtureWithPlan(t, func(p *Plan) {
  198 | 		p.GuestHelperBinary, p.GuestHelperSHA256 = h.Binary, h.SHA256
  199 | 	})
  200 | 	if _, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return &completedExecution{Code: 23} }); err != nil {
  201 | 		t.Fatal(err)
  202 | 	}
  203 | 	calls := 0
  204 | 	remove := func(_ context.Context, p Plan, receipt Receipt, helper RetirementHelper) error {
  205 | 		calls++
  206 | 		if planRetirementHelper(p) != h || helper != h || receipt.State != "FAILED" || receipt.ExitCode == nil || *receipt.ExitCode != 23 {
  207 | 			t.Fatal("existing plan pin or failed outcome changed")
  208 | 		}
  209 | 		return nil
  210 | 	}
  211 | 	result, err := s.retireWithHelper(context.Background(), r.ID, &h, remove)
  212 | 	if err != nil || result.Helper != nil {
  213 | 		t.Fatal("matching plan pin introduced a separate authority", result, err)
  214 | 	}
  215 | 	intent, err := os.ReadFile(s.dir("requests", r.ID, "retirement-intent.json"))
  216 | 	if err != nil || strings.Contains(string(intent), "retirement_helper") {
  217 | 		t.Fatal("original intent shape changed", string(intent), err)
  218 | 	}
  219 | 	again, err := s.retireWithHelper(context.Background(), r.ID, &h, remove)
  220 | 	if err != nil || Digest(again) != Digest(result) || calls != 1 {
  221 | 		t.Fatal("matching plan replay failed", err, calls)
  222 | 	}
  223 | }
  224 | 
  225 | func TestSeparateHelperUsesOriginalPlanAndActualPinnedGuestArguments(t *testing.T) {
  226 | 	for _, failure := range []string{"", "missing", "changed", "symlink", "nonexecutable", "digest", "source", "outcome", "plan-pin"} {
  227 | 		t.Run(failure, func(t *testing.T) {
  228 | 			p, receipt, marker := guestHelperFixture(t)
  229 | 			helper := planRetirementHelper(p)
  230 | 			p.GuestHelperBinary, p.GuestHelperSHA256 = "", ""
  231 | 			switch failure {
  232 | 			case "missing":
  233 | 				if err := os.Remove(helper.Binary); err != nil {
  234 | 					t.Fatal(err)
  235 | 				}
  236 | 			case "changed":
  237 | 				if err := os.Chmod(helper.Binary, 0600); err != nil {
  238 | 					t.Fatal(err)
  239 | 				}
  240 | 				if err := os.WriteFile(helper.Binary, []byte("changed"), 0500); err != nil {
  241 | 					t.Fatal(err)
  242 | 				}
  243 | 				if err := os.Chmod(helper.Binary, 0500); err != nil {
  244 | 					t.Fatal(err)
  245 | 				}
  246 | 			case "symlink":
  247 | 				if err := os.Rename(helper.Binary, helper.Binary+"-real"); err != nil {
  248 | 					t.Fatal(err)
  249 | 				}
  250 | 				if err := os.Symlink(helper.Binary+"-real", helper.Binary); err != nil {
  251 | 					t.Fatal(err)
  252 | 				}
  253 | 			case "nonexecutable":
  254 | 				if err := os.Chmod(helper.Binary, 0400); err != nil {
  255 | 					t.Fatal(err)
  256 | 				}
  257 | 			case "digest":
  258 | 				helper.SHA256 = strings.Repeat("d", 64)
  259 | 			case "source":
  260 | 				receipt.Request.SourceDigest = "unbound"
  261 | 			case "outcome":
  262 | 				code := 256
  263 | 				receipt.ExitCode = &code
  264 | 			case "plan-pin":
  265 | 				p.GuestHelperBinary, p.GuestHelperSHA256 = helper.Binary, strings.Repeat("d", 64)
  266 | 			}
  267 | 			before := Digest(p)
  268 | 			err := retireGuestWithHelper(context.Background(), p, receipt, helper)
  269 | 			if (err == nil) != (failure == "") || Digest(p) != before {
  270 | 				t.Fatal("wrong helper result or changed plan", err)
  271 | 			}
  272 | 			b, markerErr := os.ReadFile(marker)
  273 | 			if failure == "" {
  274 | 				if markerErr != nil || string(b) != "called" {
  275 | 					t.Fatal("bound arguments not received", markerErr)
  276 | 				}
  277 | 			} else if !os.IsNotExist(markerErr) {
  278 | 				t.Fatal("refused helper performed effects", markerErr)
  279 | 			}
  280 | 		})
  281 | 	}
  282 | }
````````

## SOURCE internal/localci/retirement_helper_test.go

Original bytes: 7295; SHA256 `289889433eba22652d23dfa036c1378aad14c855a2a3619b3ce548b15921949c`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"encoding/json"
    7 | 	"io"
    8 | 	"os"
    9 | 	"path/filepath"
   10 | 	"runtime"
   11 | 	"strings"
   12 | 	"testing"
   13 | 	"time"
   14 | 
   15 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   16 | )
   17 | 
   18 | // This is the literal pre-migration Plan wire shape, not output generated by
   19 | // the revised Plan marshaler. Keeping it identical keeps historical request
   20 | // identities, plan hashes and signed receipt verification inputs identical.
   21 | const legacyRetirementPlan = `{"schema":"zeo.ci-plan/v1","id":"go","repository":"fixture/repo","repository_path":"/fixture/repo","check_name":"ci/zeo/go","colima":{"path":"/fixture/colima","sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"},"profile":"zeoci","worker_binary":".local/bin/woodpecker-cli","worker_sha256":"bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb","image":"sha256:cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc","commands":["go test ./..."],"timeout_seconds":60}`
   22 | 
   23 | func TestLegacyPlanCanonicalBytesRemainIdentical(t *testing.T) {
   24 | 	var p Plan
   25 | 	if e := json.Unmarshal([]byte(legacyRetirementPlan), &p); e != nil {
   26 | 		t.Fatal(e)
   27 | 	}
   28 | 	if e := p.validateShape(); e != nil {
   29 | 		t.Fatal(e)
   30 | 	}
   31 | 	b, e := json.Marshal(p)
   32 | 	if e != nil {
   33 | 		t.Fatal(e)
   34 | 	}
   35 | 	if !bytes.Equal(b, []byte(legacyRetirementPlan)) {
   36 | 		t.Fatalf("historical canonical bytes changed: %s", b)
   37 | 	}
   38 | 	if Digest(p) != BytesDigest([]byte(legacyRetirementPlan)) {
   39 | 		t.Fatal("historical plan digest changed")
   40 | 	}
   41 | 	p.GuestHelperBinary = "/home/fixture/.local/bin/zeo-ci-guest"
   42 | 	p.GuestHelperSHA256 = strings.Repeat("d", 64)
   43 | 	if e := p.validateShape(); e != nil {
   44 | 		t.Fatal(e)
   45 | 	}
   46 | 	if Digest(p) == BytesDigest([]byte(legacyRetirementPlan)) {
   47 | 		t.Fatal("new helper pin omitted from new plan digest")
   48 | 	}
   49 | }
   50 | 
   51 | func TestGuestHelperPlanRequiresCompleteCanonicalPins(t *testing.T) {
   52 | 	var base Plan
   53 | 	if e := json.Unmarshal([]byte(legacyRetirementPlan), &base); e != nil {
   54 | 		t.Fatal(e)
   55 | 	}
   56 | 	for _, tc := range []struct{ path, digest string }{{"/home/fixture/zeo-ci-guest", ""}, {"", strings.Repeat("a", 64)}, {".local/bin/zeo-ci-guest", strings.Repeat("a", 64)}, {"/home/fixture/../fixture/zeo-ci-guest", strings.Repeat("a", 64)}, {"/home/fixture/.local/bin/zeo-ci-guest", "unproven"}, {"/home/fixture/zeo-ci-jobs/request/zeo-ci-guest", strings.Repeat("a", 64)}, {"/home/fixture/not-the-helper", strings.Repeat("a", 64)}} {
   57 | 		p := base
   58 | 		p.GuestHelperBinary, p.GuestHelperSHA256 = tc.path, tc.digest
   59 | 		if e := p.validateShape(); e == nil {
   60 | 			t.Fatalf("invalid helper accepted: %q", tc.path)
   61 | 		}
   62 | 	}
   63 | }
   64 | 
   65 | func TestNewRetirementRequiresHelperEvenWithValidHistoricalReceipt(t *testing.T) {
   66 | 	s, _, r := fixture(t)
   67 | 	receipt, e := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return &completedExecution{Code: 0} })
   68 | 	if e != nil {
   69 | 		t.Fatal(e)
   70 | 	}
   71 | 	if _, e = s.retire(context.Background(), r.ID, func(context.Context, Plan, Receipt) error { t.Fatal("unpinned cleanup reached"); return nil }); e == nil {
   72 | 		t.Fatal("historical absent pin permitted new cleanup")
   73 | 	}
   74 | 	if _, e = os.Lstat(s.dir("requests", r.ID, "retirement-intent.json")); !os.IsNotExist(e) {
   75 | 		t.Fatal("unproven retirement intent written")
   76 | 	}
   77 | 	stored, e := s.Receipt(r.ID)
   78 | 	if e != nil || Digest(stored) != Digest(receipt) {
   79 | 		t.Fatal("historical signed receipt stopped verifying", e)
   80 | 	}
   81 | }
   82 | func TestCompletedHistoricalRetirementReplayNeedsNoNewHelper(t *testing.T) {
   83 | 	s, _, r := fixture(t)
   84 | 	receipt, e := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error { return &completedExecution{Code: 0} })
   85 | 	if e != nil {
   86 | 		t.Fatal(e)
   87 | 	}
   88 | 	prior := Retirement{RequestID: r.ID, ReceiptDigest: Digest(receipt), RetiredAt: time.Date(2026, 9, 11, 0, 0, 0, 0, time.UTC)}
   89 | 	if e = write(s.dir("requests", r.ID, "retirement.json"), prior); e != nil {
   90 | 		t.Fatal(e)
   91 | 	}
   92 | 	again, e := s.retire(context.Background(), r.ID, func(context.Context, Plan, Receipt) error {
   93 | 		t.Fatal("completed retirement was executed again")
   94 | 		return nil
   95 | 	})
   96 | 	if e != nil || Digest(again) != Digest(prior) {
   97 | 		t.Fatal("historical retirement replay changed", e)
   98 | 	}
   99 | }
  100 | 
  101 | func guestHelperFixture(t *testing.T) (Plan, Receipt, string) {
  102 | 	t.Helper()
  103 | 	if runtime.GOOS != "linux" {
  104 | 		t.Skip("retirement invocation targets isolated Linux guest /proc")
  105 | 	}
  106 | 	dir, e := filepath.EvalSymlinks(t.TempDir())
  107 | 	if e != nil {
  108 | 		t.Fatal(e)
  109 | 	}
  110 | 	if e = os.Chmod(dir, 0700); e != nil {
  111 | 		t.Fatal(e)
  112 | 	}
  113 | 	transport := filepath.Join(dir, "colima-fixture")
  114 | 	transportBytes := []byte("#!/bin/sh\n# Inert VM transport stand-in; no VM, provider, or deletion.\nshift 4\nexec \"$@\"\n")
  115 | 	if e = os.WriteFile(transport, transportBytes, 0700); e != nil {
  116 | 		t.Fatal(e)
  117 | 	}
  118 | 	helper := filepath.Join(dir, "zeo-ci-guest")
  119 | 	marker := filepath.Join(dir, "called")
  120 | 	helperBytes := []byte("#!/bin/sh\n[ \"$1\" = retire ] || exit 9\n[ \"$2\" = " + strings.Repeat("a", 64) + " ] || exit 10\n[ \"$3\" = " + strings.Repeat("b", 64) + " ] || exit 11\n[ \"$4\" = 0 ] || exit 12\nprintf called > '" + marker + "'\n")
  121 | 	if e = os.WriteFile(helper, helperBytes, 0500); e != nil {
  122 | 		t.Fatal(e)
  123 | 	}
  124 | 	var p Plan
  125 | 	if e = json.Unmarshal([]byte(legacyRetirementPlan), &p); e != nil {
  126 | 		t.Fatal(e)
  127 | 	}
  128 | 	p.Colima = seatprofile.FileReference{Path: transport, SHA256: BytesDigest(transportBytes)}
  129 | 	p.GuestHelperBinary = helper
  130 | 	p.GuestHelperSHA256 = BytesDigest(helperBytes)
  131 | 	code := 0
  132 | 	receipt := Receipt{Request: Request{ID: strings.Repeat("a", 64), SourceDigest: strings.Repeat("b", 64)}, ExitCode: &code}
  133 | 	return p, receipt, marker
  134 | }
  135 | 
  136 | func TestRetirementInvokesExactPinnedGuestHelper(t *testing.T) {
  137 | 	p, r, marker := guestHelperFixture(t)
  138 | 	if e := retireGuest(context.Background(), p, r); e != nil {
  139 | 		t.Fatal(e)
  140 | 	}
  141 | 	if b, e := os.ReadFile(marker); e != nil || string(b) != "called" {
  142 | 		t.Fatal("helper did not receive bound receipt arguments", e)
  143 | 	}
  144 | }
  145 | 
  146 | func TestRetirementRefusesMissingChangedSymlinkedOrNonExecutableHelper(t *testing.T) {
  147 | 	for _, failure := range []string{"missing", "changed", "symlink", "nonexecutable", "digest", "outcome", "source"} {
  148 | 		t.Run(failure, func(t *testing.T) {
  149 | 			p, r, marker := guestHelperFixture(t)
  150 | 			switch failure {
  151 | 			case "missing":
  152 | 				if e := os.Remove(p.GuestHelperBinary); e != nil {
  153 | 					t.Fatal(e)
  154 | 				}
  155 | 			case "changed":
  156 | 				if e := os.Chmod(p.GuestHelperBinary, 0600); e != nil {
  157 | 					t.Fatal(e)
  158 | 				}
  159 | 				if e := os.WriteFile(p.GuestHelperBinary, []byte("#!/bin/sh\nexit 0\n"), 0500); e != nil {
  160 | 					t.Fatal(e)
  161 | 				}
  162 | 				if e := os.Chmod(p.GuestHelperBinary, 0500); e != nil {
  163 | 					t.Fatal(e)
  164 | 				}
  165 | 			case "symlink":
  166 | 				target := p.GuestHelperBinary + "-real"
  167 | 				if e := os.Rename(p.GuestHelperBinary, target); e != nil {
  168 | 					t.Fatal(e)
  169 | 				}
  170 | 				if e := os.Symlink(target, p.GuestHelperBinary); e != nil {
  171 | 					t.Fatal(e)
  172 | 				}
  173 | 			case "nonexecutable":
  174 | 				if e := os.Chmod(p.GuestHelperBinary, 0400); e != nil {
  175 | 					t.Fatal(e)
  176 | 				}
  177 | 			case "digest":
  178 | 				p.GuestHelperSHA256 = strings.Repeat("d", 64)
  179 | 			case "outcome":
  180 | 				code := 256
  181 | 				r.ExitCode = &code
  182 | 			case "source":
  183 | 				r.Request.SourceDigest = "unbound"
  184 | 			}
  185 | 			if e := retireGuest(context.Background(), p, r); e == nil {
  186 | 				t.Fatal("unproven helper or input accepted")
  187 | 			}
  188 | 			if _, e := os.Stat(marker); !os.IsNotExist(e) {
  189 | 				t.Fatal("unproven helper executed")
  190 | 			}
  191 | 		})
  192 | 	}
  193 | }
````````

## SOURCE internal/localci/retirement_test.go

Original bytes: 2034; SHA256 `efa1de020ab6608788dc2ba3d8975eb287f35c206a428af89fae235b0418619c`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"io"
    7 | 	"os"
    8 | 	"strings"
    9 | 	"testing"
   10 | )
   11 | 
   12 | func TestRetirementReplaysWithoutDiscardingReceiptOrLogs(t *testing.T) {
   13 | 	s, _, r := fixtureWithPlan(t, func(p *Plan) {
   14 | 		p.GuestHelperBinary = "/home/fixture/.local/bin/zeo-ci-guest"
   15 | 		p.GuestHelperSHA256 = strings.Repeat("c", 64)
   16 | 	})
   17 | 	receipt, err := s.run(context.Background(), r.ID, func(_ context.Context, _ Plan, _ Request, _ []byte, w io.Writer) error {
   18 | 		io.WriteString(w, "evidence\n")
   19 | 		return &completedExecution{Code: 0}
   20 | 	})
   21 | 	if err != nil {
   22 | 		t.Fatal(err)
   23 | 	}
   24 | 	calls := 0
   25 | 	remove := func(context.Context, Plan, Receipt) error {
   26 | 		calls++
   27 | 		if calls == 1 {
   28 | 			return errors.New("lost cleanup reply")
   29 | 		}
   30 | 		return nil
   31 | 	}
   32 | 	if _, err := s.retire(context.Background(), r.ID, remove); err == nil {
   33 | 		t.Fatal("lost outcome accepted")
   34 | 	}
   35 | 	for i := 0; i < 2; i++ {
   36 | 		v, err := s.retire(context.Background(), r.ID, remove)
   37 | 		if err != nil || v.ReceiptDigest != Digest(receipt) {
   38 | 			t.Fatal(v, err)
   39 | 		}
   40 | 	}
   41 | 	if calls != 2 {
   42 | 		t.Fatal("completed retirement repeated", calls)
   43 | 	}
   44 | 	if got, err := s.Receipt(r.ID); err != nil || Digest(got) != Digest(receipt) {
   45 | 		t.Fatal("evidence changed", err)
   46 | 	}
   47 | 	if _, err := os.Stat(s.dir("requests", r.ID, "source.bundle")); err != nil {
   48 | 		t.Fatal("source discarded", err)
   49 | 	}
   50 | }
   51 | 
   52 | func TestUnknownOrTamperedEvidenceCannotRetire(t *testing.T) {
   53 | 	for _, tamper := range []bool{false, true} {
   54 | 		s, _, r := fixture(t)
   55 | 		_, err := s.run(context.Background(), r.ID, func(context.Context, Plan, Request, []byte, io.Writer) error {
   56 | 			if tamper {
   57 | 				return &completedExecution{Code: 0}
   58 | 			}
   59 | 			return errors.New("unknown")
   60 | 		})
   61 | 		if err != nil {
   62 | 			t.Fatal(err)
   63 | 		}
   64 | 		if tamper {
   65 | 			if err := os.WriteFile(s.dir("requests", r.ID, "output.log"), []byte("changed"), 0600); err != nil {
   66 | 				t.Fatal(err)
   67 | 			}
   68 | 		}
   69 | 		_, err = s.retire(context.Background(), r.ID, func(context.Context, Plan, Receipt) error { t.Fatal("unsafe retirement executed"); return nil })
   70 | 		if err == nil {
   71 | 			t.Fatal("unsafe retirement accepted")
   72 | 		}
   73 | 	}
   74 | }
````````

## SOURCE internal/localci/runner.go

Original bytes: 8669; SHA256 `d9878140decb72b76e29bf7e12e54c4a6eda1e4e74f1c341bce0b01d10d4c579`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"archive/tar"
    5 | 	"bytes"
    6 | 	"context"
    7 | 	"crypto/ed25519"
    8 | 	"encoding/json"
    9 | 	"errors"
   10 | 	"fmt"
   11 | 	"io"
   12 | 	"os"
   13 | 	"os/exec"
   14 | 	"path/filepath"
   15 | 	"strconv"
   16 | 	"strings"
   17 | 	"time"
   18 | 
   19 | 	"golang.org/x/sys/unix"
   20 | )
   21 | 
   22 | const maxLogBytes = 64 << 20
   23 | 
   24 | type limitLog struct {
   25 | 	file     *os.File
   26 | 	n        int64
   27 | 	overflow bool
   28 | }
   29 | 
   30 | func (l *limitLog) Write(b []byte) (int, error) {
   31 | 	if l.n+int64(len(b)) > maxLogBytes {
   32 | 		l.overflow = true
   33 | 		return 0, errors.New("ci.log_limit")
   34 | 	}
   35 | 	n, err := l.file.Write(b)
   36 | 	l.n += int64(n)
   37 | 	return n, err
   38 | }
   39 | 
   40 | // Run replays a completed receipt. An intent without a terminal receipt is
   41 | // UNKNOWN and requires explicit recovery; it never silently reruns a build.
   42 | func (s Store) Run(ctx context.Context, id string) (Receipt, error) {
   43 | 	r, err := s.Request(id)
   44 | 	if err != nil {
   45 | 		return Receipt{}, err
   46 | 	}
   47 | 	p, err := s.Plan(r.PlanID)
   48 | 	if err != nil {
   49 | 		return Receipt{}, err
   50 | 	}
   51 | 	if p.Server != nil {
   52 | 		return Receipt{}, errors.New("ci.server_owned_execution_requires_observation")
   53 | 	}
   54 | 	return s.run(ctx, id, executeWoodpecker)
   55 | }
   56 | 
   57 | type executor func(context.Context, Plan, Request, []byte, io.Writer) error
   58 | 
   59 | func (s Store) run(ctx context.Context, id string, execute executor) (Receipt, error) {
   60 | 	var empty Receipt
   61 | 	r, err := s.Request(id)
   62 | 	if err != nil {
   63 | 		return empty, err
   64 | 	}
   65 | 	p, err := s.Plan(r.PlanID)
   66 | 	if err != nil {
   67 | 		return empty, err
   68 | 	}
   69 | 	if Digest(p) != r.PlanDigest {
   70 | 		return empty, errors.New("ci.plan_changed")
   71 | 	}
   72 | 	dir := s.dir("requests", id)
   73 | 	lock, err := os.OpenFile(filepath.Join(dir, "run.lock"), os.O_CREATE|os.O_RDWR|unix.O_NOFOLLOW, 0600)
   74 | 	if err != nil {
   75 | 		return empty, err
   76 | 	}
   77 | 	defer lock.Close()
   78 | 	if unix.Flock(int(lock.Fd()), unix.LOCK_EX|unix.LOCK_NB) != nil {
   79 | 		return empty, errors.New("ci.already_running")
   80 | 	}
   81 | 	defer unix.Flock(int(lock.Fd()), unix.LOCK_UN)
   82 | 	if receipt, err := s.Receipt(id); err == nil {
   83 | 		return receipt, nil
   84 | 	} else if _, statErr := os.Lstat(filepath.Join(dir, "receipt.json")); !os.IsNotExist(statErr) {
   85 | 		return empty, errors.New("ci.receipt_unreadable")
   86 | 	}
   87 | 	if _, err := os.Lstat(filepath.Join(dir, "intent.json")); err == nil {
   88 | 		return empty, errors.New("ci.execution_unknown_requires_recovery")
   89 | 	} else if !os.IsNotExist(err) {
   90 | 		return empty, err
   91 | 	}
   92 | 	b, err := readBlob(filepath.Join(dir, "source.bundle"), maxSourceBytes)
   93 | 	if err != nil || BytesDigest(b) != r.SourceDigest {
   94 | 		return empty, errors.New("ci.source_changed")
   95 | 	}
   96 | 	release, err := reserveExternalStorage(p.Storage)
   97 | 	if err != nil {
   98 | 		return empty, err
   99 | 	}
  100 | 	defer release()
  101 | 	key, err := s.key()
  102 | 	if err != nil {
  103 | 		return empty, err
  104 | 	}
  105 | 	if err := write(filepath.Join(dir, "intent.json"), r); err != nil {
  106 | 		return empty, err
  107 | 	}
  108 | 	// The log is host-owned, never a file the build can edit through a mount.
  109 | 	log, err := os.OpenFile(filepath.Join(dir, "output.log"), os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0600)
  110 | 	if err != nil {
  111 | 		return empty, err
  112 | 	}
  113 | 	limited := &limitLog{file: log}
  114 | 	started := time.Now().UTC()
  115 | 	runCtx, cancel := context.WithTimeout(ctx, time.Duration(p.TimeoutSeconds)*time.Second)
  116 | 	runErr := execute(runCtx, p, r, b, limited)
  117 | 	timedOut := runCtx.Err() != nil
  118 | 	cancel()
  119 | 	syncErr := log.Sync()
  120 | 	closeErr := log.Close()
  121 | 	if syncErr != nil || closeErr != nil {
  122 | 		return empty, errors.New("ci.log_persistence_failed")
  123 | 	}
  124 | 	receipt := Receipt{Schema: "zeo.ci-receipt/v1", Request: r, PlanDigest: r.PlanDigest, Executor: p.executorIdentity(), Image: p.Image, WorkerSHA256: p.WorkerSHA256, State: "UNKNOWN", StartedAt: started, CompletedAt: time.Now().UTC(), LogBytes: limited.n}
  125 | 	data, err := readBlob(filepath.Join(dir, "output.log"), maxLogBytes)
  126 | 	if err != nil {
  127 | 		return empty, err
  128 | 	}
  129 | 	receipt.LogDigest = BytesDigest(data)
  130 | 	// SSH/transport exit alone cannot distinguish a remote process failure from
  131 | 	// a broken connection. The guest controller emits a final typed outcome after
  132 | 	// the executor returns; only the host's process plus that frame can complete.
  133 | 	var completed *completedExecution
  134 | 	if !timedOut && !limited.overflow && errors.As(runErr, &completed) {
  135 | 		code := completed.Code
  136 | 		receipt.ExitCode = &code
  137 | 		receipt.State = "FAILED"
  138 | 		if code == 0 {
  139 | 			receipt.State = "PASSED"
  140 | 		}
  141 | 	}
  142 | 	receipt.Signature = ed25519.Sign(key, receipt.signingBytes())
  143 | 	if err := receipt.Verify(key.Public().(ed25519.PublicKey), p); err != nil {
  144 | 		return empty, err
  145 | 	}
  146 | 	if err := write(filepath.Join(dir, "receipt.json"), receipt); err != nil {
  147 | 		return empty, err
  148 | 	}
  149 | 	return receipt, nil
  150 | }
  151 | 
  152 | // completedExecution is created by the controller, never decoded from job logs.
  153 | // A separate sentinel file is written outside the mounted worktree after CLI
  154 | // exit and read with a second bounded SSH request. Logs cannot spoof this fact.
  155 | type completedExecution struct{ Code int }
  156 | 
  157 | func (e *completedExecution) Error() string { return fmt.Sprintf("ci.executor_exit_%d", e.Code) }
  158 | 
  159 | func workflow(p Plan, r Request) []byte {
  160 | 	// JSON is valid YAML. Keep every command a scalar, preventing YAML structure
  161 | 	// injection. The worker never loads workflow bytes supplied by the candidate.
  162 | 	commands := []string{"git config --global --add safe.directory /woodpecker/src", "test ! -e /var/run/docker.sock", "test -z \"$SSH_AUTH_SOCK\"", "test \"$(git rev-parse HEAD)\" = \"" + r.HeadSHA + "\"", "git update-ref refs/remotes/origin/main " + r.BaseSHA}
  163 | 	commands = append(commands, p.Commands...)
  164 | 	value := map[string]any{"skip_clone": true, "when": map[string]string{"event": "manual"}, "steps": []any{map[string]any{"name": "verification", "image": p.Image, "pull": false, "commands": commands}}}
  165 | 	b, _ := json.Marshal(value)
  166 | 	return b
  167 | }
  168 | func packed(p Plan, r Request, bundle []byte) ([]byte, error) {
  169 | 	var out bytes.Buffer
  170 | 	tw := tar.NewWriter(&out)
  171 | 	for _, entry := range []struct {
  172 | 		name string
  173 | 		data []byte
  174 | 	}{{"source.bundle", bundle}, {"workflow.yaml", workflow(p, r)}} {
  175 | 		if err := tw.WriteHeader(&tar.Header{Name: entry.name, Mode: 0600, Size: int64(len(entry.data))}); err != nil {
  176 | 			return nil, err
  177 | 		}
  178 | 		if _, err := tw.Write(entry.data); err != nil {
  179 | 			return nil, err
  180 | 		}
  181 | 	}
  182 | 	if err := tw.Close(); err != nil {
  183 | 		return nil, err
  184 | 	}
  185 | 	return out.Bytes(), nil
  186 | }
  187 | func vmCommand(ctx context.Context, p Plan, script string, args ...string) *exec.Cmd {
  188 | 	values := []string{"--profile", p.Profile, "ssh", "--", "sh", "-c", script, "--"}
  189 | 	values = append(values, args...)
  190 | 	cmd := exec.CommandContext(ctx, p.Colima.Path, values...)
  191 | 	cmd.Env = []string{"PATH=" + os.Getenv("PATH"), "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
  192 | 	if p.Storage != nil {
  193 | 		if err := p.Storage.validateLive(); err != nil {
  194 | 			cmd.Err = err
  195 | 			return cmd
  196 | 		}
  197 | 		cmd.Env = append(cmd.Env, "COLIMA_HOME="+p.Storage.ColimaHome)
  198 | 	}
  199 | 	return cmd
  200 | }
  201 | func executeWoodpecker(ctx context.Context, p Plan, r Request, bundle []byte, out io.Writer) error {
  202 | 	if p.Server != nil {
  203 | 		return errors.New("ci.server_owned_execution_requires_observation")
  204 | 	}
  205 | 	if err := p.Validate(); err != nil {
  206 | 		return err
  207 | 	}
  208 | 	payload, err := packed(p, r, bundle)
  209 | 	if err != nil {
  210 | 		return err
  211 | 	}
  212 | 	// No candidate byte executes until the fresh guest job and pinned executor
  213 | 	// have been checked. Only work/ is mounted into the build container.
  214 | 	script := `set -eu
  215 |  test -z "${SSH_AUTH_SOCK:-}"
  216 |  test -z "$(findmnt -rn -t virtiofs,9p,fuse.sshfs)"
  217 |  test "$(sha256sum "$HOME/$2" | cut -d ' ' -f1)" = "$3"
  218 |  test "$(docker image inspect --format '{{.Id}}' "$4")" = "$4"
  219 |  mkdir -p "$HOME/zeo-ci-jobs"
  220 |  job="$HOME/zeo-ci-jobs/$1"
  221 |  mkdir "$job"
  222 |  chmod 700 "$job"
  223 |  tar -xf - -C "$job"
  224 |  git clone --quiet "$job/source.bundle" "$job/work"
  225 |  test "$(git -C "$job/work" rev-parse HEAD)" = "$5"
  226 |  cd "$job/work"
  227 |  set +e
  228 |  env -u DOCKER_HOST -u DOCKER_CONTEXT "$HOME/$2" exec --local --repo-path "$job/work" --backend-engine docker --timeout "$6" --commit-sha "$5" --repo "$7" "$job/workflow.yaml" > "$job/worker.log" 2>&1
  229 |  result=$?
  230 |  set -e
  231 |  printf '%s\n' "$result" > "$job/outcome"
  232 |  chmod 600 "$job/outcome"
  233 |  cat "$job/worker.log"
  234 | `
  235 | 	cmd := vmCommand(ctx, p, script, r.ID, p.WorkerBinary, p.WorkerSHA256, p.Image, r.HeadSHA, fmt.Sprintf("%ds", p.TimeoutSeconds), r.Repository)
  236 | 	cmd.Stdin = bytes.NewReader(payload)
  237 | 	cmd.Stdout = out
  238 | 	cmd.Stderr = out
  239 | 	if err := cmd.Run(); err != nil {
  240 | 		return err
  241 | 	}
  242 | 	// The outcome path is outside the container's only bind mount. Unknown/absent
  243 | 	// outcomes never turn into success and never authorize an automatic rerun.
  244 | 	result, err := vmCommand(ctx, p, `set -eu; test -f "$HOME/zeo-ci-jobs/$1/outcome"; cat "$HOME/zeo-ci-jobs/$1/outcome"`, r.ID).Output()
  245 | 	if err != nil {
  246 | 		return err
  247 | 	}
  248 | 	code, err := strconv.Atoi(strings.TrimSpace(string(result)))
  249 | 	if err != nil || code < 0 || code > 255 {
  250 | 		return errors.New("ci.outcome_invalid")
  251 | 	}
  252 | 	return &completedExecution{Code: code}
  253 | }
````````

## SOURCE internal/localci/server_inventory.go

Original bytes: 4325; SHA256 `9a7da9d84793e95a9ba208caf4bf1faa087cbc345b159540474fd59835c6e986`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"encoding/json"
    7 | 	"errors"
    8 | 	"fmt"
    9 | 	"io"
   10 | 	"net/http"
   11 | 	"strings"
   12 | 	"time"
   13 | 
   14 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   15 | )
   16 | 
   17 | func serverClient(p Plan) (serverHTTP, error) {
   18 | 	if p.Server == nil || p.Validate() != nil {
   19 | 		return serverHTTP{}, errors.New("ci.server_policy_invalid")
   20 | 	}
   21 | 	data, err := seatprofile.ReadPrivateDocument(p.Server.CredentialFile)
   22 | 	if err != nil {
   23 | 		return serverHTTP{}, errors.New("ci.server_credential_unavailable")
   24 | 	}
   25 | 	token := strings.TrimSpace(string(data))
   26 | 	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
   27 | 		return serverHTTP{}, errors.New("ci.server_credential_invalid")
   28 | 	}
   29 | 	return serverHTTP{client: &http.Client{Timeout: 30 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.server_redirect_refused") }}, url: p.Server.URL, token: token}, nil
   30 | }
   31 | 
   32 | // ServerPipelines bounds discovery to the newest inventory. A missing candidate
   33 | // is not assumed successful or silently reconstructed from historical state.
   34 | func ServerPipelines(ctx context.Context, p Plan) ([]ServerPipeline, error) {
   35 | 	c, err := serverClient(p)
   36 | 	if err != nil {
   37 | 		return nil, err
   38 | 	}
   39 | 	var runs []ServerPipeline
   40 | 	err = c.read(ctx, fmt.Sprintf("/api/repos/%d/pipelines?per_page=50&page=1", p.Server.RepositoryID), &runs)
   41 | 	if len(runs) > 50 {
   42 | 		return nil, errors.New("ci.server_inventory_limit")
   43 | 	}
   44 | 	return runs, err
   45 | }
   46 | 
   47 | // FindServerTrigger reconciles a possibly acknowledged manual write without
   48 | // resending it. Historical signed pipeline evidence keeps its original schema.
   49 | func FindServerTrigger(ctx context.Context, p Plan, message string) (ServerPipeline, error) {
   50 | 	var found ServerPipeline
   51 | 	c, err := serverClient(p)
   52 | 	if err != nil {
   53 | 		return found, err
   54 | 	}
   55 | 	var runs []struct {
   56 | 		ServerPipeline
   57 | 		Message string `json:"message"`
   58 | 	}
   59 | 	if err := c.read(ctx, fmt.Sprintf("/api/repos/%d/pipelines?per_page=50&page=1", p.Server.RepositoryID), &runs); err != nil {
   60 | 		return found, err
   61 | 	}
   62 | 	for _, run := range runs {
   63 | 		if !serverTriggerMessageMatches(run.ServerPipeline, run.Message, message) {
   64 | 			continue
   65 | 		}
   66 | 		if found.Number != 0 {
   67 | 			return found, errors.New("ci.server_trigger_conflict")
   68 | 		}
   69 | 		found = run.ServerPipeline
   70 | 	}
   71 | 	return found, nil
   72 | }
   73 | 
   74 | // CreateServerPipeline uses Woodpecker's supported manual trigger. The caller
   75 | // durably records intent first and reconciles ambiguous responses by inventory;
   76 | // this function never retries a write. It cannot choose arbitrary job commands.
   77 | func CreateServerPipeline(ctx context.Context, p Plan, branch, message, comparisonBase string) (ServerPipeline, error) {
   78 | 	var run ServerPipeline
   79 | 	if branch == "" || strings.HasPrefix(branch, "-") || strings.ContainsAny(branch, "\r\n\x00") || len(branch) > 200 || len(message) > 200 || !shaPattern.MatchString(comparisonBase) {
   80 | 		return run, errors.New("ci.server_trigger_invalid")
   81 | 	}
   82 | 	c, err := serverClient(p)
   83 | 	if err != nil {
   84 | 		return run, err
   85 | 	}
   86 | 	body, _ := json.Marshal(map[string]any{"branch": branch, "message": message, "variables": map[string]string{"ZEO_GOVERNANCE_BASE": comparisonBase}})
   87 | 	req, err := http.NewRequestWithContext(ctx, http.MethodPost, fmt.Sprintf("%s/api/repos/%d/pipelines", c.url, p.Server.RepositoryID), bytes.NewReader(body))
   88 | 	if err != nil {
   89 | 		return run, err
   90 | 	}
   91 | 	req.Header.Set("Authorization", "Bearer "+c.token)
   92 | 	req.Header.Set("Content-Type", "application/json")
   93 | 	res, err := c.client.Do(req)
   94 | 	if err != nil {
   95 | 		return run, errors.New("ci.server_trigger_ambiguous")
   96 | 	}
   97 | 	defer res.Body.Close()
   98 | 	if res.StatusCode != http.StatusOK {
   99 | 		return run, fmt.Errorf("ci.server_trigger_http_%d", res.StatusCode)
  100 | 	}
  101 | 	data, err := io.ReadAll(io.LimitReader(res.Body, 1<<20))
  102 | 	if err != nil || json.Unmarshal(data, &run) != nil || run.ID < 1 || run.Number < 1 {
  103 | 		return run, errors.New("ci.server_trigger_ambiguous")
  104 | 	}
  105 | 	return run, nil
  106 | }
  107 | 
  108 | // Woodpecker 3.18.1 preserves a manual request message inside this exact
  109 | // wrapper. Comparing to the submitted text alone loses ambiguous acknowledgments.
  110 | func serverTriggerMessageMatches(run ServerPipeline, actual, requested string) bool {
  111 | 	if run.Event != "manual" || !strings.HasPrefix(run.Ref, "refs/heads/") {
  112 | 		return false
  113 | 	}
  114 | 	branch := strings.TrimPrefix(run.Ref, "refs/heads/")
  115 | 	return branch != "" && actual == "MANUAL: "+requested+" @ "+branch
  116 | }
````````

## SOURCE internal/localci/server_observer.go

Original bytes: 8280; SHA256 `c76f8a3e3308d0781a7410c5bcb1259d71700e39e9934c1a246eda7678f9320f`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"encoding/json"
    7 | 	"errors"
    8 | 	"fmt"
    9 | 	"io"
   10 | 	"net/http"
   11 | 	"strconv"
   12 | 	"strings"
   13 | 	"time"
   14 | 
   15 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   16 | )
   17 | 
   18 | // ObserveServer observes an already scheduled Woodpecker execution. It never
   19 | // queues or executes a job. The existing store owns signing and publication;
   20 | // neither signing keys nor the API credential enter the candidate container.
   21 | func (s Store) ObserveServer(ctx context.Context, id, tokenFile string, number int64) (Receipt, error) {
   22 | 	r, err := s.Request(id)
   23 | 	if err != nil {
   24 | 		return Receipt{}, err
   25 | 	}
   26 | 	p, err := s.Plan(r.PlanID)
   27 | 	if err != nil {
   28 | 		return Receipt{}, err
   29 | 	}
   30 | 	if p.Server == nil || tokenFile != p.Server.CredentialFile {
   31 | 		return Receipt{}, errors.New("ci.server_credential_policy_mismatch")
   32 | 	}
   33 | 	token, err := seatprofile.ReadPrivateDocument(tokenFile)
   34 | 	if err != nil {
   35 | 		return Receipt{}, errors.New("ci.server_credential_unavailable")
   36 | 	}
   37 | 	value := strings.TrimSpace(string(token))
   38 | 	if value == "" || strings.ContainsAny(value, "\r\n\x00") {
   39 | 		return Receipt{}, errors.New("ci.server_credential_invalid")
   40 | 	}
   41 | 	client := &http.Client{Timeout: 30 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.server_redirect_refused") }}
   42 | 	return s.observeServer(ctx, id, number, client, value)
   43 | }
   44 | 
   45 | // ValidateServerPublication refreshes provider evidence at the publication
   46 | // boundary. A previously signed success must not bypass a newer failure merely
   47 | // by calling publish directly instead of observing again.
   48 | func (s Store) ValidateServerPublication(ctx context.Context, id string) error {
   49 | 	receipt, err := s.Receipt(id)
   50 | 	if err != nil {
   51 | 		return err
   52 | 	}
   53 | 	p, err := s.Plan(receipt.Request.PlanID)
   54 | 	if err != nil {
   55 | 		return err
   56 | 	}
   57 | 	if p.Server == nil {
   58 | 		return errors.New("ci.server_policy_required")
   59 | 	}
   60 | 	if err := s.validateServerTriggerPublication(receipt.Request, p); err != nil {
   61 | 		return err
   62 | 	}
   63 | 	b, err := readBlob(s.dir("requests", id, "output.log"), maxLogBytes)
   64 | 	if err != nil {
   65 | 		return err
   66 | 	}
   67 | 	var evidence serverEvidence
   68 | 	if json.Unmarshal(b, &evidence) != nil {
   69 | 		return errors.New("ci.server_evidence_invalid")
   70 | 	}
   71 | 	observed, err := s.ObserveServer(ctx, id, p.Server.CredentialFile, evidence.Pipeline.Number)
   72 | 	if err != nil {
   73 | 		return err
   74 | 	}
   75 | 	if Digest(observed) != Digest(receipt) {
   76 | 		return errors.New("ci.server_receipt_changed")
   77 | 	}
   78 | 	return nil
   79 | }
   80 | 
   81 | type serverHTTP struct {
   82 | 	client     *http.Client
   83 | 	url, token string
   84 | }
   85 | 
   86 | func (c serverHTTP) get(ctx context.Context, path string) ([]byte, error) {
   87 | 	req, err := http.NewRequestWithContext(ctx, http.MethodGet, c.url+path, nil)
   88 | 	if err != nil {
   89 | 		return nil, errors.New("ci.server_request_invalid")
   90 | 	}
   91 | 	req.Header.Set("Authorization", "Bearer "+c.token)
   92 | 	res, err := c.client.Do(req)
   93 | 	if err != nil {
   94 | 		return nil, errors.New("ci.server_unavailable")
   95 | 	}
   96 | 	defer res.Body.Close()
   97 | 	if res.StatusCode != http.StatusOK {
   98 | 		return nil, fmt.Errorf("ci.server_http_%d", res.StatusCode)
   99 | 	}
  100 | 	b, err := io.ReadAll(io.LimitReader(res.Body, maxLogBytes+1))
  101 | 	if err != nil || len(b) > maxLogBytes {
  102 | 		return nil, errors.New("ci.server_response_unavailable")
  103 | 	}
  104 | 	return b, nil
  105 | }
  106 | 
  107 | func (c serverHTTP) read(ctx context.Context, path string, target any) error {
  108 | 	b, err := c.get(ctx, path)
  109 | 	if err != nil {
  110 | 		return err
  111 | 	}
  112 | 	if json.Unmarshal(b, target) != nil {
  113 | 		return errors.New("ci.server_response_invalid")
  114 | 	}
  115 | 	return nil
  116 | }
  117 | 
  118 | type serverEvidence struct {
  119 | 	Repository     string                `json:"repository"`
  120 | 	Pipeline       ServerPipeline        `json:"pipeline"`
  121 | 	Configurations []ServerConfiguration `json:"configurations"`
  122 | 	Logs           map[string][]byte     `json:"logs"`
  123 | }
  124 | 
  125 | func (c serverHTTP) snapshot(ctx context.Context, p Plan, r Request, number int64) (serverEvidence, int, error) {
  126 | 	var result serverEvidence
  127 | 	base := "/api/repos/" + strconv.FormatInt(p.Server.RepositoryID, 10)
  128 | 	var repo struct {
  129 | 		FullName string `json:"full_name"`
  130 | 		Active   bool   `json:"active"`
  131 | 	}
  132 | 	if err := c.read(ctx, base, &repo); err != nil {
  133 | 		return result, 0, err
  134 | 	}
  135 | 	if repo.FullName != p.Repository || !repo.Active {
  136 | 		return result, 0, errors.New("ci.server_repository_mismatch")
  137 | 	}
  138 | 	result.Repository = repo.FullName
  139 | 	path := base + "/pipelines/" + strconv.FormatInt(number, 10)
  140 | 	if err := c.read(ctx, path, &result.Pipeline); err != nil {
  141 | 		return result, 0, err
  142 | 	}
  143 | 	if result.Pipeline.Number != number {
  144 | 		return result, 0, errors.New("ci.server_pipeline_mismatch")
  145 | 	}
  146 | 	if err := c.read(ctx, path+"/config", &result.Configurations); err != nil {
  147 | 		return result, 0, err
  148 | 	}
  149 | 	code, err := verifyServerOutcome(p, r, result.Pipeline, result.Configurations)
  150 | 	if err != nil {
  151 | 		return result, 0, err
  152 | 	}
  153 | 	// The bounded newest page must contain this run. Older or unknown inventory
  154 | 	// never makes an old success fresh. Same ref/event binds the same policy
  155 | 	// context even when the candidate changes its configured workflow name.
  156 | 	var latest []ServerPipeline
  157 | 	if err := c.read(ctx, base+"/pipelines?per_page=50&page=1", &latest); err != nil {
  158 | 		return result, 0, err
  159 | 	}
  160 | 	found := false
  161 | 	for _, other := range latest {
  162 | 		if other.Number == number && other.ID == result.Pipeline.ID {
  163 | 			found = true
  164 | 		}
  165 | 		sameContext := other.Event == p.Server.Event && other.Ref == p.Server.Ref
  166 | 		if p.Server.Source != nil {
  167 | 			sameContext = other.Ref == p.Server.Ref || other.Commit == r.HeadSHA
  168 | 		}
  169 | 		if sameContext && other.Number > number {
  170 | 			return result, 0, errors.New("ci.server_pipeline_superseded")
  171 | 		}
  172 | 	}
  173 | 	if !found {
  174 | 		return result, 0, errors.New("ci.server_pipeline_freshness_unknown")
  175 | 	}
  176 | 	return result, code, nil
  177 | }
  178 | 
  179 | func (s Store) observeServer(ctx context.Context, id string, number int64, client *http.Client, token string) (Receipt, error) {
  180 | 	r, err := s.Request(id)
  181 | 	if err != nil {
  182 | 		return Receipt{}, err
  183 | 	}
  184 | 	p, err := s.Plan(r.PlanID)
  185 | 	if err != nil {
  186 | 		return Receipt{}, err
  187 | 	}
  188 | 	if p.Server == nil || number < 1 {
  189 | 		return Receipt{}, errors.New("ci.server_observation_invalid")
  190 | 	}
  191 | 	c := serverHTTP{client: client, url: p.Server.URL, token: token}
  192 | 	before, code, err := c.snapshot(ctx, p, r, number)
  193 | 	if err != nil {
  194 | 		return Receipt{}, err
  195 | 	}
  196 | 	logs := map[string][]byte{}
  197 | 	total := 0
  198 | 	for _, step := range before.Pipeline.Workflows[0].Children {
  199 | 		path := fmt.Sprintf("/api/repos/%d/logs/%d/%d/download", p.Server.RepositoryID, number, step.ID)
  200 | 		log, err := c.get(ctx, path)
  201 | 		if err != nil {
  202 | 			return Receipt{}, err
  203 | 		}
  204 | 		total += len(log)
  205 | 		// JSON base64 expansion plus metadata must fit the signed log bound.
  206 | 		if total > maxLogBytes/2 {
  207 | 			return Receipt{}, errors.New("ci.server_log_limit")
  208 | 		}
  209 | 		logs[step.Name] = log
  210 | 	}
  211 | 	if p.Server.Source != nil {
  212 | 		log := logs[p.Server.Source.RangeLeaf]
  213 | 		if !validServerRangeEvidence(log, r, code == 0) {
  214 | 			return Receipt{}, errors.New("ci.server_range_evidence_incomplete")
  215 | 		}
  216 | 	}
  217 | 	after, afterCode, err := c.snapshot(ctx, p, r, number)
  218 | 	if err != nil {
  219 | 		return Receipt{}, err
  220 | 	}
  221 | 	if code != afterCode || Digest(before) != Digest(after) {
  222 | 		return Receipt{}, errors.New("ci.server_observation_changed")
  223 | 	}
  224 | 	after.Logs = logs
  225 | 	b, err := json.Marshal(after)
  226 | 	if err != nil || len(b) > maxLogBytes {
  227 | 		return Receipt{}, errors.New("ci.server_evidence_limit")
  228 | 	}
  229 | 	if prior, err := s.Receipt(id); err == nil && (prior.LogDigest != BytesDigest(b) || prior.LogBytes != int64(len(b))) {
  230 | 		return Receipt{}, errors.New("ci.server_evidence_changed_after_signing")
  231 | 	}
  232 | 	return s.run(ctx, id, func(_ context.Context, _ Plan, _ Request, _ []byte, out io.Writer) error {
  233 | 		if _, err := io.Copy(out, bytes.NewReader(b)); err != nil {
  234 | 			return err
  235 | 		}
  236 | 		return &completedExecution{Code: code}
  237 | 	})
  238 | }
  239 | 
  240 | // Downloaded provider logs may end at EOF without a final newline. Check
  241 | // complete lines without rewriting the raw bytes that enter signed evidence.
  242 | func validServerRangeEvidence(log []byte, request Request, success bool) bool {
  243 | 	marker := []byte("ZEO_GOVERNANCE_RANGE " + request.BaseSHA + " " + request.HeadSHA)
  244 | 	green := []byte("make verify GREEN: every configured Go corpus gate passed")
  245 | 	markers, complete := 0, false
  246 | 	for _, line := range bytes.Split(log, []byte("\n")) {
  247 | 		if bytes.Equal(line, marker) {
  248 | 			markers++
  249 | 		}
  250 | 		if bytes.Equal(line, green) {
  251 | 			complete = true
  252 | 		}
  253 | 	}
  254 | 	return markers == 1 && (!success || complete)
  255 | }
````````

## SOURCE internal/localci/server_observer_test.go

Original bytes: 3493; SHA256 `e7365e789a511a0496a50c0e79c99ad09cb943076b9ac3916a32dd7131965f92`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"net/http"
    7 | 	"net/http/httptest"
    8 | 	"os"
    9 | 	"path/filepath"
   10 | 	"strings"
   11 | 	"testing"
   12 | )
   13 | 
   14 | func TestServerObservationSignsExistingReceiptAndRefusesStaleReplay(t *testing.T) {
   15 | 	_, _, pipeline, configs := serverFixture()
   16 | 	var p Plan
   17 | 	newer := false
   18 | 	unavailable := false
   19 | 	requests := 0
   20 | 	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
   21 | 		requests++
   22 | 		if req.Method != http.MethodGet || req.Header.Get("Authorization") != "Bearer test-private-token" {
   23 | 			t.Error("not an authenticated observation")
   24 | 			w.WriteHeader(403)
   25 | 			return
   26 | 		}
   27 | 		if unavailable {
   28 | 			w.WriteHeader(503)
   29 | 			return
   30 | 		}
   31 | 		var result any
   32 | 		switch req.URL.Path {
   33 | 		case "/api/repos/3":
   34 | 			result = map[string]any{"full_name": p.Repository, "active": true}
   35 | 		case "/api/repos/3/pipelines/7":
   36 | 			result = pipeline
   37 | 		case "/api/repos/3/pipelines/7/config":
   38 | 			result = configs
   39 | 		case "/api/repos/3/pipelines":
   40 | 			list := []ServerPipeline{pipeline}
   41 | 			if newer {
   42 | 				v := pipeline
   43 | 				v.Number++
   44 | 				v.ID++
   45 | 				v.Status = "failure"
   46 | 				v.Commit = strings.Repeat("f", 40)
   47 | 				list = append([]ServerPipeline{v}, list...)
   48 | 			}
   49 | 			result = list
   50 | 		default:
   51 | 			if strings.HasPrefix(req.URL.Path, "/api/repos/3/logs/7/") {
   52 | 				w.Write([]byte("actual server step output\n"))
   53 | 				return
   54 | 			}
   55 | 			t.Errorf("unexpected API path %s", req.URL.Path)
   56 | 			w.WriteHeader(404)
   57 | 			return
   58 | 		}
   59 | 		json.NewEncoder(w).Encode(result)
   60 | 	}))
   61 | 	defer server.Close()
   62 | 	s, installed, r := fixtureWithPlan(t, func(plan *Plan) {
   63 | 		v, _, _, _ := serverFixture()
   64 | 		v.RepositoryPath = plan.RepositoryPath
   65 | 		// fixture's commit exists before plan installation.
   66 | 		head, err := git(context.Background(), plan.RepositoryPath, "rev-parse", "HEAD")
   67 | 		if err != nil {
   68 | 			t.Fatal(err)
   69 | 		}
   70 | 		v.Server.BaseSHA = head
   71 | 		v.Server.URL = server.URL
   72 | 		*plan = v
   73 | 	})
   74 | 	p = installed
   75 | 	pipeline.Commit = r.HeadSHA
   76 | 	if _, err := s.Run(context.Background(), r.ID); err == nil || err.Error() != "ci.server_owned_execution_requires_observation" {
   77 | 		t.Fatal("server request entered the local executor", err)
   78 | 	}
   79 | 	for _, phase := range []string{"pending", "unavailable", "complete"} {
   80 | 		pipeline.Status = "success"
   81 | 		unavailable = phase == "unavailable"
   82 | 		if phase == "pending" {
   83 | 			pipeline.Status = "pending"
   84 | 		}
   85 | 		receipt, err := s.observeServer(context.Background(), r.ID, 7, server.Client(), "test-private-token")
   86 | 		if phase != "complete" {
   87 | 			if err == nil {
   88 | 				t.Fatalf("%s manufactured completion", phase)
   89 | 			}
   90 | 			if _, err := os.Stat(s.dir("requests", r.ID, "intent.json")); !os.IsNotExist(err) {
   91 | 				t.Fatal("observation consumed request while pending")
   92 | 			}
   93 | 			continue
   94 | 		}
   95 | 		if err != nil || receipt.State != "PASSED" {
   96 | 			t.Fatalf("%+v %v", receipt, err)
   97 | 		}
   98 | 		verified, digest, err := s.ReceiptWithDigest(r.ID)
   99 | 		if err != nil || verified.State != "PASSED" || digest != "sha256:"+Digest(receipt) {
  100 | 			t.Fatal("existing receipt reader cannot verify", err)
  101 | 		}
  102 | 		b, err := os.ReadFile(filepath.Join(s.Root, "local-ci", "requests", r.ID, "output.log"))
  103 | 		if err != nil || strings.Contains(string(b), "test-private-token") {
  104 | 			t.Fatal("credential entered signed evidence")
  105 | 		}
  106 | 	}
  107 | 	newer = true
  108 | 	if _, err := s.observeServer(context.Background(), r.ID, 7, server.Client(), "test-private-token"); err == nil || err.Error() != "ci.server_pipeline_superseded" {
  109 | 		t.Fatal("old success replayed after newer same-context failure", err)
  110 | 	}
  111 | 	if requests == 0 {
  112 | 		t.Fatal("no server observation")
  113 | 	}
  114 | }
````````

## SOURCE internal/localci/server_policy.go

Original bytes: 7755; SHA256 `09a850d060f17b9a2d79f109c7b7fa3a43ad0068a4816a2a6b201128f73f0aa8`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"net/url"
    6 | 	"path/filepath"
    7 | 	"strings"
    8 | )
    9 | 
   10 | // ServerPolicy is installed by the trusted controller, never derived from the
   11 | // candidate's workflow. ConfigurationSHA256 authorizes the complete configuration
   12 | // (including commands, images and the literal comparison base). RequiredLeaves
   13 | // independently specifies the complete execution obligation. Neither a matching
   14 | // candidate file nor a provider's aggregate success is sufficient authority.
   15 | type ServerPolicy struct {
   16 | 	Source              *ServerSource `json:"source,omitempty"`
   17 | 	CredentialFile      string        `json:"credential_file"`
   18 | 	URL                 string        `json:"url"`
   19 | 	RepositoryID        int64         `json:"repository_id"`
   20 | 	AgentID             int64         `json:"agent_id"`
   21 | 	Version             string        `json:"version"`
   22 | 	Workflow            string        `json:"workflow"`
   23 | 	ConfigurationSHA256 string        `json:"configuration_sha256"`
   24 | 	BaseSHA             string        `json:"base_sha"`
   25 | 	Event               string        `json:"event"`
   26 | 	Ref                 string        `json:"ref"`
   27 | 	RequiredLeaves      []string      `json:"required_leaves"`
   28 | }
   29 | 
   30 | // ServerSource binds a standing qualification to GitHub's current target and
   31 | // a real comparison-range marker emitted by the independently pinned workflow.
   32 | type ServerSource struct {
   33 | 	PipelineNumber int64  `json:"pipeline_number"`
   34 | 	TargetBranch   string `json:"target_branch"`
   35 | 	PullRequest    int    `json:"pull_request"`
   36 | 	RangeLeaf      string `json:"range_leaf"`
   37 | }
   38 | 
   39 | func (p Plan) validateServerPlan() error {
   40 | 	s := p.Server
   41 | 	if s.Source != nil && (!namePattern.MatchString(s.Source.TargetBranch) || s.Source.PullRequest < 0 || s.Source.PipelineNumber < 0 || !namePattern.MatchString(s.Source.RangeLeaf)) {
   42 | 		return errors.New("ci.server_source_policy_invalid")
   43 | 	}
   44 | 	if p.Schema != "zeo.ci-plan/v1" || !namePattern.MatchString(p.ID) || !repoPattern.MatchString(p.Repository) || !filepath.IsAbs(p.RepositoryPath) || filepath.Clean(p.RepositoryPath) != p.RepositoryPath || !strings.HasPrefix(p.CheckName, "ci/zeo/") || len(p.CheckName) > 120 || strings.ContainsAny(p.CheckName, "\r\n\x00") || !digestPattern.MatchString(p.WorkerSHA256) || !strings.HasPrefix(p.Image, "sha256:") || !digestPattern.MatchString(strings.TrimPrefix(p.Image, "sha256:")) || p.TimeoutSeconds < 1 || p.TimeoutSeconds > 7200 {
   45 | 		return errors.New("ci.server_plan_invalid")
   46 | 	}
   47 | 	// A server plan cannot accidentally acquire the local CLI execution path.
   48 | 	if p.Colima.Path != "" || p.Colima.SHA256 != "" || p.Profile != "" || p.WorkerBinary != "" || len(p.Commands) != 0 || p.GuestHelperBinary != "" || p.GuestHelperSHA256 != "" {
   49 | 		return errors.New("ci.server_plan_mixed_executor")
   50 | 	}
   51 | 	u, err := url.Parse(s.URL)
   52 | 	if !filepath.IsAbs(s.CredentialFile) || filepath.Clean(s.CredentialFile) != s.CredentialFile || s.CredentialFile == p.RepositoryPath || strings.HasPrefix(s.CredentialFile, p.RepositoryPath+string(filepath.Separator)) {
   53 | 		return errors.New("ci.server_credential_location_invalid")
   54 | 	}
   55 | 	if err != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" || s.RepositoryID < 1 || s.AgentID < 1 || s.Version != "3.18.1" || !namePattern.MatchString(s.Workflow) || !digestPattern.MatchString(s.ConfigurationSHA256) || !shaPattern.MatchString(s.BaseSHA) || (s.Event != "push" && s.Event != "pull_request" && !(s.Event == "manual" && s.Source != nil)) || !strings.HasPrefix(s.Ref, "refs/") || strings.ContainsAny(s.Ref, "\r\n\x00") || len(s.RequiredLeaves) < 2 || len(s.RequiredLeaves) > 32 {
   56 | 		return errors.New("ci.server_policy_invalid")
   57 | 	}
   58 | 	seen := map[string]bool{}
   59 | 	for _, leaf := range s.RequiredLeaves {
   60 | 		if !namePattern.MatchString(leaf) || seen[leaf] {
   61 | 			return errors.New("ci.server_leaf_policy_invalid")
   62 | 		}
   63 | 		seen[leaf] = true
   64 | 	}
   65 | 	if s.Source != nil && !seen[s.Source.RangeLeaf] {
   66 | 		return errors.New("ci.server_range_leaf_missing")
   67 | 	}
   68 | 	return nil
   69 | }
   70 | 
   71 | type ServerStep struct {
   72 | 	ID         int64  `json:"id"`
   73 | 	PipelineID int64  `json:"pipeline_id"`
   74 | 	Name       string `json:"name"`
   75 | 	State      string `json:"state"`
   76 | 	ExitCode   int    `json:"exit_code"`
   77 | 	Started    int64  `json:"started"`
   78 | 	Finished   int64  `json:"finished"`
   79 | }
   80 | 
   81 | type ServerWorkflow struct {
   82 | 	ID         int64        `json:"id"`
   83 | 	PipelineID int64        `json:"pipeline_id"`
   84 | 	Name       string       `json:"name"`
   85 | 	State      string       `json:"state"`
   86 | 	AgentID    int64        `json:"agent_id"`
   87 | 	Started    int64        `json:"started"`
   88 | 	Finished   int64        `json:"finished"`
   89 | 	Children   []ServerStep `json:"children"`
   90 | }
   91 | 
   92 | type ServerPipeline struct {
   93 | 	ID         int64            `json:"id"`
   94 | 	Number     int64            `json:"number"`
   95 | 	Commit     string           `json:"commit"`
   96 | 	Event      string           `json:"event"`
   97 | 	Ref        string           `json:"ref"`
   98 | 	Status     string           `json:"status"`
   99 | 	Version    string           `json:"version"`
  100 | 	Started    int64            `json:"started"`
  101 | 	Finished   int64            `json:"finished"`
  102 | 	RerunCount int              `json:"rerun_count"`
  103 | 	Workflows  []ServerWorkflow `json:"workflows"`
  104 | }
  105 | 
  106 | type ServerConfiguration struct {
  107 | 	Name string `json:"name"`
  108 | 	Data []byte `json:"data"`
  109 | }
  110 | 
  111 | // verifyServerOutcome returns a terminal outcome only when every authorized
  112 | // leaf completed. Pending, skipped, missing, duplicate and unknown leaves all
  113 | // refuse, even when Woodpecker's aggregate status says success.
  114 | func verifyServerOutcome(p Plan, r Request, run ServerPipeline, configs []ServerConfiguration) (int, error) {
  115 | 	if p.Server == nil || p.validateShape() != nil || r.Validate() != nil || r.PlanID != p.ID || r.PlanDigest != Digest(p) || r.Repository != p.Repository || r.BaseSHA != p.Server.BaseSHA {
  116 | 		return 0, errors.New("ci.server_request_policy_mismatch")
  117 | 	}
  118 | 	s := p.Server
  119 | 	if s.Source != nil && (s.Source.PipelineNumber < 1 || s.Source.PipelineNumber != run.Number) {
  120 | 		return 0, errors.New("ci.server_pipeline_binding_mismatch")
  121 | 	}
  122 | 	if len(configs) != 1 || configs[0].Name != s.Workflow || BytesDigest(configs[0].Data) != s.ConfigurationSHA256 {
  123 | 		return 0, errors.New("ci.server_configuration_not_authorized")
  124 | 	}
  125 | 	if run.ID < 1 || run.Number < 1 || run.Commit != r.HeadSHA || run.Event != s.Event || run.Ref != s.Ref || run.Version != s.Version || run.RerunCount != 0 || run.Started < 1 || run.Finished < run.Started || (run.Status != "success" && run.Status != "failure") || len(run.Workflows) != 1 {
  126 | 		return 0, errors.New("ci.server_outcome_unavailable")
  127 | 	}
  128 | 	w := run.Workflows[0]
  129 | 	if w.ID < 1 || w.PipelineID != run.ID || w.Name != s.Workflow || w.AgentID != s.AgentID || w.State != run.Status || w.Started < run.Started || w.Finished > run.Finished || w.Finished < w.Started || len(w.Children) != len(s.RequiredLeaves) {
  130 | 		return 0, errors.New("ci.server_workflow_mismatch")
  131 | 	}
  132 | 	seen := map[string]bool{}
  133 | 	ids := map[int64]bool{}
  134 | 	code := 0
  135 | 	for _, child := range w.Children {
  136 | 		if child.ID < 1 || ids[child.ID] || seen[child.Name] || child.PipelineID != run.ID || child.Started < w.Started || child.Finished > w.Finished || child.Finished < child.Started || child.ExitCode < 0 || child.ExitCode > 255 {
  137 | 			return 0, errors.New("ci.server_leaf_invalid")
  138 | 		}
  139 | 		seen[child.Name], ids[child.ID] = true, true
  140 | 		switch {
  141 | 		case child.State == "success" && child.ExitCode == 0:
  142 | 		case child.State == "failure" && child.ExitCode != 0:
  143 | 			code = child.ExitCode
  144 | 		default:
  145 | 			return 0, errors.New("ci.server_leaf_incomplete")
  146 | 		}
  147 | 	}
  148 | 	for _, required := range s.RequiredLeaves {
  149 | 		if !seen[required] {
  150 | 			return 0, errors.New("ci.server_required_leaf_missing")
  151 | 		}
  152 | 	}
  153 | 	if (code == 0) != (run.Status == "success") {
  154 | 		return 0, errors.New("ci.server_aggregate_inconsistent")
  155 | 	}
  156 | 	return code, nil
  157 | }
````````

## SOURCE internal/localci/server_policy_test.go

Original bytes: 5925; SHA256 `0d689d24e5a5f2f9168e9fbfe1d7ac648674204010e4f1f5b4f0863ed8ac19f1`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"strings"
    5 | 	"testing"
    6 | 	"time"
    7 | )
    8 | 
    9 | func serverFixture() (Plan, Request, ServerPipeline, []ServerConfiguration) {
   10 | 	config := []byte("independently authorized complete workflow")
   11 | 	p := Plan{Schema: "zeo.ci-plan/v1", ID: "server", Repository: "fixture/repo", RepositoryPath: "/fixture/repo", CheckName: "ci/zeo/go", Image: "sha256:" + strings.Repeat("a", 64), WorkerSHA256: strings.Repeat("b", 64), TimeoutSeconds: 60, Server: &ServerPolicy{URL: "https://ci.example.invalid", RepositoryID: 3, AgentID: 1, Version: "3.18.1", Workflow: "required", ConfigurationSHA256: BytesDigest(config), BaseSHA: strings.Repeat("c", 40), Event: "push", Ref: "refs/heads/candidate", RequiredLeaves: []string{"git", "governance", "full-gate"}}}
   12 | 	p.Server.CredentialFile = "/private/controller/api-token"
   13 | 	r := Request{Schema: "zeo.ci-request/v1", PlanID: p.ID, PlanDigest: Digest(p), Repository: p.Repository, HeadSHA: strings.Repeat("d", 40), BaseSHA: p.Server.BaseSHA, SourceDigest: strings.Repeat("e", 64), Generation: "frozen1", CreatedAt: time.Unix(1, 0)}
   14 | 	r.ID = r.Key()
   15 | 	w := ServerWorkflow{ID: 5, PipelineID: 10, Name: "required", State: "success", AgentID: 1, Started: 20, Finished: 30}
   16 | 	for i, name := range p.Server.RequiredLeaves {
   17 | 		w.Children = append(w.Children, ServerStep{ID: int64(i + 1), PipelineID: 10, Name: name, State: "success", Started: 21, Finished: 29})
   18 | 	}
   19 | 	run := ServerPipeline{ID: 10, Number: 7, Commit: r.HeadSHA, Event: "push", Ref: p.Server.Ref, Status: "success", Version: "3.18.1", Started: 20, Finished: 30, Workflows: []ServerWorkflow{w}}
   20 | 	return p, r, run, []ServerConfiguration{{Name: "required", Data: config}}
   21 | }
   22 | 
   23 | func TestServerCompletePolicyOutcome(t *testing.T) {
   24 | 	p, r, run, configs := serverFixture()
   25 | 	if code, err := verifyServerOutcome(p, r, run, configs); err != nil || code != 0 {
   26 | 		t.Fatalf("complete run: %d %v", code, err)
   27 | 	}
   28 | 	run.Status, run.Workflows[0].State = "failure", "failure"
   29 | 	run.Workflows[0].Children[2].State = "failure"
   30 | 	run.Workflows[0].Children[2].ExitCode = 17
   31 | 	if code, err := verifyServerOutcome(p, r, run, configs); err != nil || code != 17 {
   32 | 		t.Fatalf("real leaf failure: %d %v", code, err)
   33 | 	}
   34 | }
   35 | 
   36 | func TestServerRefusesIncompleteOrSubstitutedEvidence(t *testing.T) {
   37 | 	for _, tc := range []struct {
   38 | 		name   string
   39 | 		mutate func(*Plan, *Request, *ServerPipeline, *[]ServerConfiguration)
   40 | 	}{
   41 | 		{"omitted configuration check", func(_ *Plan, _ *Request, _ *ServerPipeline, c *[]ServerConfiguration) {
   42 | 			(*c)[0].Data = []byte("workflow with governance removed")
   43 | 		}},
   44 | 		{"missing leaf", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   45 | 			v.Workflows[0].Children = v.Workflows[0].Children[:2]
   46 | 		}},
   47 | 		{"pending leaf with zero exit", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   48 | 			v.Workflows[0].Children[1].State = "pending"
   49 | 		}},
   50 | 		{"skipped leaf", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   51 | 			v.Workflows[0].Children[1].State = "skipped"
   52 | 		}},
   53 | 		{"failure under green aggregate", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   54 | 			v.Workflows[0].Children[1].State = "failure"
   55 | 			v.Workflows[0].Children[1].ExitCode = 17
   56 | 		}},
   57 | 		{"unknown leaf", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   58 | 			v.Workflows[0].Children[1].Name = "acknowledgment"
   59 | 		}},
   60 | 		{"duplicate leaf", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   61 | 			v.Workflows[0].Children[1].Name = "git"
   62 | 		}},
   63 | 		{"duplicate step identity", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   64 | 			v.Workflows[0].Children[1].ID = 1
   65 | 		}},
   66 | 		{"different source old success", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   67 | 			v.Commit = strings.Repeat("f", 40)
   68 | 		}},
   69 | 		{"different base", func(_ *Plan, r *Request, _ *ServerPipeline, _ *[]ServerConfiguration) {
   70 | 			r.BaseSHA = strings.Repeat("f", 40)
   71 | 			r.ID = r.Key()
   72 | 		}},
   73 | 		{"different repository", func(_ *Plan, r *Request, _ *ServerPipeline, _ *[]ServerConfiguration) {
   74 | 			r.Repository = "other/repo"
   75 | 			r.ID = r.Key()
   76 | 		}},
   77 | 		{"different agent", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) { v.Workflows[0].AgentID = 2 }},
   78 | 		{"worker unavailable", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   79 | 			v.Status = "pending"
   80 | 			v.Started = 0
   81 | 			v.Finished = 0
   82 | 		}},
   83 | 		{"missing config", func(_ *Plan, _ *Request, _ *ServerPipeline, c *[]ServerConfiguration) { *c = nil }},
   84 | 		{"rerun replaced execution", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) { v.RerunCount = 1 }},
   85 | 		{"workflow foreign pipeline", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) { v.Workflows[0].PipelineID++ }},
   86 | 		{"leaf foreign pipeline", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   87 | 			v.Workflows[0].Children[1].PipelineID++
   88 | 		}},
   89 | 		{"missing completion time", func(_ *Plan, _ *Request, v *ServerPipeline, _ *[]ServerConfiguration) {
   90 | 			v.Workflows[0].Children[1].Finished = 0
   91 | 		}},
   92 | 	} {
   93 | 		t.Run(tc.name, func(t *testing.T) {
   94 | 			p, r, run, configs := serverFixture()
   95 | 			tc.mutate(&p, &r, &run, &configs)
   96 | 			if code, err := verifyServerOutcome(p, r, run, configs); err == nil {
   97 | 				t.Fatalf("unauthorized completion: code %d", code)
   98 | 			}
   99 | 		})
  100 | 	}
  101 | }
  102 | 
  103 | func TestServerPolicyPreservesHistoricalPlanBytes(t *testing.T) {
  104 | 	_, p, _ := fixture(t)
  105 | 	before := Digest(p)
  106 | 	p.Server = nil
  107 | 	if Digest(p) != before || strings.Contains(string(workflow(p, Request{})), "server") {
  108 | 		t.Fatal("historical plan changed")
  109 | 	}
  110 | 	server, _, _, _ := serverFixture()
  111 | 	server.Server.RequiredLeaves = []string{"git", "git"}
  112 | 	if server.Validate() == nil {
  113 | 		t.Fatal("duplicate policy accepted")
  114 | 	}
  115 | 	server, _, _, _ = serverFixture()
  116 | 	server.Server.URL = "https://user:secret@example.invalid"
  117 | 	if server.Validate() == nil {
  118 | 		t.Fatal("URL credentials accepted")
  119 | 	}
  120 | }
````````

## SOURCE internal/localci/server_range_test.go

Original bytes: 4845; SHA256 `ff9e159f7a57956971d7d62d65996c81fc292a53e4d8ed868b761e7b2153f5d6`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"net/http"
    7 | 	"net/http/httptest"
    8 | 	"strings"
    9 | 	"testing"
   10 | )
   11 | 
   12 | func TestStandingServerRequiresActualRangeAndCompleteSuccessfulLog(t *testing.T) {
   13 | 	_, _, pipeline, configs := serverFixture()
   14 | 	var plan Plan
   15 | 	var log string
   16 | 	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
   17 | 		switch r.URL.Path {
   18 | 		case "/api/repos/3":
   19 | 			json.NewEncoder(w).Encode(map[string]any{"full_name": plan.Repository, "active": true})
   20 | 		case "/api/repos/3/pipelines/7":
   21 | 			json.NewEncoder(w).Encode(pipeline)
   22 | 		case "/api/repos/3/pipelines/7/config":
   23 | 			json.NewEncoder(w).Encode(configs)
   24 | 		case "/api/repos/3/pipelines":
   25 | 			json.NewEncoder(w).Encode([]ServerPipeline{pipeline})
   26 | 		default:
   27 | 			if strings.HasPrefix(r.URL.Path, "/api/repos/3/logs/7/") {
   28 | 				w.Write([]byte(log))
   29 | 			} else {
   30 | 				w.WriteHeader(404)
   31 | 			}
   32 | 		}
   33 | 	}))
   34 | 	defer server.Close()
   35 | 	store, installed, request := fixtureWithPlan(t, func(p *Plan) {
   36 | 		v, _, _, _ := serverFixture()
   37 | 		v.RepositoryPath = p.RepositoryPath
   38 | 		head, err := git(context.Background(), p.RepositoryPath, "rev-parse", "HEAD")
   39 | 		if err != nil {
   40 | 			t.Fatal(err)
   41 | 		}
   42 | 		v.Server.BaseSHA = head
   43 | 		v.Server.URL = server.URL
   44 | 		v.Server.Source = &ServerSource{TargetBranch: "main", PullRequest: 12, PipelineNumber: 7, RangeLeaf: "governance"}
   45 | 		*p = v
   46 | 	})
   47 | 	plan = installed
   48 | 	pipeline.Commit = request.HeadSHA
   49 | 	marker := "\nZEO_GOVERNANCE_RANGE " + request.BaseSHA + " " + request.HeadSHA + "\n"
   50 | 	green := "\nmake verify GREEN: every configured Go corpus gate passed\n"
   51 | 	for _, bad := range []string{"", marker, green, strings.Replace(marker, request.BaseSHA, strings.Repeat("f", 40), 1) + green, marker + marker + green} {
   52 | 		log = bad
   53 | 		if _, err := store.observeServer(context.Background(), request.ID, 7, server.Client(), "token"); err == nil || err.Error() != "ci.server_range_evidence_incomplete" {
   54 | 			t.Fatalf("accepted bad evidence: %v", err)
   55 | 		}
   56 | 		if _, err := store.Receipt(request.ID); err == nil {
   57 | 			t.Fatal("negative wrote receipt")
   58 | 		}
   59 | 	}
   60 | 	log = marker + green
   61 | 	receipt, err := store.observeServer(context.Background(), request.ID, 7, server.Client(), "token")
   62 | 	if err != nil || receipt.State != "PASSED" {
   63 | 		t.Fatalf("valid range: %s %v", receipt.State, err)
   64 | 	}
   65 | }
   66 | 
   67 | func TestManualServerOutcomeRequiresItsOwnPipeline(t *testing.T) {
   68 | 	p, r, run, configs := serverFixture()
   69 | 	p.Server.Event = "manual"
   70 | 	p.Server.Source = &ServerSource{TargetBranch: "main", PullRequest: 12, PipelineNumber: run.Number, RangeLeaf: "governance"}
   71 | 	r.PlanDigest = Digest(p)
   72 | 	r.ID = r.Key()
   73 | 	run.Event = "manual"
   74 | 	if _, err := verifyServerOutcome(p, r, run, configs); err != nil {
   75 | 		t.Fatal(err)
   76 | 	}
   77 | 	run.Number++
   78 | 	if _, err := verifyServerOutcome(p, r, run, configs); err == nil {
   79 | 		t.Fatal("different pipeline reused manual authority")
   80 | 	}
   81 | 	run.Number--
   82 | 	run.RerunCount = 1
   83 | 	if _, err := verifyServerOutcome(p, r, run, configs); err == nil {
   84 | 		t.Fatal("mutated old execution reused manual authority")
   85 | 	}
   86 | }
   87 | 
   88 | func TestManualTriggerReconciliationUsesProviderMessageWrapper(t *testing.T) {
   89 | 	run := ServerPipeline{Event: "manual", Ref: "refs/heads/principal/change"}
   90 | 	requested := "ZEO Runtime qualification abc123"
   91 | 	actual := "MANUAL: ZEO Runtime qualification abc123 @ principal/change"
   92 | 	if !serverTriggerMessageMatches(run, actual, requested) {
   93 | 		t.Fatal("provider response lost its recorded trigger identity")
   94 | 	}
   95 | 	for _, bad := range []string{requested, actual + " extra", strings.Replace(actual, "abc123", "other", 1), strings.Replace(actual, "principal/change", "main", 1)} {
   96 | 		if serverTriggerMessageMatches(run, bad, requested) {
   97 | 			t.Fatalf("unrelated manual message matched: %q", bad)
   98 | 		}
   99 | 	}
  100 | 	run.Event = "push"
  101 | 	if serverTriggerMessageMatches(run, actual, requested) {
  102 | 		t.Fatal("push acquired manual trigger identity")
  103 | 	}
  104 | }
  105 | 
  106 | func TestServerRangeEvidenceAcceptsEOFAndRejectsPartialLines(t *testing.T) {
  107 | 	request := Request{HeadSHA: strings.Repeat("a", 40), BaseSHA: strings.Repeat("b", 40)}
  108 | 	marker := "ZEO_GOVERNANCE_RANGE " + request.BaseSHA + " " + request.HeadSHA
  109 | 	green := "make verify GREEN: every configured Go corpus gate passed"
  110 | 	for _, log := range []string{marker + "\n" + green, marker + "\n" + green + "\n", "\n" + marker + "\n" + green + "\n"} {
  111 | 		if !validServerRangeEvidence([]byte(log), request, true) {
  112 | 			t.Fatalf("complete provider lines refused: %q", log)
  113 | 		}
  114 | 	}
  115 | 	for _, log := range []string{marker, green, marker + "\npartial " + green, marker + "\n" + green + " extra", "partial " + marker + "\n" + green, marker + "\n" + marker + "\n" + green} {
  116 | 		if validServerRangeEvidence([]byte(log), request, true) {
  117 | 			t.Fatalf("incomplete or ambiguous evidence accepted: %q", log)
  118 | 		}
  119 | 	}
  120 | 	if !validServerRangeEvidence([]byte(marker), request, false) {
  121 | 		t.Fatal("failed execution requires range evidence but cannot require success")
  122 | 	}
  123 | }
````````

## SOURCE internal/localci/server_trigger_guard.go

Original bytes: 3313; SHA256 `0de64ded799c6c1ddf408a649757491b1caae05c284017025a9ca4d2034d4025`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"encoding/json"
    5 | 	"errors"
    6 | 	"os"
    7 | 	"path/filepath"
    8 | 	"strings"
    9 | 
   10 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   11 | )
   12 | 
   13 | // Trigger intents are trusted-root admission records written before a provider
   14 | // write. A missing response remains uncertain even if inventory is temporarily
   15 | // empty. Reconcile the original generation before dispatching another attempt.
   16 | func (s Store) RequireResolvedServerTriggers(repository, head, check, exceptKey string) error {
   17 | 	_, err := s.serverTriggerPipelines(repository, head, check, exceptKey)
   18 | 	return err
   19 | }
   20 | 
   21 | func (s Store) validateServerTriggerPublication(request Request, plan Plan) error {
   22 | 	if plan.Server == nil || plan.Server.Source == nil {
   23 | 		return nil
   24 | 	}
   25 | 	numbers, err := s.serverTriggerPipelines(request.Repository, request.HeadSHA, plan.CheckName, "")
   26 | 	if err != nil {
   27 | 		return err
   28 | 	}
   29 | 	for _, number := range numbers {
   30 | 		if number > plan.Server.Source.PipelineNumber {
   31 | 			return errors.New("ci.server_trigger_superseded")
   32 | 		}
   33 | 	}
   34 | 	return nil
   35 | }
   36 | 
   37 | func (s Store) serverTriggerPipelines(repository, head, check, exceptKey string) ([]int64, error) {
   38 | 	if repository == "" || !shaPattern.MatchString(head) || check == "" || (exceptKey != "" && !digestPattern.MatchString(exceptKey)) {
   39 | 		return nil, errors.New("ci.server_trigger_guard_invalid")
   40 | 	}
   41 | 	dir := filepath.Join(s.Root, "server-ci", "triggers")
   42 | 	if _, err := os.Lstat(dir); os.IsNotExist(err) {
   43 | 		return nil, nil
   44 | 	}
   45 | 	if seatprofile.ValidatePrivateDirectory(dir) != nil {
   46 | 		return nil, errors.New("ci.server_trigger_inventory_invalid")
   47 | 	}
   48 | 	entries, err := os.ReadDir(dir)
   49 | 	if err != nil || len(entries) > 1024 {
   50 | 		return nil, errors.New("ci.server_trigger_inventory_limit")
   51 | 	}
   52 | 	var numbers []int64
   53 | 	for _, entry := range entries {
   54 | 		key := strings.TrimSuffix(entry.Name(), ".json")
   55 | 		if entry.Name() != key+".json" || !digestPattern.MatchString(key) || entry.IsDir() {
   56 | 			return nil, errors.New("ci.server_trigger_inventory_invalid")
   57 | 		}
   58 | 		if key == exceptKey {
   59 | 			continue
   60 | 		}
   61 | 		data, err := seatprofile.ReadPrivateDocument(filepath.Join(dir, entry.Name()))
   62 | 		var intent struct {
   63 | 			Repository string `json:"repository"`
   64 | 			Check      string `json:"check"`
   65 | 			Head       string `json:"head"`
   66 | 			State      string `json:"state"`
   67 | 		}
   68 | 		if err != nil || json.Unmarshal(data, &intent) != nil || !shaPattern.MatchString(intent.Head) || intent.State != "DISPATCHING" {
   69 | 			return nil, errors.New("ci.server_trigger_inventory_invalid")
   70 | 		}
   71 | 		// Old records predate explicit repository/check fields. Their matching
   72 | 		// head must fail closed rather than silently lose pending authority.
   73 | 		if intent.Head != head || (intent.Repository != "" && intent.Repository != repository) || (intent.Check != "" && intent.Check != check) {
   74 | 			continue
   75 | 		}
   76 | 		path := filepath.Join(s.Root, "server-ci", "trigger-responses", entry.Name())
   77 | 		if _, err := os.Lstat(path); os.IsNotExist(err) {
   78 | 			return nil, errors.New("ci.server_trigger_requires_reconciliation")
   79 | 		}
   80 | 		data, err = seatprofile.ReadPrivateDocument(path)
   81 | 		var response struct {
   82 | 			Pipeline int64 `json:"pipeline"`
   83 | 		}
   84 | 		if err != nil || json.Unmarshal(data, &response) != nil || response.Pipeline < 1 {
   85 | 			return nil, errors.New("ci.server_trigger_response_invalid")
   86 | 		}
   87 | 		numbers = append(numbers, response.Pipeline)
   88 | 	}
   89 | 	return numbers, nil
   90 | }
````````

## SOURCE internal/localci/server_trigger_guard_test.go

Original bytes: 2465; SHA256 `a54b0bfb71d9c47c121659575a85642d340fb7bd22eec6f88d01dd5bc1c0c4cb`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"encoding/json"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"strings"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestUncertainTriggerBlocksOldPublicationAndDifferentRetry(t *testing.T) {
   12 | 	root := t.TempDir()
   13 | 	key, head := strings.Repeat("a", 64), strings.Repeat("b", 40)
   14 | 	store := Store{Root: root}
   15 | 	request := Request{Repository: "owner/repo", HeadSHA: head}
   16 | 	plan := Plan{CheckName: "ci/zeo/org", Server: &ServerPolicy{Source: &ServerSource{PipelineNumber: 23}}}
   17 | 	write := func(kind string, value any) {
   18 | 		t.Helper()
   19 | 		dir := filepath.Join(root, "server-ci", kind)
   20 | 		if err := os.MkdirAll(dir, 0700); err != nil {
   21 | 			t.Fatal(err)
   22 | 		}
   23 | 		data, err := json.Marshal(value)
   24 | 		if err != nil {
   25 | 			t.Fatal(err)
   26 | 		}
   27 | 		if err := os.WriteFile(filepath.Join(dir, key+".json"), data, 0600); err != nil {
   28 | 			t.Fatal(err)
   29 | 		}
   30 | 	}
   31 | 	if err := store.validateServerTriggerPublication(request, plan); err != nil {
   32 | 		t.Fatal(err)
   33 | 	}
   34 | 	write("triggers", map[string]string{"repository": request.Repository, "check": plan.CheckName, "head": head, "state": "DISPATCHING"})
   35 | 	if err := store.validateServerTriggerPublication(request, plan); err == nil || err.Error() != "ci.server_trigger_requires_reconciliation" {
   36 | 		t.Fatalf("uncertain write did not block publication: %v", err)
   37 | 	}
   38 | 	if err := store.RequireResolvedServerTriggers(request.Repository, head, plan.CheckName, strings.Repeat("c", 64)); err == nil {
   39 | 		t.Fatal("a different generation bypassed uncertain execution")
   40 | 	}
   41 | 	if err := store.RequireResolvedServerTriggers(request.Repository, head, plan.CheckName, key); err != nil {
   42 | 		t.Fatal("original generation cannot reconcile its provider response", err)
   43 | 	}
   44 | 	if err := store.RequireResolvedServerTriggers(request.Repository, strings.Repeat("d", 40), plan.CheckName, ""); err != nil {
   45 | 		t.Fatal("unrelated head inherited pending authority", err)
   46 | 	}
   47 | 	write("trigger-responses", map[string]int64{"pipeline": 24})
   48 | 	if err := store.validateServerTriggerPublication(request, plan); err == nil || err.Error() != "ci.server_trigger_superseded" {
   49 | 		t.Fatalf("newer acknowledged execution did not supersede old receipt: %v", err)
   50 | 	}
   51 | 	plan.Server.Source.PipelineNumber = 24
   52 | 	if err := store.validateServerTriggerPublication(request, plan); err != nil {
   53 | 		t.Fatal("acknowledged current execution refused", err)
   54 | 	}
   55 | 	plan.Server.Source.PipelineNumber = 25
   56 | 	if err := store.validateServerTriggerPublication(request, plan); err != nil {
   57 | 		t.Fatal("historical resolved intent blocked later qualification", err)
   58 | 	}
   59 | }
````````

## SOURCE internal/localci/source_bundle.go

Original bytes: 535; SHA256 `dddf355fd602bbcc19e1ad0bbaafb17ed19b9ffcca3dfd7398bf0021f4b62638`.

````````text
    1 | package localci
    2 | 
    3 | import "errors"
    4 | 
    5 | // SourceBundle returns only the retained, private bytes bound to the request.
    6 | // Publishers also compare these bytes with their verified signed receipt.
    7 | func (s Store) SourceBundle(id string) ([]byte, error) {
    8 | 	r, err := s.Request(id)
    9 | 	if err != nil {
   10 | 		return nil, err
   11 | 	}
   12 | 	b, err := readBlob(s.dir("requests", id, "source.bundle"), maxSourceBytes)
   13 | 	if err != nil {
   14 | 		return nil, err
   15 | 	}
   16 | 	if BytesDigest(b) != r.SourceDigest {
   17 | 		return nil, errors.New("ci.source_digest_mismatch")
   18 | 	}
   19 | 	return b, nil
   20 | }
````````

## SOURCE internal/localci/source_bundle_test.go

Original bytes: 707; SHA256 `34f0b4c93b2c91238036342566504c11b3b76d1ce7343cfee71307e87b20714d`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"os"
    5 | 	"testing"
    6 | )
    7 | 
    8 | func TestSourceBundlePreservesAndChecksRetainedBytes(t *testing.T) {
    9 | 	s, id := receiptDigestFixture(t)
   10 | 	b, err := s.SourceBundle(id)
   11 | 	if err != nil || string(b) != "fixture-source" {
   12 | 		t.Fatalf("source %q: %v", b, err)
   13 | 	}
   14 | 	path := s.dir("requests", id, "source.bundle")
   15 | 	if err := os.WriteFile(path, []byte("changed"), 0600); err != nil {
   16 | 		t.Fatal(err)
   17 | 	}
   18 | 	if _, err := s.SourceBundle(id); err == nil {
   19 | 		t.Fatal("changed source accepted")
   20 | 	}
   21 | 	if err := os.Remove(path); err != nil {
   22 | 		t.Fatal(err)
   23 | 	}
   24 | 	if err := os.Symlink("request.json", path); err != nil {
   25 | 		t.Fatal(err)
   26 | 	}
   27 | 	if _, err := s.SourceBundle(id); err == nil {
   28 | 		t.Fatal("symlink accepted")
   29 | 	}
   30 | }
````````

## SOURCE internal/localci/store.go

Original bytes: 7587; SHA256 `c4514809a6d3e305bb46d5f8899721ea85ec14e6d4c3c9053586c1eab06f09ce`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"crypto/ed25519"
    6 | 	"crypto/rand"
    7 | 	"encoding/json"
    8 | 	"errors"
    9 | 	"os"
   10 | 	"os/exec"
   11 | 	"path/filepath"
   12 | 	"strings"
   13 | 	"time"
   14 | 
   15 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   16 | 	"github.com/zeroemployeeorg/zero-employee/internal/terminalactivation"
   17 | )
   18 | 
   19 | type Store struct{ Root string }
   20 | 
   21 | func (s Store) dir(parts ...string) string {
   22 | 	return filepath.Join(append([]string{s.Root, "local-ci"}, parts...)...)
   23 | }
   24 | func (s Store) init() error {
   25 | 	if seatprofile.ValidatePrivateDirectory(s.Root) != nil {
   26 | 		return errors.New("ci.root_unsafe")
   27 | 	}
   28 | 	return os.MkdirAll(s.dir(), 0700)
   29 | }
   30 | func write(path string, v any) error {
   31 | 	if err := os.MkdirAll(filepath.Dir(path), 0700); err != nil {
   32 | 		return err
   33 | 	}
   34 | 	b, err := json.Marshal(v)
   35 | 	if err != nil {
   36 | 		return err
   37 | 	}
   38 | 	return terminalactivation.WritePrivateArtifact(path, b)
   39 | }
   40 | func read(path string, v any) error {
   41 | 	b, err := seatprofile.ReadPrivateDocument(path)
   42 | 	if err != nil {
   43 | 		return err
   44 | 	}
   45 | 	return json.Unmarshal(b, v)
   46 | }
   47 | func (s Store) Install(p Plan) error {
   48 | 	if err := s.init(); err != nil {
   49 | 		return err
   50 | 	}
   51 | 	if err := p.Validate(); err != nil {
   52 | 		return err
   53 | 	}
   54 | 	return write(s.dir("plans", p.ID+".json"), p)
   55 | }
   56 | func (s Store) Plan(id string) (Plan, error) {
   57 | 	var p Plan
   58 | 	if !namePattern.MatchString(id) {
   59 | 		return p, errors.New("ci.plan_invalid")
   60 | 	}
   61 | 	if err := read(s.dir("plans", id+".json"), &p); err != nil {
   62 | 		return p, err
   63 | 	}
   64 | 	if p.ID != id {
   65 | 		return p, errors.New("ci.plan_invalid")
   66 | 	}
   67 | 	return p, p.validateShape()
   68 | }
   69 | func (s Store) key() (ed25519.PrivateKey, error) {
   70 | 	if err := s.init(); err != nil {
   71 | 		return nil, err
   72 | 	}
   73 | 	path := s.dir("receipt-signing-key")
   74 | 	b, err := seatprofile.ReadPrivateDocument(path)
   75 | 	if err != nil {
   76 | 		if _, statErr := os.Lstat(path); !os.IsNotExist(statErr) {
   77 | 			return nil, errors.New("ci.signing_key_unavailable")
   78 | 		}
   79 | 		_, key, err := ed25519.GenerateKey(rand.Reader)
   80 | 		if err != nil {
   81 | 			return nil, err
   82 | 		}
   83 | 		if err := terminalactivation.WritePrivateArtifact(path, key); err != nil {
   84 | 			// Another concurrent request may have installed the key. Read back custody.
   85 | 			b, err = seatprofile.ReadPrivateDocument(path)
   86 | 			if err != nil {
   87 | 				return nil, errors.New("ci.signing_key_unavailable")
   88 | 			}
   89 | 		} else {
   90 | 			b = key
   91 | 		}
   92 | 	}
   93 | 	if len(b) != ed25519.PrivateKeySize {
   94 | 		return nil, errors.New("ci.signing_key_invalid")
   95 | 	}
   96 | 	return ed25519.PrivateKey(b), nil
   97 | }
   98 | func (s Store) PublicKey() (ed25519.PublicKey, error) {
   99 | 	key, err := s.key()
  100 | 	if err != nil {
  101 | 		return nil, err
  102 | 	}
  103 | 	return key.Public().(ed25519.PublicKey), nil
  104 | }
  105 | func git(ctx context.Context, path string, args ...string) (string, error) {
  106 | 	cmd := exec.CommandContext(ctx, "git", append([]string{"-C", path, "-c", "core.hooksPath=/dev/null", "-c", "core.fsmonitor=false"}, args...)...)
  107 | 	cmd.Env = []string{"PATH=" + os.Getenv("PATH"), "GIT_TERMINAL_PROMPT=0", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_CONFIG_NOSYSTEM=1", "LC_ALL=C"}
  108 | 	b, err := cmd.Output()
  109 | 	if err != nil {
  110 | 		return "", errors.New("ci.git_observation_failed")
  111 | 	}
  112 | 	return strings.TrimSpace(string(b)), nil
  113 | }
  114 | func (s Store) Prepare(ctx context.Context, planID, head, base, generation string) (Request, error) {
  115 | 	var r Request
  116 | 	p, err := s.Plan(planID)
  117 | 	if err != nil {
  118 | 		return r, err
  119 | 	}
  120 | 	if !shaPattern.MatchString(head) || !shaPattern.MatchString(base) || !namePattern.MatchString(generation) {
  121 | 		return r, errors.New("ci.candidate_invalid")
  122 | 	}
  123 | 	r = Request{Schema: "zeo.ci-request/v1", PlanID: p.ID, PlanDigest: Digest(p), Repository: p.Repository, HeadSHA: head, BaseSHA: base, Generation: generation, CreatedAt: time.Now().UTC()}
  124 | 	r.ID = r.Key()
  125 | 	dir := s.dir("requests", r.ID)
  126 | 	path := filepath.Join(dir, "request.json")
  127 | 	if old, err := s.Request(r.ID); err == nil {
  128 | 		return old, nil
  129 | 	} else if _, statErr := os.Lstat(path); !os.IsNotExist(statErr) {
  130 | 		return r, errors.New("ci.request_unreadable")
  131 | 	}
  132 | 	current, err := git(ctx, p.RepositoryPath, "rev-parse", "HEAD")
  133 | 	if err != nil || current != head {
  134 | 		return r, errors.New("ci.head_changed")
  135 | 	}
  136 | 	status, err := git(ctx, p.RepositoryPath, "status", "--porcelain", "--untracked-files=all")
  137 | 	if err != nil || status != "" {
  138 | 		return r, errors.New("ci.workspace_not_frozen")
  139 | 	}
  140 | 	remote, err := git(ctx, p.RepositoryPath, "remote", "get-url", "origin")
  141 | 	if err != nil {
  142 | 		return r, err
  143 | 	}
  144 | 	if remote != "https://github.com/"+p.Repository+".git" && remote != "https://github.com/"+p.Repository && remote != "git@github.com:"+p.Repository+".git" {
  145 | 		return r, errors.New("ci.repository_binding_mismatch")
  146 | 	}
  147 | 	if _, err := git(ctx, p.RepositoryPath, "merge-base", "--is-ancestor", base, head); err != nil {
  148 | 		return r, errors.New("ci.base_not_ancestor")
  149 | 	}
  150 | 	if err := os.MkdirAll(dir, 0700); err != nil {
  151 | 		return r, err
  152 | 	}
  153 | 	// Export only committed Git bytes. No working files, local Git configuration,
  154 | 	// credential stores or host directories cross into the executor.
  155 | 	temp, err := os.CreateTemp(dir, ".bundle-*")
  156 | 	if err != nil {
  157 | 		return r, err
  158 | 	}
  159 | 	temp.Close()
  160 | 	defer os.Remove(temp.Name())
  161 | 	if _, err := git(ctx, p.RepositoryPath, "bundle", "create", temp.Name(), "HEAD"); err != nil {
  162 | 		return r, err
  163 | 	}
  164 | 	b, err := os.ReadFile(temp.Name())
  165 | 	if err != nil {
  166 | 		return r, err
  167 | 	}
  168 | 	r.SourceDigest = BytesDigest(b)
  169 | 	if err := writeBlob(filepath.Join(dir, "source.bundle"), b); err != nil {
  170 | 		return r, err
  171 | 	}
  172 | 	if err := r.Validate(); err != nil {
  173 | 		return r, err
  174 | 	}
  175 | 	return r, write(path, r)
  176 | }
  177 | func (s Store) Request(id string) (Request, error) {
  178 | 	var r Request
  179 | 	if !digestPattern.MatchString(id) {
  180 | 		return r, errors.New("ci.request_invalid")
  181 | 	}
  182 | 	if err := read(s.dir("requests", id, "request.json"), &r); err != nil {
  183 | 		return r, err
  184 | 	}
  185 | 	if r.ID != id {
  186 | 		return r, errors.New("ci.request_invalid")
  187 | 	}
  188 | 	return r, r.Validate()
  189 | }
  190 | func (s Store) Requests() ([]Request, error) {
  191 | 	entries, err := os.ReadDir(s.dir("requests"))
  192 | 	if os.IsNotExist(err) {
  193 | 		return []Request{}, nil
  194 | 	}
  195 | 	if err != nil {
  196 | 		return nil, err
  197 | 	}
  198 | 	out := []Request{}
  199 | 	for _, entry := range entries {
  200 | 		if !entry.IsDir() {
  201 | 			continue
  202 | 		}
  203 | 		r, err := s.Request(entry.Name())
  204 | 		if err != nil {
  205 | 			return nil, err
  206 | 		}
  207 | 		out = append(out, r)
  208 | 	}
  209 | 	return out, nil
  210 | }
  211 | func (s Store) Receipt(id string) (Receipt, error) {
  212 | 	return s.receiptWithKey(id, s.PublicKey)
  213 | }
  214 | 
  215 | func (s Store) receiptWithKey(id string, publicKey func() (ed25519.PublicKey, error)) (Receipt, error) {
  216 | 	var r Receipt
  217 | 	request, err := s.Request(id)
  218 | 	if err != nil {
  219 | 		return r, err
  220 | 	}
  221 | 	p, err := s.Plan(request.PlanID)
  222 | 	if err != nil {
  223 | 		return r, err
  224 | 	}
  225 | 	if _, err := os.Lstat(s.dir("requests", id, "recovery.json")); !os.IsNotExist(err) {
  226 | 		return s.recoveredReceiptWithKey(id, request, p, publicKey)
  227 | 	}
  228 | 	if err := read(s.dir("requests", id, "receipt.json"), &r); err != nil {
  229 | 		return r, err
  230 | 	}
  231 | 	pub, err := publicKey()
  232 | 	if err != nil {
  233 | 		return r, err
  234 | 	}
  235 | 	if Digest(r.Request) != Digest(request) {
  236 | 		return r, errors.New("ci.receipt_request_mismatch")
  237 | 	}
  238 | 	if err := r.Verify(pub, p); err != nil {
  239 | 		return r, err
  240 | 	}
  241 | 	b, err := readBlob(s.dir("requests", id, "output.log"), maxLogBytes)
  242 | 	if err != nil || BytesDigest(b) != r.LogDigest || int64(len(b)) != r.LogBytes {
  243 | 		return r, errors.New("ci.log_evidence_changed")
  244 | 	}
  245 | 	return r, nil
  246 | }
  247 | 
  248 | func (s Store) Plans() ([]Plan, error) {
  249 | 	entries, err := os.ReadDir(s.dir("plans"))
  250 | 	if os.IsNotExist(err) {
  251 | 		return []Plan{}, nil
  252 | 	}
  253 | 	if err != nil {
  254 | 		return nil, err
  255 | 	}
  256 | 	out := []Plan{}
  257 | 	for _, entry := range entries {
  258 | 		if strings.HasSuffix(entry.Name(), ".json") {
  259 | 			p, err := s.Plan(strings.TrimSuffix(entry.Name(), ".json"))
  260 | 			if err != nil {
  261 | 				return nil, err
  262 | 			}
  263 | 			out = append(out, p)
  264 | 		}
  265 | 	}
  266 | 	return out, nil
  267 | }
````````

## SOURCE internal/localci/worker_admission.go

Original bytes: 5365; SHA256 `ed617241826b42790ffb27ecbe3d884d693a43326d81c76419ff31f62f3fec40`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"fmt"
    7 | 	"sync"
    8 | 	"time"
    9 | )
   10 | 
   11 | // WorkerAdmissionBackend owns the live boundaries. In particular Fence must
   12 | // close the transport before attempting the provider pause: an unavailable
   13 | // provider must not leave scheduling reachable. Reserve retains storage until
   14 | // Quiescent proves that the old execution no longer owns it.
   15 | type WorkerAdmissionBackend interface {
   16 | 	Fence(context.Context) error
   17 | 	Reserve(context.Context) (func(), error)
   18 | 	PriorOwnership(context.Context) (bool, error)
   19 | 	Claim(context.Context) error
   20 | 	Prepare(context.Context) error
   21 | 	Check(context.Context) error
   22 | 	OpenTransport(context.Context, func(context.Context) error) error
   23 | 	Enable(context.Context) error
   24 | 	Quiescent(context.Context) error
   25 | 	ReleaseOwnership(context.Context) error
   26 | 	Record(context.Context, WorkerAdmissionState) error
   27 | }
   28 | 
   29 | type WorkerAdmissionState struct {
   30 | 	State  string    `json:"state"`
   31 | 	Reason string    `json:"reason,omitempty"`
   32 | 	At     time.Time `json:"at"`
   33 | }
   34 | 
   35 | // WorkerAdmission is an admission gate, not a job scheduler. A durable claim
   36 | // precedes every enable. A process crash closes the transport it owns, while
   37 | // the claim survives to forbid an automatic second attempt.
   38 | type WorkerAdmission struct {
   39 | 	Backend  WorkerAdmissionBackend
   40 | 	Interval time.Duration
   41 | }
   42 | 
   43 | func (a WorkerAdmission) record(ctx context.Context, state string, cause error) error {
   44 | 	s := WorkerAdmissionState{State: state, At: time.Now().UTC()}
   45 | 	if cause != nil {
   46 | 		s.Reason = cause.Error()
   47 | 	}
   48 | 	return a.Backend.Record(ctx, s)
   49 | }
   50 | 
   51 | func (a WorkerAdmission) Serve(ctx context.Context) (result error) {
   52 | 	if a.Backend == nil || a.Interval < time.Second || a.Interval > 10*time.Second {
   53 | 		return errors.New("ci.worker_admission_options_invalid")
   54 | 	}
   55 | 	b := a.Backend
   56 | 	// This operation is deliberately first, even for an unreadable old claim.
   57 | 	if err := b.Fence(ctx); err != nil {
   58 | 		_ = a.record(ctx, "BLOCKED", err)
   59 | 		return err
   60 | 	}
   61 | 	prior, err := b.PriorOwnership(ctx)
   62 | 	if err != nil || prior {
   63 | 		if err == nil {
   64 | 			err = errors.New("ci.worker_prior_execution_requires_reconciliation")
   65 | 		}
   66 | 		_ = a.record(ctx, "BLOCKED", err)
   67 | 		return err
   68 | 	}
   69 | 	release, err := b.Reserve(ctx)
   70 | 	if err != nil {
   71 | 		_ = a.record(ctx, "BLOCKED", err)
   72 | 		return err
   73 | 	}
   74 | 	claimed := false
   75 | 	var gate sync.Mutex
   76 | 	closed := false
   77 | 	defer func() {
   78 | 		gate.Lock()
   79 | 		closed = true
   80 | 		gate.Unlock()
   81 | 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
   82 | 		defer cancel()
   83 | 		fenceErr := b.Fence(cleanup)
   84 | 		if claimed {
   85 | 			// Even a successful pause says nothing about an already active job.
   86 | 			if fenceErr == nil {
   87 | 				fenceErr = b.Quiescent(cleanup)
   88 | 			}
   89 | 			if fenceErr == nil {
   90 | 				fenceErr = b.ReleaseOwnership(cleanup)
   91 | 			}
   92 | 		}
   93 | 		// The durable claim retains the reservation obligation after process
   94 | 		// exit; every new reservation must consult it under the same lock.
   95 | 		release()
   96 | 		// A requested shutdown may interrupt a check already in flight. Only
   97 | 		// that exact cancellation is a normal stop; cleanup failures still
   98 | 		// block and retain ownership through the independent cleanup context.
   99 | 		if result == context.Canceled && ctx.Err() == context.Canceled {
  100 | 			result = nil
  101 | 		}
  102 | 		result = errors.Join(result, fenceErr)
  103 | 		state := "STOPPED"
  104 | 		if result != nil {
  105 | 			state = "BLOCKED"
  106 | 		}
  107 | 		result = errors.Join(result, a.record(cleanup, state, result))
  108 | 	}()
  109 | 	if err = b.Quiescent(ctx); err != nil {
  110 | 		return err
  111 | 	}
  112 | 	if err = b.Claim(ctx); err != nil {
  113 | 		return err
  114 | 	}
  115 | 	claimed = true
  116 | 	if err = a.record(ctx, "PREPARING", nil); err != nil {
  117 | 		return err
  118 | 	}
  119 | 	if err = b.Prepare(ctx); err != nil {
  120 | 		return err
  121 | 	}
  122 | 	check := func(c context.Context) error {
  123 | 		gate.Lock()
  124 | 		defer gate.Unlock()
  125 | 		if closed {
  126 | 			return errors.New("ci.worker_admission_closed")
  127 | 		}
  128 | 		return b.Check(c)
  129 | 	}
  130 | 	if err = check(ctx); err != nil {
  131 | 		return err
  132 | 	}
  133 | 	if err = b.OpenTransport(ctx, check); err != nil {
  134 | 		return err
  135 | 	}
  136 | 	// Check again after transport establishment; connecting is not admission.
  137 | 	if err = check(ctx); err != nil {
  138 | 		return err
  139 | 	}
  140 | 	if err = b.Enable(ctx); err != nil {
  141 | 		return err
  142 | 	}
  143 | 	if err = a.record(ctx, "ENABLED", nil); err != nil {
  144 | 		return err
  145 | 	}
  146 | 	ticker := time.NewTicker(a.Interval)
  147 | 	defer ticker.Stop()
  148 | 	for {
  149 | 		select {
  150 | 		case <-ctx.Done():
  151 | 			return nil
  152 | 		case <-ticker.C:
  153 | 			if err = check(ctx); err != nil {
  154 | 				return err
  155 | 			}
  156 | 		}
  157 | 	}
  158 | }
  159 | 
  160 | // Reconcile never starts work. It only retires the old durable claim after
  161 | // fencing and independently proving the provider and venue are quiescent.
  162 | func (a WorkerAdmission) Reconcile(ctx context.Context) error {
  163 | 	if a.Backend == nil {
  164 | 		return errors.New("ci.worker_admission_options_invalid")
  165 | 	}
  166 | 	b := a.Backend
  167 | 	if err := b.Fence(ctx); err != nil {
  168 | 		_ = a.record(ctx, "BLOCKED", err)
  169 | 		return err
  170 | 	}
  171 | 	prior, err := b.PriorOwnership(ctx)
  172 | 	if err != nil {
  173 | 		return err
  174 | 	}
  175 | 	if !prior {
  176 | 		return errors.New("ci.worker_no_prior_ownership")
  177 | 	}
  178 | 	// Reserve implementations distinguish reconciliation of their own claim
  179 | 	// from competing reservations; neither path may ignore an active flock.
  180 | 	release, err := b.Reserve(ctx)
  181 | 	if err != nil {
  182 | 		return err
  183 | 	}
  184 | 	defer release()
  185 | 	if err = b.Quiescent(ctx); err != nil {
  186 | 		_ = a.record(ctx, "BLOCKED", err)
  187 | 		return fmt.Errorf("ci.worker_reconciliation_refused: %w", err)
  188 | 	}
  189 | 	if err = b.ReleaseOwnership(ctx); err != nil {
  190 | 		return err
  191 | 	}
  192 | 	return a.record(ctx, "RECONCILED", nil)
  193 | }
````````

## SOURCE internal/localci/worker_admission_host.go

Original bytes: 35019; SHA256 `e6279ac2872aa4387d2c99b40bdd75ce429f826b71b050306b6935a8b3d76239`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"encoding/json"
    7 | 	"errors"
    8 | 	"fmt"
    9 | 	"io"
   10 | 	"net"
   11 | 	"net/http"
   12 | 	"net/url"
   13 | 	"os"
   14 | 	"os/exec"
   15 | 	"path/filepath"
   16 | 	"strconv"
   17 | 	"strings"
   18 | 	"sync"
   19 | 	"time"
   20 | 
   21 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   22 | )
   23 | 
   24 | // WorkerPolicy is installed outside candidate workspaces. The fingerprints
   25 | // bind the venue's executable, complete service/environment and firewall. The
   26 | // explicit limits below are also checked semantically, not inferred from hashes.
   27 | type WorkerPolicy struct {
   28 | 	Schema            string                    `json:"schema"`
   29 | 	ID                string                    `json:"id"`
   30 | 	Repository        string                    `json:"repository"`
   31 | 	RepositoryID      int64                     `json:"repository_id"`
   32 | 	AgentID           int64                     `json:"agent_id"`
   33 | 	URL               string                    `json:"url"`
   34 | 	TokenFile         string                    `json:"token_file"`
   35 | 	Storage           ExternalStorage           `json:"storage"`
   36 | 	SSH               seatprofile.FileReference `json:"ssh"`
   37 | 	SSHConfig         seatprofile.FileReference `json:"ssh_config"`
   38 | 	KnownHosts        seatprofile.FileReference `json:"known_hosts"`
   39 | 	ControlSSHConfig  seatprofile.FileReference `json:"control_ssh_config"`
   40 | 	ControlSSHHost    string                    `json:"control_ssh_host"`
   41 | 	WorkerPortFile    string                    `json:"worker_port_file"`
   42 | 	ControlPortFile   string                    `json:"control_port_file"`
   43 | 	SocketDirectory   string                    `json:"socket_directory"`
   44 | 	SSHHost           string                    `json:"ssh_host"`
   45 | 	GuestRoot         string                    `json:"guest_root"`
   46 | 	AgentSHA256       string                    `json:"agent_sha256"`
   47 | 	EnvironmentSHA256 string                    `json:"environment_sha256"`
   48 | 	ServiceSHA256     string                    `json:"service_sha256"`
   49 | 	FirewallSHA256    string                    `json:"firewall_sha256"`
   50 | 	Firewall          []WorkerFirewallChain     `json:"firewall"`
   51 | 	Labels            string                    `json:"labels"`
   52 | 	MemoryBytes       int64                     `json:"memory_bytes"`
   53 | 	CPUQuota          int64                     `json:"cpu_quota"`
   54 | 	ProxyPort         int                       `json:"proxy_port"`
   55 | 	ControlPort       int                       `json:"control_port"`
   56 | 	ControlRemotePort int                       `json:"control_remote_port"`
   57 | 	WorkerPort        int                       `json:"worker_port"`
   58 | 	// Repositories is the v2 bounded admission set: EXACTLY the repositories
   59 | 	// this worker may execute for, at most two (SOW43: org repo3 + Runtime
   60 | 	// repo2). v1 policies leave it empty and keep the single Repository/
   61 | 	// RepositoryID pair; v2 policies use ONLY this list and leave the single
   62 | 	// pair zero. The plan stays immutable: changing the set is a NEW policy.
   63 | 	Repositories []WorkerRepository `json:"repositories,omitempty"`
   64 | }
   65 | 
   66 | // WorkerRepository is one admitted repository of a v2 bounded-admission plan.
   67 | type WorkerRepository struct {
   68 | 	Repository   string `json:"repository"`
   69 | 	RepositoryID int64  `json:"repository_id"`
   70 | }
   71 | 
   72 | // admittedRepositories returns the admission set in policy order regardless
   73 | // of schema generation: v1 normalizes its single pair to a one-element list.
   74 | // All verification and inventory paths iterate this list so v1 behavior is
   75 | // byte-identical and v2 admits each listed repository exactly.
   76 | func (p WorkerPolicy) admittedRepositories() []WorkerRepository {
   77 | 	if p.Schema == workerPolicySchemaV1 {
   78 | 		return []WorkerRepository{{Repository: p.Repository, RepositoryID: p.RepositoryID}}
   79 | 	}
   80 | 	return p.Repositories
   81 | }
   82 | 
   83 | const (
   84 | 	workerPolicySchemaV1      = "zeo.worker-admission-policy/v1"
   85 | 	workerPolicySchemaV2      = "zeo.worker-admission-policy/v2"
   86 | 	workerPolicyMaxRepository = 2
   87 | )
   88 | 
   89 | func (p WorkerPolicy) validate() error {
   90 | 	u, e := url.Parse(p.URL)
   91 | 	if (p.Schema != workerPolicySchemaV1 && p.Schema != workerPolicySchemaV2) || !namePattern.MatchString(p.ID) || p.AgentID < 1 || e != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" {
   92 | 		return errors.New("ci.worker_policy_invalid")
   93 | 	}
   94 | 	if p.Schema == workerPolicySchemaV1 {
   95 | 		// v1 keeps its exact original shape: one repository in the single
   96 | 		// pair, no list. A v1 policy carrying a list is rejected rather than
   97 | 		// silently reinterpreted.
   98 | 		if !repoPattern.MatchString(p.Repository) || p.RepositoryID < 1 || len(p.Repositories) != 0 {
   99 | 			return errors.New("ci.worker_policy_invalid")
  100 | 		}
  101 | 	} else {
  102 | 		// v2 is the bounded set: 1..2 unique repositories, and the legacy
  103 | 		// single pair must be zero so there is exactly ONE source of truth.
  104 | 		if p.Repository != "" || p.RepositoryID != 0 || len(p.Repositories) < 1 || len(p.Repositories) > workerPolicyMaxRepository {
  105 | 			return errors.New("ci.worker_policy_invalid")
  106 | 		}
  107 | 		seenName, seenID := map[string]bool{}, map[int64]bool{}
  108 | 		for _, r := range p.Repositories {
  109 | 			if !repoPattern.MatchString(r.Repository) || r.RepositoryID < 1 || seenName[r.Repository] || seenID[r.RepositoryID] {
  110 | 				return errors.New("ci.worker_policy_invalid")
  111 | 			}
  112 | 			seenName[r.Repository] = true
  113 | 			seenID[r.RepositoryID] = true
  114 | 		}
  115 | 	}
  116 | 	if err := p.Storage.validate(); err != nil {
  117 | 		return err
  118 | 	}
  119 | 	if !filepath.IsAbs(p.SocketDirectory) || filepath.Clean(p.SocketDirectory) != p.SocketDirectory || len(p.SocketDirectory) > 54 || strings.ContainsAny(p.SocketDirectory, "\x00\r\n") {
  120 | 		return errors.New("ci.worker_socket_directory_invalid")
  121 | 	}
  122 | 	for _, path := range []string{p.WorkerPortFile, p.ControlPortFile} {
  123 | 		if !filepath.IsAbs(path) || filepath.Clean(path) != path || !strings.HasPrefix(path, p.Storage.ColimaHome+"/_lima/") || filepath.Base(path) != "ssh.config" {
  124 | 			return errors.New("ci.worker_port_source_invalid")
  125 | 		}
  126 | 	}
  127 | 	if _, err := workerFirewallScript(p.Firewall); err != nil {
  128 | 		return err
  129 | 	}
  130 | 	for _, s := range []string{p.AgentSHA256, p.EnvironmentSHA256, p.ServiceSHA256, p.FirewallSHA256, p.SSH.SHA256, p.SSHConfig.SHA256, p.KnownHosts.SHA256, p.ControlSSHConfig.SHA256} {
  131 | 		if !digestPattern.MatchString(s) {
  132 | 			return errors.New("ci.worker_pin_invalid")
  133 | 		}
  134 | 	}
  135 | 	for _, s := range []string{p.TokenFile, p.GuestRoot, p.SSH.Path, p.SSHConfig.Path, p.KnownHosts.Path, p.ControlSSHConfig.Path} {
  136 | 		if !filepath.IsAbs(s) || filepath.Clean(s) != s || strings.ContainsAny(s, "\x00\r\n") {
  137 | 			return errors.New("ci.worker_path_invalid")
  138 | 		}
  139 | 	}
  140 | 	if !namePattern.MatchString(p.SSHHost) || !namePattern.MatchString(p.ControlSSHHost) || p.SSHHost == p.ControlSSHHost || !strings.HasPrefix(p.GuestRoot, "/home/") || p.MemoryBytes < 256<<20 || p.MemoryBytes > 8<<30 || p.CPUQuota < 10000 || p.CPUQuota > 400000 {
  141 | 		return errors.New("ci.worker_limits_invalid")
  142 | 	}
  143 | 	seen := map[string]string{}
  144 | 	for _, s := range strings.Split(p.Labels, ",") {
  145 | 		pair := strings.SplitN(s, "=", 2)
  146 | 		if len(pair) != 2 || pair[1] == "" || seen[pair[0]] != "" {
  147 | 			return errors.New("ci.worker_labels_invalid")
  148 | 		}
  149 | 		seen[pair[0]] = pair[1]
  150 | 	}
  151 | 	if len(seen) != 3 || seen["platform"] != "linux/arm64" {
  152 | 		return errors.New("ci.worker_repository_filter_invalid")
  153 | 	}
  154 | 	if p.Schema == workerPolicySchemaV1 {
  155 | 		if seen["repo"] != p.Repository || seen["pool"] == "" {
  156 | 			return errors.New("ci.worker_repository_filter_invalid")
  157 | 		}
  158 | 	} else {
  159 | 		// VERIFIED against Woodpecker 3.18.1's actual scheduler
  160 | 		// (server/scheduler/filter.go createFilterFunc, run under test
  161 | 		// 2026-09-16): agent labels match EXACT-OR-WILDCARD only, so a
  162 | 		// comma-joined repo value matches NOTHING. The bounded multi-repo
  163 | 		// shape is repo=* plus a REQUIRED !pool binding — the scheduler
  164 | 		// only assigns tasks whose pipeline config carries that exact pool
  165 | 		// label. Exact repository admission is enforced by the per-repo
  166 | 		// host revalidation loop and the bounded server repository set;
  167 | 		// the filter provides a pool scheduling boundary, not a repository fence.
  168 | 		if seen["repo"] != "*" || !namePattern.MatchString(seen["!pool"]) {
  169 | 			return errors.New("ci.worker_repository_filter_invalid")
  170 | 		}
  171 | 	}
  172 | 	if p.ProxyPort < 1024 || p.ProxyPort > 65535 || p.ControlPort < 1024 || p.ControlPort > 65535 || p.ControlRemotePort < 1024 || p.ControlRemotePort > 65535 || p.WorkerPort < 1024 || p.WorkerPort > 65535 || p.ProxyPort == p.ControlPort {
  173 | 		return errors.New("ci.worker_transport_policy_invalid")
  174 | 	}
  175 | 	return nil
  176 | }
  177 | 
  178 | func (s Store) InstallWorker(p WorkerPolicy) error {
  179 | 	if err := s.init(); err != nil {
  180 | 		return err
  181 | 	}
  182 | 	if err := p.validate(); err != nil {
  183 | 		return err
  184 | 	}
  185 | 	return write(s.dir("workers", p.ID, "policy.json"), p)
  186 | }
  187 | 
  188 | func (s Store) WorkerPolicy(id string) (WorkerPolicy, error) {
  189 | 	var p WorkerPolicy
  190 | 	if !namePattern.MatchString(id) {
  191 | 		return p, errors.New("ci.worker_id_invalid")
  192 | 	}
  193 | 	if err := read(s.dir("workers", id, "policy.json"), &p); err != nil {
  194 | 		return p, err
  195 | 	}
  196 | 	if p.ID != id {
  197 | 		return p, errors.New("ci.worker_policy_identity_mismatch")
  198 | 	}
  199 | 	return p, p.validate()
  200 | }
  201 | 
  202 | type workerOwner struct {
  203 | 	Schema       string `json:"schema"`
  204 | 	Root         string `json:"root"`
  205 | 	PolicyDigest string `json:"policy_digest"`
  206 | }
  207 | 
  208 | const workerOwnerName = ".zeo-worker-admission-owner.json"
  209 | 
  210 | type hostWorker struct {
  211 | 	s               Store
  212 | 	p               WorkerPolicy
  213 | 	client          *http.Client
  214 | 	token           string
  215 | 	mu              sync.Mutex
  216 | 	listener        net.Listener
  217 | 	connections     map[net.Conn]bool
  218 | 	tunnel          *exec.Cmd
  219 | 	tunnelDone      chan error
  220 | 	controlTunnel   *exec.Cmd
  221 | 	controlDone     chan error
  222 | 	reserved        bool
  223 | 	transportOpened time.Time
  224 | 	// next is set ONLY by Store.TransitionWorker: the already-installed
  225 | 	// incoming policy a bounded profile transition replaces p with.
  226 | 	next             *WorkerPolicy
  227 | 	previous         *WorkerPolicy
  228 | 	transitionInputs *WorkerPolicy
  229 | 	migrateLabels    bool
  230 | }
  231 | 
  232 | func (s Store) workerBackend(id string) (*hostWorker, error) {
  233 | 	p, err := s.WorkerPolicy(id)
  234 | 	if err != nil {
  235 | 		return nil, err
  236 | 	}
  237 | 	b, err := seatprofile.ReadPrivateDocument(p.TokenFile)
  238 | 	if err != nil {
  239 | 		return nil, errors.New("ci.worker_credential_unavailable")
  240 | 	}
  241 | 	token := strings.TrimSpace(string(b))
  242 | 	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
  243 | 		return nil, errors.New("ci.worker_credential_invalid")
  244 | 	}
  245 | 	return &hostWorker{s: s, p: p, token: token, connections: map[net.Conn]bool{}, client: &http.Client{Timeout: 10 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.worker_redirect_refused") }}}, nil
  246 | }
  247 | 
  248 | func (s Store) ServeWorker(ctx context.Context, id string) error {
  249 | 	b, err := s.workerBackend(id)
  250 | 	if err != nil {
  251 | 		return err
  252 | 	}
  253 | 	defer func() { b.token = "" }()
  254 | 	return (WorkerAdmission{Backend: b, Interval: 5 * time.Second}).Serve(ctx)
  255 | }
  256 | func (s Store) ReconcileWorker(ctx context.Context, id string) error {
  257 | 	b, err := s.workerBackend(id)
  258 | 	if err != nil {
  259 | 		return err
  260 | 	}
  261 | 	defer func() { b.token = "" }()
  262 | 	return (WorkerAdmission{Backend: b, Interval: time.Second}).Reconcile(ctx)
  263 | }
  264 | 
  265 | func (b *hostWorker) api(ctx context.Context, method, path string, body any, target any) error {
  266 | 	var input io.Reader
  267 | 	if body != nil {
  268 | 		raw, err := json.Marshal(body)
  269 | 		if err != nil {
  270 | 			return err
  271 | 		}
  272 | 		input = bytes.NewReader(raw)
  273 | 	}
  274 | 	req, err := http.NewRequestWithContext(ctx, method, b.p.URL+path, input)
  275 | 	if err != nil {
  276 | 		return err
  277 | 	}
  278 | 	req.Header.Set("Authorization", "Bearer "+b.token)
  279 | 	req.Header.Set("Content-Type", "application/json")
  280 | 	r, err := b.client.Do(req)
  281 | 	if err != nil {
  282 | 		if ctx.Err() != nil {
  283 | 			return ctx.Err()
  284 | 		}
  285 | 		return errors.New("ci.worker_provider_unavailable")
  286 | 	}
  287 | 	defer r.Body.Close()
  288 | 	if r.StatusCode != http.StatusOK {
  289 | 		return fmt.Errorf("ci.worker_provider_http_%d", r.StatusCode)
  290 | 	}
  291 | 	raw, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
  292 | 	if err != nil || len(raw) >= 1<<20 {
  293 | 		if ctx.Err() != nil {
  294 | 			return ctx.Err()
  295 | 		}
  296 | 		return errors.New("ci.worker_provider_response_invalid")
  297 | 	}
  298 | 	if target != nil && json.Unmarshal(raw, target) != nil {
  299 | 		return errors.New("ci.worker_provider_response_invalid")
  300 | 	}
  301 | 	return nil
  302 | }
  303 | 
  304 | func (b *hostWorker) pause(ctx context.Context, value bool) error {
  305 | 	path := fmt.Sprintf("/api/agents/%d", b.p.AgentID)
  306 | 	if err := b.api(ctx, http.MethodPatch, path, map[string]bool{"no_schedule": value}, nil); err != nil {
  307 | 		return err
  308 | 	}
  309 | 	var actual struct {
  310 | 		ID     int64 `json:"id"`
  311 | 		Paused bool  `json:"no_schedule"`
  312 | 	}
  313 | 	if err := b.api(ctx, http.MethodGet, path, nil, &actual); err != nil {
  314 | 		return err
  315 | 	}
  316 | 	if actual.ID != b.p.AgentID || actual.Paused != value {
  317 | 		return errors.New("ci.worker_pause_not_converged")
  318 | 	}
  319 | 	return nil
  320 | }
  321 | 
  322 | func (b *hostWorker) Fence(ctx context.Context) error {
  323 | 	b.mu.Lock()
  324 | 	if b.listener != nil {
  325 | 		_ = b.listener.Close()
  326 | 		b.listener = nil
  327 | 	}
  328 | 	for c := range b.connections {
  329 | 		_ = c.Close()
  330 | 	}
  331 | 	worker, control := b.tunnel, b.controlTunnel
  332 | 	b.mu.Unlock()
  333 | 	stopErr := b.stopTunnels(ctx)
  334 | 	// Also cover interruption before SSH has created its control socket.
  335 | 	for _, cmd := range []*exec.Cmd{worker, control} {
  336 | 		if cmd != nil && cmd.Process != nil {
  337 | 			_ = cmd.Process.Kill()
  338 | 		}
  339 | 	}
  340 | 	pauseErr := b.pause(ctx, true)
  341 | 	// Closing transport prevents new delivery, but a live agent may already
  342 | 	// hold a workflow that has not created its first container. Fence that
  343 | 	// executor before treating an empty Docker inventory as quiescence.
  344 | 	workerErr := b.verifyWorkerInputs(ctx)
  345 | 	if workerErr == nil {
  346 | 		_, workerErr = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl stop zeo-woodpecker-agent.service; test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0")
  347 | 	}
  348 | 	return errors.Join(stopErr, pauseErr, workerErr)
  349 | }
  350 | 
  351 | func (b *hostWorker) socketPath(kind string) string {
  352 | 	return filepath.Join(b.p.SocketDirectory, BytesDigest([]byte(b.s.Root + "\x00" + b.p.ID))[:32]+"-"+kind+".sock")
  353 | }
  354 | 
  355 | // OpenSSH's private control socket is the supported owner handle for an
  356 | // orphaned tunnel. Reconciliation does not guess PIDs or kill matching names.
  357 | func (b *hostWorker) stopTunnels(ctx context.Context) error {
  358 | 	if seatprofile.ValidatePrivateDirectory(b.p.SocketDirectory) != nil {
  359 | 		return errors.New("ci.worker_socket_directory_unsafe")
  360 | 	}
  361 | 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
  362 | 		return err
  363 | 	}
  364 | 	for _, kind := range []string{"worker", "control"} {
  365 | 		path := b.socketPath(kind)
  366 | 		info, err := os.Lstat(path)
  367 | 		if os.IsNotExist(err) {
  368 | 			continue
  369 | 		}
  370 | 		if err != nil || info.Mode()&os.ModeSocket == 0 {
  371 | 			return errors.New("ci.worker_tunnel_handle_unsafe")
  372 | 		}
  373 | 		c, cancel := context.WithTimeout(ctx, 5*time.Second)
  374 | 		cmd := exec.CommandContext(c, b.p.SSH.Path, "-F", "/dev/null", "-S", path, "-O", "exit", b.p.SSHHost)
  375 | 		cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "LC_ALL=C"}
  376 | 		err = cmd.Run()
  377 | 		cancel()
  378 | 		if err != nil {
  379 | 			// An interrupted master can leave its filesystem socket behind.
  380 | 			// Remove only this unchanged, proved-unlistened owner handle.
  381 | 			if err := removeDeadWorkerSocket(ctx, path, info); err != nil {
  382 | 				return err
  383 | 			}
  384 | 		}
  385 | 	}
  386 | 	return nil
  387 | }
  388 | 
  389 | func (b *hostWorker) owner() workerOwner {
  390 | 	return workerOwner{"zeo.worker-admission-owner/v1", b.s.Root, Digest(b.p)}
  391 | }
  392 | func (b *hostWorker) ownerPath() string {
  393 | 	return filepath.Join(b.p.Storage.ColimaHome, workerOwnerName)
  394 | }
  395 | func (b *hostWorker) PriorOwnership(context.Context) (bool, error) {
  396 | 	_, err := os.Lstat(b.ownerPath())
  397 | 	if os.IsNotExist(err) {
  398 | 		return false, nil
  399 | 	}
  400 | 	if err != nil {
  401 | 		return true, err
  402 | 	}
  403 | 	var old workerOwner
  404 | 	if err = read(b.ownerPath(), &old); err != nil {
  405 | 		return true, errors.New("ci.worker_owner_unreadable")
  406 | 	}
  407 | 	if old != b.owner() {
  408 | 		return true, errors.New("ci.worker_foreign_ownership")
  409 | 	}
  410 | 	return true, nil
  411 | }
  412 | func (b *hostWorker) Reserve(context.Context) (func(), error) {
  413 | 	release, err := reserveExternalStorageForOwner(&b.p.Storage, &workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(b.p)})
  414 | 	if err != nil {
  415 | 		return nil, err
  416 | 	}
  417 | 	b.mu.Lock()
  418 | 	b.reserved = true
  419 | 	b.mu.Unlock()
  420 | 	return func() { b.mu.Lock(); b.reserved = false; b.mu.Unlock(); release() }, nil
  421 | }
  422 | func (b *hostWorker) Claim(context.Context) error {
  423 | 	return writeBlob(b.ownerPath(), mustWorkerJSON(b.owner()))
  424 | }
  425 | 
  426 | // Runtime owns repair logic; independently installed policy supplies only
  427 | // desired rules. The complete firewall fingerprint must still match afterward.
  428 | func (b *hostWorker) Prepare(ctx context.Context) error {
  429 | 	script, err := workerFirewallScript(b.p.Firewall)
  430 | 	if err != nil {
  431 | 		return err
  432 | 	}
  433 | 	if _, err = b.ssh(ctx, script); err != nil {
  434 | 		return errors.New("ci.worker_firewall_repair_failed")
  435 | 	}
  436 | 	// A disconnected agent can exit successfully, so Restart=on-failure is
  437 | 	// insufficient. Start it once under this admission claim after checking
  438 | 	// all executable inputs. Scheduling and the owned transport remain closed.
  439 | 	if err := b.verifyWorkerInputs(ctx); err != nil {
  440 | 		return err
  441 | 	}
  442 | 	if _, err = b.ssh(ctx, "sudo systemctl daemon-reload; test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl start zeo-woodpecker-agent.service"); err != nil {
  443 | 		return errors.New("ci.worker_service_start_failed")
  444 | 	}
  445 | 	return nil
  446 | }
  447 | 
  448 | func (b *hostWorker) verifyWorkerInputs(ctx context.Context) error {
  449 | 	inputs := b.p
  450 | 	if b.transitionInputs != nil {
  451 | 		inputs = *b.transitionInputs
  452 | 	}
  453 | 	root := inputs.GuestRoot
  454 | 	files, err := b.ssh(ctx, "sha256sum "+workerQuote(root+"/bin/woodpecker-agent")+" "+workerQuote(root+"/agent.env")+" /etc/systemd/system/zeo-woodpecker-agent.service")
  455 | 	if err != nil {
  456 | 		return err
  457 | 	}
  458 | 	lines := strings.Split(files, "\n")
  459 | 	if len(lines) != 3 {
  460 | 		return errors.New("ci.worker_guest_configuration_incomplete")
  461 | 	}
  462 | 	for i, pin := range []string{inputs.AgentSHA256, inputs.EnvironmentSHA256, inputs.ServiceSHA256} {
  463 | 		if !strings.HasPrefix(lines[i], pin+" ") {
  464 | 			return errors.New("ci.worker_guest_pin_mismatch")
  465 | 		}
  466 | 	}
  467 | 	return nil
  468 | }
  469 | func mustWorkerJSON(v any) []byte { raw, _ := json.Marshal(v); return raw }
  470 | func (b *hostWorker) ReleaseOwnership(context.Context) error {
  471 | 	var old workerOwner
  472 | 	if err := read(b.ownerPath(), &old); err != nil {
  473 | 		return err
  474 | 	}
  475 | 	if old != b.owner() {
  476 | 		return errors.New("ci.worker_foreign_ownership")
  477 | 	}
  478 | 	if err := os.Remove(b.ownerPath()); err != nil {
  479 | 		return err
  480 | 	}
  481 | 	d, err := os.Open(filepath.Dir(b.ownerPath()))
  482 | 	if err != nil {
  483 | 		return err
  484 | 	}
  485 | 	defer d.Close()
  486 | 	return d.Sync()
  487 | }
  488 | func (b *hostWorker) Record(_ context.Context, state WorkerAdmissionState) error {
  489 | 	dir := b.s.dir("workers", b.p.ID, "observations")
  490 | 	if err := write(filepath.Join(dir, fmt.Sprintf("%d-%s.json", state.At.UnixNano(), state.State)), state); err != nil {
  491 | 		return err
  492 | 	}
  493 | 	return b.recordSuperseded(state)
  494 | }
  495 | 
  496 | func workerQuote(s string) string { return "'" + strings.ReplaceAll(s, "'", "'\"'\"'") + "'" }
  497 | func checkWorkerFile(ref seatprofile.FileReference) error {
  498 | 	info, err := os.Lstat(ref.Path)
  499 | 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 {
  500 | 		return errors.New("ci.worker_host_file_unsafe")
  501 | 	}
  502 | 	raw, err := os.ReadFile(ref.Path)
  503 | 	if err != nil || len(raw) > 1<<20 || BytesDigest(raw) != ref.SHA256 {
  504 | 		return errors.New("ci.worker_host_file_changed")
  505 | 	}
  506 | 	return nil
  507 | }
  508 | func workerSSHPort(raw []byte) (string, error) {
  509 | 	port := ""
  510 | 	for _, line := range strings.Split(string(raw), "\n") {
  511 | 		fields := strings.Fields(line)
  512 | 		if len(fields) > 0 && strings.EqualFold(fields[0], "Port") {
  513 | 			if len(fields) != 2 || port != "" {
  514 | 				return "", errors.New("ci.worker_port_ambiguous")
  515 | 			}
  516 | 			v, err := strconv.Atoi(fields[1])
  517 | 			if err != nil || v < 1024 || v > 65535 {
  518 | 				return "", errors.New("ci.worker_port_invalid")
  519 | 			}
  520 | 			port = strconv.Itoa(v)
  521 | 		}
  522 | 	}
  523 | 	if port == "" {
  524 | 		return "", errors.New("ci.worker_port_unavailable")
  525 | 	}
  526 | 	return port, nil
  527 | }
  528 | 
  529 | // Lima may choose a new localhost port on boot. Only that integer is consumed
  530 | // as data; identity, commands and host authentication come from pinned policy.
  531 | func (b *hostWorker) sshVenueArgs(config, host, portFile string) ([]string, error) {
  532 | 	info, err := os.Lstat(portFile)
  533 | 	if err != nil || !info.Mode().IsRegular() || info.Mode().Perm()&0022 != 0 || info.Size() > 1<<20 {
  534 | 		return nil, errors.New("ci.worker_port_source_unsafe")
  535 | 	}
  536 | 	raw, err := os.ReadFile(portFile)
  537 | 	if err != nil {
  538 | 		return nil, errors.New("ci.worker_port_unavailable")
  539 | 	}
  540 | 	port, err := workerSSHPort(raw)
  541 | 	if err != nil {
  542 | 		return nil, err
  543 | 	}
  544 | 	return []string{"-F", config, "-p", port, "-o", "Hostname=127.0.0.1", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes", "-o", "NoHostAuthenticationForLocalhost=no", "-o", "HostKeyAlias=" + host, "-o", "UserKnownHostsFile=" + b.p.KnownHosts.Path, "-o", "ProxyCommand=none", "-o", "ProxyJump=none", "-o", "PermitLocalCommand=no", "-o", "ForwardAgent=no", "-o", "IdentityAgent=none", "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=3", "-o", "ServerAliveCountMax=2"}, nil
  545 | }
  546 | func (b *hostWorker) ssh(ctx context.Context, script string) (string, error) {
  547 | 	if err := b.checkHostFiles(); err != nil {
  548 | 		return "", err
  549 | 	}
  550 | 	c, cancel := context.WithTimeout(ctx, 15*time.Second)
  551 | 	defer cancel()
  552 | 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
  553 | 	if err != nil {
  554 | 		return "", err
  555 | 	}
  556 | 	args = append(args, "-o", "ControlMaster=no", "-o", "ControlPath=none", b.p.SSHHost, "sh -eu -c "+workerQuote(script))
  557 | 	cmd := exec.CommandContext(c, b.p.SSH.Path, args...)
  558 | 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
  559 | 	var out workerBuffer
  560 | 	cmd.Stdout = &out
  561 | 	if err := cmd.Run(); err != nil {
  562 | 		if ctx.Err() != nil {
  563 | 			return "", ctx.Err()
  564 | 		}
  565 | 		return "", errors.New("ci.worker_guest_observation_failed")
  566 | 	}
  567 | 	return strings.TrimSpace(out.String()), nil
  568 | }
  569 | 
  570 | func (b *hostWorker) Check(ctx context.Context) error { return b.check(ctx, false) }
  571 | func (b *hostWorker) check(ctx context.Context, registration bool) error {
  572 | 	return b.checkVenue(ctx, registration, b.p.Storage.validateLive)
  573 | }
  574 | func (b *hostWorker) checkVenue(ctx context.Context, registration bool, storageCheck func() error) error {
  575 | 	b.mu.Lock()
  576 | 	reserved := b.reserved
  577 | 	b.mu.Unlock()
  578 | 	if !reserved {
  579 | 		return errors.New("ci.worker_reservation_not_held")
  580 | 	}
  581 | 	if prior, err := b.PriorOwnership(ctx); err != nil || !prior {
  582 | 		return errors.New("ci.worker_ownership_lost")
  583 | 	}
  584 | 	if err := storageCheck(); err != nil {
  585 | 		return err
  586 | 	}
  587 | 	if err := b.checkHostFiles(); err != nil {
  588 | 		return err
  589 | 	}
  590 | 	// EVERY admitted repository is revalidated exactly, in policy order —
  591 | 	// a v2 plan is only as admitted as its weakest member.
  592 | 	for _, admitted := range b.p.admittedRepositories() {
  593 | 		var repo struct {
  594 | 			ID       int64           `json:"id"`
  595 | 			FullName string          `json:"full_name"`
  596 | 			Active   bool            `json:"active"`
  597 | 			Trusted  map[string]bool `json:"trusted"`
  598 | 		}
  599 | 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d", admitted.RepositoryID), nil, &repo); err != nil {
  600 | 			return err
  601 | 		}
  602 | 		if repo.ID != admitted.RepositoryID || repo.FullName != admitted.Repository || !repo.Active || repo.Trusted["network"] || repo.Trusted["volumes"] || repo.Trusted["security"] {
  603 | 			return errors.New("ci.worker_repository_mismatch")
  604 | 		}
  605 | 	}
  606 | 	var agent struct {
  607 | 		ID       int64             `json:"id"`
  608 | 		Version  string            `json:"version"`
  609 | 		Platform string            `json:"platform"`
  610 | 		Backend  string            `json:"backend"`
  611 | 		Capacity int               `json:"capacity"`
  612 | 		Labels   map[string]string `json:"custom_labels"`
  613 | 		Paused   bool              `json:"no_schedule"`
  614 | 	}
  615 | 	if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &agent); err != nil {
  616 | 		return err
  617 | 	}
  618 | 	if agent.ID != b.p.AgentID || agent.Version != "3.18.1" || agent.Platform != "linux/arm64" || agent.Backend != "docker" || agent.Capacity != 1 || (!registration && len(agent.Labels) != 3) {
  619 | 		return errors.New("ci.worker_agent_mismatch")
  620 | 	}
  621 | 	if (registration || b.next != nil) && !agent.Paused {
  622 | 		return errors.New("ci.worker_authentication_pause_mismatch")
  623 | 	}
  624 | 	for _, label := range strings.Split(b.p.Labels, ",") {
  625 | 		kv := strings.SplitN(label, "=", 2)
  626 | 		if !registration && agent.Labels[kv[0]] != kv[1] {
  627 | 			return errors.New("ci.worker_repository_filter_mismatch")
  628 | 		}
  629 | 	}
  630 | 	root := b.p.GuestRoot
  631 | 	// A pinned unit file is insufficient if a drop-in or an already-running
  632 | 	// different executable actually owns the service.
  633 | 	live, err := b.ssh(ctx, "test -z \"$(sudo systemctl show zeo-woodpecker-agent.service -p DropInPaths --value)\"; sudo systemctl is-active --quiet zeo-woodpecker-agent.service; worker_pid=$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value); test \"$worker_pid\" -gt 1; sha256sum \"/proc/$worker_pid/exe\"")
  634 | 	if err != nil || !strings.HasPrefix(live, b.p.AgentSHA256+" ") {
  635 | 		return errors.New("ci.worker_running_identity_mismatch")
  636 | 	}
  637 | 	script := "sha256sum " + workerQuote(root+"/bin/woodpecker-agent") + " " + workerQuote(root+"/agent.env") + " /etc/systemd/system/zeo-woodpecker-agent.service\n" +
  638 | 		"sudo systemctl show zeo-woodpecker-agent.service -p MemoryMax -p CPUQuotaPerSecUSec -p TasksMax\n" +
  639 | 		"sed -n '/^WOODPECKER_MAX_WORKFLOWS=/p; /^WOODPECKER_AGENT_LABELS=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=/p; /^WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=/p; /^WOODPECKER_SERVER=/p' " + workerQuote(root+"/agent.env")
  640 | 	out, err := b.ssh(ctx, script)
  641 | 	if err != nil {
  642 | 		return err
  643 | 	}
  644 | 	lines := strings.Split(out, "\n")
  645 | 	if len(lines) != 12 {
  646 | 		return errors.New("ci.worker_guest_configuration_incomplete")
  647 | 	}
  648 | 	for i, pin := range []string{b.p.AgentSHA256, b.p.EnvironmentSHA256, b.p.ServiceSHA256} {
  649 | 		if !strings.HasPrefix(lines[i], pin+" ") {
  650 | 			return errors.New("ci.worker_guest_pin_mismatch")
  651 | 		}
  652 | 	}
  653 | 	want := map[string]string{"MemoryMax": "536870912", "CPUQuotaPerSecUSec": "500ms", "TasksMax": "128", "WOODPECKER_MAX_WORKFLOWS": "1", "WOODPECKER_AGENT_LABELS": b.p.Labels, "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP": fmt.Sprint(b.p.MemoryBytes), "WOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA": fmt.Sprint(b.p.CPUQuota), "WOODPECKER_SERVER": fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)}
  654 | 	for _, line := range lines[3:] {
  655 | 		kv := strings.SplitN(line, "=", 2)
  656 | 		if len(kv) != 2 || want[kv[0]] != kv[1] {
  657 | 			return errors.New("ci.worker_guest_limit_mismatch")
  658 | 		}
  659 | 		delete(want, kv[0])
  660 | 	}
  661 | 	if len(want) != 0 {
  662 | 		return errors.New("ci.worker_guest_configuration_incomplete")
  663 | 	}
  664 | 	firewall, err := b.ssh(ctx, "sudo iptables -S ZEO_CI_EGRESS; sudo iptables -S DOCKER-USER; sudo iptables -S INPUT; sudo iptables -S FORWARD; sudo ip6tables -S INPUT; sudo ip6tables -S FORWARD")
  665 | 	if err != nil {
  666 | 		return err
  667 | 	}
  668 | 	if BytesDigest([]byte(firewall+"\n")) != b.p.FirewallSHA256 {
  669 | 		return errors.New("ci.worker_firewall_mismatch")
  670 | 	}
  671 | 	b.mu.Lock()
  672 | 	done := b.tunnelDone
  673 | 	controlDone := b.controlDone
  674 | 	b.mu.Unlock()
  675 | 	if done != nil {
  676 | 		select {
  677 | 		case <-done:
  678 | 			return errors.New("ci.worker_transport_lost")
  679 | 		default:
  680 | 		}
  681 | 	}
  682 | 	if controlDone != nil {
  683 | 		select {
  684 | 		case <-controlDone:
  685 | 			return errors.New("ci.worker_control_transport_lost")
  686 | 		default:
  687 | 		}
  688 | 	}
  689 | 	return nil
  690 | }
  691 | 
  692 | func (b *hostWorker) checkHostFiles() error {
  693 | 	if err := seatprofile.ValidateExecutable(b.p.SSH); err != nil {
  694 | 		return err
  695 | 	}
  696 | 	for _, r := range []seatprofile.FileReference{b.p.SSHConfig, b.p.ControlSSHConfig, b.p.KnownHosts} {
  697 | 		if err := checkWorkerFile(r); err != nil {
  698 | 			return err
  699 | 		}
  700 | 	}
  701 | 	return nil
  702 | }
  703 | 
  704 | func (b *hostWorker) OpenTransport(ctx context.Context, check func(context.Context) error) error {
  705 | 	b.transportOpened = time.Now()
  706 | 	controlArgs, err := b.sshVenueArgs(b.p.ControlSSHConfig.Path, b.p.ControlSSHHost, b.p.ControlPortFile)
  707 | 	if err != nil {
  708 | 		return err
  709 | 	}
  710 | 	controlArgs = append(controlArgs, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("control"), "-N", "-o", "ExitOnForwardFailure=yes", "-L", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.ControlPort, b.p.ControlRemotePort), b.p.ControlSSHHost)
  711 | 	control := exec.CommandContext(ctx, b.p.SSH.Path, controlArgs...)
  712 | 	control.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
  713 | 	if err := control.Start(); err != nil {
  714 | 		return errors.New("ci.worker_control_tunnel_start_failed")
  715 | 	}
  716 | 	controlDone := make(chan error, 1)
  717 | 	b.mu.Lock()
  718 | 	b.controlTunnel = control
  719 | 	b.controlDone = controlDone
  720 | 	b.mu.Unlock()
  721 | 	go func() { controlDone <- control.Wait(); close(controlDone) }()
  722 | 	select {
  723 | 	case <-ctx.Done():
  724 | 		return ctx.Err()
  725 | 	case <-controlDone:
  726 | 		return errors.New("ci.worker_control_tunnel_failed")
  727 | 	case <-time.After(time.Second):
  728 | 	}
  729 | 	ln, err := net.Listen("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ProxyPort))
  730 | 	if err != nil {
  731 | 		return errors.New("ci.worker_transport_bind_failed")
  732 | 	}
  733 | 	b.mu.Lock()
  734 | 	b.listener = ln
  735 | 	b.mu.Unlock()
  736 | 	go func() {
  737 | 		for {
  738 | 			c, err := ln.Accept()
  739 | 			if err != nil {
  740 | 				return
  741 | 			}
  742 | 			go b.proxy(ctx, c, check)
  743 | 		}
  744 | 	}()
  745 | 	args, err := b.sshVenueArgs(b.p.SSHConfig.Path, b.p.SSHHost, b.p.WorkerPortFile)
  746 | 	if err != nil {
  747 | 		return err
  748 | 	}
  749 | 	args = append(args, "-o", "ControlMaster=yes", "-o", "ControlPersist=no", "-S", b.socketPath("worker"), "-N", "-o", "ExitOnForwardFailure=yes", "-R", fmt.Sprintf("127.0.0.1:%d:127.0.0.1:%d", b.p.WorkerPort, b.p.ProxyPort), b.p.SSHHost)
  750 | 	cmd := exec.CommandContext(ctx, b.p.SSH.Path, args...)
  751 | 	cmd.Env = []string{"PATH=/usr/bin:/bin:/usr/sbin:/sbin", "HOME=" + os.Getenv("HOME"), "LC_ALL=C"}
  752 | 	if err := cmd.Start(); err != nil {
  753 | 		return errors.New("ci.worker_tunnel_start_failed")
  754 | 	}
  755 | 	done := make(chan error, 1)
  756 | 	b.mu.Lock()
  757 | 	b.tunnel = cmd
  758 | 	b.tunnelDone = done
  759 | 	b.mu.Unlock()
  760 | 	go func() { done <- cmd.Wait(); close(done) }()
  761 | 	// Do not interpret merely starting ssh as a successful authenticated tunnel.
  762 | 	select {
  763 | 	case <-ctx.Done():
  764 | 		return ctx.Err()
  765 | 	case <-done:
  766 | 		return errors.New("ci.worker_tunnel_failed")
  767 | 	case <-time.After(time.Second):
  768 | 	}
  769 | 	out, err := b.ssh(ctx, fmt.Sprintf("ss -H -lnt 'sport = :%d'", b.p.WorkerPort))
  770 | 	if err != nil || !strings.Contains(out, fmt.Sprintf("127.0.0.1:%d", b.p.WorkerPort)) {
  771 | 		return errors.New("ci.worker_tunnel_unavailable")
  772 | 	}
  773 | 	return nil
  774 | }
  775 | func (b *hostWorker) proxy(ctx context.Context, c net.Conn, check func(context.Context) error) {
  776 | 	defer c.Close()
  777 | 	if err := check(ctx); err != nil {
  778 | 		return
  779 | 	}
  780 | 	up, err := net.DialTimeout("tcp", fmt.Sprintf("127.0.0.1:%d", b.p.ControlPort), 5*time.Second)
  781 | 	if err != nil {
  782 | 		return
  783 | 	}
  784 | 	defer up.Close()
  785 | 	b.mu.Lock()
  786 | 	if b.listener == nil {
  787 | 		b.mu.Unlock()
  788 | 		return
  789 | 	}
  790 | 	b.connections[c] = true
  791 | 	b.connections[up] = true
  792 | 	b.mu.Unlock()
  793 | 	defer func() { b.mu.Lock(); delete(b.connections, c); delete(b.connections, up); b.mu.Unlock() }()
  794 | 	done := make(chan struct{})
  795 | 	go func() { _, _ = io.Copy(up, c); _ = up.Close(); close(done) }()
  796 | 	_, _ = io.Copy(c, up)
  797 | 	_ = c.Close()
  798 | 	<-done
  799 | }
  800 | func (b *hostWorker) Enable(ctx context.Context) error {
  801 | 	if err := b.awaitAuthentication(ctx); err != nil {
  802 | 		return err
  803 | 	}
  804 | 	// The bounded authentication wait must not make earlier admission checks stale.
  805 | 	if err := b.Check(ctx); err != nil {
  806 | 		return err
  807 | 	}
  808 | 	return b.pause(ctx, false)
  809 | }
  810 | 
  811 | func (b *hostWorker) awaitAuthentication(ctx context.Context) error {
  812 | 	if b.transportOpened.IsZero() {
  813 | 		return errors.New("ci.worker_transport_not_opened")
  814 | 	}
  815 | 	// Woodpecker 3.18.1 updates last_contact only after authenticated
  816 | 	// ReportHealth, normally every ten seconds. Require a newer heartbeat,
  817 | 	// while paused, rather than accepting historical registration metadata.
  818 | 	bounded, cancel := context.WithTimeout(ctx, 45*time.Second)
  819 | 	defer cancel()
  820 | 	for {
  821 | 		var actual struct {
  822 | 			ID          int64 `json:"id"`
  823 | 			Paused      bool  `json:"no_schedule"`
  824 | 			LastContact int64 `json:"last_contact"`
  825 | 		}
  826 | 		if err := b.api(bounded, http.MethodGet, fmt.Sprintf("/api/agents/%d", b.p.AgentID), nil, &actual); err != nil {
  827 | 			return err
  828 | 		}
  829 | 		if actual.ID != b.p.AgentID || !actual.Paused {
  830 | 			return errors.New("ci.worker_authentication_pause_mismatch")
  831 | 		}
  832 | 		now := time.Now().Unix()
  833 | 		if actual.LastContact > b.transportOpened.Unix() && actual.LastContact <= now && now-actual.LastContact <= 15 {
  834 | 			return nil
  835 | 		}
  836 | 		select {
  837 | 		case <-bounded.Done():
  838 | 			if ctx.Err() != nil {
  839 | 				return ctx.Err()
  840 | 			}
  841 | 			return errors.New("ci.worker_authenticated_heartbeat_unavailable")
  842 | 		case <-time.After(time.Second):
  843 | 		}
  844 | 	}
  845 | }
  846 | func (b *hostWorker) Quiescent(ctx context.Context) error {
  847 | 	// Repository-filtered venue: no running container can be discarded merely
  848 | 	// because the provider lost its matching execution record.
  849 | 	out, err := b.ssh(ctx, "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; docker ps -q")
  850 | 	if err != nil {
  851 | 		return err
  852 | 	}
  853 | 	if out != "" {
  854 | 		return errors.New("ci.worker_guest_execution_unresolved")
  855 | 	}
  856 | 	// Inventory covers EVERY admitted repository: quiescence of one member
  857 | 	// never proves quiescence of the set.
  858 | 	repositories := append([]WorkerRepository(nil), b.p.admittedRepositories()...)
  859 | 	if b.next != nil {
  860 | 		repositories = append(repositories, b.next.admittedRepositories()...)
  861 | 	}
  862 | 	if b.previous != nil {
  863 | 		repositories = append(repositories, b.previous.admittedRepositories()...)
  864 | 	}
  865 | 	seen := map[WorkerRepository]bool{}
  866 | 	for _, admitted := range repositories {
  867 | 		if seen[admitted] {
  868 | 			continue
  869 | 		}
  870 | 		seen[admitted] = true
  871 | 		if err := b.repositoryInventory(ctx, admitted); err != nil {
  872 | 			return err
  873 | 		}
  874 | 	}
  875 | 	return nil
  876 | }
  877 | 
  878 | func (b *hostWorker) repositoryInventory(ctx context.Context, admitted WorkerRepository) error {
  879 | 	for page := 1; page <= 20; page++ {
  880 | 		var runs []ServerPipeline
  881 | 		if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines?perPage=50&page=%d", admitted.RepositoryID, page), nil, &runs); err != nil {
  882 | 			return err
  883 | 		}
  884 | 		for _, r := range runs {
  885 | 			switch r.Status {
  886 | 			case "success", "failure", "error", "canceled", "killed":
  887 | 			case "pending":
  888 | 				var detail ServerPipeline
  889 | 				if err := b.api(ctx, http.MethodGet, fmt.Sprintf("/api/repos/%d/pipelines/%d", admitted.RepositoryID, r.Number), nil, &detail); err != nil {
  890 | 					return err
  891 | 				}
  892 | 				if detail.ID != r.ID || detail.Number != r.Number || detail.Commit != r.Commit || !workerPipelineUnassigned(detail) {
  893 | 					return errors.New("ci.worker_pending_execution_unresolved")
  894 | 				}
  895 | 			default:
  896 | 				return errors.New("ci.worker_provider_execution_unresolved")
  897 | 			}
  898 | 		}
  899 | 		if len(runs) < 50 {
  900 | 			return nil
  901 | 		}
  902 | 	}
  903 | 	return errors.New("ci.worker_inventory_requires_reconciliation")
  904 | }
  905 | 
  906 | func workerPipelineUnassigned(p ServerPipeline) bool {
  907 | 	if p.Status != "pending" || p.Started != 0 || p.Finished != 0 || len(p.Workflows) == 0 {
  908 | 		return false
  909 | 	}
  910 | 	for _, w := range p.Workflows {
  911 | 		if w.AgentID != 0 || w.State != "pending" || w.Started != 0 || w.Finished != 0 {
  912 | 			return false
  913 | 		}
  914 | 	}
  915 | 	return true
  916 | }
  917 | 
  918 | type workerBuffer struct{ bytes.Buffer }
  919 | 
  920 | func (b *workerBuffer) Write(p []byte) (int, error) {
  921 | 	if b.Len()+len(p) > 1<<20 {
  922 | 		return 0, errors.New("ci.worker_observation_limit")
  923 | 	}
  924 | 	return b.Buffer.Write(p)
  925 | }
````````

## SOURCE internal/localci/worker_admission_host_test.go

Original bytes: 5972; SHA256 `e8f828d5182e1536e0bc00b66210666a1f835c942f28326dcf69502aaeea8b87`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"net"
    7 | 	"net/http"
    8 | 	"net/http/httptest"
    9 | 	"strings"
   10 | 	"testing"
   11 | 	"time"
   12 | 
   13 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   14 | )
   15 | 
   16 | func TestWorkerAuthenticationRequiresFreshPausedServerHeartbeat(t *testing.T) {
   17 | 	for _, tc := range []struct {
   18 | 		name   string
   19 | 		offset int64
   20 | 		paused bool
   21 | 		want   bool
   22 | 	}{
   23 | 		{"fresh", 0, true, true}, {"old", -60, true, false},
   24 | 		{"future", 60, true, false}, {"unpaused", 0, false, false},
   25 | 	} {
   26 | 		t.Run(tc.name, func(t *testing.T) {
   27 | 			server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
   28 | 				if r.Method != http.MethodGet {
   29 | 					t.Error("authentication probe mutated scheduling")
   30 | 				}
   31 | 				_ = json.NewEncoder(w).Encode(map[string]any{"id": 1, "no_schedule": tc.paused, "last_contact": time.Now().Unix() + tc.offset})
   32 | 			}))
   33 | 			defer server.Close()
   34 | 			b := &hostWorker{p: WorkerPolicy{URL: server.URL, AgentID: 1}, client: server.Client(), token: "fixture", transportOpened: time.Now().Add(-2 * time.Second)}
   35 | 			ctx, cancel := context.WithTimeout(context.Background(), 50*time.Millisecond)
   36 | 			defer cancel()
   37 | 			if err := b.awaitAuthentication(ctx); (err == nil) != tc.want {
   38 | 				t.Fatal(err)
   39 | 			}
   40 | 		})
   41 | 	}
   42 | }
   43 | 
   44 | func TestWorkerPendingDoesNotHideAnAssignedExecution(t *testing.T) {
   45 | 	queued := func() ServerPipeline {
   46 | 		return ServerPipeline{Status: "pending", Workflows: []ServerWorkflow{{State: "pending"}}}
   47 | 	}
   48 | 	if !workerPipelineUnassigned(queued()) {
   49 | 		t.Fatal("fresh unassigned queue refused")
   50 | 	}
   51 | 	for _, mutate := range []func(*ServerPipeline){
   52 | 		func(p *ServerPipeline) { p.Workflows[0].AgentID = 1 },
   53 | 		func(p *ServerPipeline) { p.Workflows[0].Started = 1 },
   54 | 		func(p *ServerPipeline) { p.Workflows[0].State = "running" },
   55 | 		func(p *ServerPipeline) { p.Workflows[0].State = "unknown" },
   56 | 		func(p *ServerPipeline) { p.Workflows = nil },
   57 | 		func(p *ServerPipeline) { p.Started = 1 },
   58 | 		func(p *ServerPipeline) { p.Finished = 1 },
   59 | 		func(p *ServerPipeline) { p.Status = "running" },
   60 | 	} {
   61 | 		p := queued()
   62 | 		mutate(&p)
   63 | 		if workerPipelineUnassigned(p) {
   64 | 			t.Fatalf("uncertain execution treated as a fresh queue: %+v", p)
   65 | 		}
   66 | 	}
   67 | }
   68 | 
   69 | func TestWorkerFenceClosesTransportEvenWhenProviderUnavailable(t *testing.T) {
   70 | 	local, peer := net.Pipe()
   71 | 	defer peer.Close()
   72 | 	closed := make(chan struct{})
   73 | 	go func() { var one [1]byte; _, _ = peer.Read(one[:]); close(closed) }()
   74 | 	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
   75 | 		select {
   76 | 		case <-closed:
   77 | 		case <-time.After(time.Second):
   78 | 			t.Error("provider pause preceded transport close")
   79 | 		}
   80 | 		w.WriteHeader(http.StatusServiceUnavailable)
   81 | 	}))
   82 | 	defer server.Close()
   83 | 	b := &hostWorker{p: WorkerPolicy{URL: server.URL, AgentID: 1}, client: server.Client(), token: "fixture", connections: map[net.Conn]bool{local: true}}
   84 | 	if err := b.Fence(context.Background()); err == nil || !strings.Contains(err.Error(), "503") {
   85 | 		t.Fatal(err)
   86 | 	}
   87 | }
   88 | 
   89 | func testWorkerPolicy() WorkerPolicy {
   90 | 	digest := strings.Repeat("a", 64)
   91 | 	return WorkerPolicy{Schema: "zeo.worker-admission-policy/v1", ID: "fixture", Repository: "owner/repo", RepositoryID: 1, AgentID: 1,
   92 | 		URL: "https://ci.example", TokenFile: "/private/runtime/token",
   93 | 		Storage: ExternalStorage{ColimaHome: "/Volumes/Private/colima", MountPoint: "/Volumes/Private", VolumeUUID: "0CACC66A-796E-415E-9DA4-96EABE85136E", ReservedBytes: 72 << 30, ParentMountPoint: "/Volumes/Media", ParentVolumeUUID: "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85", ParentReservedBytes: 128 << 30},
   94 | 		SSH:     seatprofile.FileReference{Path: "/usr/bin/ssh", SHA256: digest}, SSHConfig: seatprofile.FileReference{Path: "/private/worker.conf", SHA256: digest}, ControlSSHConfig: seatprofile.FileReference{Path: "/private/control.conf", SHA256: digest}, KnownHosts: seatprofile.FileReference{Path: "/private/known_hosts", SHA256: digest},
   95 | 		SSHHost: "worker", ControlSSHHost: "control", GuestRoot: "/home/worker/agent", AgentSHA256: digest, EnvironmentSHA256: digest, ServiceSHA256: digest, FirewallSHA256: digest,
   96 | 		WorkerPortFile: "/Volumes/Private/colima/_lima/worker/ssh.config", ControlPortFile: "/Volumes/Private/colima/_lima/control/ssh.config",
   97 | 		SocketDirectory: "/private/sockets",
   98 | 		Firewall:        testWorkerFirewall(),
   99 | 		Labels:          "platform=linux/arm64,pool=fixture,repo=owner/repo", MemoryBytes: 1536 << 20, CPUQuota: 150000, ProxyPort: 49002, ControlPort: 49003, ControlRemotePort: 49000, WorkerPort: 49001}
  100 | }
  101 | 
  102 | func TestWorkerDynamicPortIsDataAndCannotReplaceHostIdentity(t *testing.T) {
  103 | 	for _, raw := range []string{"", "Port 22", "Port 0", "Port 65536", "Port 49000\nPort 49001", "Port 49000 extra", "Port $(command)"} {
  104 | 		if _, err := workerSSHPort([]byte(raw)); err == nil {
  105 | 			t.Fatalf("accepted %q", raw)
  106 | 		}
  107 | 	}
  108 | 	port, err := workerSSHPort([]byte("Host worker\n Hostname attacker.example\n ProxyCommand ignored\n Port 59123\n"))
  109 | 	if err != nil || port != "59123" {
  110 | 		t.Fatal(port, err)
  111 | 	}
  112 | }
  113 | 
  114 | func TestWorkerPolicyRefusesUnboundedOrAmbiguousAdmission(t *testing.T) {
  115 | 	p := testWorkerPolicy()
  116 | 	if err := p.validate(); err != nil {
  117 | 		t.Fatal(err)
  118 | 	}
  119 | 	for _, mutate := range []func(*WorkerPolicy){
  120 | 		func(p *WorkerPolicy) { p.Labels = "platform=linux/arm64,pool=fixture,repo=*" },
  121 | 		func(p *WorkerPolicy) { p.Labels += ",repo=owner/repo" },
  122 | 		func(p *WorkerPolicy) { p.URL = "http://ci.example" },
  123 | 		func(p *WorkerPolicy) { p.URL = "https://user:secret@ci.example" },
  124 | 		func(p *WorkerPolicy) { p.KnownHosts.SHA256 = "" },
  125 | 		func(p *WorkerPolicy) { p.ControlSSHHost = p.SSHHost },
  126 | 		func(p *WorkerPolicy) { p.Storage.ParentVolumeUUID = p.Storage.VolumeUUID },
  127 | 		func(p *WorkerPolicy) { p.ProxyPort = p.ControlPort },
  128 | 		func(p *WorkerPolicy) { p.CPUQuota = 0 },
  129 | 		func(p *WorkerPolicy) { p.MemoryBytes = 0 },
  130 | 		func(p *WorkerPolicy) { p.GuestRoot = "/home/worker/../other" },
  131 | 	} {
  132 | 		changed := p
  133 | 		mutate(&changed)
  134 | 		if err := changed.validate(); err == nil {
  135 | 			t.Fatalf("unsafe admission accepted: %+v", changed)
  136 | 		}
  137 | 	}
  138 | }
````````

## SOURCE internal/localci/worker_admission_multi_test.go

Original bytes: 3406; SHA256 `469a6d88f6db53e20d1290da636df123ab152b7b7ae257d10e79fee606be3632`.

````````text
    1 | package localci
    2 | 
    3 | import "testing"
    4 | 
    5 | // SOW43: bounded multi-repository admission. A v2 plan admits EXACTLY the
    6 | // listed repositories (at most two), a v1 plan keeps its original single
    7 | // shape byte-for-byte, and neither generation may smuggle the other's form.
    8 | func testWorkerPolicyV2() WorkerPolicy {
    9 | 	p := testWorkerPolicy()
   10 | 	p.Schema = "zeo.worker-admission-policy/v2"
   11 | 	p.Repository = ""
   12 | 	p.RepositoryID = 0
   13 | 	p.Repositories = []WorkerRepository{{Repository: "owner/repo", RepositoryID: 3}, {Repository: "owner/runtime", RepositoryID: 2}}
   14 | 	p.Labels = "platform=linux/arm64,!pool=zeoci-sow43,repo=*"
   15 | 	return p
   16 | }
   17 | 
   18 | func TestWorkerPolicyV2Validation(t *testing.T) {
   19 | 	if err := testWorkerPolicyV2().validate(); err != nil {
   20 | 		t.Fatalf("valid v2 policy rejected: %v", err)
   21 | 	}
   22 | 	single := testWorkerPolicyV2()
   23 | 	single.Repositories = single.Repositories[:1]
   24 | 	if err := single.validate(); err != nil {
   25 | 		t.Fatalf("valid single-entry v2 policy rejected: %v", err)
   26 | 	}
   27 | 	for name, mutate := range map[string]func(*WorkerPolicy){
   28 | 		"empty set": func(p *WorkerPolicy) { p.Repositories = nil },
   29 | 		"three repositories": func(p *WorkerPolicy) {
   30 | 			p.Repositories = append(p.Repositories, WorkerRepository{Repository: "owner/third", RepositoryID: 9})
   31 | 		},
   32 | 		"duplicate name":        func(p *WorkerPolicy) { p.Repositories[1].Repository = "owner/repo" },
   33 | 		"duplicate id":          func(p *WorkerPolicy) { p.Repositories[1].RepositoryID = 3 },
   34 | 		"zero repository id":    func(p *WorkerPolicy) { p.Repositories[1].RepositoryID = 0 },
   35 | 		"invalid name":          func(p *WorkerPolicy) { p.Repositories[1].Repository = "not a repo" },
   36 | 		"legacy pair set":       func(p *WorkerPolicy) { p.Repository = "owner/repo"; p.RepositoryID = 3 },
   37 | 		"legacy id set":         func(p *WorkerPolicy) { p.RepositoryID = 3 },
   38 | 		"unknown schema":        func(p *WorkerPolicy) { p.Schema = "zeo.worker-admission-policy/v3" },
   39 | 		"stale v1 repo filter":  func(p *WorkerPolicy) { p.Labels = "platform=linux/arm64,pool=fixture,repo=owner/repo" },
   40 | 		"unprefixed pool label": func(p *WorkerPolicy) { p.Labels = "platform=linux/arm64,pool=zeoci-sow43,repo=*" },
   41 | 		"comma-joined repos": func(p *WorkerPolicy) {
   42 | 			p.Labels = "platform=linux/arm64,!pool=zeoci-sow43,repo=owner/repo,owner/runtime"
   43 | 		},
   44 | 		"exact repo not star": func(p *WorkerPolicy) { p.Labels = "platform=linux/arm64,!pool=zeoci-sow43,repo=owner/repo" },
   45 | 	} {
   46 | 		p := testWorkerPolicyV2()
   47 | 		mutate(&p)
   48 | 		if err := p.validate(); err == nil {
   49 | 			t.Fatalf("%s accepted", name)
   50 | 		}
   51 | 	}
   52 | }
   53 | 
   54 | func TestWorkerPolicyV1ShapeUnchanged(t *testing.T) {
   55 | 	p := testWorkerPolicy()
   56 | 	if err := p.validate(); err != nil {
   57 | 		t.Fatalf("valid v1 policy rejected: %v", err)
   58 | 	}
   59 | 	smuggled := testWorkerPolicy()
   60 | 	smuggled.Repositories = []WorkerRepository{{Repository: "owner/extra", RepositoryID: 7}}
   61 | 	if err := smuggled.validate(); err == nil {
   62 | 		t.Fatal("v1 policy carrying a repository list accepted")
   63 | 	}
   64 | 	got := p.admittedRepositories()
   65 | 	if len(got) != 1 || got[0].Repository != p.Repository || got[0].RepositoryID != p.RepositoryID {
   66 | 		t.Fatalf("v1 normalization wrong: %#v", got)
   67 | 	}
   68 | }
   69 | 
   70 | func TestWorkerPolicyV2AdmittedOrderAndLabel(t *testing.T) {
   71 | 	p := testWorkerPolicyV2()
   72 | 	got := p.admittedRepositories()
   73 | 	if len(got) != 2 || got[0].Repository != "owner/repo" || got[0].RepositoryID != 3 || got[1].Repository != "owner/runtime" || got[1].RepositoryID != 2 {
   74 | 		t.Fatalf("v2 admitted set wrong: %#v", got)
   75 | 	}
   76 | }
````````

## SOURCE internal/localci/worker_admission_test.go

Original bytes: 4607; SHA256 `74cfdbccecc5e6c8b1b93995f076ec95bf920f0c619e7b2bc6ac41bf6938d807`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"reflect"
    7 | 	"strings"
    8 | 	"testing"
    9 | 	"time"
   10 | )
   11 | 
   12 | type admissionProbe struct {
   13 | 	calls   []string
   14 | 	fail    string
   15 | 	prior   bool
   16 | 	claimed bool
   17 | 	active  bool
   18 | 	checks  int
   19 | 	cancel  context.CancelFunc
   20 | 	states  []WorkerAdmissionState
   21 | }
   22 | 
   23 | func (p *admissionProbe) call(name string) error {
   24 | 	p.calls = append(p.calls, name)
   25 | 	if p.fail == name {
   26 | 		return errors.New("refused " + name)
   27 | 	}
   28 | 	return nil
   29 | }
   30 | func (p *admissionProbe) Fence(context.Context) error { return p.call("fence") }
   31 | func (p *admissionProbe) Reserve(context.Context) (func(), error) {
   32 | 	if e := p.call("reserve"); e != nil {
   33 | 		return nil, e
   34 | 	}
   35 | 	return func() { p.calls = append(p.calls, "unlock") }, nil
   36 | }
   37 | func (p *admissionProbe) PriorOwnership(context.Context) (bool, error) {
   38 | 	return p.prior, p.call("prior")
   39 | }
   40 | func (p *admissionProbe) Claim(context.Context) error {
   41 | 	e := p.call("claim")
   42 | 	if e == nil {
   43 | 		p.claimed = true
   44 | 	}
   45 | 	return e
   46 | }
   47 | func (p *admissionProbe) Check(context.Context) error   { p.checks++; return p.call("check") }
   48 | func (p *admissionProbe) Prepare(context.Context) error { return p.call("prepare") }
   49 | func (p *admissionProbe) OpenTransport(_ context.Context, check func(context.Context) error) error {
   50 | 	if e := p.call("transport"); e != nil {
   51 | 		return e
   52 | 	}
   53 | 	return check(context.Background())
   54 | }
   55 | func (p *admissionProbe) Enable(context.Context) error {
   56 | 	if e := p.call("enable"); e != nil {
   57 | 		return e
   58 | 	}
   59 | 	if p.cancel != nil {
   60 | 		p.cancel()
   61 | 	}
   62 | 	return nil
   63 | }
   64 | func (p *admissionProbe) Quiescent(context.Context) error {
   65 | 	if p.active {
   66 | 		return errors.New("active execution")
   67 | 	}
   68 | 	return p.call("quiescent")
   69 | }
   70 | func (p *admissionProbe) ReleaseOwnership(context.Context) error {
   71 | 	e := p.call("release-owner")
   72 | 	if e == nil {
   73 | 		p.claimed = false
   74 | 	}
   75 | 	return e
   76 | }
   77 | func (p *admissionProbe) Record(_ context.Context, s WorkerAdmissionState) error {
   78 | 	p.states = append(p.states, s)
   79 | 	return p.call("record")
   80 | }
   81 | 
   82 | func TestWorkerAdmissionEnableRequiresOrderedProof(t *testing.T) {
   83 | 	ctx, cancel := context.WithCancel(context.Background())
   84 | 	defer cancel()
   85 | 	p := &admissionProbe{cancel: cancel}
   86 | 	if e := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx); e != nil {
   87 | 		t.Fatal(e)
   88 | 	}
   89 | 	want := []string{"fence", "prior", "reserve", "quiescent", "claim", "record", "prepare", "check", "transport", "check", "check", "enable", "record", "fence", "quiescent", "release-owner", "unlock", "record"}
   90 | 	if !reflect.DeepEqual(p.calls, want) {
   91 | 		t.Fatalf("ordering %v", p.calls)
   92 | 	}
   93 | 	if p.claimed || len(p.states) != 3 || p.states[2].State != "STOPPED" {
   94 | 		t.Fatalf("state %+v", p)
   95 | 	}
   96 | }
   97 | 
   98 | func TestWorkerAdmissionMissingPrerequisiteNeverEnables(t *testing.T) {
   99 | 	for _, failure := range []string{"fence", "prior", "reserve", "quiescent", "claim", "prepare", "check", "transport"} {
  100 | 		t.Run(failure, func(t *testing.T) {
  101 | 			p := &admissionProbe{fail: failure}
  102 | 			e := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(context.Background())
  103 | 			if e == nil || strings.Contains(strings.Join(p.calls, ","), "enable") {
  104 | 				t.Fatalf("admitted past %s: %v %v", failure, p.calls, e)
  105 | 			}
  106 | 			if len(p.states) == 0 || p.states[len(p.states)-1].State != "BLOCKED" {
  107 | 				t.Fatalf("no blocked record: %+v", p.states)
  108 | 			}
  109 | 		})
  110 | 	}
  111 | }
  112 | 
  113 | func TestWorkerAdmissionCrashClaimPreventsAutomaticRetry(t *testing.T) {
  114 | 	p := &admissionProbe{prior: true, claimed: true}
  115 | 	if e := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(context.Background()); e == nil || !strings.Contains(e.Error(), "requires_reconciliation") {
  116 | 		t.Fatal(e)
  117 | 	}
  118 | 	if !reflect.DeepEqual(p.calls, []string{"fence", "prior", "record"}) || !p.claimed {
  119 | 		t.Fatal(p.calls, p.claimed)
  120 | 	}
  121 | }
  122 | 
  123 | func TestWorkerAdmissionReconciliationRetainsUncertainOwnership(t *testing.T) {
  124 | 	p := &admissionProbe{prior: true, claimed: true, active: true}
  125 | 	a := WorkerAdmission{Backend: p, Interval: time.Second}
  126 | 	if e := a.Reconcile(context.Background()); e == nil || !p.claimed {
  127 | 		t.Fatal(e, p.claimed)
  128 | 	}
  129 | 	if strings.Contains(strings.Join(p.calls, ","), "enable") {
  130 | 		t.Fatal(p.calls)
  131 | 	}
  132 | 	p.active = false
  133 | 	if e := a.Reconcile(context.Background()); e != nil || p.claimed {
  134 | 		t.Fatal(e, p.claimed)
  135 | 	}
  136 | 	if p.states[len(p.states)-1].State != "RECONCILED" {
  137 | 		t.Fatal(p.states)
  138 | 	}
  139 | }
  140 | 
  141 | func TestWorkerAdmissionLostProofClosesBeforeUnlock(t *testing.T) {
  142 | 	p := &admissionProbe{fail: "check"}
  143 | 	if e := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(context.Background()); e == nil {
  144 | 		t.Fatal("accepted missing proof")
  145 | 	}
  146 | 	joined := strings.Join(p.calls, ",")
  147 | 	if !strings.Contains(joined, "check,fence,quiescent,release-owner,unlock,record") {
  148 | 		t.Fatal(joined)
  149 | 	}
  150 | }
````````

## SOURCE internal/localci/worker_firewall.go

Original bytes: 2672; SHA256 `ab6e708e5c6eafa9d67e9d9bad47552c5fe5a2defd617234212aa3c8db23e612`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"fmt"
    6 | 	"strings"
    7 | )
    8 | 
    9 | // WorkerFirewallChain is desired rule data. Repair logic belongs to Runtime,
   10 | // rather than an independently maintained script required at every restart.
   11 | type WorkerFirewallChain struct {
   12 | 	Family string     `json:"family"`
   13 | 	Chain  string     `json:"chain"`
   14 | 	Rules  [][]string `json:"rules"`
   15 | }
   16 | 
   17 | func workerFirewallScript(chains []WorkerFirewallChain) (string, error) {
   18 | 	required := map[string]bool{"iptables/ZEO_CI_EGRESS": true, "iptables/DOCKER-USER": true, "iptables/INPUT": true, "ip6tables/INPUT": true, "ip6tables/FORWARD": true}
   19 | 	options := map[string]bool{"-m": true, "--ctstate": true, "-j": true, "-d": true, "-p": true, "--dport": true, "-i": true, "--reject-with": true}
   20 | 	var out strings.Builder
   21 | 	out.WriteString("set -eu\n")
   22 | 	for _, chain := range chains {
   23 | 		key := chain.Family + "/" + chain.Chain
   24 | 		if !required[key] || len(chain.Rules) == 0 || len(chain.Rules) > 32 {
   25 | 			return "", errors.New("ci.worker_firewall_policy_invalid")
   26 | 		}
   27 | 		delete(required, key)
   28 | 		rules := make([]string, len(chain.Rules))
   29 | 		seen := map[string]bool{}
   30 | 		for i, args := range chain.Rules {
   31 | 			if len(args) == 0 || len(args)%2 != 0 || len(args) > 32 {
   32 | 				return "", errors.New("ci.worker_firewall_rule_invalid")
   33 | 			}
   34 | 			quoted := make([]string, len(args))
   35 | 			for j, arg := range args {
   36 | 				if len(arg) == 0 || len(arg) > 256 || strings.ContainsAny(arg, "\x00\r\n") || (j%2 == 0 && !options[arg]) {
   37 | 					return "", errors.New("ci.worker_firewall_rule_invalid")
   38 | 				}
   39 | 				quoted[j] = workerQuote(arg)
   40 | 			}
   41 | 			rules[i] = strings.Join(quoted, " ")
   42 | 			if seen[rules[i]] {
   43 | 				return "", errors.New("ci.worker_firewall_rule_duplicated")
   44 | 			}
   45 | 			seen[rules[i]] = true
   46 | 		}
   47 | 		prefix := "sudo " + chain.Family
   48 | 		if chain.Chain == "ZEO_CI_EGRESS" {
   49 | 			fmt.Fprintf(&out, "%s -S %s >/dev/null 2>&1 || %s -N %s\n%s -F %s\n", prefix, chain.Chain, prefix, chain.Chain, prefix, chain.Chain)
   50 | 			for _, rule := range rules {
   51 | 				fmt.Fprintf(&out, "%s -A %s %s\n", prefix, chain.Chain, rule)
   52 | 			}
   53 | 			continue
   54 | 		}
   55 | 		// Preserve unrelated rules; the independent complete-chain fingerprint
   56 | 		// still refuses any unapproved additions or ordering after repair.
   57 | 		for _, rule := range rules {
   58 | 			fmt.Fprintf(&out, "rule_count=0\nwhile %s -C %s %s 2>/dev/null; do\n rule_count=$((rule_count + 1))\n test \"$rule_count\" -le 32\n %s -D %s %s\ndone\n", prefix, chain.Chain, rule, prefix, chain.Chain, rule)
   59 | 		}
   60 | 		for i := len(rules) - 1; i >= 0; i-- {
   61 | 			fmt.Fprintf(&out, "%s -I %s 1 %s\n", prefix, chain.Chain, rules[i])
   62 | 		}
   63 | 	}
   64 | 	if len(required) != 0 {
   65 | 		return "", errors.New("ci.worker_firewall_policy_incomplete")
   66 | 	}
   67 | 	return out.String(), nil
   68 | }
````````

## SOURCE internal/localci/worker_firewall_test.go

Original bytes: 2406; SHA256 `a99771cab3b27542af2af33df4fecff6528e38b96da377dce337e982aea7dd1a`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"strings"
    5 | 	"testing"
    6 | )
    7 | 
    8 | func testWorkerFirewall() []WorkerFirewallChain {
    9 | 	return []WorkerFirewallChain{
   10 | 		{Family: "iptables", Chain: "ZEO_CI_EGRESS", Rules: [][]string{{"-j", "RETURN"}}},
   11 | 		{Family: "iptables", Chain: "DOCKER-USER", Rules: [][]string{{"-i", "br+", "-j", "ZEO_CI_EGRESS"}, {"-i", "docker0", "-j", "ZEO_CI_EGRESS"}}},
   12 | 		{Family: "iptables", Chain: "INPUT", Rules: [][]string{{"-i", "br+", "-j", "REJECT"}}},
   13 | 		{Family: "ip6tables", Chain: "INPUT", Rules: [][]string{{"-i", "br+", "-j", "REJECT"}}},
   14 | 		{Family: "ip6tables", Chain: "FORWARD", Rules: [][]string{{"-i", "br+", "-j", "REJECT"}}},
   15 | 	}
   16 | }
   17 | 
   18 | func TestWorkerFirewallRepairPreservesSharedChainsAndRulePriority(t *testing.T) {
   19 | 	s, err := workerFirewallScript(testWorkerFirewall())
   20 | 	if err != nil {
   21 | 		t.Fatal(err)
   22 | 	}
   23 | 	if strings.Count(s, " -F ") != 1 || !strings.Contains(s, "sudo iptables -F ZEO_CI_EGRESS\n") {
   24 | 		t.Fatal("repair can flush an unrelated chain")
   25 | 	}
   26 | 	// Inserting at index one must proceed in reverse to retain desired order.
   27 | 	want := "sudo iptables -I DOCKER-USER 1 '-i' 'docker0' '-j' 'ZEO_CI_EGRESS'\nsudo iptables -I DOCKER-USER 1 '-i' 'br+' '-j' 'ZEO_CI_EGRESS'\n"
   28 | 	if !strings.Contains(s, want) || !strings.Contains(s, "test \"$rule_count\" -le 32") {
   29 | 		t.Fatal("unbounded repair or changed rule priority")
   30 | 	}
   31 | }
   32 | 
   33 | func TestWorkerFirewallRejectsMissingDuplicateOrExecutablePolicy(t *testing.T) {
   34 | 	for _, change := range []func([]WorkerFirewallChain) []WorkerFirewallChain{
   35 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain { return p[:4] },
   36 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain { return append(p, p[0]) },
   37 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain { p[0].Family = "sh"; return p },
   38 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain { p[0].Chain = "FORWARD"; return p },
   39 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain { p[0].Rules = nil; return p },
   40 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain {
   41 | 			p[0].Rules = append(p[0].Rules, p[0].Rules[0])
   42 | 			return p
   43 | 		},
   44 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain { p[0].Rules[0] = []string{"-F", "INPUT"}; return p },
   45 | 		func(p []WorkerFirewallChain) []WorkerFirewallChain {
   46 | 			p[0].Rules[0] = []string{"-j", "RETURN\ncommand"}
   47 | 			return p
   48 | 		},
   49 | 	} {
   50 | 		if _, err := workerFirewallScript(change(testWorkerFirewall())); err == nil {
   51 | 			t.Fatal("unsafe firewall policy accepted")
   52 | 		}
   53 | 	}
   54 | }
````````

## SOURCE internal/localci/worker_migration.go

Original bytes: 5112; SHA256 `dfce6e193280d8e0b027e7644171bf53c5fd699a3d5625d40b045c1078a4a845`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"os"
    7 | 	"time"
    8 | )
    9 | 
   10 | type workerMigrationRecord struct {
   11 | 	Schema string `json:"schema"`
   12 | 	From   string `json:"from_policy_digest"`
   13 | 	To     string `json:"to_policy_digest"`
   14 | }
   15 | 
   16 | func (b *hostWorker) transitionSource() WorkerPolicy {
   17 | 	if b.previous != nil {
   18 | 		return *b.previous
   19 | 	}
   20 | 	return b.p
   21 | }
   22 | func (b *hostWorker) migrationPath() string {
   23 | 	return b.s.dir("workers", b.transitionSource().ID, "migrations", b.next.ID+".json")
   24 | }
   25 | func (b *hostWorker) migrationRecord() workerMigrationRecord {
   26 | 	return workerMigrationRecord{"zeo.worker-label-migration/v1", Digest(b.transitionSource()), Digest(*b.next)}
   27 | }
   28 | func (b *hostWorker) migrationRecorded() (bool, error) {
   29 | 	path := b.migrationPath()
   30 | 	if _, err := os.Lstat(path); os.IsNotExist(err) {
   31 | 		return false, nil
   32 | 	}
   33 | 	var record workerMigrationRecord
   34 | 	if err := read(path, &record); err != nil || record != b.migrationRecord() {
   35 | 		return false, errors.New("ci.worker_migration_record_mismatch")
   36 | 	}
   37 | 	return true, nil
   38 | }
   39 | 
   40 | // A label migration may only change the admission set and the exact labels
   41 | // line. Credential references, executable/unit/firewall pins, transport and
   42 | // resource limits must remain identical. Other input migration needs its own
   43 | // explicit implementation; it cannot inherit this permission.
   44 | func workerLabelMigrationBounded(from, to WorkerPolicy) bool {
   45 | 	normalized := to
   46 | 	normalized.ID = from.ID
   47 | 	normalized.Schema = from.Schema
   48 | 	normalized.Repository = from.Repository
   49 | 	normalized.RepositoryID = from.RepositoryID
   50 | 	normalized.Repositories = from.Repositories
   51 | 	normalized.Labels = from.Labels
   52 | 	normalized.EnvironmentSHA256 = from.EnvironmentSHA256
   53 | 	return Digest(normalized) == Digest(from)
   54 | }
   55 | 
   56 | func (b *hostWorker) preflightLabelMigration(ctx context.Context) error {
   57 | 	from, to := b.transitionSource(), *b.next
   58 | 	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
   59 | 		return errors.New("ci.worker_transition_migration_required")
   60 | 	}
   61 | 	recorded, err := b.migrationRecorded()
   62 | 	if err != nil {
   63 | 		return err
   64 | 	}
   65 | 	state, err := b.ssh(ctx, workerMigrationScript(from, to, false))
   66 | 	if err != nil {
   67 | 		return err
   68 | 	}
   69 | 	switch state {
   70 | 	case "outgoing":
   71 | 		if Digest(b.p) != Digest(from) {
   72 | 			return errors.New("ci.worker_migration_owner_input_mismatch")
   73 | 		}
   74 | 		b.transitionInputs = &from
   75 | 	case "incoming":
   76 | 		if !recorded {
   77 | 			return errors.New("ci.worker_migration_unrecorded_inputs")
   78 | 		}
   79 | 		b.transitionInputs = &to
   80 | 	default:
   81 | 		return errors.New("ci.worker_migration_observation_invalid")
   82 | 	}
   83 | 	return b.verifyWorkerInputs(ctx)
   84 | }
   85 | 
   86 | func (b *hostWorker) migrateEnvironment(ctx context.Context) error {
   87 | 	from, to := b.transitionSource(), *b.next
   88 | 	if from.Labels == to.Labels && from.EnvironmentSHA256 == to.EnvironmentSHA256 {
   89 | 		return nil
   90 | 	}
   91 | 	if !b.migrateLabels || !workerLabelMigrationBounded(from, to) {
   92 | 		return errors.New("ci.worker_transition_migration_required")
   93 | 	}
   94 | 	// Immutable intent precedes the first guest write. It binds both policies,
   95 | 	// survives an uncertain SSH response, and is never removed on failure.
   96 | 	if err := write(b.migrationPath(), b.migrationRecord()); err != nil {
   97 | 		return err
   98 | 	}
   99 | 	state, err := b.ssh(ctx, workerMigrationScript(from, to, true))
  100 | 	if err != nil {
  101 | 		return err
  102 | 	}
  103 | 	if state != "incoming" {
  104 | 		return errors.New("ci.worker_migration_observation_invalid")
  105 | 	}
  106 | 	b.transitionInputs = &to
  107 | 	return b.verifyWorkerInputs(ctx)
  108 | }
  109 | 
  110 | // RegisterTransition observes an authenticated registration while scheduling
  111 | // stays paused. The temporary transport admits only checks that explicitly
  112 | // require the provider pause; stale labels are permitted only until the new
  113 | // heartbeat, and the final ordinary Check must see the incoming labels.
  114 | func (b *hostWorker) RegisterTransition(ctx context.Context) error {
  115 | 	return b.registerTransition(ctx, func(c context.Context) error { return b.check(c, true) }, b.OpenTransport)
  116 | }
  117 | func (b *hostWorker) registerTransition(ctx context.Context, registrationCheck func(context.Context) error, open func(context.Context, func(context.Context) error) error) error {
  118 | 	if err := b.pause(ctx, true); err != nil {
  119 | 		return err
  120 | 	}
  121 | 	if err := b.Prepare(ctx); err != nil {
  122 | 		return err
  123 | 	}
  124 | 	if err := registrationCheck(ctx); err != nil {
  125 | 		return err
  126 | 	}
  127 | 	if err := open(ctx, registrationCheck); err != nil {
  128 | 		return err
  129 | 	}
  130 | 	return b.awaitAuthentication(ctx)
  131 | }
  132 | 
  133 | // The one-shot transition never hands an open transport to an exited process.
  134 | // It finishes fenced and quiescent with the durable incoming claim retained.
  135 | // A separate reconcile/serve operation governs subsequent scheduling.
  136 | func (b *hostWorker) CloseTransition(ctx context.Context) error {
  137 | 	if err := b.Fence(ctx); err != nil {
  138 | 		return err
  139 | 	}
  140 | 	return b.Quiescent(ctx)
  141 | }
  142 | 
  143 | func (b *hostWorker) recordSuperseded(state WorkerAdmissionState) error {
  144 | 	if state.State != "TRANSITIONED" || b.previous == nil || b.previous.ID == b.p.ID {
  145 | 		return nil
  146 | 	}
  147 | 	old := *b.previous
  148 | 	record := WorkerAdmissionState{State: "SUPERSEDED", Reason: "SUPERSEDED-BY " + b.p.ID + " " + Digest(b.p), At: time.Now().UTC()}
  149 | 	oldBackend := &hostWorker{s: b.s, p: old}
  150 | 	return oldBackend.Record(context.Background(), record)
  151 | }
````````

## SOURCE internal/localci/worker_migration_guest.go

Original bytes: 3186; SHA256 `d48209e2f7f41731f43dcd0483f9fc5a8ec472fc81e073cee8dd658a3ac0cd55`.

````````text
    1 | package localci
    2 | 
    3 | import "strings"
    4 | 
    5 | // All environment bytes stay in the guest. The fixed GNU/Linux script changes
    6 | // one exact labels line and verifies both whole-file pins. Its output is a
    7 | // state word. No credential value enters command arguments or host output.
    8 | func workerMigrationScript(from, to WorkerPolicy, apply bool) string {
    9 | 	mode := "preview"
   10 | 	prefix := ""
   11 | 	if apply {
   12 | 		mode = "apply"
   13 | 		prefix = "test \"$(sudo systemctl show zeo-woodpecker-agent.service -p MainPID --value)\" = 0; test -z \"$(docker ps -q)\";\n"
   14 | 	}
   15 | 	args := []string{from.GuestRoot, from.EnvironmentSHA256, to.EnvironmentSHA256, from.Labels, to.Labels, mode}
   16 | 	for i := range args {
   17 | 		args[i] = workerQuote(args[i])
   18 | 	}
   19 | 	return prefix + "sudo /bin/sh -eu -c " + workerQuote(workerMigrationShell) + " zeo-migrate " + strings.Join(args, " ")
   20 | }
   21 | 
   22 | const workerMigrationShell = `
   23 | export LC_ALL=C
   24 | root=$1; before=$2; after=$3; old_labels=$4; new_labels=$5; mode=$6
   25 | path=$root/agent.env
   26 | # Canonical private venue; refuse links, aliases, special files and writable inputs.
   27 | test "$(realpath -e -- "$root")" = "$root"
   28 | test -d "$root"
   29 | check_file() {
   30 |     test ! -L "$path" && test -f "$path"
   31 |     test "$(stat -c %h -- "$path")" = 1
   32 |     perms=$(stat -c %a -- "$path")
   33 |     test "$((0$perms & 022))" = 0
   34 |     size=$(stat -c %s -- "$path")
   35 |     test "$size" -gt 0 && test "$size" -le 65536
   36 | }
   37 | identity() { stat -c '%d:%i:%s:%y:%z:%a:%u:%g:%h' -- "$path"; }
   38 | digest() { sha256sum -- "$1" | cut -d ' ' -f 1; }
   39 | check_file
   40 | original=$(identity)
   41 | actual=$(digest "$path")
   42 | # awk writes only into a hash pipe or a private same-directory temporary file.
   43 | # Complete target hashing refuses all unintended changes, including newline normalization.
   44 | transform() {
   45 |     awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
   46 |     /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41; $0=new }
   47 |     { print }
   48 |     END { if (count != 1) exit 42 }
   49 |     ' "$path"
   50 | }
   51 | if test "$actual" = "$after"; then
   52 |     awk -v new="WOODPECKER_AGENT_LABELS=$new_labels" '
   53 |     /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != new) exit 41 }
   54 |     END { if (count != 1) exit 42 }
   55 |     ' "$path"
   56 |     check_file; test "$(identity)" = "$original"
   57 |     echo incoming
   58 |     exit 0
   59 | fi
   60 | test "$actual" = "$before"
   61 | # Check uniqueness separately so a failed producer cannot hide behind a pipeline.
   62 | awk -v old="WOODPECKER_AGENT_LABELS=$old_labels" '
   63 | /^WOODPECKER_AGENT_LABELS=/ { count++; if ($0 != old) exit 41 }
   64 | END { if (count != 1) exit 42 }
   65 | ' "$path"
   66 | test "$(transform | sha256sum | cut -d ' ' -f 1)" = "$after"
   67 | check_file; test "$(identity)" = "$original"
   68 | if test "$mode" = preview; then echo outgoing; exit 0; fi
   69 | test "$mode" = apply
   70 | umask 077
   71 | tmp=$(mktemp "$root/.zeo-agent-env-XXXXXX")
   72 | trap 'rm -f -- "$tmp"' EXIT HUP INT TERM
   73 | transform > "$tmp"
   74 | test "$(digest "$tmp")" = "$after"
   75 | # Preserve guest custody; sync before the atomic same-filesystem rename.
   76 | chown --reference="$path" -- "$tmp"
   77 | chmod --reference="$path" -- "$tmp"
   78 | sync -f "$tmp"
   79 | check_file; test "$(identity)" = "$original"
   80 | test "$(digest "$path")" = "$before"
   81 | mv -fT -- "$tmp" "$path"
   82 | sync -f "$root"
   83 | check_file; test "$(digest "$path")" = "$after"
   84 | echo incoming
   85 | `
````````

## SOURCE internal/localci/worker_migration_guest_test.go

Original bytes: 4386; SHA256 `e9d7249bcb7e5c4e9ee22ad072b17c938bc8c7fac29eb2409b32cd8ddff7912a`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"os/exec"
    7 | 	"path/filepath"
    8 | 	"runtime"
    9 | 	"strings"
   10 | 	"testing"
   11 | )
   12 | 
   13 | func migrationEnvironment(t *testing.T) (WorkerPolicy, WorkerPolicy, []byte) {
   14 | 	t.Helper()
   15 | 	root, err := filepath.EvalSymlinks(t.TempDir())
   16 | 	if err != nil {
   17 | 		t.Fatal(err)
   18 | 	}
   19 | 	from := testWorkerPolicy()
   20 | 	from.GuestRoot = root
   21 | 	raw := []byte("WOODPECKER_AGENT_SECRET=fixture-secret-do-not-export\nWOODPECKER_AGENT_LABELS=" + from.Labels + "\nWOODPECKER_MAX_WORKFLOWS=1\n")
   22 | 	from.EnvironmentSHA256 = BytesDigest(raw)
   23 | 	to := from
   24 | 	to.Labels = "platform=linux/arm64,!pool=fixture,repo=*"
   25 | 	to.EnvironmentSHA256 = BytesDigest([]byte(strings.Replace(string(raw), from.Labels, to.Labels, 1)))
   26 | 	if err := os.WriteFile(filepath.Join(root, "agent.env"), raw, 0600); err != nil {
   27 | 		t.Fatal(err)
   28 | 	}
   29 | 	return from, to, raw
   30 | }
   31 | func runMigrationShell(t *testing.T, from, to WorkerPolicy, apply bool, source string) (string, error) {
   32 | 	t.Helper()
   33 | 	if runtime.GOOS != "linux" {
   34 | 		t.Skip("guest GNU/Linux behavior requires the isolated Linux gate")
   35 | 	}
   36 | 	mode := "preview"
   37 | 	if apply {
   38 | 		mode = "apply"
   39 | 	}
   40 | 	cmd := exec.CommandContext(context.Background(), "/bin/sh", "-eu", "-c", source, "zeo-migrate", from.GuestRoot, from.EnvironmentSHA256, to.EnvironmentSHA256, from.Labels, to.Labels, mode)
   41 | 	out, err := cmd.CombinedOutput()
   42 | 	if strings.Contains(string(out), "fixture-secret-do-not-export") {
   43 | 		t.Fatal("credential disclosed")
   44 | 	}
   45 | 	return strings.TrimSpace(string(out)), err
   46 | }
   47 | func TestWorkerMigrationGuestPreservesCredentialAndRecoversAcrossProcessDeath(t *testing.T) {
   48 | 	for _, point := range []string{"before-rename", "after-rename"} {
   49 | 		t.Run(point, func(t *testing.T) {
   50 | 			from, to, old := migrationEnvironment(t)
   51 | 			if state, err := runMigrationShell(t, from, to, false, workerMigrationShell); err != nil || state != "outgoing" {
   52 | 				t.Fatal(state, err)
   53 | 			}
   54 | 			raw, _ := os.ReadFile(filepath.Join(from.GuestRoot, "agent.env"))
   55 | 			if string(raw) != string(old) {
   56 | 				t.Fatal("preview mutated inputs")
   57 | 			}
   58 | 			source := workerMigrationShell
   59 | 			if point == "before-rename" {
   60 | 				source = strings.Replace(source, `mv -fT -- "$tmp" "$path"`, "kill -KILL $$", 1)
   61 | 			} else {
   62 | 				source = strings.Replace(source, `mv -fT -- "$tmp" "$path"`, `mv -fT -- "$tmp" "$path"; kill -KILL $$`, 1)
   63 | 			}
   64 | 			if _, err := runMigrationShell(t, from, to, true, source); err == nil {
   65 | 				t.Fatal("expected real child exit")
   66 | 			}
   67 | 			raw, _ = os.ReadFile(filepath.Join(from.GuestRoot, "agent.env"))
   68 | 			want := from.EnvironmentSHA256
   69 | 			if point == "after-rename" {
   70 | 				want = to.EnvironmentSHA256
   71 | 			}
   72 | 			if BytesDigest(raw) != want {
   73 | 				t.Fatal("torn environment")
   74 | 			}
   75 | 			if state, err := runMigrationShell(t, from, to, true, workerMigrationShell); err != nil || state != "incoming" {
   76 | 				t.Fatal(state, err)
   77 | 			}
   78 | 			raw, _ = os.ReadFile(filepath.Join(from.GuestRoot, "agent.env"))
   79 | 			if BytesDigest(raw) != to.EnvironmentSHA256 || !strings.Contains(string(raw), "fixture-secret-do-not-export") {
   80 | 				t.Fatal("credential bytes or complete pin changed")
   81 | 			}
   82 | 			if state, err := runMigrationShell(t, from, to, true, workerMigrationShell); err != nil || state != "incoming" {
   83 | 				t.Fatal("recovery not idempotent", state, err)
   84 | 			}
   85 | 		})
   86 | 	}
   87 | }
   88 | func TestWorkerMigrationGuestRefusesWrongDigestAndUnsafeFile(t *testing.T) {
   89 | 	for _, bad := range []string{"target-pin", "modified", "duplicate-label", "symlink", "hardlink", "writable"} {
   90 | 		t.Run(bad, func(t *testing.T) {
   91 | 			from, to, raw := migrationEnvironment(t)
   92 | 			path := filepath.Join(from.GuestRoot, "agent.env")
   93 | 			switch bad {
   94 | 			case "target-pin":
   95 | 				to.EnvironmentSHA256 = BytesDigest([]byte("wrong"))
   96 | 			case "modified":
   97 | 				os.WriteFile(path, append(raw, []byte("unknown=1\n")...), 0600)
   98 | 			case "duplicate-label":
   99 | 				raw = append(raw, []byte("WOODPECKER_AGENT_LABELS="+from.Labels+"\n")...)
  100 | 				os.WriteFile(path, raw, 0600)
  101 | 				from.EnvironmentSHA256 = BytesDigest(raw)
  102 | 			case "symlink":
  103 | 				os.Rename(path, path+".real")
  104 | 				os.Symlink(path+".real", path)
  105 | 			case "hardlink":
  106 | 				os.Link(path, path+".alias")
  107 | 			case "writable":
  108 | 				os.Chmod(path, 0666)
  109 | 			}
  110 | 			before, _ := os.ReadFile(path)
  111 | 			if _, err := runMigrationShell(t, from, to, true, workerMigrationShell); err == nil {
  112 | 				t.Fatal("unsafe mutation accepted")
  113 | 			}
  114 | 			after, _ := os.ReadFile(path)
  115 | 			if string(before) != string(after) {
  116 | 				t.Fatal("refusal changed environment")
  117 | 			}
  118 | 		})
  119 | 	}
  120 | }
````````

## SOURCE internal/localci/worker_migration_host_test.go

Original bytes: 13577; SHA256 `4b1f107f4399c4ef155ecdcf27a9dce94c30186ee204afe5e2b92402f1115ae1`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"fmt"
    7 | 	"net/http"
    8 | 	"net/http/httptest"
    9 | 	"os"
   10 | 	"os/exec"
   11 | 	"path/filepath"
   12 | 	"runtime"
   13 | 	"strings"
   14 | 	"sync"
   15 | 	"testing"
   16 | 	"time"
   17 | 
   18 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   19 | )
   20 | 
   21 | // Hardware boundaries are a private fake SSH executable, fixture provider,
   22 | // and reservation/transport adapters. Preflight, guest shell replacement,
   23 | // owner rewrite, service preparation, checks, records and closure are the
   24 | // production host implementations, in their real transition order.
   25 | type migrationHostFixture struct {
   26 | 	*hostWorker
   27 | 	t                                               *testing.T
   28 | 	guest                                           string
   29 | 	mu                                              sync.Mutex
   30 | 	paused, registered, staleLabels, activePipeline bool
   31 | 	openFail                                        bool
   32 | 	reposSeen                                       map[int64]bool
   33 | }
   34 | 
   35 | func (b *migrationHostFixture) Reserve(context.Context) (func(), error) {
   36 | 	b.reserved = true
   37 | 	return func() { b.reserved = false }, nil
   38 | }
   39 | func (b *migrationHostFixture) Check(ctx context.Context) error {
   40 | 	return b.checkVenue(ctx, false, func() error { return nil })
   41 | }
   42 | func (b *migrationHostFixture) RegisterTransition(ctx context.Context) error {
   43 | 	check := func(c context.Context) error { return b.checkVenue(c, true, func() error { return nil }) }
   44 | 	open := func(c context.Context, verify func(context.Context) error) error {
   45 | 		if err := verify(c); err != nil {
   46 | 			return err
   47 | 		}
   48 | 		b.mu.Lock()
   49 | 		defer b.mu.Unlock()
   50 | 		if !b.paused {
   51 | 			return fmt.Errorf("registration was not paused")
   52 | 		}
   53 | 		if b.openFail {
   54 | 			return fmt.Errorf("fixture transport failure")
   55 | 		}
   56 | 		b.transportOpened = time.Now().Add(-2 * time.Second)
   57 | 		b.registered = true
   58 | 		return nil
   59 | 	}
   60 | 	return b.registerTransition(ctx, check, open)
   61 | }
   62 | 
   63 | func newMigrationHostFixture(t *testing.T) *migrationHostFixture {
   64 | 	t.Helper()
   65 | 	if runtime.GOOS != "linux" {
   66 | 		t.Skip("guest GNU/Linux behavior requires isolated Linux gate")
   67 | 	}
   68 | 	s, from, to := transitionFixture(t, t.TempDir())
   69 | 	guest, err := filepath.EvalSymlinks(t.TempDir())
   70 | 	if err != nil {
   71 | 		t.Fatal(err)
   72 | 	}
   73 | 	raw := fmt.Sprintf("WOODPECKER_AGENT_SECRET=fixture-secret-do-not-export\nWOODPECKER_MAX_WORKFLOWS=1\nWOODPECKER_AGENT_LABELS=%s\nWOODPECKER_BACKEND_DOCKER_LIMIT_MEM=%d\nWOODPECKER_BACKEND_DOCKER_LIMIT_MEM_SWAP=%d\nWOODPECKER_BACKEND_DOCKER_LIMIT_CPU_QUOTA=%d\nWOODPECKER_SERVER=127.0.0.1:%d\n", from.Labels, from.MemoryBytes, from.MemoryBytes, from.CPUQuota, from.WorkerPort)
   74 | 	if err := os.WriteFile(filepath.Join(guest, "agent.env"), []byte(raw), 0600); err != nil {
   75 | 		t.Fatal(err)
   76 | 	}
   77 | 	from.EnvironmentSHA256 = BytesDigest([]byte(raw))
   78 | 	from.AgentSHA256 = BytesDigest([]byte("agent"))
   79 | 	from.ServiceSHA256 = BytesDigest([]byte("unit"))
   80 | 	from.FirewallSHA256 = BytesDigest([]byte("rules\n"))
   81 | 	socket, err := os.MkdirTemp("/tmp", "wmt-")
   82 | 	if err != nil {
   83 | 		t.Fatal(err)
   84 | 	}
   85 | 	t.Cleanup(func() { os.RemoveAll(socket) })
   86 | 	socket, err = filepath.EvalSymlinks(socket)
   87 | 	if err != nil {
   88 | 		t.Fatal(err)
   89 | 	}
   90 | 	from.SocketDirectory = socket
   91 | 	exe, err := os.Executable()
   92 | 	if err != nil {
   93 | 		t.Fatal(err)
   94 | 	}
   95 | 	driver := "#!/bin/sh\nexport GORACE=atexit_sleep_ms=0\nexport ZEO_MIGRATION_FIXTURE=" + workerQuote(guest) + "\nexec " + workerQuote(exe) + " -test.run '^TestWorkerMigrationSSHHelper$' -- \"$@\"\n"
   96 | 	ssh := filepath.Join(guest, "ssh")
   97 | 	if err := os.WriteFile(ssh, []byte(driver), 0700); err != nil {
   98 | 		t.Fatal(err)
   99 | 	}
  100 | 	from.SSH = seatprofile.FileReference{Path: ssh, SHA256: BytesDigest([]byte(driver))}
  101 | 	for _, ref := range []*seatprofile.FileReference{&from.SSHConfig, &from.ControlSSHConfig, &from.KnownHosts} {
  102 | 		name := filepath.Join(guest, fmt.Sprintf("config-%d", len(ref.Path)))
  103 | 		// Separate paths are not required; pins are exactly the same immutable fixture.
  104 | 		if err := os.WriteFile(name, []byte("fixture\n"), 0600); err != nil {
  105 | 			t.Fatal(err)
  106 | 		}
  107 | 		*ref = seatprofile.FileReference{Path: name, SHA256: BytesDigest([]byte("fixture\n"))}
  108 | 	}
  109 | 	for _, path := range []string{from.WorkerPortFile, from.ControlPortFile} {
  110 | 		os.MkdirAll(filepath.Dir(path), 0700)
  111 | 		if err := os.WriteFile(path, []byte("Port 2222\n"), 0600); err != nil {
  112 | 			t.Fatal(err)
  113 | 		}
  114 | 	}
  115 | 	b := &migrationHostFixture{t: t, guest: guest, paused: false, reposSeen: map[int64]bool{}}
  116 | 	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
  117 | 		b.mu.Lock()
  118 | 		defer b.mu.Unlock()
  119 | 		if r.URL.Path == "/api/agents/1" {
  120 | 			if r.Method == http.MethodPatch {
  121 | 				var v map[string]bool
  122 | 				json.NewDecoder(r.Body).Decode(&v)
  123 | 				if !v["no_schedule"] {
  124 | 					t.Error("transition enabled scheduling")
  125 | 				}
  126 | 				b.paused = v["no_schedule"]
  127 | 			}
  128 | 			labels := map[string]string{}
  129 | 			value := from.Labels
  130 | 			if b.registered && !b.staleLabels {
  131 | 				value = to.Labels
  132 | 			}
  133 | 			for _, part := range strings.Split(value, ",") {
  134 | 				kv := strings.SplitN(part, "=", 2)
  135 | 				labels[kv[0]] = kv[1]
  136 | 			}
  137 | 			json.NewEncoder(w).Encode(map[string]any{"id": 1, "version": "3.18.1", "platform": "linux/arm64", "backend": "docker", "capacity": 1, "custom_labels": labels, "no_schedule": b.paused, "last_contact": time.Now().Unix()})
  138 | 			return
  139 | 		}
  140 | 		var id int64
  141 | 		fmt.Sscanf(r.URL.Path, "/api/repos/%d", &id)
  142 | 		b.reposSeen[id] = true
  143 | 		if strings.Contains(r.URL.Path, "/pipelines") {
  144 | 			if b.activePipeline && id == 2 {
  145 | 				fmt.Fprint(w, `[{"status":"running"}]`)
  146 | 			} else {
  147 | 				fmt.Fprint(w, "[]")
  148 | 			}
  149 | 			return
  150 | 		}
  151 | 		name := "owner/repo"
  152 | 		if id == 2 {
  153 | 			name = "owner/runtime"
  154 | 		}
  155 | 		json.NewEncoder(w).Encode(map[string]any{"id": id, "full_name": name, "active": true, "trusted": map[string]bool{}})
  156 | 	}))
  157 | 	t.Cleanup(server.Close)
  158 | 	from.URL = server.URL
  159 | 	id, labels, repos := to.ID, to.Labels, to.Repositories
  160 | 	to = from
  161 | 	to.ID = id
  162 | 	to.Schema = workerPolicySchemaV2
  163 | 	to.Repository = ""
  164 | 	to.RepositoryID = 0
  165 | 	to.Repositories = repos
  166 | 	to.Labels = labels
  167 | 	to.EnvironmentSHA256 = BytesDigest([]byte(strings.Replace(raw, from.Labels, to.Labels, 1)))
  168 | 	b.hostWorker = &hostWorker{s: s, p: from, next: &to, previous: &from, migrateLabels: true, client: server.Client(), token: "fixture"}
  169 | 	if err := from.validate(); err != nil {
  170 | 		t.Fatal(err)
  171 | 	}
  172 | 	if err := to.validate(); err != nil {
  173 | 		t.Fatal(err)
  174 | 	}
  175 | 	if err := b.Claim(context.Background()); err != nil {
  176 | 		t.Fatal(err)
  177 | 	}
  178 | 	t.Cleanup(func() {
  179 | 		if t.Failed() {
  180 | 			for _, name := range []string{"calls", "errors"} {
  181 | 				raw, _ := os.ReadFile(filepath.Join(guest, name))
  182 | 				t.Log(name, string(raw))
  183 | 			}
  184 | 		}
  185 | 	})
  186 | 	return b
  187 | }
  188 | 
  189 | // The helper runs only with an explicit fixture path supplied by our pinned
  190 | // wrapper. It never discovers a runtime or contacts a guest.
  191 | func TestWorkerMigrationSSHHelper(t *testing.T) {
  192 | 	guest := os.Getenv("ZEO_MIGRATION_FIXTURE")
  193 | 	if guest == "" {
  194 | 		return
  195 | 	}
  196 | 	script := strings.TrimPrefix(os.Args[len(os.Args)-1], "sh -eu -c ")
  197 | 	script = strings.ReplaceAll(strings.TrimSuffix(strings.TrimPrefix(script, "'"), "'"), "'\"'\"'", "'")
  198 | 	active := filepath.Join(guest, "active")
  199 | 	exists := func(path string) bool { _, err := os.Stat(path); return err == nil }
  200 | 	log, err := os.OpenFile(filepath.Join(guest, "calls"), os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0600)
  201 | 	if err != nil {
  202 | 		os.Exit(2)
  203 | 	}
  204 | 	fmt.Fprintln(log, strings.Split(script, "\n")[0])
  205 | 	log.Close()
  206 | 	agent, unit := BytesDigest([]byte("agent")), BytesDigest([]byte("unit"))
  207 | 	switch {
  208 | 	case strings.Contains(script, "zeo-migrate"):
  209 | 		apply := strings.HasPrefix(script, "test ")
  210 | 		if apply && exists(active) {
  211 | 			os.Exit(3)
  212 | 		}
  213 | 		script = script[strings.Index(script, "sudo /bin/sh"):]
  214 | 		script = strings.Replace(script, "sudo /bin/sh", "/bin/sh", 1)
  215 | 		script = strings.ReplaceAll(script, "/home/worker/agent", guest)
  216 | 		cmd := exec.Command("/bin/sh", "-eu", "-c", script)
  217 | 		out, err := cmd.CombinedOutput()
  218 | 		if apply && exists(filepath.Join(guest, "lost-response")) {
  219 | 			os.Exit(4)
  220 | 		}
  221 | 		if err != nil {
  222 | 			os.WriteFile(filepath.Join(guest, "errors"), out, 0600)
  223 | 			os.Exit(5)
  224 | 		}
  225 | 		fmt.Print(string(out))
  226 | 	case strings.HasPrefix(script, "sha256sum "):
  227 | 		data, err := os.ReadFile(filepath.Join(guest, "agent.env"))
  228 | 		if err != nil {
  229 | 			os.Exit(6)
  230 | 		}
  231 | 		fmt.Printf("%s  agent\n%s  env\n%s  service\n", agent, BytesDigest(data), unit)
  232 | 		if strings.Contains(script, "MemoryMax") {
  233 | 			fmt.Println("MemoryMax=536870912\nCPUQuotaPerSecUSec=500ms\nTasksMax=128")
  234 | 			for _, line := range strings.Split(strings.TrimSuffix(string(data), "\n"), "\n") {
  235 | 				if !strings.HasPrefix(line, "WOODPECKER_AGENT_SECRET=") {
  236 | 					fmt.Println(line)
  237 | 				}
  238 | 			}
  239 | 		}
  240 | 	case strings.Contains(script, "systemctl stop"):
  241 | 		if exists(active) {
  242 | 			if os.Remove(active) != nil {
  243 | 				os.Exit(7)
  244 | 			}
  245 | 		}
  246 | 	case strings.Contains(script, "systemctl start"):
  247 | 		if os.WriteFile(active, nil, 0600) != nil {
  248 | 			os.Exit(8)
  249 | 		}
  250 | 	case strings.Contains(script, "is-active --quiet"):
  251 | 		if !exists(active) {
  252 | 			os.Exit(9)
  253 | 		}
  254 | 		fmt.Println(agent + "  process")
  255 | 	case strings.Contains(script, "docker ps -q"):
  256 | 		if exists(active) {
  257 | 			os.Exit(10)
  258 | 		}
  259 | 	case strings.HasPrefix(script, "sudo iptables -S"):
  260 | 		fmt.Println("rules")
  261 | 	case strings.Contains(script, "iptables"):
  262 | 	default:
  263 | 		os.Exit(11)
  264 | 	}
  265 | 	os.Exit(0)
  266 | }
  267 | 
  268 | func TestWorkerMigrationHostSequenceKeepsPausedCustody(t *testing.T) {
  269 | 	b := newMigrationHostFixture(t)
  270 | 	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err != nil {
  271 | 		t.Fatal(err)
  272 | 	}
  273 | 	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(*b.next) {
  274 | 		t.Fatal("incoming claim not retained")
  275 | 	}
  276 | 	if !b.paused || !b.registered || !b.reposSeen[1] || !b.reposSeen[2] {
  277 | 		t.Fatal("missing paused registration or union inventory")
  278 | 	}
  279 | 	if _, err := os.Stat(filepath.Join(b.guest, "active")); !os.IsNotExist(err) {
  280 | 		t.Fatal("one-shot transition left service running")
  281 | 	}
  282 | 	records, _ := filepath.Glob(b.s.dir("workers", b.previous.ID, "observations", "*-SUPERSEDED.json"))
  283 | 	if len(records) != 1 {
  284 | 		t.Fatal("outgoing chain has no terminal link")
  285 | 	}
  286 | 	raw, _ := os.ReadFile(filepath.Join(b.guest, "agent.env"))
  287 | 	if BytesDigest(raw) != b.next.EnvironmentSHA256 || !strings.Contains(string(raw), "fixture-secret-do-not-export") {
  288 | 		t.Fatal("guest bytes not retained")
  289 | 	}
  290 | }
  291 | 
  292 | func TestWorkerMigrationLostGuestReplyRecoversWithoutAdoptingUnknownBytes(t *testing.T) {
  293 | 	b := newMigrationHostFixture(t)
  294 | 	flag := filepath.Join(b.guest, "lost-response")
  295 | 	os.WriteFile(flag, []byte("fixture"), 0600)
  296 | 	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err == nil {
  297 | 		t.Fatal("unknown reply reported complete")
  298 | 	}
  299 | 	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(*b.previous) {
  300 | 		t.Fatal("owner moved on unknown reply")
  301 | 	}
  302 | 	recorded, err := b.migrationRecorded()
  303 | 	if err != nil || !recorded {
  304 | 		t.Fatal("intent lost", err)
  305 | 	}
  306 | 	raw, _ := os.ReadFile(filepath.Join(b.guest, "agent.env"))
  307 | 	if BytesDigest(raw) != b.next.EnvironmentSHA256 {
  308 | 		t.Fatal("guest write did not precede lost reply")
  309 | 	}
  310 | 	os.Remove(flag)
  311 | 	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err != nil {
  312 | 		t.Fatal("recovery refused", err)
  313 | 	}
  314 | }
  315 | 
  316 | func TestWorkerMigrationHostFailuresNeverEnableOrLoseClaim(t *testing.T) {
  317 | 	for _, failure := range []string{"transport", "stale-labels", "incoming-active", "unrecorded-incoming", "wrong-record", "foreign-owner"} {
  318 | 		t.Run(failure, func(t *testing.T) {
  319 | 			b := newMigrationHostFixture(t)
  320 | 			switch failure {
  321 | 			case "transport":
  322 | 				b.openFail = true
  323 | 			case "stale-labels":
  324 | 				b.staleLabels = true
  325 | 			case "incoming-active":
  326 | 				b.activePipeline = true
  327 | 			case "unrecorded-incoming":
  328 | 				raw, _ := os.ReadFile(filepath.Join(b.guest, "agent.env"))
  329 | 				os.WriteFile(filepath.Join(b.guest, "agent.env"), []byte(strings.Replace(string(raw), b.previous.Labels, b.next.Labels, 1)), 0600)
  330 | 			case "wrong-record":
  331 | 				write(b.migrationPath(), workerMigrationRecord{Schema: "wrong"})
  332 | 			case "foreign-owner":
  333 | 				os.Remove(b.ownerPath())
  334 | 				writeBlob(b.ownerPath(), mustWorkerJSON(workerOwner{Schema: "foreign"}))
  335 | 			}
  336 | 			before, _ := os.ReadFile(b.ownerPath())
  337 | 			if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err == nil {
  338 | 				t.Fatal("accepted", failure)
  339 | 			}
  340 | 			after, err := os.ReadFile(b.ownerPath())
  341 | 			if err != nil {
  342 | 				t.Fatal("claim lost", err)
  343 | 			}
  344 | 			if failure != "transport" && failure != "stale-labels" && string(before) != string(after) {
  345 | 				t.Fatal("pre-replacement refusal changed owner")
  346 | 			}
  347 | 			if _, err := os.Stat(filepath.Join(b.guest, "active")); !os.IsNotExist(err) {
  348 | 				t.Fatal("failure left service running")
  349 | 			}
  350 | 			done, _ := filepath.Glob(b.s.dir("workers", b.next.ID, "observations", "*-TRANSITIONED.json"))
  351 | 			if len(done) > 0 {
  352 | 				t.Fatal("failure recorded complete")
  353 | 			}
  354 | 		})
  355 | 	}
  356 | }
  357 | 
  358 | func TestWorkerMigrationHostRecoveryAfterOwnerSwap(t *testing.T) {
  359 | 	b := newMigrationHostFixture(t)
  360 | 	b.openFail = true
  361 | 	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err == nil {
  362 | 		t.Fatal("expected interrupted registration")
  363 | 	}
  364 | 	if !transitionAlreadySwapped(b.ownerPath(), b.s.Root, *b.next) {
  365 | 		t.Fatal("incoming claim not retained")
  366 | 	}
  367 | 	// Reconstruct the backend as Store.transitionWorker does after process loss:
  368 | 	// incoming owner and original source, with only persisted intent to recover.
  369 | 	b.hostWorker = &hostWorker{s: b.s, p: *b.next, next: b.next, previous: b.previous, migrateLabels: true, client: b.client, token: "fixture"}
  370 | 	b.openFail = false
  371 | 	if err := (WorkerAdmission{Backend: b}).Transition(context.Background()); err != nil {
  372 | 		t.Fatal(err)
  373 | 	}
  374 | 	if _, err := os.Stat(filepath.Join(b.guest, "active")); !os.IsNotExist(err) {
  375 | 		t.Fatal("recovery left service active")
  376 | 	}
  377 | }
````````

## SOURCE internal/localci/worker_shutdown_test.go

Original bytes: 1771; SHA256 `6ec17160951fd1ca4fc1168d523a92315c1b6250123e524944df5e0aac01c527`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"net/http"
    7 | 	"net/http/httptest"
    8 | 	"testing"
    9 | 	"time"
   10 | )
   11 | 
   12 | type canceledAdmissionProbe struct {
   13 | 	*admissionProbe
   14 | 	cancel         context.CancelFunc
   15 | 	cleanupFailure bool
   16 | }
   17 | 
   18 | func (p *canceledAdmissionProbe) Prepare(ctx context.Context) error {
   19 | 	p.cancel()
   20 | 	if p.cleanupFailure {
   21 | 		p.fail = "fence"
   22 | 	}
   23 | 	return ctx.Err()
   24 | }
   25 | 
   26 | func TestWorkerRequestedStopDoesNotHideCleanupFailure(t *testing.T) {
   27 | 	for _, failCleanup := range []bool{false, true} {
   28 | 		ctx, cancel := context.WithCancel(context.Background())
   29 | 		p := &canceledAdmissionProbe{admissionProbe: &admissionProbe{}, cancel: cancel, cleanupFailure: failCleanup}
   30 | 		err := (WorkerAdmission{Backend: p, Interval: time.Second}).Serve(ctx)
   31 | 		cancel()
   32 | 		last := p.states[len(p.states)-1]
   33 | 		if failCleanup {
   34 | 			if err == nil || !p.claimed || last.State != "BLOCKED" {
   35 | 				t.Fatalf("cleanup failure hidden: %v %+v", err, p)
   36 | 			}
   37 | 		} else if err != nil || p.claimed || last.State != "STOPPED" || last.Reason != "" {
   38 | 			t.Fatalf("requested stop misclassified: %v %+v", err, p)
   39 | 		}
   40 | 	}
   41 | }
   42 | 
   43 | func TestWorkerAPIKeepsRequestedCancellationDistinct(t *testing.T) {
   44 | 	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
   45 | 		w.WriteHeader(http.StatusServiceUnavailable)
   46 | 	}))
   47 | 	defer server.Close()
   48 | 	b := &hostWorker{p: WorkerPolicy{URL: server.URL}, client: server.Client()}
   49 | 	ctx, cancel := context.WithCancel(context.Background())
   50 | 	cancel()
   51 | 	if err := b.api(ctx, http.MethodGet, "/probe", nil, nil); !errors.Is(err, context.Canceled) {
   52 | 		t.Fatalf("lost cancellation cause: %v", err)
   53 | 	}
   54 | 	if err := b.api(context.Background(), http.MethodGet, "/probe", nil, nil); err == nil || errors.Is(err, context.Canceled) {
   55 | 		t.Fatalf("provider failure hidden: %v", err)
   56 | 	}
   57 | }
````````

## SOURCE internal/localci/worker_socket.go

Original bytes: 1090; SHA256 `fb5b5b81eaf52f666ccecff9c23b2ad6e9a1f505ee68cbb9966e4b3ef39dac67`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"net"
    7 | 	"os"
    8 | 	"syscall"
    9 | 	"time"
   10 | )
   11 | 
   12 | // removeDeadWorkerSocket is restricted to a previously inspected control
   13 | // socket in the worker's private socket directory. A failed SSH control command
   14 | // alone does not establish that its owner is gone. A live, replaced, inaccessible
   15 | // or uninspectable handle must retain the unresolved ownership state.
   16 | func removeDeadWorkerSocket(ctx context.Context, path string, prior os.FileInfo) error {
   17 | 	blocked := errors.New("ci.worker_tunnel_reconciliation_required")
   18 | 	if ctx.Err() != nil || prior == nil || prior.Mode()&os.ModeSocket == 0 {
   19 | 		return blocked
   20 | 	}
   21 | 	dialer := net.Dialer{Timeout: time.Second}
   22 | 	conn, err := dialer.DialContext(ctx, "unix", path)
   23 | 	if err == nil {
   24 | 		_ = conn.Close()
   25 | 		return blocked
   26 | 	}
   27 | 	if !errors.Is(err, syscall.ECONNREFUSED) {
   28 | 		return blocked
   29 | 	}
   30 | 	current, err := os.Lstat(path)
   31 | 	if err != nil || current.Mode()&os.ModeSocket == 0 || !os.SameFile(prior, current) || ctx.Err() != nil {
   32 | 		return blocked
   33 | 	}
   34 | 	if err := os.Remove(path); err != nil {
   35 | 		return blocked
   36 | 	}
   37 | 	return nil
   38 | }
````````

## SOURCE internal/localci/worker_socket_test.go

Original bytes: 1607; SHA256 `d33e7470069494a2af83a9b1c411194a8075fc64feb61c12ff8dd4caf82f4a26`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"net"
    6 | 	"os"
    7 | 	"path/filepath"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestWorkerReconcilesOnlyDeadUnchangedSocket(t *testing.T) {
   12 | 	// Keep paths below Darwin's Unix socket address limit.
   13 | 	dir, err := os.MkdirTemp("/tmp", "zeo-ws-")
   14 | 	if err != nil {
   15 | 		t.Fatal(err)
   16 | 	}
   17 | 	defer os.RemoveAll(dir)
   18 | 	path := filepath.Join(dir, "control")
   19 | 	listener, err := net.ListenUnix("unix", &net.UnixAddr{Name: path, Net: "unix"})
   20 | 	if err != nil {
   21 | 		t.Fatal(err)
   22 | 	}
   23 | 	listener.SetUnlinkOnClose(false)
   24 | 	defer listener.Close()
   25 | 	info, err := os.Lstat(path)
   26 | 	if err != nil {
   27 | 		t.Fatal(err)
   28 | 	}
   29 | 	if err := removeDeadWorkerSocket(context.Background(), path, info); err == nil {
   30 | 		t.Fatal("live owner socket removed")
   31 | 	}
   32 | 	if _, err := os.Lstat(path); err != nil {
   33 | 		t.Fatal("live socket lost", err)
   34 | 	}
   35 | 	if err := listener.Close(); err != nil {
   36 | 		t.Fatal(err)
   37 | 	}
   38 | 	canceled, cancel := context.WithCancel(context.Background())
   39 | 	cancel()
   40 | 	if err := removeDeadWorkerSocket(canceled, path, info); err == nil {
   41 | 		t.Fatal("canceled inspection released ownership")
   42 | 	}
   43 | 	if err := removeDeadWorkerSocket(context.Background(), path, info); err != nil {
   44 | 		t.Fatal("dead socket did not reconcile", err)
   45 | 	}
   46 | 	if _, err := os.Lstat(path); !os.IsNotExist(err) {
   47 | 		t.Fatal("dead socket retained", err)
   48 | 	}
   49 | 	if err := os.WriteFile(path, []byte("replacement"), 0600); err != nil {
   50 | 		t.Fatal(err)
   51 | 	}
   52 | 	if err := removeDeadWorkerSocket(context.Background(), path, info); err == nil {
   53 | 		t.Fatal("replacement accepted")
   54 | 	}
   55 | 	if got, err := os.ReadFile(path); err != nil || string(got) != "replacement" {
   56 | 		t.Fatal("replacement changed", err)
   57 | 	}
   58 | }
````````

## SOURCE internal/localci/worker_transition.go

Original bytes: 4779; SHA256 `ac1a1820faf701c18239d833c076311b2091294ac8211f4788e383cc84a3a7de`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"time"
    7 | )
    8 | 
    9 | // WorkerTransitionBackend extends the admission backend for a bounded
   10 | // profile transition (SOW43: replacing the installed plan, e.g. v4 -> v5,
   11 | // without a second claim and without disturbing anything not provably ours).
   12 | //
   13 | // OwnershipCertain distinguishes OUR durable claim from a foreign or
   14 | // uncertain one: a transition only ever proceeds on certain self-ownership.
   15 | // ReplaceProfile atomically swaps the installed plan profile while the
   16 | // worker is fenced and provably quiescent; it must be idempotent because an
   17 | // interrupted transition is re-run from its durable TRANSITIONING record.
   18 | type WorkerTransitionBackend interface {
   19 | 	WorkerAdmissionBackend
   20 | 	OwnershipCertain(context.Context) (bool, error)
   21 | 	TransitionPreflight(context.Context) error
   22 | 	ReplaceProfile(context.Context) error
   23 | 	RegisterTransition(context.Context) error
   24 | 	CloseTransition(context.Context) error
   25 | }
   26 | 
   27 | // Transition replaces the worker's installed profile under the recorded
   28 | // SOW43 invariants:
   29 | //
   30 | //   - ONE global claim: the existing durable claim is kept across the
   31 | //     transition; Claim is never called here, and absence of prior
   32 | //     ownership refuses the transition (that is an admission, not a
   33 | //     transition).
   34 | //   - Foreign or uncertain ownership is never disturbed: no mutation runs
   35 | //     unless OwnershipCertain proves the claim is ours.
   36 | //   - Paused registration: Fence closes scheduling FIRST; ReplaceProfile
   37 | //     only runs after set-wide Quiescent proof. Registration then runs with
   38 | //     scheduling paused. Its transport is closed and the guest stopped before
   39 | //     terminal completion; only a separate Serve may enable scheduling.
   40 | //   - Interrupted-transition recovery: a durable TRANSITIONING record is
   41 | //     written BEFORE the profile swap; a crash between record and completion
   42 | //     re-runs Transition, whose steps are idempotent.
   43 | //   - Exact incoming revalidation: the replaced profile is revalidated via
   44 | //     Check before the transition is recorded complete. Enable never runs
   45 | //     here; enabling remains Serve's decision under its own checks.
   46 | //   - No transition inside Check's mutex: this is a standalone operation,
   47 | //     never invoked from the serve loop's check closure.
   48 | func (a WorkerAdmission) Transition(ctx context.Context) (result error) {
   49 | 	if a.Backend == nil {
   50 | 		return errors.New("ci.worker_admission_options_invalid")
   51 | 	}
   52 | 	b, ok := a.Backend.(WorkerTransitionBackend)
   53 | 	if !ok {
   54 | 		return errors.New("ci.worker_transition_unsupported")
   55 | 	}
   56 | 	prior, err := b.PriorOwnership(ctx)
   57 | 	if err != nil {
   58 | 		return err
   59 | 	}
   60 | 	if !prior {
   61 | 		// A transition without an existing claim would mint a second
   62 | 		// admission path; refuse and leave admission to Serve.
   63 | 		err = errors.New("ci.worker_transition_requires_ownership")
   64 | 		_ = a.record(ctx, "BLOCKED", err)
   65 | 		return err
   66 | 	}
   67 | 	certain, err := b.OwnershipCertain(ctx)
   68 | 	if err != nil {
   69 | 		return err
   70 | 	}
   71 | 	if !certain {
   72 | 		// Never stop a foreign owner, never clear an uncertain claim.
   73 | 		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
   74 | 		_ = a.record(ctx, "BLOCKED", err)
   75 | 		return err
   76 | 	}
   77 | 	release, err := b.Reserve(ctx)
   78 | 	if err != nil {
   79 | 		_ = a.record(ctx, "BLOCKED", err)
   80 | 		return err
   81 | 	}
   82 | 	defer release()
   83 | 	// Recheck under the reservation before touching shared scheduling,
   84 | 	// transport or the guest service. Ownership may change while reserving.
   85 | 	certain, err = b.OwnershipCertain(ctx)
   86 | 	if err != nil {
   87 | 		return err
   88 | 	}
   89 | 	if !certain {
   90 | 		err = errors.New("ci.worker_transition_foreign_or_uncertain_ownership")
   91 | 		_ = a.record(ctx, "BLOCKED", err)
   92 | 		return err
   93 | 	}
   94 | 	if err := b.TransitionPreflight(ctx); err != nil {
   95 | 		_ = a.record(ctx, "BLOCKED", err)
   96 | 		return err
   97 | 	}
   98 | 	if err := b.Fence(ctx); err != nil {
   99 | 		_ = a.record(ctx, "BLOCKED", err)
  100 | 		return err
  101 | 	}
  102 | 	if err = b.Quiescent(ctx); err != nil {
  103 | 		_ = a.record(ctx, "BLOCKED", err)
  104 | 		return err
  105 | 	}
  106 | 	// Durable BEFORE the swap: this record is the interrupted-transition
  107 | 	// recovery point. A re-run after a crash repeats from Fence and finds
  108 | 	// the same certain claim.
  109 | 	if err = a.record(ctx, "TRANSITIONING", nil); err != nil {
  110 | 		return err
  111 | 	}
  112 | 	if err = b.ReplaceProfile(ctx); err != nil {
  113 | 		_ = a.record(ctx, "BLOCKED", err)
  114 | 		return err
  115 | 	}
  116 | 	// Registration may open transport or start a service. On every result,
  117 | 	// close it under an independent context before recording completion.
  118 | 	defer func() {
  119 | 		cleanup, cancel := context.WithTimeout(context.Background(), 30*time.Second)
  120 | 		defer cancel()
  121 | 		result = errors.Join(result, b.CloseTransition(cleanup))
  122 | 		if result != nil {
  123 | 			_ = a.record(cleanup, "BLOCKED", result)
  124 | 		} else {
  125 | 			result = a.record(cleanup, "TRANSITIONED", nil)
  126 | 		}
  127 | 	}()
  128 | 	if err = b.RegisterTransition(ctx); err != nil {
  129 | 		return err
  130 | 	}
  131 | 	return b.Check(ctx)
  132 | }
````````

## SOURCE internal/localci/worker_transition_host.go

Original bytes: 7142; SHA256 `b7010434741c2e74d1169cb6a26d06c54a8d767f58c05ab27ce06a03728a143f`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"errors"
    7 | 	"os"
    8 | 	"path/filepath"
    9 | 	"time"
   10 | 
   11 | 	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
   12 | )
   13 | 
   14 | // replaceOwnerBlob atomically REWRITES an existing owner record in place
   15 | // (temp + rename + directory sync). It never deletes the record and refuses
   16 | // to create one: rewriting is only legal over a proven-ours claim, creation
   17 | // stays Claim's exclusive-create job.
   18 | func replaceOwnerBlob(path string, b []byte) error {
   19 | 	if len(b) > maxSourceBytes || seatprofile.ValidatePrivateDirectory(filepath.Dir(path)) != nil {
   20 | 		return errors.New("ci.blob_unsafe")
   21 | 	}
   22 | 	if _, err := os.Lstat(path); err != nil {
   23 | 		return errors.New("ci.worker_owner_unreadable")
   24 | 	}
   25 | 	f, err := os.CreateTemp(filepath.Dir(path), ".ci-owner-*")
   26 | 	if err != nil {
   27 | 		return err
   28 | 	}
   29 | 	defer os.Remove(f.Name())
   30 | 	if _, err := f.Write(b); err != nil {
   31 | 		f.Close()
   32 | 		return err
   33 | 	}
   34 | 	if err := f.Sync(); err != nil {
   35 | 		f.Close()
   36 | 		return err
   37 | 	}
   38 | 	if err := f.Close(); err != nil {
   39 | 		return err
   40 | 	}
   41 | 	if err := os.Rename(f.Name(), path); err != nil {
   42 | 		return err
   43 | 	}
   44 | 	dir, err := os.Open(filepath.Dir(path))
   45 | 	if err != nil {
   46 | 		return err
   47 | 	}
   48 | 	defer dir.Close()
   49 | 	return dir.Sync()
   50 | }
   51 | 
   52 | // OwnershipCertain reports whether the durable owner record is EXACTLY this
   53 | // worker's own claim. An unreadable or mismatching record is UNCERTAIN or
   54 | // FOREIGN — never an error to be retried into, and never touched.
   55 | func (b *hostWorker) OwnershipCertain(context.Context) (bool, error) {
   56 | 	var old workerOwner
   57 | 	if err := read(b.ownerPath(), &old); err != nil {
   58 | 		return false, nil
   59 | 	}
   60 | 	return old == b.owner(), nil
   61 | }
   62 | 
   63 | // TransitionPreflight proves the installed guest inputs before any fence. A
   64 | // policy-only swap cannot migrate labels or executable inputs; refuse rather
   65 | // than stop the worker and discover that gap after rewriting its owner.
   66 | func (b *hostWorker) TransitionPreflight(ctx context.Context) error {
   67 | 	if b.next == nil {
   68 | 		return errors.New("ci.worker_transition_target_missing")
   69 | 	}
   70 | 	n := *b.next
   71 | 	if err := n.validate(); err != nil {
   72 | 		return err
   73 | 	}
   74 | 	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
   75 | 		return errors.New("ci.worker_transition_unbounded")
   76 | 	}
   77 | 	from := b.transitionSource()
   78 | 	if n.Labels != from.Labels || n.EnvironmentSHA256 != from.EnvironmentSHA256 || n.AgentSHA256 != from.AgentSHA256 || n.ServiceSHA256 != from.ServiceSHA256 || n.FirewallSHA256 != from.FirewallSHA256 {
   79 | 		return b.preflightLabelMigration(ctx)
   80 | 	}
   81 | 	if !workerLabelMigrationBounded(from, n) {
   82 | 		return errors.New("ci.worker_transition_unbounded")
   83 | 	}
   84 | 	return b.verifyWorkerInputs(ctx)
   85 | }
   86 | 
   87 | // ReplaceProfile performs the bounded v(N) -> v(N+1) swap while the caller
   88 | // (WorkerAdmission.Transition) has already fenced scheduling, proven our
   89 | // exact claim and proven set-wide quiescence. The venue identity is pinned:
   90 | // only the admission set and exact labels/environment pin may change. The owner record is
   91 | // atomically REWRITTEN to the incoming policy digest — the one global claim
   92 | // continues, it is never deleted or duplicated. Idempotent: re-running after
   93 | // a crash rewrites the same bytes and reinstalls the same immutable policy.
   94 | func (b *hostWorker) ReplaceProfile(ctx context.Context) error {
   95 | 	if b.next == nil {
   96 | 		return errors.New("ci.worker_transition_target_missing")
   97 | 	}
   98 | 	n := *b.next
   99 | 	if err := n.validate(); err != nil {
  100 | 		return err
  101 | 	}
  102 | 	if n.AgentID != b.p.AgentID || n.URL != b.p.URL || n.Storage != b.p.Storage || n.SocketDirectory != b.p.SocketDirectory || n.GuestRoot != b.p.GuestRoot {
  103 | 		return errors.New("ci.worker_transition_unbounded")
  104 | 	}
  105 | 	certain, err := b.OwnershipCertain(ctx)
  106 | 	incoming := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: b.s.Root, PolicyDigest: Digest(n)}
  107 | 	if err != nil || !certain {
  108 | 		return errors.New("ci.worker_foreign_ownership")
  109 | 	}
  110 | 	if b.migrateLabels {
  111 | 		if err := b.migrateEnvironment(ctx); err != nil {
  112 | 			return err
  113 | 		}
  114 | 	}
  115 | 	if err := b.s.InstallWorker(n); err != nil {
  116 | 		return err
  117 | 	}
  118 | 	raw := mustWorkerJSON(incoming)
  119 | 	var current workerOwner
  120 | 	if err := read(b.ownerPath(), &current); err != nil {
  121 | 		return errors.New("ci.worker_owner_unreadable")
  122 | 	}
  123 | 	if current != b.owner() && current != incoming {
  124 | 		return errors.New("ci.worker_foreign_ownership")
  125 | 	}
  126 | 	if current != incoming {
  127 | 		if err := replaceOwnerBlob(b.ownerPath(), raw); err != nil {
  128 | 			return err
  129 | 		}
  130 | 	} else if existing, err := readBlob(b.ownerPath(), maxSourceBytes); err != nil || !bytes.Equal(existing, raw) {
  131 | 		// Same logical owner but different bytes would be an ambiguous
  132 | 		// record; refuse rather than normalize someone else's write.
  133 | 		if err == nil {
  134 | 			err = errors.New("ci.worker_owner_unreadable")
  135 | 		}
  136 | 		return err
  137 | 	}
  138 | 	// From here the incoming policy IS the profile: the exact incoming
  139 | 	// revalidation (Check) that Transition runs next grades v(N+1).
  140 | 	b.p = n
  141 | 	return nil
  142 | }
  143 | 
  144 | // transitionAlreadySwapped is the interrupted-transition recovery predicate:
  145 | // the durable owner record already names the incoming policy, so a crash
  146 | // landed between the owner rewrite and completion and the re-run must
  147 | // continue UNDER the incoming policy rather than refuse it as foreign.
  148 | func transitionAlreadySwapped(ownerPath, root string, next WorkerPolicy) bool {
  149 | 	var old workerOwner
  150 | 	return read(ownerPath, &old) == nil && old == workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: root, PolicyDigest: Digest(next)}
  151 | }
  152 | 
  153 | // TransitionWorker replaces worker plan `id` with already-installed plan
  154 | // `nextID` under the full SOW43 invariant set enforced by
  155 | // WorkerAdmission.Transition. Recovery: if the durable owner record already
  156 | // names the incoming policy (a crash landed between the owner rewrite and
  157 | // completion), the transition re-runs UNDER the incoming policy — same one
  158 | // claim, idempotent completion, no new admission.
  159 | func (s Store) TransitionWorker(ctx context.Context, id, nextID string) error {
  160 | 	return s.transitionWorker(ctx, id, nextID, false)
  161 | }
  162 | 
  163 | // TransitionWorkerLabels explicitly opts into the bounded guest label migration.
  164 | func (s Store) TransitionWorkerLabels(ctx context.Context, id, nextID string) error {
  165 | 	return s.transitionWorker(ctx, id, nextID, true)
  166 | }
  167 | func (s Store) transitionWorker(ctx context.Context, id, nextID string, migrate bool) error {
  168 | 	if id == nextID {
  169 | 		return errors.New("ci.worker_transition_target_invalid")
  170 | 	}
  171 | 	next, err := s.WorkerPolicy(nextID)
  172 | 	if err != nil {
  173 | 		return err
  174 | 	}
  175 | 	current, err := s.workerBackend(id)
  176 | 	if err != nil {
  177 | 		return err
  178 | 	}
  179 | 	defer func() { current.token = "" }()
  180 | 	current.next = &next
  181 | 	original := current.p
  182 | 	current.previous = &original
  183 | 	current.migrateLabels = migrate
  184 | 	if transitionAlreadySwapped(current.ownerPath(), s.Root, next) {
  185 | 		recovered, err := s.workerBackend(nextID)
  186 | 		if err != nil {
  187 | 			return err
  188 | 		}
  189 | 		defer func() { recovered.token = "" }()
  190 | 		recovered.next = &next
  191 | 		recovered.previous = &original
  192 | 		recovered.migrateLabels = migrate
  193 | 		return (WorkerAdmission{Backend: recovered, Interval: time.Second}).Transition(ctx)
  194 | 	}
  195 | 	return (WorkerAdmission{Backend: current, Interval: time.Second}).Transition(ctx)
  196 | }
````````

## SOURCE internal/localci/worker_transition_host_test.go

Original bytes: 7319; SHA256 `2f900c88a32c5986e00db2b8e9baa5b032654853cdfd8e8ddaac644422bfcfff`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"os"
    7 | 	"os/exec"
    8 | 	"path/filepath"
    9 | 	"testing"
   10 | )
   11 | 
   12 | // transitionFixture builds a v1 current policy and a v2 incoming policy that
   13 | // share one venue (same agent, URL, storage rooted in a real temp dir) so
   14 | // the durable owner record lives on a real filesystem the test controls.
   15 | func transitionFixture(t *testing.T, home string) (Store, WorkerPolicy, WorkerPolicy) {
   16 | 	t.Helper()
   17 | 	resolved, err := filepath.EvalSymlinks(home)
   18 | 	if err != nil {
   19 | 		t.Fatal(err)
   20 | 	}
   21 | 	home = resolved
   22 | 	if err := os.Chmod(home, 0o700); err != nil {
   23 | 		t.Fatal(err)
   24 | 	}
   25 | 	root := filepath.Join(home, "root")
   26 | 	if err := os.MkdirAll(root, 0o700); err != nil {
   27 | 		t.Fatal(err)
   28 | 	}
   29 | 	colima := filepath.Join(home, "colima")
   30 | 	if err := os.MkdirAll(colima, 0o700); err != nil {
   31 | 		t.Fatal(err)
   32 | 	}
   33 | 	current := testWorkerPolicy()
   34 | 	current.Storage.MountPoint = home
   35 | 	current.Storage.ColimaHome = colima
   36 | 	current.WorkerPortFile = filepath.Join(colima, "_lima/worker/ssh.config")
   37 | 	current.ControlPortFile = filepath.Join(colima, "_lima/control/ssh.config")
   38 | 	next := current
   39 | 	next.ID = "fixture-v5"
   40 | 	next.Schema = "zeo.worker-admission-policy/v2"
   41 | 	next.Repository = ""
   42 | 	next.RepositoryID = 0
   43 | 	next.Repositories = []WorkerRepository{{Repository: "owner/repo", RepositoryID: 1}, {Repository: "owner/runtime", RepositoryID: 2}}
   44 | 	next.Labels = "platform=linux/arm64,!pool=zeoci-sow43,repo=*"
   45 | 	s := Store{Root: root}
   46 | 	if err := s.init(); err != nil {
   47 | 		t.Fatal(err)
   48 | 	}
   49 | 	return s, current, next
   50 | }
   51 | 
   52 | func ownerOf(t *testing.T, path string) workerOwner {
   53 | 	t.Helper()
   54 | 	var o workerOwner
   55 | 	if err := read(path, &o); err != nil {
   56 | 		t.Fatalf("owner unreadable: %v", err)
   57 | 	}
   58 | 	return o
   59 | }
   60 | 
   61 | func TestHostReplaceProfileSwapsOwnerAtomically(t *testing.T) {
   62 | 	s, current, next := transitionFixture(t, t.TempDir())
   63 | 	b := &hostWorker{s: s, p: current, next: &next}
   64 | 	if err := b.Claim(context.Background()); err != nil {
   65 | 		t.Fatal(err)
   66 | 	}
   67 | 	if certain, err := b.OwnershipCertain(context.Background()); err != nil || !certain {
   68 | 		t.Fatalf("own claim not certain: %v %v", certain, err)
   69 | 	}
   70 | 	if err := b.ReplaceProfile(context.Background()); err != nil {
   71 | 		t.Fatalf("replace failed: %v", err)
   72 | 	}
   73 | 	if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(next) {
   74 | 		t.Fatalf("owner digest %s, want incoming", got.PolicyDigest)
   75 | 	}
   76 | 	var installed WorkerPolicy
   77 | 	if err := read(s.dir("workers", next.ID, "policy.json"), &installed); err != nil {
   78 | 		t.Fatalf("incoming policy not installed: %v", err)
   79 | 	}
   80 | 	if b.p.ID != next.ID {
   81 | 		t.Fatalf("backend still grades %s", b.p.ID)
   82 | 	}
   83 | 	// Idempotent completion: replaying the swap changes nothing and succeeds.
   84 | 	if err := b.ReplaceProfile(context.Background()); err != nil {
   85 | 		t.Fatalf("idempotent replay failed: %v", err)
   86 | 	}
   87 | }
   88 | 
   89 | func TestHostReplaceProfileRefusesForeignUncertainAndUnbounded(t *testing.T) {
   90 | 	s, current, next := transitionFixture(t, t.TempDir())
   91 | 	b := &hostWorker{s: s, p: current, next: &next}
   92 | 	// No owner record at all: uncertain, replace refuses, nothing created.
   93 | 	if certain, _ := b.OwnershipCertain(context.Background()); certain {
   94 | 		t.Fatal("missing claim reported certain")
   95 | 	}
   96 | 	if err := b.ReplaceProfile(context.Background()); err == nil {
   97 | 		t.Fatal("replace without claim accepted")
   98 | 	}
   99 | 	if _, err := os.Lstat(b.ownerPath()); !os.IsNotExist(err) {
  100 | 		t.Fatal("replace created an owner record")
  101 | 	}
  102 | 	// Foreign owner record: never rewritten.
  103 | 	foreign := workerOwner{Schema: "zeo.worker-admission-owner/v1", Root: "/somewhere/else", PolicyDigest: Digest(next)}
  104 | 	raw, _ := json.Marshal(foreign)
  105 | 	if err := writeBlob(b.ownerPath(), raw); err != nil {
  106 | 		t.Fatal(err)
  107 | 	}
  108 | 	if certain, _ := b.OwnershipCertain(context.Background()); certain {
  109 | 		t.Fatal("foreign claim reported certain")
  110 | 	}
  111 | 	if err := b.ReplaceProfile(context.Background()); err == nil {
  112 | 		t.Fatal("foreign owner rewritten")
  113 | 	}
  114 | 	if got := ownerOf(t, b.ownerPath()); got != foreign {
  115 | 		t.Fatal("foreign owner record disturbed")
  116 | 	}
  117 | 	// Unbounded venue change: refused before any effect.
  118 | 	if err := os.Remove(b.ownerPath()); err != nil {
  119 | 		t.Fatal(err)
  120 | 	}
  121 | 	b2 := &hostWorker{s: s, p: current}
  122 | 	if err := b2.Claim(context.Background()); err != nil {
  123 | 		t.Fatal(err)
  124 | 	}
  125 | 	moved := next
  126 | 	moved.AgentID = current.AgentID + 1
  127 | 	b2.next = &moved
  128 | 	if err := b2.ReplaceProfile(context.Background()); err == nil {
  129 | 		t.Fatal("unbounded transition accepted")
  130 | 	}
  131 | 	if got := ownerOf(t, b2.ownerPath()); got.PolicyDigest != Digest(current) {
  132 | 		t.Fatal("owner disturbed by refused transition")
  133 | 	}
  134 | }
  135 | 
  136 | // TestHostTransitionCrashRecovery drives REAL process crashes around the
  137 | // profile swap via a re-executed helper process, then proves the durable
  138 | // owner record routes recovery correctly at every interruption point. An
  139 | // in-process simulation cannot prove this: the artifact that must survive
  140 | // is a file across process death.
  141 | func TestHostTransitionCrashRecovery(t *testing.T) {
  142 | 	home := t.TempDir()
  143 | 	s, current, next := transitionFixture(t, home)
  144 | 	b := &hostWorker{s: s, p: current, next: &next}
  145 | 	if err := b.Claim(context.Background()); err != nil {
  146 | 		t.Fatal(err)
  147 | 	}
  148 | 	for _, stage := range []string{"before-replace", "after-install", "after-swap"} {
  149 | 		cmd := exec.Command(os.Args[0], "-test.run", "TestTransitionCrashHelper")
  150 | 		cmd.Env = append(os.Environ(), "ZEO_TRANSITION_CRASH_HOME="+home, "ZEO_TRANSITION_CRASH_STAGE="+stage)
  151 | 		out, err := cmd.CombinedOutput()
  152 | 		if err == nil {
  153 | 			t.Fatalf("stage %s: helper did not crash: %s", stage, out)
  154 | 		}
  155 | 		swapped := transitionAlreadySwapped(b.ownerPath(), s.Root, next)
  156 | 		switch stage {
  157 | 		case "before-replace", "after-install":
  158 | 			if swapped {
  159 | 				t.Fatalf("stage %s: owner moved before swap", stage)
  160 | 			}
  161 | 			if got := ownerOf(t, b.ownerPath()); got.PolicyDigest != Digest(current) {
  162 | 				t.Fatalf("stage %s: claim lost across crash", stage)
  163 | 			}
  164 | 		case "after-swap":
  165 | 			if !swapped {
  166 | 				t.Fatal("after-swap: recovery predicate missed completed swap")
  167 | 			}
  168 | 		}
  169 | 	}
  170 | 	// Recovery completion after the post-swap crash: re-running the swap
  171 | 	// under the incoming policy is idempotent and leaves the one claim.
  172 | 	recovered := &hostWorker{s: s, p: next, next: &next}
  173 | 	if certain, _ := recovered.OwnershipCertain(context.Background()); !certain {
  174 | 		t.Fatal("recovered claim not certain under incoming policy")
  175 | 	}
  176 | 	if err := recovered.ReplaceProfile(context.Background()); err != nil {
  177 | 		t.Fatalf("recovery completion failed: %v", err)
  178 | 	}
  179 | 	entries, err := filepath.Glob(filepath.Join(filepath.Dir(recovered.ownerPath()), ".zeo-worker-admission-owner.json"))
  180 | 	if err != nil || len(entries) != 1 {
  181 | 		t.Fatalf("owner record count wrong: %v %v", entries, err)
  182 | 	}
  183 | }
  184 | 
  185 | // TestTransitionCrashHelper is the crash body: it only runs when re-executed
  186 | // by TestHostTransitionCrashRecovery and kills itself at the requested stage.
  187 | func TestTransitionCrashHelper(t *testing.T) {
  188 | 	home := os.Getenv("ZEO_TRANSITION_CRASH_HOME")
  189 | 	stage := os.Getenv("ZEO_TRANSITION_CRASH_STAGE")
  190 | 	if home == "" || stage == "" {
  191 | 		t.Skip("not a crash re-execution")
  192 | 	}
  193 | 	s, current, next := transitionFixture(t, home)
  194 | 	b := &hostWorker{s: s, p: current, next: &next}
  195 | 	if stage == "before-replace" {
  196 | 		os.Exit(137)
  197 | 	}
  198 | 	if err := s.InstallWorker(next); err != nil {
  199 | 		t.Fatal(err)
  200 | 	}
  201 | 	if stage == "after-install" {
  202 | 		os.Exit(137)
  203 | 	}
  204 | 	if err := b.ReplaceProfile(context.Background()); err != nil {
  205 | 		t.Fatal(err)
  206 | 	}
  207 | 	os.Exit(137)
  208 | }
````````

## SOURCE internal/localci/worker_transition_preflight_test.go

Original bytes: 2151; SHA256 `625169288572029552dcf44e0a578849c3602fcf73bda632ddaa6f15b5c9a732`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"testing"
    7 | )
    8 | 
    9 | type preflightHostProbe struct {
   10 | 	*hostWorker
   11 | 	effects int
   12 | }
   13 | 
   14 | func (b *preflightHostProbe) Reserve(context.Context) (func(), error) { return func() {}, nil }
   15 | func (b *preflightHostProbe) Fence(context.Context) error             { b.effects++; return nil }
   16 | func (b *preflightHostProbe) Quiescent(context.Context) error         { b.effects++; return nil }
   17 | func (b *preflightHostProbe) ReplaceProfile(context.Context) error    { b.effects++; return nil }
   18 | func (b *preflightHostProbe) Check(context.Context) error             { b.effects++; return nil }
   19 | 
   20 | func TestHostTransitionRequiresMigrationBeforeFenceOrOwnerRewrite(t *testing.T) {
   21 | 	for _, field := range []string{"labels", "environment", "service", "agent", "firewall"} {
   22 | 		t.Run(field, func(t *testing.T) {
   23 | 			s, current, _ := transitionFixture(t, t.TempDir())
   24 | 			next := current
   25 | 			next.ID = "fixture-incoming"
   26 | 			switch field {
   27 | 			case "labels":
   28 | 				next.Labels = "platform=linux/arm64,pool=another,repo=owner/repo"
   29 | 			case "environment":
   30 | 				next.EnvironmentSHA256 = BytesDigest([]byte("new env"))
   31 | 			case "service":
   32 | 				next.ServiceSHA256 = BytesDigest([]byte("new unit"))
   33 | 			case "agent":
   34 | 				next.AgentSHA256 = BytesDigest([]byte("new agent"))
   35 | 			case "firewall":
   36 | 				next.FirewallSHA256 = BytesDigest([]byte("new rules"))
   37 | 			}
   38 | 			b := &preflightHostProbe{hostWorker: &hostWorker{s: s, p: current, next: &next}}
   39 | 			if err := b.Claim(context.Background()); err != nil {
   40 | 				t.Fatal(err)
   41 | 			}
   42 | 			before, err := os.ReadFile(b.ownerPath())
   43 | 			if err != nil {
   44 | 				t.Fatal(err)
   45 | 			}
   46 | 			err = (WorkerAdmission{Backend: b}).Transition(context.Background())
   47 | 			if err == nil || err.Error() != "ci.worker_transition_migration_required" {
   48 | 				t.Fatalf("got %v", err)
   49 | 			}
   50 | 			if b.effects != 0 {
   51 | 				t.Fatal("shared worker effects before migration admission")
   52 | 			}
   53 | 			after, err := os.ReadFile(b.ownerPath())
   54 | 			if err != nil || string(before) != string(after) {
   55 | 				t.Fatal("owner changed", err)
   56 | 			}
   57 | 			if _, err := os.Stat(s.dir("workers", next.ID, "policy.json")); !os.IsNotExist(err) {
   58 | 				t.Fatal("incoming policy installed")
   59 | 			}
   60 | 		})
   61 | 	}
   62 | }
````````

## SOURCE internal/localci/worker_transition_test.go

Original bytes: 7236; SHA256 `1fee4e05a3f45699b9172af33aa05aef30884379e5085c29a3eef9df94329b24`.

````````text
    1 | package localci
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"testing"
    6 | )
    7 | 
    8 | type transitionProbe struct {
    9 | 	admissionProbe
   10 | 	certain            bool
   11 | 	certainErr         error
   12 | 	loseOnReserve      bool
   13 | 	replaceFails       bool
   14 | 	preflightErr       error
   15 | 	cancelRegistration context.CancelFunc
   16 | 	closeContextErr    error
   17 | }
   18 | 
   19 | func (p *transitionProbe) OwnershipCertain(context.Context) (bool, error) {
   20 | 	p.calls = append(p.calls, "certain")
   21 | 	return p.certain, p.certainErr
   22 | }
   23 | func (p *transitionProbe) Reserve(ctx context.Context) (func(), error) {
   24 | 	release, err := p.admissionProbe.Reserve(ctx)
   25 | 	if p.loseOnReserve {
   26 | 		p.certain = false
   27 | 	}
   28 | 	return release, err
   29 | }
   30 | func (p *transitionProbe) TransitionPreflight(context.Context) error {
   31 | 	p.calls = append(p.calls, "preflight")
   32 | 	return p.preflightErr
   33 | }
   34 | func (p *transitionProbe) ReplaceProfile(context.Context) error {
   35 | 	if p.replaceFails {
   36 | 		p.calls = append(p.calls, "replace")
   37 | 		return context.DeadlineExceeded
   38 | 	}
   39 | 	return p.call("replace")
   40 | }
   41 | 
   42 | func (p *transitionProbe) RegisterTransition(ctx context.Context) error {
   43 | 	if p.cancelRegistration != nil {
   44 | 		p.cancelRegistration()
   45 | 		return ctx.Err()
   46 | 	}
   47 | 	return p.call("register")
   48 | }
   49 | func (p *transitionProbe) CloseTransition(ctx context.Context) error {
   50 | 	p.closeContextErr = ctx.Err()
   51 | 	return p.call("close")
   52 | }
   53 | 
   54 | func (p *transitionProbe) stateNames() []string {
   55 | 	names := make([]string, 0, len(p.states))
   56 | 	for _, s := range p.states {
   57 | 		names = append(names, s.State)
   58 | 	}
   59 | 	return names
   60 | }
   61 | 
   62 | func TestTransitionHappyPathKeepsSingleClaimAndOrder(t *testing.T) {
   63 | 	p := &transitionProbe{certain: true}
   64 | 	p.prior = true
   65 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err != nil {
   66 | 		t.Fatalf("transition failed: %v", err)
   67 | 	}
   68 | 	want := []string{"prior", "certain", "reserve", "certain", "preflight", "fence", "quiescent", "record", "replace", "register", "check", "close", "record", "unlock"}
   69 | 	if len(p.calls) != len(want) {
   70 | 		t.Fatalf("calls %v", p.calls)
   71 | 	}
   72 | 	for i, c := range want {
   73 | 		if p.calls[i] != c {
   74 | 			t.Fatalf("call %d = %s, want %s (all %v)", i, p.calls[i], c, p.calls)
   75 | 		}
   76 | 	}
   77 | 	for _, c := range p.calls {
   78 | 		if c == "claim" || c == "enable" || c == "transport" {
   79 | 			t.Fatalf("transition performed %s", c)
   80 | 		}
   81 | 	}
   82 | 	names := p.stateNames()
   83 | 	if len(names) != 2 || names[0] != "TRANSITIONING" || names[1] != "TRANSITIONED" {
   84 | 		t.Fatalf("states %v", names)
   85 | 	}
   86 | }
   87 | 
   88 | func TestTransitionRefusesWithoutPriorOwnership(t *testing.T) {
   89 | 	p := &transitionProbe{certain: true}
   90 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err == nil {
   91 | 		t.Fatal("transition without ownership accepted")
   92 | 	}
   93 | 	for _, c := range p.calls {
   94 | 		if c == "fence" || c == "replace" || c == "claim" || c == "quiescent" {
   95 | 			t.Fatalf("mutation %s ran without ownership", c)
   96 | 		}
   97 | 	}
   98 | }
   99 | 
  100 | func TestTransitionRefusesForeignOrUncertainOwnership(t *testing.T) {
  101 | 	p := &transitionProbe{certain: false}
  102 | 	p.prior = true
  103 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err == nil {
  104 | 		t.Fatal("uncertain ownership accepted")
  105 | 	}
  106 | 	for _, c := range p.calls {
  107 | 		if c == "fence" || c == "replace" || c == "reserve" || c == "quiescent" {
  108 | 			t.Fatalf("mutation %s ran on uncertain ownership", c)
  109 | 		}
  110 | 	}
  111 | 	names := p.stateNames()
  112 | 	if len(names) != 1 || names[0] != "BLOCKED" {
  113 | 		t.Fatalf("states %v", names)
  114 | 	}
  115 | }
  116 | 
  117 | func TestTransitionRequiresQuiescenceBeforeReplace(t *testing.T) {
  118 | 	p := &transitionProbe{certain: true}
  119 | 	p.prior = true
  120 | 	p.fail = "quiescent"
  121 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err == nil {
  122 | 		t.Fatal("non-quiescent transition accepted")
  123 | 	}
  124 | 	for _, c := range p.calls {
  125 | 		if c == "replace" {
  126 | 			t.Fatal("profile replaced without quiescence proof")
  127 | 		}
  128 | 	}
  129 | }
  130 | 
  131 | func TestTransitionInterruptedThenRecovered(t *testing.T) {
  132 | 	p := &transitionProbe{certain: true, replaceFails: true}
  133 | 	p.prior = true
  134 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err == nil {
  135 | 		t.Fatal("interrupted transition reported success")
  136 | 	}
  137 | 	names := p.stateNames()
  138 | 	if len(names) < 1 || names[0] != "TRANSITIONING" {
  139 | 		t.Fatalf("no durable recovery point before swap: %v", names)
  140 | 	}
  141 | 	// Recovery: the durable claim survived; a re-run completes idempotently.
  142 | 	p.replaceFails = false
  143 | 	p.calls, p.states = nil, nil
  144 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err != nil {
  145 | 		t.Fatalf("recovery run failed: %v", err)
  146 | 	}
  147 | 	names = p.stateNames()
  148 | 	if len(names) != 2 || names[1] != "TRANSITIONED" {
  149 | 		t.Fatalf("recovery states %v", names)
  150 | 	}
  151 | }
  152 | 
  153 | func TestTransitionUnsupportedBackendRefused(t *testing.T) {
  154 | 	p := &admissionProbe{}
  155 | 	p.prior = true
  156 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err == nil {
  157 | 		t.Fatal("plain admission backend accepted for transition")
  158 | 	}
  159 | }
  160 | 
  161 | func TestTransitionOwnershipLostDuringReservationDoesNotFence(t *testing.T) {
  162 | 	p := &transitionProbe{certain: true, loseOnReserve: true}
  163 | 	p.prior = true
  164 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err == nil {
  165 | 		t.Fatal("lost ownership accepted")
  166 | 	}
  167 | 	for _, c := range p.calls {
  168 | 		if c == "fence" || c == "replace" || c == "quiescent" {
  169 | 			t.Fatalf("shared mutation %s after ownership loss", c)
  170 | 		}
  171 | 	}
  172 | 	if p.calls[len(p.calls)-1] != "unlock" {
  173 | 		t.Fatalf("reservation not released: %v", p.calls)
  174 | 	}
  175 | }
  176 | func TestTransitionOwnershipReadErrorDoesNotFence(t *testing.T) {
  177 | 	p := &transitionProbe{certain: true, certainErr: context.DeadlineExceeded}
  178 | 	p.prior = true
  179 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err != context.DeadlineExceeded {
  180 | 		t.Fatalf("got %v", err)
  181 | 	}
  182 | 	for _, c := range p.calls {
  183 | 		if c == "fence" || c == "reserve" || c == "replace" {
  184 | 			t.Fatalf("mutation %s after observation failure", c)
  185 | 		}
  186 | 	}
  187 | }
  188 | 
  189 | func TestTransitionPreflightRefusalPrecedesAllWorkerEffects(t *testing.T) {
  190 | 	p := &transitionProbe{certain: true, preflightErr: context.DeadlineExceeded}
  191 | 	p.prior = true
  192 | 	if err := (WorkerAdmission{Backend: p}).Transition(context.Background()); err != context.DeadlineExceeded {
  193 | 		t.Fatalf("got %v", err)
  194 | 	}
  195 | 	for _, call := range p.calls {
  196 | 		if call == "fence" || call == "quiescent" || call == "replace" || call == "check" {
  197 | 			t.Fatalf("worker effect after refusal: %v", p.calls)
  198 | 		}
  199 | 	}
  200 | 	if p.calls[len(p.calls)-1] != "unlock" {
  201 | 		t.Fatal(p.calls)
  202 | 	}
  203 | }
  204 | 
  205 | func TestTransitionClosesBeforeTerminalResultOnFailureOrCancellation(t *testing.T) {
  206 | 	for _, failure := range []string{"register", "check", "close", "cancel"} {
  207 | 		t.Run(failure, func(t *testing.T) {
  208 | 			ctx, cancel := context.WithCancel(context.Background())
  209 | 			defer cancel()
  210 | 			p := &transitionProbe{certain: true}
  211 | 			p.prior = true
  212 | 			p.fail = failure
  213 | 			if failure == "cancel" {
  214 | 				p.cancelRegistration = cancel
  215 | 			}
  216 | 			if err := (WorkerAdmission{Backend: p}).Transition(ctx); err == nil {
  217 | 				t.Fatal("expected refusal")
  218 | 			}
  219 | 			if p.closeContextErr != nil {
  220 | 				t.Fatal("cleanup inherited cancellation")
  221 | 			}
  222 | 			seen := false
  223 | 			for _, call := range p.calls {
  224 | 				if call == "close" {
  225 | 					seen = true
  226 | 				}
  227 | 				if call == "enable" {
  228 | 					t.Fatal("enabled")
  229 | 				}
  230 | 			}
  231 | 			if !seen {
  232 | 				t.Fatal("cleanup omitted")
  233 | 			}
  234 | 			for _, state := range p.states {
  235 | 				if state.State == "TRANSITIONED" {
  236 | 					t.Fatal("false completion")
  237 | 				}
  238 | 			}
  239 | 		})
  240 | 	}
  241 | }
````````

## SOURCE internal/seatprofile/action.go

Original bytes: 3476; SHA256 `81350990f404f518a5e8d9536846d24c5bbfc398fe93516cc92990ecfc42232c`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"strings"
    7 | )
    8 | 
    9 | // ValidateToolArguments limits the identity-preserving command surface. It is a
   10 | // cooperative tool boundary, not an OS sandbox or an effect authorization grant.
   11 | func ValidateToolArguments(tool string, args []string) error {
   12 | 	refuse := errors.New("seatprofile.tool_arguments_refused")
   13 | 	if len(args) == 0 || len(args) > 256 {
   14 | 		return refuse
   15 | 	}
   16 | 	for _, arg := range args {
   17 | 		if strings.ContainsAny(arg, "\x00\r\n") {
   18 | 			return refuse
   19 | 		}
   20 | 	}
   21 | 	if tool == "git" {
   22 | 		return validateGitArguments(args)
   23 | 	}
   24 | 	if tool == "gh" {
   25 | 		return validateGHArguments(args)
   26 | 	}
   27 | 	return refuse
   28 | }
   29 | 
   30 | // VerifyAction permits ordinary edits and commits while preserving the assigned
   31 | // branch and exact repository/worktree identities. It rebuilds the environment
   32 | // for every command and rechecks actual authentication for network operations.
   33 | func (l Loaded) VerifyAction(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string) error {
   34 | 	return l.VerifyActionWithGrants(ctx, runner, expected, tool, args, nil)
   35 | }
   36 | 
   37 | func (l Loaded) VerifyActionWithGrants(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string, grants []string) error {
   38 | 	if err := ValidateWorkflowArguments(expected.Branch, tool, args, grants); err != nil {
   39 | 		return err
   40 | 	}
   41 | 	if tool == "git" && args[0] == "push" {
   42 | 		if _, err := BoundPushArguments(expected.Branch, args); err != nil {
   43 | 			return err
   44 | 		}
   45 | 	}
   46 | 	if err := l.Profile.Validate(); err != nil {
   47 | 		return err
   48 | 	}
   49 | 	current, err := l.Profile.captureWorkspace(ctx, runner, Workspace{Path: expected.Worktree.Path, Branch: expected.Branch}, false, workflowGrant(grants, "integrate"))
   50 | 	if err != nil {
   51 | 		return err
   52 | 	}
   53 | 	if current.Worktree != expected.Worktree || current.Repository != expected.Repository || current.Registration != expected.Registration || current.Branch != expected.Branch || current.RoutingDigest != expected.RoutingDigest {
   54 | 		return errors.New("seatprofile.action_workspace_changed")
   55 | 	}
   56 | 	if current.Operation == "REBASE" && !rebaseAction(tool, args) {
   57 | 		return errors.New("seatprofile.rebase_action_refused")
   58 | 	}
   59 | 	if tool == "git" && len(args) == 2 && args[0] == "rebase" && args[1] == "--continue" {
   60 | 		if err := l.Profile.VerifyRebaseContinuation(ctx, runner, expected); err != nil {
   61 | 			return err
   62 | 		}
   63 | 	}
   64 | 	if err := l.verifyWorkflowBody(ctx, runner, expected, tool, args); err != nil {
   65 | 		return err
   66 | 	}
   67 | 	// Resolve the effective origin at the mutation boundary. The earlier local
   68 | 	// config audit has already refused includes, rewrites and auth overrides.
   69 | 	if tool == "gh" || tool == "git" && (args[0] == "push" || args[0] == "fetch") {
   70 | 		query := []string{"remote", "get-url", "--all", "origin"}
   71 | 		if args[0] == "push" {
   72 | 			query = []string{"remote", "get-url", "--push", "--all", "origin"}
   73 | 		}
   74 | 		result := runner.Run(ctx, l.Profile.Git.Path, query, l.Profile.Environment(), expected.Worktree.Path)
   75 | 		if result.Code != 0 {
   76 | 			return errors.New("seatprofile.action_remote_unavailable")
   77 | 		}
   78 | 		urls := strings.Split(strings.TrimSuffix(string(result.Stdout), "\n"), "\n")
   79 | 		if len(urls) != 1 || !l.Profile.allowedRemote(urls[0]) {
   80 | 			return errors.New("seatprofile.action_remote_refused")
   81 | 		}
   82 | 		if tool == "gh" && args[0] == "api" && args[1] != "user" {
   83 | 			parts := strings.Split(args[1], "/")
   84 | 			if parts[1]+"/"+parts[2] != remoteRepository(urls[0]) {
   85 | 				return errors.New("seatprofile.action_remote_refused")
   86 | 			}
   87 | 		}
   88 | 	}
   89 | 	return nil
   90 | }
````````

## SOURCE internal/seatprofile/action_arguments.go

Original bytes: 7508; SHA256 `d7ee0afa6ee22d01ce21c3674ffa08fe3f848c2810246243b9fe28cf2690f783`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"regexp"
    6 | 	"strings"
    7 | )
    8 | 
    9 | // Exact spellings only: Git accepts abbreviated long options, so unknown tokens
   10 | // must never reach its parser. Values are consumed before interpreting flags.
   11 | type argumentGrammar struct{ flags, values string }
   12 | 
   13 | func parseArguments(args []string, grammar argumentGrammar) ([]string, map[string]bool, error) {
   14 | 	flags, values := map[string]bool{}, map[string]bool{}
   15 | 	for _, key := range strings.Fields(grammar.flags) {
   16 | 		flags[key] = true
   17 | 	}
   18 | 	for _, key := range strings.Fields(grammar.values) {
   19 | 		values[key] = true
   20 | 	}
   21 | 	seen := map[string]bool{}
   22 | 	var positional []string
   23 | 	literal := false
   24 | 	for i := 0; i < len(args); i++ {
   25 | 		arg := args[i]
   26 | 		if literal {
   27 | 			positional = append(positional, arg)
   28 | 			continue
   29 | 		}
   30 | 		if arg == "--" {
   31 | 			literal = true
   32 | 			continue
   33 | 		}
   34 | 		if !strings.HasPrefix(arg, "-") || arg == "-" {
   35 | 			positional = append(positional, arg)
   36 | 			continue
   37 | 		}
   38 | 		name, _, equal := strings.Cut(arg, "=")
   39 | 		if flags[name] && !equal {
   40 | 			seen[name] = true
   41 | 			continue
   42 | 		}
   43 | 		if values[name] {
   44 | 			seen[name] = true
   45 | 			if !equal {
   46 | 				i++
   47 | 				if i == len(args) {
   48 | 					return nil, nil, errors.New("seatprofile.tool_arguments_refused")
   49 | 				}
   50 | 			}
   51 | 			continue
   52 | 		}
   53 | 		// Only a known one-letter value option may have an attached value. No clusters.
   54 | 		if !strings.HasPrefix(arg, "--") && len(arg) > 2 && values[arg[:2]] {
   55 | 			seen[arg[:2]] = true
   56 | 			continue
   57 | 		}
   58 | 		return nil, nil, errors.New("seatprofile.tool_arguments_refused")
   59 | 	}
   60 | 	return positional, seen, nil
   61 | }
   62 | 
   63 | var gitGrammars = map[string]argumentGrammar{
   64 | 	"status":       {flags: "--short -s --branch -b --porcelain --long -z --ignored", values: "--untracked-files --ignore-submodules"},
   65 | 	"diff":         {flags: "--stat --numstat --shortstat --name-only --name-status --check --cached --staged --patch -p --raw --no-ext-diff --no-textconv --no-color --exit-code --quiet --binary", values: "--unified -U --diff-filter"},
   66 | 	"show":         {flags: "--stat --name-only --name-status --patch -p --no-patch -s --no-ext-diff --no-textconv --no-color", values: "--format --pretty --unified -U"},
   67 | 	"log":          {flags: "--oneline --graph --all --decorate --stat --name-only --name-status --patch -p --no-patch --no-ext-diff --no-textconv --no-color --reverse --first-parent", values: "--format --pretty --max-count -n --since --until --grep"},
   68 | 	"rev-parse":    {flags: "--verify --short --show-toplevel --absolute-git-dir --git-common-dir --is-inside-work-tree --show-prefix --abbrev-ref --symbolic-full-name --quiet -q"},
   69 | 	"ls-files":     {flags: "--stage -s --cached --modified --deleted --others --exclude-standard -z"},
   70 | 	"ls-tree":      {flags: "-r -t -l -z --name-only --name-status --full-tree"},
   71 | 	"cat-file":     {flags: "-p -t -s -e"},
   72 | 	"check-ignore": {flags: "-v --verbose -n --non-matching -z"},
   73 | 	"check-attr":   {flags: "--all -a --cached -z"},
   74 | 	"for-each-ref": {values: "--format --sort --count"},
   75 | 	"describe":     {flags: "--always --tags --all --long", values: "--match --exclude --abbrev"},
   76 | 	"blame":        {flags: "--line-porcelain --porcelain --show-email -e -w", values: "-L"},
   77 | 	"shortlog":     {flags: "-s -n -e --summary --numbered --email --all"},
   78 | 	"add":          {flags: "--all -A --update -u --dry-run -n --verbose -v --intent-to-add -N --force -f"},
   79 | 	"rm":           {flags: "--cached --dry-run -n --recursive -r --force -f --ignore-unmatch"},
   80 | 	"mv":           {flags: "--dry-run -n --verbose -v --force -f -k"},
   81 | 	"commit":       {flags: "--allow-empty --allow-empty-message --amend --reset-author --signoff -s --all -a --verbose -v --quiet -q --dry-run --no-edit", values: "--message -m --file -F"},
   82 | 	"branch":       {flags: "--list --show-current -a --all"},
   83 | 	"worktree":     {flags: "--porcelain -z --verbose -v"},
   84 | 	"config":       {flags: "--get --get-all --get-regexp --list -l"},
   85 | 	"var":          {},
   86 | 	"fetch":        {flags: "--dry-run --prune --tags --no-tags"},
   87 | 	"push":         {flags: "--set-upstream -u --dry-run --porcelain"},
   88 | }
   89 | 
   90 | var logCountArgument = regexp.MustCompile(`^-[0-9]{1,6}$`)
   91 | 
   92 | var explicitRef = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9._/-]*$`)
   93 | 
   94 | func validateGitArguments(args []string) error {
   95 | 	refuse := errors.New("seatprofile.tool_arguments_refused")
   96 | 	grammar, ok := gitGrammars[args[0]]
   97 | 	if !ok {
   98 | 		return refuse
   99 | 	}
  100 | 	if args[0] == "log" {
  101 | 		for _, arg := range args[1:] {
  102 | 			if logCountArgument.MatchString(arg) {
  103 | 				grammar.flags += " " + arg
  104 | 			}
  105 | 		}
  106 | 	}
  107 | 	positional, seen, err := parseArguments(args[1:], grammar)
  108 | 	if err != nil {
  109 | 		return err
  110 | 	}
  111 | 	switch args[0] {
  112 | 	case "commit":
  113 | 		if seen["--amend"] && !seen["--reset-author"] {
  114 | 			return refuse
  115 | 		}
  116 | 	case "branch":
  117 | 		if len(positional) != 0 {
  118 | 			return refuse
  119 | 		}
  120 | 	case "worktree":
  121 | 		if len(positional) != 1 || positional[0] != "list" {
  122 | 			return refuse
  123 | 		}
  124 | 	case "config":
  125 | 		if len(seen) != 1 {
  126 | 			return refuse
  127 | 		}
  128 | 		if seen["--list"] || seen["-l"] {
  129 | 			if len(positional) != 0 {
  130 | 				return refuse
  131 | 			}
  132 | 		} else if len(positional) != 1 {
  133 | 			return refuse
  134 | 		}
  135 | 	case "var":
  136 | 		if len(positional) != 1 || (positional[0] != "GIT_AUTHOR_IDENT" && positional[0] != "GIT_COMMITTER_IDENT") {
  137 | 			return refuse
  138 | 		}
  139 | 	case "push", "fetch":
  140 | 		if len(args) < 2 || args[1] != "origin" || len(positional) < 1 || positional[0] != "origin" {
  141 | 			return refuse
  142 | 		}
  143 | 		if args[0] == "push" && len(positional) < 2 {
  144 | 			return refuse
  145 | 		}
  146 | 		for _, ref := range positional[1:] {
  147 | 			if !explicitRef.MatchString(ref) || strings.Contains(ref, "..") || strings.Contains(ref, "//") || strings.HasSuffix(ref, ".lock") {
  148 | 				return refuse
  149 | 			}
  150 | 		}
  151 | 	}
  152 | 	return nil
  153 | }
  154 | 
  155 | var ghGrammars = map[string]argumentGrammar{
  156 | 	"issue list": {values: "--state --label --assignee --author --search --limit --json --jq"},
  157 | 	"issue view": {flags: "--comments", values: "--json --jq"},
  158 | 	"pr list":    {values: "--state --base --head --label --author --assignee --search --limit --json --jq"},
  159 | 	"pr view":    {flags: "--comments", values: "--json --jq"},
  160 | 	"pr diff":    {flags: "--patch --name-only", values: "--color"},
  161 | 	"pr checks":  {flags: "--required", values: "--json --jq"},
  162 | 	"run list":   {flags: "--all", values: "--branch --commit --event --status --workflow --limit --json --jq"},
  163 | 	"run view":   {flags: "--log --log-failed --exit-status", values: "--job --json --jq"},
  164 | }
  165 | var apiSegment = regexp.MustCompile(`^[A-Za-z0-9_.-]+$`)
  166 | 
  167 | func validateGHArguments(args []string) error {
  168 | 	refuse := errors.New("seatprofile.tool_arguments_refused")
  169 | 	if len(args) < 2 {
  170 | 		return refuse
  171 | 	}
  172 | 	if args[0] == "api" {
  173 | 		parts := strings.Split(args[1], "/")
  174 | 		if args[1] != "user" && (len(parts) < 3 || parts[0] != "repos" || !safeRepositoryPath(parts[1]+"/"+parts[2])) {
  175 | 			return refuse
  176 | 		}
  177 | 		for _, part := range parts {
  178 | 			if !apiSegment.MatchString(part) || part == "." || part == ".." {
  179 | 				return refuse
  180 | 			}
  181 | 		}
  182 | 		positional, _, err := parseArguments(args[2:], argumentGrammar{flags: "--paginate --slurp --include --silent", values: "--jq"})
  183 | 		if err != nil || len(positional) != 0 {
  184 | 			return refuse
  185 | 		}
  186 | 		return nil
  187 | 	}
  188 | 	grammar, ok := ghGrammars[args[0]+" "+args[1]]
  189 | 	if !ok {
  190 | 		return refuse
  191 | 	}
  192 | 	positional, _, err := parseArguments(args[2:], grammar)
  193 | 	if err != nil || len(positional) > 1 {
  194 | 		return refuse
  195 | 	}
  196 | 	if args[1] == "list" && len(positional) != 0 {
  197 | 		return refuse
  198 | 	}
  199 | 	// URLs and branch selectors can retarget commands. Only a numeric item id.
  200 | 	for _, id := range positional {
  201 | 		for _, char := range id {
  202 | 			if char < '0' || char > '9' {
  203 | 				return refuse
  204 | 			}
  205 | 		}
  206 | 		if id == "" {
  207 | 			return refuse
  208 | 		}
  209 | 	}
  210 | 	return nil
  211 | }
````````

## SOURCE internal/seatprofile/action_directory_arguments.go

Original bytes: 884; SHA256 `8ad43092c3136bdc44934976f62b4967fdf029e99cda4dd7bc675dfbea1e514d`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"path/filepath"
    6 | 	"strings"
    7 | )
    8 | 
    9 | // Resolve a single leading Git -C using ordinary cwd-relative semantics. The
   10 | // caller MUST subsequently open and verify the resulting assigned worktree.
   11 | // Directory selection is consumed here; it never bypasses the cwd guard or
   12 | // forwards a Git global option to the underlying executable.
   13 | func GitActionDirectory(cwd string, args []string) (string, []string, error) {
   14 | 	if len(args) == 0 || args[0] != "-C" {
   15 | 		return cwd, args, nil
   16 | 	}
   17 | 	if len(args) < 3 || strings.ContainsAny(args[1], "\x00\r\n") || strings.HasPrefix(args[2], "-") {
   18 | 		return "", nil, errors.New("seatprofile.tool_arguments_refused")
   19 | 	}
   20 | 	target := args[1]
   21 | 	if target == "" {
   22 | 		target = cwd
   23 | 	} else if !filepath.IsAbs(target) {
   24 | 		target = filepath.Join(cwd, target)
   25 | 	}
   26 | 	return filepath.Clean(target), append([]string(nil), args[2:]...), nil
   27 | }
````````

## SOURCE internal/seatprofile/action_test.go

Original bytes: 3965; SHA256 `2bce0949beededc2b343c0ae07820b6d579d9f6b27f039d77be6581a18530f49`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"testing"
    8 | )
    9 | 
   10 | func TestActionArgumentsRefuseIdentityAndTransportEscapes(t *testing.T) {
   11 | 	for _, args := range [][]string{
   12 | 		{"-c", "credential.helper=foreign", "push", "origin"},
   13 | 		{"-C", "/another/checkout", "status"},
   14 | 		{"--config-env=user.name=FOREIGN", "status"},
   15 | 		{"push", "https://github.com/owner/other"},
   16 | 		{"push", "origin", "--receive-pack=foreign"},
   17 | 		{"push", "origin", "--force"},
   18 | 		{"push", "origin", ":main"},
   19 | 		{"commit", "--author=Foreign"},
   20 | 		{"commit", "-C", "foreign-commit"},
   21 | 		{"commit", "-Cforeign-commit"},
   22 | 		{"commit", "-cforeign-commit"},
   23 | 		{"commit", "-aCforeign-commit"},
   24 | 		{"commit", "--reuse-message=foreign-commit"},
   25 | 		{"commit", "-Sforeign-key"},
   26 | 		{"commit", "--amend"},
   27 | 		{"commit", "--no-verify"},
   28 | 		{"config", "--global", "user.name", "Foreign"},
   29 | 		{"worktree", "add", "another"},
   30 | 		{"branch", "-D", "other"},
   31 | 		{"reset", "--hard"},
   32 | 	} {
   33 | 		if ValidateToolArguments("git", args) == nil {
   34 | 			t.Errorf("accepted git escape %q", args)
   35 | 		}
   36 | 	}
   37 | 	for _, args := range [][]string{{"auth", "token"}, {"api", "https://foreign.invalid"}, {"api", "user", "-HAuthorization: foreign"}, {"api", "user", "--hostname=foreign.invalid"}, {"pr", "checkout", "1"}} {
   38 | 		if ValidateToolArguments("gh", args) == nil {
   39 | 			t.Errorf("accepted gh escape %q", args)
   40 | 		}
   41 | 	}
   42 | 	for _, args := range [][]string{{"status", "--short"}, {"push", "origin", "seat/test", "--set-upstream"}, {"fetch", "origin", "seat/test"}, {"commit", "-m", "Flat commit"}, {"var", "GIT_AUTHOR_IDENT"}, {"worktree", "list", "--porcelain"}} {
   43 | 		if err := ValidateToolArguments("git", args); err != nil {
   44 | 			t.Errorf("ordinary operation refused %q: %v", args, err)
   45 | 		}
   46 | 	}
   47 | }
   48 | 
   49 | func TestActionRechecksConfigBranchAndProfileAfterOrdinaryCommit(t *testing.T) {
   50 | 	loaded, _ := fixture(t)
   51 | 	p := loaded.Profile
   52 | 	runner := ExecRunner{}
   53 | 	ctx := context.Background()
   54 | 	work := filepath.Join(p.Home, "work")
   55 | 	if err := os.Mkdir(work, 0700); err != nil {
   56 | 		t.Fatal(err)
   57 | 	}
   58 | 	git := func(args ...string) {
   59 | 		t.Helper()
   60 | 		if runner.Run(ctx, p.Git.Path, args, p.Environment(), work).Code != 0 {
   61 | 			t.Fatalf("fixture git failed %q", args)
   62 | 		}
   63 | 	}
   64 | 	git("init", "-b", "seat/test")
   65 | 	git("commit", "--allow-empty", "-m", "Initial")
   66 | 	git("remote", "add", "origin", "https://github.com/fixture/original.git")
   67 | 	expected, err := p.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/test"}, true)
   68 | 	if err != nil {
   69 | 		t.Fatal(err)
   70 | 	}
   71 | 	git("commit", "--allow-empty", "-m", "Ordinary work")
   72 | 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err != nil {
   73 | 		t.Fatal("normal commit broke assignment", err)
   74 | 	}
   75 | 	git("config", "core.sshCommand", "foreign")
   76 | 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
   77 | 		t.Fatal("late authentication override accepted", err)
   78 | 	}
   79 | 	git("config", "--unset", "core.sshCommand")
   80 | 	git("checkout", "-b", "seat/wrong")
   81 | 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
   82 | 		t.Fatal("late branch switch accepted")
   83 | 	}
   84 | 	git("checkout", "seat/test")
   85 | 	git("remote", "set-url", "origin", "https://github.com/fixture/changed.git")
   86 | 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"push", "origin", "seat/test"}); err == nil {
   87 | 		t.Fatal("remote routing drift accepted")
   88 | 	}
   89 | 	git("remote", "remove", "origin")
   90 | 	git("config", "commit.gpgSign", "true")
   91 | 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"commit", "-m", "Signed"}); err == nil {
   92 | 		t.Fatal("unapproved signing policy accepted")
   93 | 	}
   94 | 	git("config", "--unset", "commit.gpgSign")
   95 | 	if err := os.WriteFile(p.GHFiles[0].Path, []byte("changed store"), 0600); err != nil {
   96 | 		t.Fatal(err)
   97 | 	}
   98 | 	if err := loaded.VerifyAction(ctx, runner, expected, "git", []string{"status"}); err == nil {
   99 | 		t.Fatal("late profile-store drift accepted")
  100 | 	}
  101 | }
````````

## SOURCE internal/seatprofile/action_workspace.go

Original bytes: 2891; SHA256 `926c6d32b1f98ed7810cb2a174ad2bec818fc342b80524d8850330d5b12570e8`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"net/url"
    7 | 	"os"
    8 | 	"path/filepath"
    9 | 	"strings"
   10 | )
   11 | 
   12 | func (p Profile) gitConfigScopes(ctx context.Context, runner Runner, cwd string) ([]string, error) {
   13 | 	r := runner.Run(ctx, p.Git.Path, []string{"config", "--local", "--no-includes", "--bool", "--get", "extensions.worktreeConfig"}, p.Environment(), cwd)
   14 | 	if r.Code == 1 {
   15 | 		return []string{"--local"}, nil
   16 | 	}
   17 | 	if r.Code != 0 {
   18 | 		return nil, errors.New("seatprofile.workspace_query_failed")
   19 | 	}
   20 | 	switch strings.TrimSpace(string(r.Stdout)) {
   21 | 	case "true":
   22 | 		return []string{"--local", "--worktree"}, nil
   23 | 	case "false":
   24 | 		return []string{"--local"}, nil
   25 | 	default:
   26 | 		return nil, errors.New("seatprofile.workspace_query_failed")
   27 | 	}
   28 | }
   29 | 
   30 | // Resolve Git from the actual caller directory, then pin that directory without
   31 | // changing relative path semantics. A nested repo/submodule is another assignment.
   32 | func (p Profile) OpenActionDirectory(ctx context.Context, runner Runner, expected WorkspaceSnapshot, cwd string) (*os.File, error) {
   33 | 	refuse := errors.New("seatprofile.action_directory_unassigned")
   34 | 	relative, err := filepath.Rel(expected.Worktree.Path, cwd)
   35 | 	if err != nil || relative == ".." || strings.HasPrefix(relative, ".."+string(filepath.Separator)) {
   36 | 		return nil, refuse
   37 | 	}
   38 | 	root, err := expected.OpenDirectory()
   39 | 	if err != nil {
   40 | 		return nil, err
   41 | 	}
   42 | 	root.Close()
   43 | 	identity, err := directoryIdentity(cwd)
   44 | 	if err != nil {
   45 | 		return nil, err
   46 | 	}
   47 | 	for _, q := range []struct {
   48 | 		arg  string
   49 | 		want DirectoryIdentity
   50 | 	}{
   51 | 		{"--show-toplevel", expected.Worktree}, {"--git-common-dir", expected.Repository}, {"--absolute-git-dir", expected.Registration},
   52 | 	} {
   53 | 		result := runner.Run(ctx, p.Git.Path, []string{"rev-parse", q.arg}, p.Environment(), cwd)
   54 | 		if result.Code != 0 {
   55 | 			return nil, refuse
   56 | 		}
   57 | 		path := strings.TrimSuffix(string(result.Stdout), "\n")
   58 | 		if !filepath.IsAbs(path) {
   59 | 			path = filepath.Join(cwd, path)
   60 | 		}
   61 | 		got, err := directoryIdentity(path)
   62 | 		if err != nil || got != q.want {
   63 | 			return nil, refuse
   64 | 		}
   65 | 	}
   66 | 	// OpenDirectory also verifies the expected repository and registration identities.
   67 | 	view := expected
   68 | 	view.Worktree = identity
   69 | 	return view.OpenDirectory()
   70 | }
   71 | 
   72 | func remoteRepository(remote string) string {
   73 | 	if strings.HasPrefix(remote, "git@") {
   74 | 		_, remote, _ = strings.Cut(remote, ":")
   75 | 	} else {
   76 | 		u, err := url.Parse(remote)
   77 | 		if err != nil {
   78 | 			return ""
   79 | 		}
   80 | 		remote = strings.TrimPrefix(u.Path, "/")
   81 | 	}
   82 | 	return strings.TrimSuffix(remote, ".git")
   83 | }
   84 | 
   85 | func (p Profile) ActionRepository(ctx context.Context, runner Runner, cwd string) (string, error) {
   86 | 	r := runner.Run(ctx, p.Git.Path, []string{"remote", "get-url", "--all", "origin"}, p.Environment(), cwd)
   87 | 	remote := strings.TrimSuffix(string(r.Stdout), "\n")
   88 | 	if r.Code != 0 || !p.allowedRemote(remote) {
   89 | 		return "", errors.New("seatprofile.action_remote_refused")
   90 | 	}
   91 | 	return remoteRepository(remote), nil
   92 | }
````````

## SOURCE internal/seatprofile/advance_test.go

Original bytes: 4407; SHA256 `388ae8cb370d1c51555af3a3496fb14d258d786f312602767a7712dd4eeff2ec`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"os/exec"
    7 | 	"path/filepath"
    8 | 	"strings"
    9 | 	"testing"
   10 | )
   11 | 
   12 | func TestAdvanceIntegratesPublishedBranchWithoutProtectedMergeAuthority(t *testing.T) {
   13 | 	for _, finish := range []string{"clean", "abort", "resolve"} {
   14 | 		t.Run(finish, func(t *testing.T) {
   15 | 			l, w, git := workflowRepo(t)
   16 | 			ctx := context.Background()
   17 | 			bare := filepath.Join(t.TempDir(), "remote.git")
   18 | 			if b, err := exec.Command(l.Profile.Git.Path, "init", "--bare", bare).CombinedOutput(); err != nil {
   19 | 				t.Fatal(string(b), err)
   20 | 			}
   21 | 			push := func() {
   22 | 				args, err := BoundPushArguments(w.Branch, []string{"push", "origin", w.Branch})
   23 | 				if err != nil {
   24 | 					t.Fatal(err)
   25 | 				}
   26 | 				// Replace only the audited destination with this test's local bare server.
   27 | 				args[3] = bare
   28 | 				git(args...)
   29 | 			}
   30 | 			push()
   31 | 			git("checkout", "-b", "main")
   32 | 			path := "upstream.md"
   33 | 			if finish != "clean" {
   34 | 				path = "body.md"
   35 | 			}
   36 | 			if err := os.WriteFile(filepath.Join(w.Worktree.Path, path), []byte("upstream\n"), 0600); err != nil {
   37 | 				t.Fatal(err)
   38 | 			}
   39 | 			git("add", "--", path)
   40 | 			git("commit", "-m", "Upstream", "--", path)
   41 | 			upstream := git("rev-parse", "HEAD")
   42 | 			git("push", bare, "refs/heads/main:refs/heads/main")
   43 | 			git("checkout", w.Branch)
   44 | 			path = "seat.md"
   45 | 			if finish != "clean" {
   46 | 				path = "body.md"
   47 | 			}
   48 | 			if err := os.WriteFile(filepath.Join(w.Worktree.Path, path), []byte("seat work\n"), 0600); err != nil {
   49 | 				t.Fatal(err)
   50 | 			}
   51 | 			git("add", "--", path)
   52 | 			git("commit", "-m", "Seat work", "--", path)
   53 | 			before := git("rev-parse", "HEAD")
   54 | 			push()
   55 | 			grants := []string{"propose", "advance"}
   56 | 			verify := func(tool string, args ...string) error {
   57 | 				return l.VerifyActionWithGrants(ctx, ExecRunner{}, w, tool, args, grants)
   58 | 			}
   59 | 			merge := []string{"merge", "--no-ff", "--no-edit", upstream}
   60 | 			if err := verify("git", merge...); err != nil {
   61 | 				t.Fatal(err)
   62 | 			}
   63 | 			if l.VerifyActionWithGrants(ctx, ExecRunner{}, w, "git", merge, []string{"propose"}) == nil {
   64 | 				t.Fatal("propose silently granted integration")
   65 | 			}
   66 | 			for _, args := range [][]string{{"rebase", upstream}, {"cherry-pick", "--no-edit", upstream}, {"merge", "--squash", upstream}, {"merge", "--no-ff", "--no-edit", "main"}, {"push", "origin", "main"}, {"push", "origin", w.Branch, "--force-with-lease"}} {
   67 | 				if verify("git", args...) == nil {
   68 | 					t.Fatal("advance widened git authority", args)
   69 | 				}
   70 | 			}
   71 | 			for _, args := range [][]string{{"pr", "merge", "4", "--merge", "--match-head-commit", upstream}, {"pr", "review", "4", "--approve", "--commit", upstream, "--body-file", filepath.Join(w.Worktree.Path, "body.md")}} {
   72 | 				if verify("gh", args...) == nil {
   73 | 					t.Fatal("advance granted protected action", args)
   74 | 				}
   75 | 			}
   76 | 			result := (ExecRunner{}).Run(ctx, l.Profile.Git.Path, merge, l.Profile.Environment(), w.Worktree.Path)
   77 | 			if finish == "clean" && result.Code != 0 {
   78 | 				t.Fatal(string(result.Stderr))
   79 | 			}
   80 | 			if finish != "clean" {
   81 | 				if result.Code == 0 {
   82 | 					t.Fatal("fixture must conflict")
   83 | 				}
   84 | 				if err := verify("git", "status", "--short"); err != nil {
   85 | 					t.Fatal(err)
   86 | 				}
   87 | 				if finish == "abort" {
   88 | 					if err := verify("git", "merge", "--abort"); err != nil {
   89 | 						t.Fatal(err)
   90 | 					}
   91 | 					git("merge", "--abort")
   92 | 					if git("rev-parse", "HEAD") != before {
   93 | 						t.Fatal("abort lost prior commit")
   94 | 					}
   95 | 					return
   96 | 				}
   97 | 				if err := os.WriteFile(filepath.Join(w.Worktree.Path, "body.md"), []byte("resolved\n"), 0600); err != nil {
   98 | 					t.Fatal(err)
   99 | 				}
  100 | 				if err := verify("git", "add", "--", "body.md"); err != nil {
  101 | 					t.Fatal(err)
  102 | 				}
  103 | 				git("add", "--", "body.md")
  104 | 				if err := verify("git", "commit", "--no-edit"); err != nil {
  105 | 					t.Fatal(err)
  106 | 				}
  107 | 				git("commit", "--no-edit")
  108 | 			}
  109 | 			if git("rev-parse", "HEAD^1") != before || git("rev-parse", "HEAD^2") != upstream {
  110 | 				t.Fatal("merge parent order lost")
  111 | 			}
  112 | 			if git("merge-base", "HEAD", upstream) != upstream {
  113 | 				t.Fatal("new integration base missing")
  114 | 			}
  115 | 			if err := verify("git", "push", "origin", w.Branch); err != nil {
  116 | 				t.Fatal(err)
  117 | 			}
  118 | 			push()
  119 | 			got, err := exec.Command(l.Profile.Git.Path, "--git-dir", bare, "rev-parse", "refs/heads/main").Output()
  120 | 			if err != nil || strings.TrimSpace(string(got)) != upstream {
  121 | 				t.Fatal("protected target changed", err)
  122 | 			}
  123 | 			if git("branch", "--show-current") != w.Branch {
  124 | 				t.Fatal("assignment changed")
  125 | 			}
  126 | 		})
  127 | 	}
  128 | }
````````

## SOURCE internal/seatprofile/body_workspaces_test.go

Original bytes: 2108; SHA256 `2aa1b0968296609e778947df97ece8a641e72e82a1eb629929b097a485434c93`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"testing"
    8 | )
    9 | 
   10 | func TestWorkflowBodyMayComeOnlyFromAnotherPinnedAssignedRepository(t *testing.T) {
   11 | 	loaded, _ := fixture(t)
   12 | 	ctx := context.Background()
   13 | 	runner := ExecRunner{}
   14 | 	makeRepo := func(name string) (WorkspaceSnapshot, string) {
   15 | 		t.Helper()
   16 | 		path := filepath.Join(loaded.Profile.Home, name)
   17 | 		if err := os.Mkdir(path, 0700); err != nil {
   18 | 			t.Fatal(err)
   19 | 		}
   20 | 		if err := os.WriteFile(filepath.Join(path, "review.md"), []byte("Committed independent review\n"), 0600); err != nil {
   21 | 			t.Fatal(err)
   22 | 		}
   23 | 		for _, args := range [][]string{{"init", "-b", "seat/review"}, {"remote", "add", "origin", "https://github.com/fixture/" + name + ".git"}, {"add", "review.md"}, {"commit", "-m", "Review", "--", "review.md"}} {
   24 | 			if result := runner.Run(ctx, loaded.Profile.Git.Path, args, loaded.Profile.Environment(), path); result.Code != 0 {
   25 | 				t.Fatal(string(result.Stderr))
   26 | 			}
   27 | 		}
   28 | 		snapshot, err := loaded.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: path, Branch: "seat/review"}, true)
   29 | 		if err != nil {
   30 | 			t.Fatal(err)
   31 | 		}
   32 | 		return snapshot, filepath.Join(path, "review.md")
   33 | 	}
   34 | 	runtime, _ := makeRepo("runtime")
   35 | 	org, body := makeRepo("org")
   36 | 	_, foreign := makeRepo("foreign")
   37 | 	if _, err := loaded.ReadCommittedBody(ctx, runner, runtime, body); err == nil {
   38 | 		t.Fatal("unassigned body accepted")
   39 | 	}
   40 | 	loaded.BodyWorkspaces = []WorkspaceSnapshot{runtime, org}
   41 | 	args, data, found, err := loaded.PrepareWorkflowSubmission(ctx, runner, runtime, "fixture/runtime", []string{"issue", "create", "--title", "Review", "--body-file", body})
   42 | 	if err != nil || !found || string(data) != "Committed independent review\n" || args[len(args)-1] != "-" {
   43 | 		t.Fatal(args, string(data), err)
   44 | 	}
   45 | 	if _, err := loaded.ReadCommittedBody(ctx, runner, runtime, foreign); err == nil {
   46 | 		t.Fatal("foreign committed body accepted")
   47 | 	}
   48 | 	if err := os.WriteFile(body, []byte("not committed"), 0600); err != nil {
   49 | 		t.Fatal(err)
   50 | 	}
   51 | 	if _, err := loaded.ReadCommittedBody(ctx, runner, runtime, body); err == nil {
   52 | 		t.Fatal("dirty assigned body accepted")
   53 | 	}
   54 | }
````````

## SOURCE internal/seatprofile/directory_arguments_test.go

Original bytes: 1318; SHA256 `47a24952b67f65a5def78971f1e1fc055cdb0e54d78ca44b7d0a3b1629b7b1df`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"reflect"
    5 | 	"testing"
    6 | )
    7 | 
    8 | func TestGitDirectorySelectionDoesNotForwardGlobalOptions(t *testing.T) {
    9 | 	cwd, args, err := GitActionDirectory("/owned/first", []string{"-C", "../second", "status", "--short"})
   10 | 	if err != nil || cwd != "/owned/second" || !reflect.DeepEqual(args, []string{"status", "--short"}) {
   11 | 		t.Fatal(cwd, args, err)
   12 | 	}
   13 | 	for _, input := range [][]string{{"-C"}, {"-C", "/other"}, {"-C", "/other", "-c", "core.sshCommand=evil", "status"}, {"-C", "/other", "-C", "/third", "status"}} {
   14 | 		if _, _, err := GitActionDirectory("/owned", input); err == nil {
   15 | 			t.Fatal("global option forwarded", input)
   16 | 		}
   17 | 	}
   18 | 	if ValidateToolArguments("git", []string{"-C", "/other", "status"}) == nil {
   19 | 		t.Fatal("unresolved directory option accepted")
   20 | 	}
   21 | }
   22 | func TestOrdinaryLogCountFormsRemainBounded(t *testing.T) {
   23 | 	for _, args := range [][]string{{"log", "--oneline", "-3"}, {"log", "-n", "3"}, {"log", "-0"}, {"log", "--format", "-3"}} {
   24 | 		if err := ValidateToolArguments("git", args); err != nil {
   25 | 			t.Fatal(args, err)
   26 | 		}
   27 | 	}
   28 | 	for _, args := range [][]string{{"log", "-3x"}, {"log", "-9999999"}, {"log", "--out", "/tmp/file"}, {"log", "--output=/tmp/file"}, {"-c", "core.pager=evil", "log"}} {
   29 | 		if ValidateToolArguments("git", args) == nil {
   30 | 			t.Fatal("unsafe log form", args)
   31 | 		}
   32 | 	}
   33 | }
````````

## SOURCE internal/seatprofile/environment_account_test.go

Original bytes: 843; SHA256 `dbe0368b1167734b29912febdd43a18d6c0417871b8b550af5c09a7420d22182`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"os"
    5 | 	"os/user"
    6 | 	"strconv"
    7 | 	"strings"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestProviderKeychainGetsKernelAccountNamesNotAmbientOrGitHubIdentity(t *testing.T) {
   12 | 	loaded, _ := fixture(t)
   13 | 	t.Setenv("USER", "foreign-user")
   14 | 	t.Setenv("LOGNAME", "foreign-login")
   15 | 	account, err := user.LookupId(strconv.Itoa(os.Geteuid()))
   16 | 	if err != nil {
   17 | 		t.Fatal(err)
   18 | 	}
   19 | 	env := "\n" + strings.Join(loaded.Profile.Environment(), "\n") + "\n"
   20 | 	for _, key := range []string{"USER", "LOGNAME"} {
   21 | 		if !strings.Contains(env, "\n"+key+"="+account.Username+"\n") {
   22 | 			t.Fatal("OS account missing", key)
   23 | 		}
   24 | 	}
   25 | 	if strings.Contains(env, "foreign-user") || strings.Contains(env, "foreign-login") {
   26 | 		t.Fatal("ambient account trusted")
   27 | 	}
   28 | 	if !strings.Contains(env, "GH_CONFIG_DIR="+loaded.Profile.GHDirectory) {
   29 | 		t.Fatal("seat GitHub binding changed")
   30 | 	}
   31 | }
````````

## SOURCE internal/seatprofile/fetch_arguments.go

Original bytes: 1077; SHA256 `79327e0e69c30ba1e3ba2bd60a9141ffa3e53b24a67a20bee2127cd8eaaae2b4`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"strings"
    6 | )
    7 | 
    8 | // BoundFetchArguments keeps even Git's default on-demand fetch recursion from
    9 | // contacting a submodule remote that was not covered by the origin audit.
   10 | func BoundFetchArguments(args []string) ([]string, error) {
   11 | 	if err := ValidateToolArguments("git", args); err != nil {
   12 | 		return nil, err
   13 | 	}
   14 | 	if args[0] != "fetch" {
   15 | 		return nil, errors.New("seatprofile.tool_arguments_refused")
   16 | 	}
   17 | 	if len(args) == 3 && strings.HasPrefix(args[2], "refs/pull/") {
   18 | 		parts := strings.Split(args[2], "/")
   19 | 		if len(parts) != 4 || !workflowItem.MatchString(parts[2]) || parts[3] != "head" {
   20 | 			return nil, errors.New("seatprofile.tool_arguments_refused")
   21 | 		}
   22 | 		// A force refresh updates only the generated non-branch PR cache. Ambient
   23 | 		// refmaps/tags must not widen this explicit single-target fetch.
   24 | 		return []string{"fetch", "--no-recurse-submodules", "--no-tags", "--refmap=", "origin", "+" + args[2] + ":refs/zeo/pulls/" + parts[2] + "/head"}, nil
   25 | 	}
   26 | 	return append([]string{"fetch", "--no-recurse-submodules"}, args[1:]...), nil
   27 | }
````````

## SOURCE internal/seatprofile/profile.go

Original bytes: 14739; SHA256 `3f81fb7e4af0df439cf3a15f889ce681edace5f7376d0565cd6a409b557ad50c`.

````````text
    1 | // Package seatprofile verifies host-owned credential references and constructs
    2 | // process-local Git identity. Authentication evidence grants no actor authority.
    3 | package seatprofile
    4 | 
    5 | import (
    6 | 	"bytes"
    7 | 	"context"
    8 | 	"crypto/sha256"
    9 | 	"encoding/hex"
   10 | 	"encoding/json"
   11 | 	"errors"
   12 | 	"io"
   13 | 	"os"
   14 | 	"os/exec"
   15 | 	"os/user"
   16 | 	"path/filepath"
   17 | 	"regexp"
   18 | 	"sort"
   19 | 	"strconv"
   20 | 	"strings"
   21 | 	"syscall"
   22 | 	"time"
   23 | )
   24 | 
   25 | const Schema = "zeo.seat-profile/v1"
   26 | 
   27 | // ValidatePrivateDirectory is shared by host activation stores. It never creates
   28 | // or chmods an existing directory to make a failed ownership check pass.
   29 | func ValidatePrivateDirectory(path string) error {
   30 | 	return validatePath(path, true, true, false)
   31 | }
   32 | 
   33 | var digestPattern = regexp.MustCompile(`^[0-9a-f]{64}$`)
   34 | var namePattern = regexp.MustCompile(`^[a-zA-Z0-9][a-zA-Z0-9_-]{0,63}$`)
   35 | 
   36 | // FileReference contains host-local paths only. Never serialize a Profile into
   37 | // corpus documents, prompts, verification receipts or diagnostic errors.
   38 | type FileReference struct {
   39 | 	Path   string `json:"path"`
   40 | 	SHA256 string `json:"sha256"`
   41 | }
   42 | 
   43 | type Profile struct {
   44 | 	Schema        string          `json:"schema"`
   45 | 	ID            string          `json:"id"`
   46 | 	Seat          string          `json:"seat"`
   47 | 	Enabled       bool            `json:"enabled"`
   48 | 	Account       string          `json:"account"`
   49 | 	AccountID     int64           `json:"account_id"`
   50 | 	Home          string          `json:"home"`
   51 | 	GHDirectory   string          `json:"gh_directory"`
   52 | 	GHFiles       []FileReference `json:"gh_files"`
   53 | 	GH            FileReference   `json:"gh"`
   54 | 	Git           FileReference   `json:"git"`
   55 | 	SSH           FileReference   `json:"ssh"`
   56 | 	SSHKey        FileReference   `json:"ssh_key"`
   57 | 	KnownHosts    FileReference   `json:"known_hosts"`
   58 | 	SSHRemoteHost string          `json:"ssh_remote_host"`
   59 | 	AuthorName    string          `json:"author_name"`
   60 | 	AuthorEmail   string          `json:"author_email"`
   61 | 	MaximumAge    int64           `json:"maximum_age_seconds"`
   62 | }
   63 | 
   64 | type Loaded struct {
   65 | 	BodyWorkspaces []WorkspaceSnapshot `json:"-"`
   66 | 	Profile        Profile
   67 | 	Digest         string
   68 | }
   69 | 
   70 | // Load returns only bounded error codes, never paths, file contents or subprocess
   71 | // output. Digests pin executable and provider-owned configuration bytes at use.
   72 | func Load(path string) (Loaded, error) {
   73 | 	data, err := privateRead(path, true, false)
   74 | 	if err != nil {
   75 | 		return Loaded{}, errors.New("seatprofile.manifest_unsafe")
   76 | 	}
   77 | 	var p Profile
   78 | 	decoder := json.NewDecoder(bytes.NewReader(data))
   79 | 	decoder.DisallowUnknownFields()
   80 | 	if err := decoder.Decode(&p); err != nil {
   81 | 		return Loaded{}, errors.New("seatprofile.manifest_invalid")
   82 | 	}
   83 | 	if err := decoder.Decode(new(any)); err != io.EOF {
   84 | 		return Loaded{}, errors.New("seatprofile.manifest_invalid")
   85 | 	}
   86 | 	if err := p.Validate(); err != nil {
   87 | 		return Loaded{}, err
   88 | 	}
   89 | 	return Loaded{Profile: p, Digest: digest(data)}, nil
   90 | }
   91 | 
   92 | func (p Profile) Validate() error {
   93 | 	if p.Schema != Schema || !namePattern.MatchString(p.ID) || !namePattern.MatchString(p.Seat) {
   94 | 		return errors.New("seatprofile.identity_invalid")
   95 | 	}
   96 | 	if !p.Enabled {
   97 | 		return errors.New("seatprofile.disabled")
   98 | 	}
   99 | 	if !namePattern.MatchString(p.Account) || p.AccountID < 1 || p.MaximumAge < 1 || p.MaximumAge > 300 || !singleLine(p.AuthorName) || !singleLine(p.AuthorEmail) || !strings.Contains(p.AuthorEmail, "@") || !namePattern.MatchString(p.SSHRemoteHost) {
  100 | 		return errors.New("seatprofile.policy_invalid")
  101 | 	}
  102 | 	// The canonical GitHub hostname contains dots; SSHRemoteHost is an optional
  103 | 	// host alias used in existing Git remotes, not a network destination.
  104 | 	if err := validatePath(p.Home, true, false, false); err != nil {
  105 | 		return errors.New("seatprofile.home_unsafe")
  106 | 	}
  107 | 	if err := validatePath(p.GHDirectory, true, true, false); err != nil {
  108 | 		return errors.New("seatprofile.provider_store_unsafe")
  109 | 	}
  110 | 	if len(p.GHFiles) != 2 {
  111 | 		return errors.New("seatprofile.provider_store_unpinned")
  112 | 	}
  113 | 	wanted := map[string]bool{"hosts.yml": true, "config.yml": true}
  114 | 	for _, ref := range p.GHFiles {
  115 | 		if filepath.Dir(ref.Path) != p.GHDirectory || !wanted[filepath.Base(ref.Path)] {
  116 | 			return errors.New("seatprofile.provider_store_unpinned")
  117 | 		}
  118 | 		delete(wanted, filepath.Base(ref.Path))
  119 | 		if err := checkReference(ref, true, false); err != nil {
  120 | 			return errors.New("seatprofile.provider_store_changed")
  121 | 		}
  122 | 	}
  123 | 	for _, ref := range []FileReference{p.GH, p.Git, p.SSH} {
  124 | 		if err := checkReference(ref, false, true); err != nil {
  125 | 			return errors.New("seatprofile.executable_changed")
  126 | 		}
  127 | 	}
  128 | 	if err := checkReference(p.SSHKey, true, false); err != nil {
  129 | 		return errors.New("seatprofile.ssh_key_changed")
  130 | 	}
  131 | 	if err := checkReference(p.KnownHosts, false, false); err != nil {
  132 | 		return errors.New("seatprofile.known_hosts_changed")
  133 | 	}
  134 | 	for _, path := range []string{p.SSHKey.Path, p.KnownHosts.Path} {
  135 | 		// OpenSSH expands tokens and parses option values after argv handling.
  136 | 		// Refuse paths whose interpretation could differ from the pinned file.
  137 | 		if strings.ContainsAny(path, "%$\"'\\ \t\r\n") {
  138 | 			return errors.New("seatprofile.ssh_path_syntax_unsupported")
  139 | 		}
  140 | 	}
  141 | 	return nil
  142 | }
  143 | 
  144 | func (p Profile) Environment() []string {
  145 | 	// Deliberately do not copy os.Environ: tokens, askpass, SSH agents, dynamic
  146 | 	// loaders, shell startup files and GIT_CONFIG_* cannot cross this boundary.
  147 | 	values := map[string]string{
  148 | 		"HOME": p.Home, "PATH": "/usr/bin:/bin", "LANG": "en_US.UTF-8",
  149 | 		"GH_CONFIG_DIR": p.GHDirectory, "GH_HOST": "github.com", "GH_PROMPT_DISABLED": "1",
  150 | 		"GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_SYSTEM": "/dev/null", "GIT_CONFIG_GLOBAL": "/dev/null",
  151 | 		"GIT_TERMINAL_PROMPT": "0", "GIT_SSH_VARIANT": "ssh", "GIT_ALLOW_PROTOCOL": "file:https:ssh",
  152 | 		"GIT_AUTHOR_NAME": p.AuthorName, "GIT_COMMITTER_NAME": p.AuthorName,
  153 | 		"GIT_AUTHOR_EMAIL": p.AuthorEmail, "GIT_COMMITTER_EMAIL": p.AuthorEmail,
  154 | 	}
  155 | 	// Claude's macOS Keychain lookup needs the OS account name. Derive it
  156 | 	// from the effective UID, never ambient USER/LOGNAME or the GitHub seat login.
  157 | 	if account, err := user.LookupId(strconv.Itoa(os.Geteuid())); err == nil && account.Username != "" {
  158 | 		values["USER"] = account.Username
  159 | 		values["LOGNAME"] = account.Username
  160 | 	}
  161 | 	values["GIT_SSH_COMMAND"] = shellJoin(append([]string{p.SSH.Path}, p.sshOptions()...))
  162 | 	pairs := [][2]string{
  163 | 		{"user.name", p.AuthorName}, {"user.email", p.AuthorEmail},
  164 | 		{"credential.helper", ""}, {"credential.https://github.com.helper", "!" + shellJoin([]string{p.GH.Path, "auth", "git-credential"})},
  165 | 		{"credential.interactive", "false"}, {"http.extraHeader", ""},
  166 | 		{"http.followRedirects", "false"}, {"http.sslVerify", "true"},
  167 | 		{"core.fsmonitor", "false"},
  168 | 	}
  169 | 	values["GIT_CONFIG_COUNT"] = strconv.Itoa(len(pairs))
  170 | 	for n, pair := range pairs {
  171 | 		values["GIT_CONFIG_KEY_"+strconv.Itoa(n)] = pair[0]
  172 | 		values["GIT_CONFIG_VALUE_"+strconv.Itoa(n)] = pair[1]
  173 | 	}
  174 | 	keys := make([]string, 0, len(values))
  175 | 	for key := range values {
  176 | 		keys = append(keys, key)
  177 | 	}
  178 | 	sort.Strings(keys)
  179 | 	env := make([]string, 0, len(keys))
  180 | 	for _, key := range keys {
  181 | 		env = append(env, key+"="+values[key])
  182 | 	}
  183 | 	return env
  184 | }
  185 | 
  186 | func (p Profile) sshOptions() []string {
  187 | 	return []string{"-F", "/dev/null", "-i", p.SSHKey.Path,
  188 | 		"-o", "HostName=github.com", "-o", "User=git", "-o", "IdentitiesOnly=yes",
  189 | 		"-o", "IdentityAgent=none", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10",
  190 | 		"-o", "IgnoreUnknown=UseKeychain", "-o", "UseKeychain=yes",
  191 | 		"-o", "StrictHostKeyChecking=yes", "-o", "UserKnownHostsFile=" + p.KnownHosts.Path,
  192 | 		"-o", "GlobalKnownHostsFile=/dev/null"}
  193 | }
  194 | 
  195 | type Result struct {
  196 | 	Stdout []byte
  197 | 	Stderr []byte
  198 | 	Code   int
  199 | }
  200 | 
  201 | type Runner interface {
  202 | 	Run(context.Context, string, []string, []string, string) Result
  203 | }
  204 | 
  205 | type ExecRunner struct{}
  206 | 
  207 | func (ExecRunner) Run(ctx context.Context, path string, args, env []string, cwd string) Result {
  208 | 	command := exec.CommandContext(ctx, path, args...)
  209 | 	command.Env, command.Dir = env, cwd
  210 | 	var stdout, stderr bytes.Buffer
  211 | 	command.Stdout, command.Stderr = &stdout, &stderr
  212 | 	err := command.Run()
  213 | 	code := 0
  214 | 	if err != nil {
  215 | 		code = -1
  216 | 		var exit *exec.ExitError
  217 | 		if errors.As(err, &exit) {
  218 | 			code = exit.ExitCode()
  219 | 		}
  220 | 	}
  221 | 	return Result{Stdout: stdout.Bytes(), Stderr: stderr.Bytes(), Code: code}
  222 | }
  223 | 
  224 | type Verification struct {
  225 | 	Schema        string    `json:"schema"`
  226 | 	ProfileID     string    `json:"profile_id"`
  227 | 	ProfileDigest string    `json:"profile_digest"`
  228 | 	Seat          string    `json:"seat"`
  229 | 	Account       string    `json:"account"`
  230 | 	AccountID     int64     `json:"account_id"`
  231 | 	ObservedAt    time.Time `json:"observed_at"`
  232 | 	ExpiresAt     time.Time `json:"expires_at"`
  233 | 	API           string    `json:"api"`
  234 | 	SSH           string    `json:"ssh"`
  235 | 	HTTPS         string    `json:"https"`
  236 | 	Authorship    string    `json:"authorship"`
  237 | 	Authority     string    `json:"authority"`
  238 | }
  239 | 
  240 | func (l Loaded) Verify(ctx context.Context, runner Runner, now time.Time) (Verification, error) {
  241 | 	p := l.Profile
  242 | 	if err := p.Validate(); err != nil {
  243 | 		return Verification{}, err
  244 | 	}
  245 | 	if runner == nil || now.IsZero() || !digestPattern.MatchString(l.Digest) {
  246 | 		return Verification{}, errors.New("seatprofile.verifier_invalid")
  247 | 	}
  248 | 	env := p.Environment()
  249 | 	api := runner.Run(ctx, p.GH.Path, []string{"api", "--hostname", "github.com", "user"}, env, p.Home)
  250 | 	if api.Code != 0 {
  251 | 		return Verification{}, errors.New("seatprofile.api_unavailable")
  252 | 	}
  253 | 	var user struct {
  254 | 		Login string `json:"login"`
  255 | 		ID    int64  `json:"id"`
  256 | 	}
  257 | 	if json.Unmarshal(api.Stdout, &user) != nil || user.Login != p.Account || user.ID != p.AccountID {
  258 | 		return Verification{}, errors.New("seatprofile.api_identity_mismatch")
  259 | 	}
  260 | 	ssh := runner.Run(ctx, p.SSH.Path, append(p.sshOptions(), "-T", "git@github.com"), env, p.Home)
  261 | 	greeting := string(ssh.Stdout) + string(ssh.Stderr)
  262 | 	if ssh.Code != 1 || !strings.Contains(greeting, "Hi "+p.Account+"! You've successfully authenticated, but GitHub does not provide shell access.") {
  263 | 		return Verification{}, errors.New("seatprofile.ssh_identity_unverified")
  264 | 	}
  265 | 	// Detect configuration/executable changes during the observations too.
  266 | 	if err := p.Validate(); err != nil {
  267 | 		return Verification{}, err
  268 | 	}
  269 | 	return Verification{
  270 | 		Schema: "zeo.seat-profile-verification/v1", ProfileID: p.ID, ProfileDigest: l.Digest,
  271 | 		Seat: p.Seat, Account: user.Login, AccountID: user.ID, ObservedAt: now.UTC(),
  272 | 		ExpiresAt: now.UTC().Add(time.Duration(p.MaximumAge) * time.Second),
  273 | 		API:       "AUTHENTICATED", SSH: "AUTHENTICATED", HTTPS: "UNVERIFIED",
  274 | 		Authorship: "CONFIGURED_UNVERIFIED", Authority: "NONE",
  275 | 	}, nil
  276 | }
  277 | 
  278 | func checkReference(ref FileReference, private, executable bool) error {
  279 | 	if !digestPattern.MatchString(ref.SHA256) {
  280 | 		return errors.New("seatprofile.digest_invalid")
  281 | 	}
  282 | 	if err := validatePath(ref.Path, false, private, executable); err != nil {
  283 | 		return errors.New("seatprofile.reference_unsafe")
  284 | 	}
  285 | 	before, err := os.Lstat(ref.Path)
  286 | 	if err != nil {
  287 | 		return errors.New("seatprofile.reference_unavailable")
  288 | 	}
  289 | 	file, err := os.Open(ref.Path)
  290 | 	if err != nil {
  291 | 		return errors.New("seatprofile.reference_unavailable")
  292 | 	}
  293 | 	defer file.Close()
  294 | 	opened, err := file.Stat()
  295 | 	if err != nil || !os.SameFile(before, opened) {
  296 | 		return errors.New("seatprofile.reference_changed")
  297 | 	}
  298 | 	hasher := sha256.New()
  299 | 	n, err := io.Copy(hasher, io.LimitReader(file, 1024*1024*1024+1))
  300 | 	if err != nil || n > 1024*1024*1024 || hex.EncodeToString(hasher.Sum(nil)) != ref.SHA256 {
  301 | 		return errors.New("seatprofile.reference_changed")
  302 | 	}
  303 | 	after, err := os.Lstat(ref.Path)
  304 | 	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) || before.Mode() != after.Mode() {
  305 | 		return errors.New("seatprofile.reference_changed")
  306 | 	}
  307 | 	return nil
  308 | }
  309 | 
  310 | func ValidateExecutable(ref FileReference) error { return checkReference(ref, false, true) }
  311 | 
  312 | // ReadPrivateDocument is for host manifests only. Callers must decode a bounded,
  313 | // strict schema and must never log these bytes or a decoder's raw error context.
  314 | func ReadPrivateDocument(path string) ([]byte, error) {
  315 | 	data, err := privateRead(path, true, false)
  316 | 	if err != nil || len(data) > 1024*1024 {
  317 | 		return nil, errors.New("seatprofile.document_unavailable")
  318 | 	}
  319 | 	return data, nil
  320 | }
  321 | 
  322 | func privateRead(path string, private, executable bool) ([]byte, error) {
  323 | 	if err := validatePath(path, false, private, executable); err != nil {
  324 | 		return nil, err
  325 | 	}
  326 | 	before, err := os.Lstat(path)
  327 | 	if err != nil {
  328 | 		return nil, errors.New("seatprofile.file_unavailable")
  329 | 	}
  330 | 	file, err := os.Open(path)
  331 | 	if err != nil {
  332 | 		return nil, errors.New("seatprofile.file_unavailable")
  333 | 	}
  334 | 	defer file.Close()
  335 | 	opened, err := file.Stat()
  336 | 	if err != nil || !os.SameFile(before, opened) {
  337 | 		return nil, errors.New("seatprofile.file_changed")
  338 | 	}
  339 | 	data, err := io.ReadAll(io.LimitReader(file, 256*1024*1024+1))
  340 | 	if err != nil || len(data) > 256*1024*1024 {
  341 | 		return nil, errors.New("seatprofile.file_read_failed")
  342 | 	}
  343 | 	after, err := os.Lstat(path)
  344 | 	if err != nil || !os.SameFile(before, after) || before.Size() != after.Size() || !before.ModTime().Equal(after.ModTime()) {
  345 | 		return nil, errors.New("seatprofile.file_changed")
  346 | 	}
  347 | 	return data, nil
  348 | }
  349 | 
  350 | func validatePath(path string, directory, private, executable bool) error {
  351 | 	if !filepath.IsAbs(path) || filepath.Clean(path) != path {
  352 | 		return errors.New("seatprofile.path_invalid")
  353 | 	}
  354 | 	for current := path; ; current = filepath.Dir(current) {
  355 | 		info, err := os.Lstat(current)
  356 | 		if err != nil || info.Mode()&os.ModeSymlink != 0 {
  357 | 			return errors.New("seatprofile.path_unsafe")
  358 | 		}
  359 | 		stat, ok := info.Sys().(*syscall.Stat_t)
  360 | 		if !ok || (stat.Uid != 0 && int(stat.Uid) != os.Getuid()) {
  361 | 			return errors.New("seatprofile.owner_unsafe")
  362 | 		}
  363 | 		if info.Mode().Perm()&0o022 != 0 && !(info.IsDir() && info.Mode()&os.ModeSticky != 0 && stat.Uid == 0) {
  364 | 			return errors.New("seatprofile.permissions_unsafe")
  365 | 		}
  366 | 		if current == path {
  367 | 			if info.IsDir() != directory || (!directory && !info.Mode().IsRegular()) || (private && (int(stat.Uid) != os.Getuid() || info.Mode().Perm()&0o077 != 0)) || (executable && info.Mode().Perm()&0o111 == 0) {
  368 | 				return errors.New("seatprofile.file_type_or_mode_unsafe")
  369 | 			}
  370 | 		} else if !info.IsDir() {
  371 | 			return errors.New("seatprofile.ancestor_invalid")
  372 | 		}
  373 | 		if current == filepath.Dir(current) {
  374 | 			break
  375 | 		}
  376 | 	}
  377 | 	return nil
  378 | }
  379 | 
  380 | func singleLine(value string) bool {
  381 | 	return value != "" && strings.TrimSpace(value) == value && !strings.ContainsFunc(value, func(r rune) bool { return r < 32 || r == 127 })
  382 | }
  383 | 
  384 | func digest(data []byte) string {
  385 | 	value := sha256.Sum256(data)
  386 | 	return hex.EncodeToString(value[:])
  387 | }
  388 | 
  389 | func shellJoin(args []string) string {
  390 | 	quoted := make([]string, len(args))
  391 | 	for n, arg := range args {
  392 | 		quoted[n] = "'" + strings.ReplaceAll(arg, "'", "'\\''") + "'"
  393 | 	}
  394 | 	return strings.Join(quoted, " ")
  395 | }
````````

## SOURCE internal/seatprofile/profile_test.go

Original bytes: 8576; SHA256 `4a0cc31c3545f011bd9a9dbcc55370e6acf7491862684f3ba6b87d144c55bd4f`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"os"
    7 | 	"os/exec"
    8 | 	"path/filepath"
    9 | 	"strings"
   10 | 	"testing"
   11 | 	"time"
   12 | )
   13 | 
   14 | func fixture(t *testing.T) (Loaded, string) {
   15 | 	t.Helper()
   16 | 	root, err := filepath.EvalSymlinks(t.TempDir())
   17 | 	if err != nil {
   18 | 		t.Fatal(err)
   19 | 	}
   20 | 	if err := os.Chmod(root, 0o700); err != nil {
   21 | 		t.Fatal(err)
   22 | 	}
   23 | 	file := func(name, body string, mode os.FileMode) FileReference {
   24 | 		path := filepath.Join(root, name)
   25 | 		if err := os.WriteFile(path, []byte(body), mode); err != nil {
   26 | 			t.Fatal(err)
   27 | 		}
   28 | 		if err := os.Chmod(path, mode); err != nil {
   29 | 			t.Fatal(err)
   30 | 		}
   31 | 		return FileReference{Path: path, SHA256: digest([]byte(body))}
   32 | 	}
   33 | 	git, err := exec.LookPath("git")
   34 | 	if err != nil {
   35 | 		t.Fatal(err)
   36 | 	}
   37 | 	// Prefer the system installation: a package-manager prefix may deliberately
   38 | 	// have group-writable ancestors and is correctly refused by production policy.
   39 | 	if _, err := os.Stat("/usr/bin/git"); err == nil {
   40 | 		git = "/usr/bin/git"
   41 | 	}
   42 | 	git, err = filepath.EvalSymlinks(git)
   43 | 	if err != nil {
   44 | 		t.Fatal(err)
   45 | 	}
   46 | 	gitBytes, err := os.ReadFile(git)
   47 | 	if err != nil {
   48 | 		t.Fatal(err)
   49 | 	}
   50 | 	p := Profile{
   51 | 		Schema: Schema, ID: "review-profile", Seat: "review", Enabled: true,
   52 | 		Account: "expected-account", AccountID: 42, Home: root, GHDirectory: root,
   53 | 		GHFiles: []FileReference{file("hosts.yml", "fixture-provider-store", 0o600), file("config.yml", "fixture-provider-config", 0o600)},
   54 | 		GH:      file("gh", "#!/bin/sh\nexit 0\n", 0o700), SSH: file("ssh", "#!/bin/sh\nexit 0\n", 0o700),
   55 | 		Git: FileReference{Path: git, SHA256: digest(gitBytes)}, SSHKey: file("key", "fixture-key-reference", 0o600),
   56 | 		KnownHosts: file("known_hosts", "fixture-known-host", 0o600), SSHRemoteHost: "github-review",
   57 | 		AuthorName: "Expected Author", AuthorEmail: "42+expected-account@users.noreply.github.com", MaximumAge: 30,
   58 | 	}
   59 | 	data, err := json.Marshal(p)
   60 | 	if err != nil {
   61 | 		t.Fatal(err)
   62 | 	}
   63 | 	manifest := file("profile.json", string(data), 0o600)
   64 | 	loaded, err := Load(manifest.Path)
   65 | 	if err != nil {
   66 | 		t.Fatal(err)
   67 | 	}
   68 | 	return loaded, manifest.Path
   69 | }
   70 | 
   71 | func TestEnvironmentDropsInheritedIdentityAndShellControls(t *testing.T) {
   72 | 	l, _ := fixture(t)
   73 | 	for _, key := range []string{"GH_TOKEN", "GITHUB_TOKEN", "SSH_AUTH_SOCK", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT", "GIT_ASKPASS", "SSH_ASKPASS", "BASH_ENV", "ZDOTDIR", "DYLD_INSERT_LIBRARIES", "HTTPS_PROXY"} {
   74 | 		t.Setenv(key, "foreign-secret")
   75 | 	}
   76 | 	env := strings.Join(l.Profile.Environment(), "\n")
   77 | 	if strings.Contains(env, "foreign-secret") {
   78 | 		t.Fatal("ambient identity leaked")
   79 | 	}
   80 | 	for _, pair := range []string{"GH_PROMPT_DISABLED=1", "GIT_CONFIG_GLOBAL=/dev/null", "GIT_AUTHOR_NAME=Expected Author", "GIT_COMMITTER_EMAIL=42+expected-account@users.noreply.github.com", "IdentityAgent=none"} {
   81 | 		if !strings.Contains(env, pair) {
   82 | 			t.Fatalf("missing explicit policy: %s", pair)
   83 | 		}
   84 | 	}
   85 | }
   86 | 
   87 | type verifyRunner struct {
   88 | 	login string
   89 | 	id    int
   90 | 	code  int
   91 | 	calls int
   92 | }
   93 | 
   94 | func (r *verifyRunner) Run(_ context.Context, _ string, args, env []string, _ string) Result {
   95 | 	r.calls++
   96 | 	if strings.Contains(strings.Join(env, "\n"), "foreign-secret") {
   97 | 		panic("ambient secret reached child")
   98 | 	}
   99 | 	if args[0] == "api" {
  100 | 		data, _ := json.Marshal(map[string]any{"login": r.login, "id": r.id})
  101 | 		return Result{Stdout: data, Stderr: []byte("foreign-secret"), Code: r.code}
  102 | 	}
  103 | 	return Result{Stderr: []byte("Hi expected-account! You've successfully authenticated, but GitHub does not provide shell access.\n"), Code: 1}
  104 | }
  105 | 
  106 | func TestVerificationDoesNotOverclaimTransportsOrAuthority(t *testing.T) {
  107 | 	l, _ := fixture(t)
  108 | 	now := time.Now().UTC()
  109 | 	r := &verifyRunner{login: "expected-account", id: 42}
  110 | 	v, err := l.Verify(context.Background(), r, now)
  111 | 	if err != nil {
  112 | 		t.Fatal(err)
  113 | 	}
  114 | 	if r.calls != 2 || v.API != "AUTHENTICATED" || v.SSH != "AUTHENTICATED" || v.HTTPS != "UNVERIFIED" || v.Authorship != "CONFIGURED_UNVERIFIED" || v.Authority != "NONE" || !v.ExpiresAt.Equal(now.Add(30*time.Second)) {
  115 | 		t.Fatalf("incorrect evidence: %+v", v)
  116 | 	}
  117 | 	data, _ := json.Marshal(v)
  118 | 	if strings.Contains(string(data), l.Profile.Home) || strings.Contains(string(data), "foreign-secret") {
  119 | 		t.Fatal("private reference or secret in receipt")
  120 | 	}
  121 | }
  122 | 
  123 | func TestFailedAuthenticationDoesNotRetryOrExposeOutput(t *testing.T) {
  124 | 	for _, r := range []*verifyRunner{{login: "other-account", id: 42}, {login: "expected-account", id: 43}, {code: 1}} {
  125 | 		l, _ := fixture(t)
  126 | 		_, err := l.Verify(context.Background(), r, time.Now().UTC())
  127 | 		if err == nil || strings.Contains(err.Error(), "foreign-secret") || r.calls != 1 {
  128 | 			t.Fatalf("failure was retried or leaked: %v calls=%d", err, r.calls)
  129 | 		}
  130 | 	}
  131 | }
  132 | 
  133 | func TestProfileDriftAndUnsafeFilesystemRefuse(t *testing.T) {
  134 | 	for _, test := range []string{"disabled", "manifest-mode", "provider-mode", "provider-content", "executable-content", "symlink", "ancestor-mode"} {
  135 | 		t.Run(test, func(t *testing.T) {
  136 | 			l, path := fixture(t)
  137 | 			switch test {
  138 | 			case "disabled":
  139 | 				l.Profile.Enabled = false
  140 | 				if err := l.Profile.Validate(); err == nil {
  141 | 					t.Fatal("disabled profile admitted")
  142 | 				}
  143 | 				return
  144 | 			case "manifest-mode":
  145 | 				if err := os.Chmod(path, 0o644); err != nil {
  146 | 					t.Fatal(err)
  147 | 				}
  148 | 			case "provider-mode":
  149 | 				if err := os.Chmod(l.Profile.GHFiles[0].Path, 0o644); err != nil {
  150 | 					t.Fatal(err)
  151 | 				}
  152 | 			case "provider-content":
  153 | 				if err := os.WriteFile(l.Profile.GHFiles[0].Path, []byte("changed"), 0o600); err != nil {
  154 | 					t.Fatal(err)
  155 | 				}
  156 | 			case "executable-content":
  157 | 				if err := os.WriteFile(l.Profile.GH.Path, []byte("changed"), 0o700); err != nil {
  158 | 					t.Fatal(err)
  159 | 				}
  160 | 			case "symlink":
  161 | 				link := filepath.Join(l.Profile.Home, "linked-profile.json")
  162 | 				if err := os.Symlink(path, link); err != nil {
  163 | 					t.Fatal(err)
  164 | 				}
  165 | 				path = link
  166 | 			case "ancestor-mode":
  167 | 				if err := os.Chmod(l.Profile.Home, 0o777); err != nil {
  168 | 					t.Fatal(err)
  169 | 				}
  170 | 			}
  171 | 			if _, err := Load(path); err == nil {
  172 | 				t.Fatal("unsafe or changed profile admitted")
  173 | 			}
  174 | 		})
  175 | 	}
  176 | }
  177 | 
  178 | func TestWorkspaceVerifiesRealGitAndRejectsOverrides(t *testing.T) {
  179 | 	l, _ := fixture(t)
  180 | 	root := filepath.Join(l.Profile.Home, "worktree")
  181 | 	if err := os.Mkdir(root, 0o700); err != nil {
  182 | 		t.Fatal(err)
  183 | 	}
  184 | 	runner := ExecRunner{}
  185 | 	git := func(args ...string) {
  186 | 		t.Helper()
  187 | 		if result := runner.Run(context.Background(), l.Profile.Git.Path, args, l.Profile.Environment(), root); result.Code != 0 {
  188 | 			t.Fatalf("fixture git failed: %v", args)
  189 | 		}
  190 | 	}
  191 | 	git("init", "-b", "principal/review")
  192 | 	git("commit", "--allow-empty", "-m", "Initial fixture")
  193 | 	git("remote", "add", "origin", "https://github.com/example/review.git")
  194 | 	w := Workspace{Path: root, Branch: "principal/review"}
  195 | 	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err != nil {
  196 | 		t.Fatal(err)
  197 | 	}
  198 | 	git("config", "url.https://github.com/.insteadOf", "https://elsewhere/")
  199 | 	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil || err.Error() != "seatprofile.git_auth_override_refused" {
  200 | 		t.Fatalf("rewrite not refused: %v", err)
  201 | 	}
  202 | 	git("config", "--unset", "url.https://github.com/.insteadOf")
  203 | 	w.Branch = "principal/other"
  204 | 	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
  205 | 		t.Fatal("wrong branch accepted")
  206 | 	}
  207 | 	w.Branch = "principal/review"
  208 | 	if err := os.WriteFile(filepath.Join(root, "unsaved"), []byte("work"), 0o600); err != nil {
  209 | 		t.Fatal(err)
  210 | 	}
  211 | 	if err := l.Profile.VerifyWorkspace(context.Background(), runner, w, true); err == nil {
  212 | 		t.Fatal("dirty launch accepted")
  213 | 	}
  214 | }
  215 | 
  216 | func TestRemoteAndConfigurationRefusals(t *testing.T) {
  217 | 	p := Profile{SSHRemoteHost: "github-review"}
  218 | 	for _, value := range []string{"https://github.com/example/repo.git", "git@github-review:example/repo.git", "ssh://git@github.com/example/repo"} {
  219 | 		if !p.allowedRemote(value) {
  220 | 			t.Fatalf("valid remote refused: %s", value)
  221 | 		}
  222 | 	}
  223 | 	for _, value := range []string{"https://token@github.com/example/repo", "https://github.com/../repo", "https://github.com/example/repo?token=secret", "https://github.com/example/%72epo", "https://evil.example/example/repo", "ext::run", "file:///tmp/repo", "git@evil.example:example/repo", "ssh://git:password@github.com/example/repo"} {
  224 | 		if p.allowedRemote(value) {
  225 | 			t.Fatalf("unsafe remote admitted: %s", value)
  226 | 		}
  227 | 	}
  228 | 	for _, key := range []string{"include.path", "includeIf.gitdir:/work.path", "http.https://github.com/.extraheader", "credential.helper", "core.askpass", "core.sshcommand", "protocol.ext.allow"} {
  229 | 		if p.validateGitConfig(key+"\nforeign-secret\x00") == nil {
  230 | 			t.Fatalf("unsafe config admitted: %s", key)
  231 | 		}
  232 | 	}
  233 | }
````````

## SOURCE internal/seatprofile/push_assignment.go

Original bytes: 1316; SHA256 `b5f1883f259fbb8315462b6d1fd47067b55b86e98493b0f2d91b836f7061f610`.

````````text
    1 | package seatprofile
    2 | 
    3 | import "errors"
    4 | 
    5 | // BoundPushArguments names both ends explicitly. Even HEAD or a branch name
    6 | // shared with a tag must not inherit Git's destination/ref disambiguation policy.
    7 | func BoundPushArguments(branch string, args []string) ([]string, error) {
    8 | 	if err := ValidateToolArguments("git", args); err != nil {
    9 | 		return nil, err
   10 | 	}
   11 | 	refuse := errors.New("seatprofile.push_branch_unassigned")
   12 | 	if args[0] != "push" || branch == "" || branch == "main" || branch == "master" {
   13 | 		return nil, refuse
   14 | 	}
   15 | 	if ValidateToolArguments("git", []string{"push", "origin", branch}) != nil {
   16 | 		return nil, refuse
   17 | 	}
   18 | 	positional, flags, err := parseArguments(args[1:], gitGrammars["push"])
   19 | 	if err != nil {
   20 | 		return nil, err
   21 | 	}
   22 | 	for _, ref := range positional[1:] {
   23 | 		if ref != branch && ref != "HEAD" && ref != "refs/heads/"+branch {
   24 | 			return nil, refuse
   25 | 		}
   26 | 	}
   27 | 	// An explicit refspec does not disable push.followTags from Git config.
   28 | 	result := []string{"push", "--no-follow-tags", "--no-recurse-submodules", "origin"}
   29 | 	if flags["--set-upstream"] || flags["-u"] {
   30 | 		result = append(result, "--set-upstream")
   31 | 	}
   32 | 	for _, flag := range []string{"--dry-run", "--porcelain"} {
   33 | 		if flags[flag] {
   34 | 			result = append(result, flag)
   35 | 		}
   36 | 	}
   37 | 	full := "refs/heads/" + branch
   38 | 	return append(result, full+":"+full), nil
   39 | }
````````

## SOURCE internal/seatprofile/push_assignment_test.go

Original bytes: 4117; SHA256 `10e3e864230a8a9112e38ae7a07d4bf4756717287f004406a748ddec281c803e`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"reflect"
    8 | 	"strings"
    9 | 	"testing"
   10 | )
   11 | 
   12 | func TestPushBindsSourceAndDestinationToAssignment(t *testing.T) {
   13 | 	for _, ref := range []string{"main", "master", "v9", "seat/other", "refs/tags/seat/test"} {
   14 | 		if _, err := BoundPushArguments("seat/test", []string{"push", "origin", ref}); err == nil {
   15 | 			t.Fatalf("unassigned ref accepted: %s", ref)
   16 | 		}
   17 | 	}
   18 | 	for _, ref := range []string{"seat/test", "HEAD", "refs/heads/seat/test"} {
   19 | 		got, err := BoundPushArguments("seat/test", []string{"push", "origin", "--", ref})
   20 | 		want := []string{"push", "--no-follow-tags", "--no-recurse-submodules", "origin", "refs/heads/seat/test:refs/heads/seat/test"}
   21 | 		if err != nil || !reflect.DeepEqual(got, want) {
   22 | 			t.Fatalf("unsafe normalization: %v %v", got, err)
   23 | 		}
   24 | 	}
   25 | 	l, _ := fixture(t)
   26 | 	p := l.Profile
   27 | 	ctx := context.Background()
   28 | 	r := ExecRunner{}
   29 | 	work := filepath.Join(p.Home, "work")
   30 | 	bare := filepath.Join(p.Home, "remote")
   31 | 	os.Mkdir(work, 0700)
   32 | 	git := func(dir string, args ...string) string {
   33 | 		t.Helper()
   34 | 		x := r.Run(ctx, p.Git.Path, args, p.Environment(), dir)
   35 | 		if x.Code != 0 {
   36 | 			t.Fatalf("fixture git %q failed: %s", args, x.Stderr)
   37 | 		}
   38 | 		return strings.TrimSpace(string(x.Stdout))
   39 | 	}
   40 | 	git(work, "init", "-b", "main")
   41 | 	git(work, "commit", "--allow-empty", "-m", "Main fixture")
   42 | 	git(work, "init", "--bare", bare)
   43 | 	git(work, "remote", "add", "origin", bare)
   44 | 	git(work, "push", "origin", "main")
   45 | 	mainBefore := git(bare, "rev-parse", "refs/heads/main")
   46 | 	git(work, "checkout", "-b", "seat/test")
   47 | 	git(work, "commit", "--allow-empty", "-m", "Seat fixture")
   48 | 	git(work, "tag", "seat/test")
   49 | 	git(work, "tag", "-a", "v9", "-m", "Reachable annotated tag")
   50 | 	git(work, "config", "push.followTags", "true")
   51 | 	git(work, "config", "branch.seat/test.remote", "origin")
   52 | 	git(work, "config", "branch.seat/test.merge", "refs/heads/main")
   53 | 	args, err := BoundPushArguments("seat/test", []string{"push", "origin", "HEAD"})
   54 | 	if err != nil {
   55 | 		t.Fatal(err)
   56 | 	}
   57 | 	git(work, args...)
   58 | 	if git(bare, "rev-parse", "refs/heads/main") != mainBefore {
   59 | 		t.Fatal("HEAD push changed upstream main")
   60 | 	}
   61 | 	if git(bare, "rev-parse", "refs/heads/seat/test") != git(work, "rev-parse", "HEAD") {
   62 | 		t.Fatal("assigned branch was not pushed")
   63 | 	}
   64 | 	if x := r.Run(ctx, p.Git.Path, []string{"show-ref", "--verify", "refs/tags/seat/test"}, p.Environment(), bare); x.Code == 0 {
   65 | 		t.Fatal("ambiguous same-name tag was pushed")
   66 | 	}
   67 | 	if got := git(bare, "for-each-ref", "--format=%(refname)"); got != "refs/heads/main\nrefs/heads/seat/test" {
   68 | 		t.Fatalf("push changed refs outside assignment: %s", got)
   69 | 	}
   70 | 	// VerifyAction itself must reject before any profile/Git/transport observation.
   71 | 	if err := (Loaded{}).VerifyAction(ctx, nil, WorkspaceSnapshot{Branch: "seat/test"}, "git", []string{"push", "origin", "main"}); err == nil || err.Error() != "seatprofile.push_branch_unassigned" {
   72 | 		t.Fatalf("action boundary did not refuse first: %v", err)
   73 | 	}
   74 | }
   75 | 
   76 | type countingStatusRunner struct {
   77 | 	Runner
   78 | 	statuses int
   79 | }
   80 | 
   81 | func (r *countingStatusRunner) Run(ctx context.Context, path string, args, env []string, dir string) Result {
   82 | 	if args[0] == "status" {
   83 | 		r.statuses++
   84 | 	}
   85 | 	return r.Runner.Run(ctx, path, args, env, dir)
   86 | }
   87 | func TestCaptureUsesTwoStatusWalksAndStillRefusesDirty(t *testing.T) {
   88 | 	l, _ := fixture(t)
   89 | 	p := l.Profile
   90 | 	ctx := context.Background()
   91 | 	r := &countingStatusRunner{Runner: ExecRunner{}}
   92 | 	work := filepath.Join(p.Home, "work")
   93 | 	os.Mkdir(work, 0700)
   94 | 	for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}} {
   95 | 		if x := r.Run(ctx, p.Git.Path, args, p.Environment(), work); x.Code != 0 {
   96 | 			t.Fatal("fixture failed")
   97 | 		}
   98 | 	}
   99 | 	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err != nil {
  100 | 		t.Fatal(err)
  101 | 	}
  102 | 	if r.statuses != 2 {
  103 | 		t.Fatalf("expected bracketed pair, got %d", r.statuses)
  104 | 	}
  105 | 	os.WriteFile(filepath.Join(work, "dirty"), []byte("pending work"), 0600)
  106 | 	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil {
  107 | 		t.Fatal("dirty capture accepted")
  108 | 	}
  109 | }
````````

## SOURCE internal/seatprofile/rebase.go

Original bytes: 3697; SHA256 `0808067a4db8cc26dfc832c985415699909de9bc862365e5ff8ee3492e14b30e`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"os"
    7 | 	"path/filepath"
    8 | 	"strings"
    9 | )
   10 | 
   11 | func workflowGrant(grants []string, want string) bool {
   12 | 	for _, grant := range grants {
   13 | 		if grant == want {
   14 | 			return true
   15 | 		}
   16 | 	}
   17 | 	return false
   18 | }
   19 | 
   20 | func (p Profile) assignedRebase(ctx context.Context, runner Runner, w Workspace) bool {
   21 | 	query := func(args ...string) (string, bool) {
   22 | 		r := runner.Run(ctx, p.Git.Path, args, p.Environment(), w.Path)
   23 | 		return strings.TrimSpace(string(r.Stdout)), r.Code == 0
   24 | 	}
   25 | 	dir, ok := query("rev-parse", "--absolute-git-dir")
   26 | 	if !ok || !filepath.IsAbs(dir) {
   27 | 		return false
   28 | 	}
   29 | 	branchHead, ok := query("rev-parse", "--verify", "refs/heads/"+w.Branch)
   30 | 	if !ok || !workflowSHA.MatchString(branchHead) {
   31 | 		return false
   32 | 	}
   33 | 	matches := 0
   34 | 	for _, kind := range []string{"rebase-merge", "rebase-apply"} {
   35 | 		head, err := privateRead(filepath.Join(dir, kind, "head-name"), false, false)
   36 | 		if err != nil {
   37 | 			continue
   38 | 		}
   39 | 		original, err := privateRead(filepath.Join(dir, kind, "orig-head"), false, false)
   40 | 		if err != nil || strings.TrimSpace(string(head)) != "refs/heads/"+w.Branch || strings.TrimSpace(string(original)) != branchHead {
   41 | 			return false
   42 | 		}
   43 | 		matches++
   44 | 	}
   45 | 	return matches == 1
   46 | }
   47 | 
   48 | func rebaseAction(tool string, args []string) bool {
   49 | 	if len(args) == 0 {
   50 | 		return false
   51 | 	}
   52 | 	if tool == "gh" {
   53 | 		return ValidateToolArguments(tool, args) == nil
   54 | 	}
   55 | 	if tool != "git" {
   56 | 		return false
   57 | 	}
   58 | 	if args[0] == "rebase" {
   59 | 		return len(args) == 2 && (args[1] == "--continue" || args[1] == "--abort")
   60 | 	}
   61 | 	switch args[0] {
   62 | 	case "commit", "push", "fetch", "merge", "cherry-pick":
   63 | 		return false
   64 | 	default:
   65 | 		return ValidateToolArguments(tool, args) == nil
   66 | 	}
   67 | }
   68 | 
   69 | // Saved sequencer state can retain update-ref/exec instructions after config is
   70 | // removed. Refuse such continuation; never edit evidence to make it acceptable.
   71 | func (p Profile) VerifyRebaseContinuation(ctx context.Context, runner Runner, expected WorkspaceSnapshot) error {
   72 | 	refuse := errors.New("seatprofile.rebase_saved_operations_refused")
   73 | 	result := runner.Run(ctx, p.Git.Path, []string{"rev-parse", "--absolute-git-dir"}, p.Environment(), expected.Worktree.Path)
   74 | 	dir := strings.TrimSpace(string(result.Stdout))
   75 | 	if result.Code != 0 || !filepath.IsAbs(dir) {
   76 | 		return refuse
   77 | 	}
   78 | 	merge := filepath.Join(dir, "rebase-merge")
   79 | 	if info, err := os.Lstat(merge); err != nil || !info.IsDir() {
   80 | 		return refuse
   81 | 	}
   82 | 	for _, name := range []string{"update-refs", "autostash"} {
   83 | 		path := filepath.Join(merge, name)
   84 | 		if _, err := os.Lstat(path); err == nil {
   85 | 			return refuse
   86 | 		} else if !os.IsNotExist(err) {
   87 | 			return refuse
   88 | 		}
   89 | 	}
   90 | 	for _, name := range []string{"git-rebase-todo", "done"} {
   91 | 		data, err := privateRead(filepath.Join(merge, name), false, false)
   92 | 		if err != nil {
   93 | 			return refuse
   94 | 		}
   95 | 		for _, line := range strings.Split(string(data), "\n") {
   96 | 			line = strings.TrimSpace(line)
   97 | 			if line == "" || strings.HasPrefix(line, "#") {
   98 | 				continue
   99 | 			}
  100 | 			fields := strings.Fields(line)
  101 | 			if len(fields) < 2 || fields[0] != "pick" && fields[0] != "drop" {
  102 | 				return refuse
  103 | 			}
  104 | 		}
  105 | 	}
  106 | 	return nil
  107 | }
  108 | 
  109 | // Configuration is audited separately. These execution options also prevent an
  110 | // ambient/default change from widening a newly started operation's effects.
  111 | func BoundRebaseArguments(args []string) ([]string, error) {
  112 | 	if len(args) != 2 || args[0] != "rebase" {
  113 | 		return nil, errors.New("seatprofile.tool_arguments_refused")
  114 | 	}
  115 | 	if args[1] == "--continue" || args[1] == "--abort" {
  116 | 		return args, nil
  117 | 	}
  118 | 	if !workflowSHA.MatchString(args[1]) {
  119 | 		return nil, errors.New("seatprofile.tool_arguments_refused")
  120 | 	}
  121 | 	return []string{"rebase", "--no-update-refs", "--no-autosquash", "--no-autostash", args[1]}, nil
  122 | }
````````

## SOURCE internal/seatprofile/rebase_boundary_test.go

Original bytes: 5174; SHA256 `90e168d5caf0045621ab3e8f6a8f0204e0f8ef1a5335d52f21514ee0827fcc26`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"strings"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestBoundRebasePreservesEveryUnassignedRef(t *testing.T) {
   12 | 	for _, scope := range []string{"--local", "--worktree"} {
   13 | 		for _, mode := range []string{"normal", "continue", "abort", "unsafe-saved"} {
   14 | 			t.Run(scope+"/"+mode, func(t *testing.T) {
   15 | 				l, w, git := workflowRepo(t)
   16 | 				work := w.Worktree.Path
   17 | 				write := func(name, body string) {
   18 | 					t.Helper()
   19 | 					if err := os.WriteFile(filepath.Join(work, name), []byte(body), 0600); err != nil {
   20 | 						t.Fatal(err)
   21 | 					}
   22 | 				}
   23 | 				git("checkout", "-b", "upstream")
   24 | 				write("upstream", "base advanced\n")
   25 | 				git("add", "upstream")
   26 | 				git("commit", "-m", "Upstream")
   27 | 				if mode != "normal" {
   28 | 					write("body.md", "upstream conflict\n")
   29 | 					git("commit", "-am", "Upstream conflict")
   30 | 				}
   31 | 				upstream := git("rev-parse", "HEAD")
   32 | 				git("checkout", "seat/work")
   33 | 				write("first", "first\n")
   34 | 				git("add", "first")
   35 | 				git("commit", "-m", "First")
   36 | 				git("branch", "foreign/reserved")
   37 | 				write("body.md", "seat conflict\n")
   38 | 				git("commit", "-am", "Second")
   39 | 				var err error
   40 | 				w, err = l.Profile.CaptureWorkspace(context.Background(), ExecRunner{}, Workspace{Path: work, Branch: "seat/work"}, true)
   41 | 				if err != nil {
   42 | 					t.Fatal(err)
   43 | 				}
   44 | 				refs := func() string {
   45 | 					all := git("for-each-ref", "--format=%(refname) %(objectname)")
   46 | 					var foreign []string
   47 | 					for _, line := range strings.Split(all, "\n") {
   48 | 						if !strings.HasPrefix(line, "refs/heads/seat/work ") {
   49 | 							foreign = append(foreign, line)
   50 | 						}
   51 | 					}
   52 | 					return strings.Join(foreign, "\n")
   53 | 				}
   54 | 				before := refs()
   55 | 				if scope == "--worktree" {
   56 | 					git("config", "--local", "extensions.worktreeConfig", "true")
   57 | 				}
   58 | 				git("config", scope, "rebase.updateRefs", "true")
   59 | 				verify := func(args ...string) error {
   60 | 					return l.VerifyActionWithGrants(context.Background(), ExecRunner{}, w, "git", args, []string{"integrate"})
   61 | 				}
   62 | 				if verify("rebase", upstream) == nil {
   63 | 					t.Fatal("unsafe rebase config accepted")
   64 | 				}
   65 | 				args, err := BoundRebaseArguments([]string{"rebase", upstream})
   66 | 				if err != nil {
   67 | 					t.Fatal(err)
   68 | 				}
   69 | 				if mode == "unsafe-saved" {
   70 | 					args = []string{"rebase", upstream}
   71 | 				} // reproduce a preexisting unguarded operation
   72 | 				run := func(a ...string) Result {
   73 | 					return (ExecRunner{}).Run(context.Background(), l.Profile.Git.Path, a, append(l.Profile.Environment(), "GIT_EDITOR=true"), work)
   74 | 				}
   75 | 				result := run(args...)
   76 | 				if mode == "normal" && result.Code != 0 {
   77 | 					t.Fatalf("normal rebase: %s", result.Stderr)
   78 | 				}
   79 | 				if mode != "normal" && result.Code == 0 {
   80 | 					t.Fatal("expected conflict")
   81 | 				}
   82 | 				if refs() != before {
   83 | 					t.Fatal("unassigned ref changed during rebase")
   84 | 				}
   85 | 				git("config", scope, "--unset", "rebase.updateRefs")
   86 | 				if mode == "unsafe-saved" {
   87 | 					// Disabling config does not erase already-recorded update-refs instructions.
   88 | 					if _, err := os.Stat(filepath.Join(work, ".git", "rebase-merge", "update-refs")); err != nil {
   89 | 						t.Fatal("fixture did not record foreign ref instructions", err)
   90 | 					}
   91 | 					write("body.md", "resolved\n")
   92 | 					git("add", "body.md")
   93 | 					if verify("rebase", "--continue") == nil {
   94 | 						t.Fatal("saved foreign updates accepted")
   95 | 					}
   96 | 					if err := verify("rebase", "--abort"); err != nil {
   97 | 						t.Fatal("safe abort refused", err)
   98 | 					}
   99 | 					git("rebase", "--abort")
  100 | 				} else if mode != "normal" {
  101 | 					// An injected todo instruction must also be refused even without update-refs.
  102 | 					todo := filepath.Join(work, ".git", "rebase-merge", "git-rebase-todo")
  103 | 					old, err := os.ReadFile(todo)
  104 | 					if err != nil {
  105 | 						t.Fatal(err)
  106 | 					}
  107 | 					for _, line := range []string{"update-ref refs/heads/foreign/reserved\n", "u refs/heads/foreign/reserved\n", "exec echo forbidden\n"} {
  108 | 						if err := os.WriteFile(todo, append(append([]byte(nil), old...), []byte(line)...), 0600); err != nil {
  109 | 							t.Fatal(err)
  110 | 						}
  111 | 						if verify("rebase", "--continue") == nil {
  112 | 							t.Fatal("unsafe todo accepted", line)
  113 | 						}
  114 | 					}
  115 | 					if err := os.WriteFile(todo, old, 0600); err != nil {
  116 | 						t.Fatal(err)
  117 | 					}
  118 | 					finish := "--abort"
  119 | 					if mode == "continue" {
  120 | 						finish = "--continue"
  121 | 						write("body.md", "resolved\n")
  122 | 						git("add", "body.md")
  123 | 					}
  124 | 					if err := verify("rebase", finish); err != nil {
  125 | 						t.Fatal(err)
  126 | 					}
  127 | 					bound, err := BoundRebaseArguments([]string{"rebase", finish})
  128 | 					if err != nil {
  129 | 						t.Fatal(err)
  130 | 					}
  131 | 					if result := run(bound...); result.Code != 0 {
  132 | 						t.Fatalf("finish failed: %s", result.Stderr)
  133 | 					}
  134 | 				}
  135 | 				if refs() != before {
  136 | 					t.Fatal("unassigned ref changed after recovery")
  137 | 				}
  138 | 				if git("branch", "--show-current") != "seat/work" {
  139 | 					t.Fatal("lost assigned branch")
  140 | 				}
  141 | 				if mode == "normal" || mode == "continue" {
  142 | 					if git("rev-parse", "HEAD") == w.Head {
  143 | 						t.Fatal("assigned branch did not change")
  144 | 					}
  145 | 				}
  146 | 				if mode == "abort" || mode == "unsafe-saved" {
  147 | 					if git("rev-parse", "HEAD") != w.Head {
  148 | 						t.Fatal("abort failed to restore assigned branch")
  149 | 					}
  150 | 				}
  151 | 			})
  152 | 		}
  153 | 	}
  154 | }
````````

## SOURCE internal/seatprofile/rebase_test.go

Original bytes: 3648; SHA256 `cf1f71e7893bb22f4851623144d992e5d682546b295edd5f7773d2604635491b`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"strings"
    8 | 	"testing"
    9 | )
   10 | 
   11 | func TestAssignedRebaseConflictCanResolveOrAbortWithoutLosingFence(t *testing.T) {
   12 | 	for _, finish := range []string{"--abort", "--continue"} {
   13 | 		t.Run(finish, func(t *testing.T) {
   14 | 			l, _ := fixture(t)
   15 | 			ctx := context.Background()
   16 | 			runner := ExecRunner{}
   17 | 			work := filepath.Join(l.Profile.Home, "work")
   18 | 			if err := os.Mkdir(work, 0700); err != nil {
   19 | 				t.Fatal(err)
   20 | 			}
   21 | 			git := func(args ...string) Result {
   22 | 				return runner.Run(ctx, l.Profile.Git.Path, args, append(l.Profile.Environment(), "GIT_EDITOR=true"), work)
   23 | 			}
   24 | 			must := func(args ...string) string {
   25 | 				t.Helper()
   26 | 				r := git(args...)
   27 | 				if r.Code != 0 {
   28 | 					t.Fatal("fixture git failed", args, string(r.Stderr))
   29 | 				}
   30 | 				return strings.TrimSpace(string(r.Stdout))
   31 | 			}
   32 | 			write := func(body string) {
   33 | 				t.Helper()
   34 | 				if err := os.WriteFile(filepath.Join(work, "file"), []byte(body), 0600); err != nil {
   35 | 					t.Fatal(err)
   36 | 				}
   37 | 			}
   38 | 			must("init", "-b", "seat/work")
   39 | 			write("base\n")
   40 | 			must("add", "file")
   41 | 			must("commit", "-m", "Base")
   42 | 			must("checkout", "-b", "upstream")
   43 | 			write("upstream\n")
   44 | 			must("commit", "-am", "Upstream")
   45 | 			upstream := must("rev-parse", "HEAD")
   46 | 			must("checkout", "seat/work")
   47 | 			write("seat change\n")
   48 | 			must("commit", "-am", "Seat change")
   49 | 			expected, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/work"}, true)
   50 | 			if err != nil {
   51 | 				t.Fatal(err)
   52 | 			}
   53 | 			verify := func(tool string, args ...string) error {
   54 | 				return l.VerifyActionWithGrants(ctx, runner, expected, tool, args, []string{"integrate", "propose", "review"})
   55 | 			}
   56 | 			if err := verify("git", "rebase", upstream); err != nil {
   57 | 				t.Fatal(err)
   58 | 			}
   59 | 			if git("rebase", upstream).Code == 0 {
   60 | 				t.Fatal("fixture must conflict")
   61 | 			}
   62 | 			if err := verify("git", "status", "--short"); err != nil {
   63 | 				t.Fatal("assigned conflict cannot be inspected", err)
   64 | 			}
   65 | 			if l.VerifyAction(ctx, runner, expected, "git", []string{"status"}) == nil {
   66 | 				t.Fatal("legacy console inherited rebase grant")
   67 | 			}
   68 | 			if _, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/work"}, true); err == nil {
   69 | 				t.Fatal("launch accepted rebasing checkout")
   70 | 			}
   71 | 			for _, args := range [][]string{{"push", "origin", "seat/work"}, {"commit", "-m", "Wrong"}, {"rebase", "--skip"}, {"rebase", "--exec", "echo wrong", upstream}} {
   72 | 				if verify("git", args...) == nil {
   73 | 					t.Fatal("rebase escape accepted", args)
   74 | 				}
   75 | 			}
   76 | 			metadata := filepath.Join(work, ".git", "rebase-merge", "head-name")
   77 | 			old, err := os.ReadFile(metadata)
   78 | 			if err != nil {
   79 | 				t.Fatal(err)
   80 | 			}
   81 | 			if err := os.WriteFile(metadata, []byte("refs/heads/foreign\n"), 0600); err != nil {
   82 | 				t.Fatal(err)
   83 | 			}
   84 | 			if verify("git", "rebase", "--abort") == nil {
   85 | 				t.Fatal("foreign rebase metadata accepted")
   86 | 			}
   87 | 			if err := os.WriteFile(metadata, old, 0600); err != nil {
   88 | 				t.Fatal(err)
   89 | 			}
   90 | 			if finish == "--continue" {
   91 | 				write("resolved\n")
   92 | 				if err := verify("git", "add", "--", "file"); err != nil {
   93 | 					t.Fatal(err)
   94 | 				}
   95 | 				must("add", "--", "file")
   96 | 			}
   97 | 			if err := verify("git", "rebase", finish); err != nil {
   98 | 				t.Fatal("conflict recovery refused", err)
   99 | 			}
  100 | 			must("rebase", finish)
  101 | 			if must("branch", "--show-current") != "seat/work" {
  102 | 				t.Fatal("lost assigned branch")
  103 | 			}
  104 | 			if err := verify("git", "status"); err != nil {
  105 | 				t.Fatal("post-rebase assignment lost", err)
  106 | 			}
  107 | 			must("checkout", "--detach", "HEAD")
  108 | 			if verify("git", "status") == nil {
  109 | 				t.Fatal("arbitrary detached checkout accepted")
  110 | 			}
  111 | 		})
  112 | 	}
  113 | }
````````

## SOURCE internal/seatprofile/review_regression_test.go

Original bytes: 5064; SHA256 `f882e745692f821274fdcdd94220142759a1c0fd1a1887241206b2ccfd258101`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"testing"
    8 | )
    9 | 
   10 | func TestReviewExactArgumentGrammar(t *testing.T) {
   11 | 	for _, args := range [][]string{
   12 | 		{"commit", "--auth=Foreign"}, {"commit", "--no-veri"}, {"commit", "--reu=HEAD"}, {"commit", "--reuse-m=HEAD"}, {"commit", "--amen", "-m", "Replacement"}, {"commit", "--gpg=key"},
   13 | 		{"commit", "-m", "--reset-author", "--amend"}, {"commit", "-m", "x", "--amend", "--", "--reset-author"},
   14 | 		{"diff", "--outp=result"}, {"log", "--ext"}, {"show", "--textc"},
   15 | 		{"push", "origin"}, {"push", "origin", "--prune", "--tags"}, {"push", "origin", "--prune", "seat/test"}, {"push", "origin", "+seat/test"}, {"push", "origin", ":main"},
   16 | 	} {
   17 | 		if ValidateToolArguments("git", args) == nil {
   18 | 			t.Errorf("git escape accepted %q", args)
   19 | 		}
   20 | 	}
   21 | 	for _, args := range [][]string{
   22 | 		{"api", "-X", "PUT", "repos/o/r/pulls/1/merge"}, {"api", "repos/o/r/pulls/1/merge", "-X", "PUT"},
   23 | 		{"api", "user/keys", "-f", "key=x"}, {"api", "graphql", "-f", "query=mutation{}"},
   24 | 		{"pr", "merge", "1"}, {"run", "cancel", "1"}, {"pr", "view", "1", "-Rother/repo"}, {"pr", "view", "https://github.com/other/repo/pull/1"},
   25 | 		{"api", "repos/o/r/../../user/keys"}, {"api", "repos/o/r", "--method=DELETE"}, {"api", "repos/o/r", "--input", "body"},
   26 | 	} {
   27 | 		if ValidateToolArguments("gh", args) == nil {
   28 | 			t.Errorf("gh escape accepted %q", args)
   29 | 		}
   30 | 	}
   31 | 	for _, args := range [][]string{{"commit", "-m", "--amend"}, {"commit", "--amend", "--reset-author", "-m", "x"}, {"commit", "--", "--author=file"}, {"log", "-1"}} {
   32 | 		// -1 is deliberately not in the bounded grammar; use -n 1.
   33 | 		if len(args) == 2 && args[1] == "-1" {
   34 | 			continue
   35 | 		}
   36 | 		if err := ValidateToolArguments("git", args); err != nil {
   37 | 			t.Errorf("valid git refused %q: %v", args, err)
   38 | 		}
   39 | 	}
   40 | 	for _, args := range [][]string{{"api", "user"}, {"api", "repos/o/r/pulls", "--paginate"}, {"pr", "view", "1", "--json", "title"}, {"issue", "list"}, {"run", "view", "42", "--log"}} {
   41 | 		if err := ValidateToolArguments("gh", args); err != nil {
   42 | 			t.Errorf("valid gh refused %q: %v", args, err)
   43 | 		}
   44 | 	}
   45 | }
   46 | 
   47 | func TestReviewWorkspaceConfigurationsBeforeCapture(t *testing.T) {
   48 | 	for _, config := range [][2]string{{"remote.origin.push", "+refs/heads/seat/test:refs/heads/main"}, {"remote.origin.push", ":refs/heads/main"}, {"remote.origin.mirror", "true"}, {"filter.evil.clean", "touch should-not-run"}} {
   49 | 		t.Run(config[0]+config[1], func(t *testing.T) {
   50 | 			l, _ := fixture(t)
   51 | 			p := l.Profile
   52 | 			ctx := context.Background()
   53 | 			r := ExecRunner{}
   54 | 			work := filepath.Join(p.Home, "work")
   55 | 			if err := os.Mkdir(work, 0700); err != nil {
   56 | 				t.Fatal(err)
   57 | 			}
   58 | 			for _, args := range [][]string{{"init", "-b", "seat/test"}, {"commit", "--allow-empty", "-m", "Fixture"}, {"remote", "add", "origin", "https://github.com/fixture/repo.git"}, {"config", config[0], config[1]}} {
   59 | 				if result := r.Run(ctx, p.Git.Path, args, p.Environment(), work); result.Code != 0 {
   60 | 					t.Fatalf("fixture failed %q", args)
   61 | 				}
   62 | 			}
   63 | 			if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil {
   64 | 				t.Fatal("unsafe preexisting configuration captured")
   65 | 			}
   66 | 		})
   67 | 	}
   68 | }
   69 | 
   70 | func TestReviewLinkedWorktreesAndActualDirectory(t *testing.T) {
   71 | 	l, _ := fixture(t)
   72 | 	p := l.Profile
   73 | 	ctx := context.Background()
   74 | 	r := ExecRunner{}
   75 | 	main := filepath.Join(p.Home, "main")
   76 | 	if err := os.Mkdir(main, 0700); err != nil {
   77 | 		t.Fatal(err)
   78 | 	}
   79 | 	git := func(dir string, args ...string) {
   80 | 		t.Helper()
   81 | 		if x := r.Run(ctx, p.Git.Path, args, p.Environment(), dir); x.Code != 0 {
   82 | 			t.Fatalf("git %q: %s", args, x.Stderr)
   83 | 		}
   84 | 	}
   85 | 	git(main, "init", "-b", "seat/main")
   86 | 	git(main, "commit", "--allow-empty", "-m", "Fixture")
   87 | 	work := filepath.Join(p.Home, "linked")
   88 | 	git(main, "worktree", "add", "-b", "seat/test", work)
   89 | 	for _, enabled := range []bool{false, true} {
   90 | 		if enabled {
   91 | 			git(main, "config", "extensions.worktreeConfig", "true")
   92 | 			git(work, "config", "--worktree", "user.name", "ignored local author")
   93 | 		}
   94 | 		snapshot, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true)
   95 | 		if err != nil {
   96 | 			t.Fatal(err)
   97 | 		}
   98 | 		sub := filepath.Join(work, "ordinary")
   99 | 		if err := os.MkdirAll(sub, 0700); err != nil {
  100 | 			t.Fatal(err)
  101 | 		}
  102 | 		fd, err := p.OpenActionDirectory(ctx, r, snapshot, sub)
  103 | 		if err != nil {
  104 | 			t.Fatal("ordinary subdirectory refused", err)
  105 | 		}
  106 | 		fd.Close()
  107 | 		nested := filepath.Join(work, "nested")
  108 | 		if err := os.MkdirAll(nested, 0700); err != nil {
  109 | 			t.Fatal(err)
  110 | 		}
  111 | 		git(nested, "init", "-b", "seat/test")
  112 | 		if fd, err := p.OpenActionDirectory(ctx, r, snapshot, nested); err == nil {
  113 | 			fd.Close()
  114 | 			t.Fatal("nested repository accepted")
  115 | 		}
  116 | 		if err := os.RemoveAll(nested); err != nil {
  117 | 			t.Fatal(err)
  118 | 		}
  119 | 	}
  120 | 	duplicate := filepath.Join(p.Home, "duplicate")
  121 | 	git(main, "worktree", "add", "-f", duplicate, "seat/test")
  122 | 	if _, err := p.CaptureWorkspace(ctx, r, Workspace{Path: work, Branch: "seat/test"}, true); err == nil || err.Error() != "seatprofile.workspace_branch_shared" {
  123 | 		t.Fatalf("shared branch accepted: %v", err)
  124 | 	}
  125 | }
````````

## SOURCE internal/seatprofile/submodule_operations_test.go

Original bytes: 5261; SHA256 `dbf46f566d42bf96239291e0f4c505c063ca6a1fc14d1cf69220fdfcc36287af`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"path/filepath"
    6 | 	"strings"
    7 | 	"testing"
    8 | )
    9 | 
   10 | type submoduleFixture struct {
   11 | 	t                             *testing.T
   12 | 	profile                       Profile
   13 | 	root, work, remote, subremote string
   14 | }
   15 | 
   16 | func (f submoduleFixture) run(dir string, args ...string) Result {
   17 | 	return (ExecRunner{}).Run(context.Background(), f.profile.Git.Path, args, f.profile.Environment(), dir)
   18 | }
   19 | func (f submoduleFixture) git(dir string, args ...string) string {
   20 | 	f.t.Helper()
   21 | 	result := f.run(dir, args...)
   22 | 	if result.Code != 0 {
   23 | 		f.t.Fatalf("fixture git %q: %s", args, result.Stderr)
   24 | 	}
   25 | 	return strings.TrimSpace(string(result.Stdout))
   26 | }
   27 | func newSubmoduleFixture(t *testing.T) submoduleFixture {
   28 | 	t.Helper()
   29 | 	loaded, _ := fixture(t)
   30 | 	f := submoduleFixture{t: t, profile: loaded.Profile, root: loaded.Profile.Home}
   31 | 	f.work = filepath.Join(f.root, "super")
   32 | 	f.remote = filepath.Join(f.root, "super-remote")
   33 | 	f.subremote = filepath.Join(f.root, "sub-remote")
   34 | 	seed := filepath.Join(f.root, "seed")
   35 | 	f.git(f.root, "init", "--bare", f.subremote)
   36 | 	f.git(f.root, "init", "-b", "seat/test", seed)
   37 | 	f.git(seed, "commit", "--allow-empty", "-m", "Submodule initial")
   38 | 	f.git(seed, "remote", "add", "origin", f.subremote)
   39 | 	f.git(seed, "push", "origin", "refs/heads/seat/test:refs/heads/seat/test")
   40 | 	f.git(f.subremote, "symbolic-ref", "HEAD", "refs/heads/seat/test")
   41 | 	f.git(f.root, "init", "-b", "seat/test", f.work)
   42 | 	f.git(f.work, "-c", "protocol.file.allow=always", "submodule", "add", f.subremote, "mod")
   43 | 	f.git(f.work, "commit", "-am", "Superproject initial")
   44 | 	f.git(f.root, "init", "--bare", f.remote)
   45 | 	f.git(f.remote, "symbolic-ref", "HEAD", "refs/heads/seat/test")
   46 | 	f.git(f.work, "remote", "add", "origin", f.remote)
   47 | 	f.git(f.work, "push", "--no-recurse-submodules", "origin", "refs/heads/seat/test:refs/heads/seat/test")
   48 | 	return f
   49 | }
   50 | func (f submoduleFixture) advance() string {
   51 | 	mod := filepath.Join(f.work, "mod")
   52 | 	f.git(mod, "commit", "--allow-empty", "-m", "Submodule unpublished change")
   53 | 	f.git(f.work, "add", "mod")
   54 | 	f.git(f.work, "commit", "-m", "Advance submodule pointer")
   55 | 	return f.git(mod, "rev-parse", "HEAD")
   56 | }
   57 | func TestAssignedPushDoesNotRecurseIntoSubmoduleRemote(t *testing.T) {
   58 | 	for _, key := range []string{"push.recurseSubmodules", "submodule.recurse"} {
   59 | 		t.Run(key, func(t *testing.T) {
   60 | 			f := newSubmoduleFixture(t)
   61 | 			before := f.git(f.subremote, "for-each-ref", "--format=%(refname) %(objectname)")
   62 | 			f.advance()
   63 | 			value := "true"
   64 | 			if key == "push.recurseSubmodules" {
   65 | 				value = "on-demand"
   66 | 			}
   67 | 			f.git(f.work, "config", key, value)
   68 | 			args, err := BoundPushArguments("seat/test", []string{"push", "origin", "seat/test"})
   69 | 			if err != nil {
   70 | 				t.Fatal(err)
   71 | 			}
   72 | 			f.git(f.work, args...)
   73 | 			if after := f.git(f.subremote, "for-each-ref", "--format=%(refname) %(objectname)"); after != before {
   74 | 				t.Fatal("assigned push mutated unaudited submodule remote")
   75 | 			}
   76 | 			if f.git(f.remote, "rev-parse", "refs/heads/seat/test") != f.git(f.work, "rev-parse", "HEAD") {
   77 | 				t.Fatal("assigned branch not pushed")
   78 | 			}
   79 | 		})
   80 | 	}
   81 | }
   82 | func TestFetchDoesNotContactSubmoduleRemote(t *testing.T) {
   83 | 	for _, key := range []string{"default", "fetch.recurseSubmodules", "submodule.recurse"} {
   84 | 		t.Run(key, func(t *testing.T) {
   85 | 			f := newSubmoduleFixture(t)
   86 | 			consumer := filepath.Join(f.root, "consumer")
   87 | 			f.git(f.root, "-c", "protocol.file.allow=always", "clone", "--recurse-submodules", f.remote, consumer)
   88 | 			child := filepath.Join(consumer, "mod")
   89 | 			if key != "default" {
   90 | 				f.git(consumer, "config", key, "true")
   91 | 			}
   92 | 			next := f.advance()
   93 | 			f.git(filepath.Join(f.work, "mod"), "push", "origin", "refs/heads/seat/test:refs/heads/seat/test")
   94 | 			f.git(f.work, "push", "--no-recurse-submodules", "origin", "refs/heads/seat/test:refs/heads/seat/test")
   95 | 			if f.run(child, "cat-file", "-e", next).Code == 0 {
   96 | 				t.Fatal("fixture already has unpublished object")
   97 | 			}
   98 | 			args, err := BoundFetchArguments([]string{"fetch", "origin", "seat/test"})
   99 | 			if err != nil {
  100 | 				t.Fatal(err)
  101 | 			}
  102 | 			result := f.run(consumer, args...)
  103 | 			if result.Code != 0 {
  104 | 				t.Fatalf("fetch failed: %s", result.Stderr)
  105 | 			}
  106 | 			if strings.Contains(string(result.Stderr), "Fetching submodule") || f.run(child, "cat-file", "-e", next).Code == 0 {
  107 | 				t.Fatal("fetch contacted unaudited submodule remote")
  108 | 			}
  109 | 			if f.git(consumer, "rev-parse", "FETCH_HEAD") != f.git(f.work, "rev-parse", "HEAD") {
  110 | 				t.Fatal("superproject was not fetched")
  111 | 			}
  112 | 			// Positive control proves that the same fixture actually permits recursion.
  113 | 			f.git(consumer, "fetch", "--recurse-submodules=yes", "origin", "seat/test")
  114 | 			if f.run(child, "cat-file", "-e", next).Code != 0 {
  115 | 				t.Fatal("positive control did not fetch submodule object")
  116 | 			}
  117 | 		})
  118 | 	}
  119 | }
  120 | 
  121 | func TestCallerCannotEnableNetworkRecursion(t *testing.T) {
  122 | 	for _, verb := range []string{"push", "fetch"} {
  123 | 		for _, flag := range []string{"--recurse-submodules", "--recurse-submodules=yes", "--recurse-submodules=on-demand"} {
  124 | 			args := []string{verb, "origin", flag, "seat/test"}
  125 | 			var err error
  126 | 			if verb == "push" {
  127 | 				_, err = BoundPushArguments("seat/test", args)
  128 | 			} else {
  129 | 				_, err = BoundFetchArguments(args)
  130 | 			}
  131 | 			if err == nil {
  132 | 				t.Fatalf("caller enabled recursion: %v", args)
  133 | 			}
  134 | 		}
  135 | 	}
  136 | }
````````

## SOURCE internal/seatprofile/workflow.go

Original bytes: 11102; SHA256 `182713106abc1dac18d375aea2b1785dde93d6f67aa9ec753bba118839e579db`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"errors"
    7 | 	"fmt"
    8 | 	"os"
    9 | 	"path/filepath"
   10 | 	"regexp"
   11 | 	"strings"
   12 | )
   13 | 
   14 | // These are cooperative tool permissions, not organizational effect authority.
   15 | func ValidateWorkflowGrants(grants []string) error {
   16 | 	seen := map[string]bool{}
   17 | 	for _, grant := range grants {
   18 | 		if seen[grant] || grant != "propose" && grant != "review" && grant != "integrate" && grant != "advance" {
   19 | 			return errors.New("seatprofile.workflow_grant_invalid")
   20 | 		}
   21 | 		seen[grant] = true
   22 | 	}
   23 | 	return nil
   24 | }
   25 | 
   26 | var workflowSHA = regexp.MustCompile(`^[0-9a-f]{40}$`)
   27 | var workflowItem = regexp.MustCompile(`^[1-9][0-9]*$`)
   28 | 
   29 | // Workflow options deliberately accept only exact, separate long options. No
   30 | // aliases, option abbreviation, editor fallback, URLs or ambient item selection.
   31 | func workflowOptions(args []string, flags, values string) (map[string]string, bool) {
   32 | 	allowedFlags, allowedValues := map[string]bool{}, map[string]bool{}
   33 | 	for _, s := range strings.Fields(flags) {
   34 | 		allowedFlags[s] = true
   35 | 	}
   36 | 	for _, s := range strings.Fields(values) {
   37 | 		allowedValues[s] = true
   38 | 	}
   39 | 	options := map[string]string{}
   40 | 	for i := 0; i < len(args); i++ {
   41 | 		key := args[i]
   42 | 		if _, exists := options[key]; exists {
   43 | 			return nil, false
   44 | 		}
   45 | 		if allowedFlags[key] {
   46 | 			options[key] = "true"
   47 | 			continue
   48 | 		}
   49 | 		if !allowedValues[key] || i+1 == len(args) {
   50 | 			return nil, false
   51 | 		}
   52 | 		i++
   53 | 		if args[i] == "" || strings.HasPrefix(args[i], "-") {
   54 | 			return nil, false
   55 | 		}
   56 | 		options[key] = args[i]
   57 | 	}
   58 | 	return options, true
   59 | }
   60 | 
   61 | func ValidateWorkflowArguments(branch, tool string, args, grants []string) error {
   62 | 	if err := ValidateWorkflowGrants(grants); err != nil {
   63 | 		return err
   64 | 	}
   65 | 	if err := ValidateToolArguments(tool, args); err == nil {
   66 | 		return nil
   67 | 	}
   68 | 	refuse := errors.New("seatprofile.tool_arguments_refused")
   69 | 	if len(args) < 2 || len(args) > 256 {
   70 | 		return refuse
   71 | 	}
   72 | 	for _, arg := range args {
   73 | 		if len(arg) > 16384 || strings.ContainsAny(arg, "\x00\r\n") {
   74 | 			return refuse
   75 | 		}
   76 | 	}
   77 | 	has := func(grant string) bool {
   78 | 		for _, s := range grants {
   79 | 			if s == grant {
   80 | 				return true
   81 | 			}
   82 | 		}
   83 | 		return false
   84 | 	}
   85 | 	if tool == "git" && (has("integrate") || has("advance")) && args[0] == "merge" {
   86 | 		if len(args) == 2 && args[1] == "--abort" {
   87 | 			return nil
   88 | 		}
   89 | 		if len(args) == 4 && args[1] == "--no-ff" && args[2] == "--no-edit" && workflowSHA.MatchString(args[3]) {
   90 | 			return nil
   91 | 		}
   92 | 		return refuse
   93 | 	}
   94 | 	if tool == "git" && has("integrate") {
   95 | 		if args[0] == "rebase" && len(args) == 2 && (workflowSHA.MatchString(args[1]) || args[1] == "--continue" || args[1] == "--abort") {
   96 | 			return nil
   97 | 		}
   98 | 		if args[0] == "cherry-pick" {
   99 | 			if len(args) == 2 && (args[1] == "--abort" || args[1] == "--continue") {
  100 | 				return nil
  101 | 			}
  102 | 			if len(args) == 3 && args[1] == "--no-edit" && workflowSHA.MatchString(args[2]) {
  103 | 				return nil
  104 | 			}
  105 | 		}
  106 | 		return refuse
  107 | 	}
  108 | 	if tool != "gh" {
  109 | 		return refuse
  110 | 	}
  111 | 	command := args[0] + " " + args[1]
  112 | 	if has("propose") && (command == "pr create" || command == "issue create") {
  113 | 		values := "--title --body-file"
  114 | 		flags := ""
  115 | 		if command == "pr create" {
  116 | 			values += " --base --head"
  117 | 			flags = "--draft"
  118 | 		}
  119 | 		opts, ok := workflowOptions(args[2:], flags, values)
  120 | 		if !ok || opts["--title"] == "" || opts["--body-file"] == "" {
  121 | 			return refuse
  122 | 		}
  123 | 		if command == "pr create" && (opts["--head"] != branch || !explicitRef.MatchString(opts["--base"]) || strings.Contains(opts["--base"], "..")) {
  124 | 			return refuse
  125 | 		}
  126 | 		return nil
  127 | 	}
  128 | 	if len(args) < 3 || !workflowItem.MatchString(args[2]) {
  129 | 		return refuse
  130 | 	}
  131 | 	if has("propose") && (command == "pr comment" || command == "issue comment") {
  132 | 		opts, ok := workflowOptions(args[3:], "", "--body-file")
  133 | 		if ok && opts["--body-file"] != "" {
  134 | 			return nil
  135 | 		}
  136 | 	}
  137 | 	if has("review") && command == "pr review" {
  138 | 		opts, ok := workflowOptions(args[3:], "--approve --request-changes --comment", "--body-file --commit")
  139 | 		count := 0
  140 | 		for _, key := range []string{"--approve", "--request-changes", "--comment"} {
  141 | 			if opts[key] != "" {
  142 | 				count++
  143 | 			}
  144 | 		}
  145 | 		if ok && count == 1 && opts["--body-file"] != "" && workflowSHA.MatchString(opts["--commit"]) {
  146 | 			return nil
  147 | 		}
  148 | 	}
  149 | 	if has("integrate") && command == "pr merge" {
  150 | 		opts, ok := workflowOptions(args[3:], "--merge --squash --rebase", "--match-head-commit")
  151 | 		count := 0
  152 | 		for _, key := range []string{"--merge", "--squash", "--rebase"} {
  153 | 			if opts[key] != "" {
  154 | 				count++
  155 | 			}
  156 | 		}
  157 | 		if ok && count == 1 && workflowSHA.MatchString(opts["--match-head-commit"]) {
  158 | 			return nil
  159 | 		}
  160 | 	}
  161 | 	return refuse
  162 | }
  163 | 
  164 | // The gh review command has no commit selector. The wrapper's explicit --commit
  165 | // is compiled to GitHub's commit_id REST field so a concurrent head change cannot
  166 | // silently attach the review to a different revision. No caller-supplied API path
  167 | // or HTTP option reaches this generated command.
  168 | func BoundWorkflowArguments(repository string, args []string) ([]string, error) {
  169 | 	if len(args) < 2 || args[0] != "pr" || args[1] != "review" {
  170 | 		return args, nil
  171 | 	}
  172 | 	if !safeRepositoryPath(repository) || ValidateWorkflowArguments("", "gh", args, []string{"review"}) != nil {
  173 | 		return nil, errors.New("seatprofile.workflow_review_invalid")
  174 | 	}
  175 | 	opts, _ := workflowOptions(args[3:], "--approve --request-changes --comment", "--body-file --commit")
  176 | 	event := "COMMENT"
  177 | 	if opts["--approve"] != "" {
  178 | 		event = "APPROVE"
  179 | 	}
  180 | 	if opts["--request-changes"] != "" {
  181 | 		event = "REQUEST_CHANGES"
  182 | 	}
  183 | 	return []string{"api", "repos/" + repository + "/pulls/" + args[2] + "/reviews", "--method", "POST", "-f", "event=" + event, "-f", "commit_id=" + opts["--commit"], "-F", "body=@" + opts["--body-file"]}, nil
  184 | }
  185 | 
  186 | // A submitted brief/review must already live durably in the assigned repository.
  187 | // No /tmp body, symlink escape, stdin, untracked or edited-after-commit document.
  188 | func (l Loaded) verifyWorkflowBody(ctx context.Context, runner Runner, expected WorkspaceSnapshot, tool string, args []string) error {
  189 | 	if tool != "gh" {
  190 | 		return nil
  191 | 	}
  192 | 	if err := l.verifyWorkflowTarget(ctx, runner, expected, args); err != nil {
  193 | 		return err
  194 | 	}
  195 | 	for i, arg := range args {
  196 | 		if arg != "--body-file" {
  197 | 			continue
  198 | 		}
  199 | 		if i+1 == len(args) {
  200 | 			return errors.New("seatprofile.workflow_body_not_committed")
  201 | 		}
  202 | 		if err := l.VerifyCommittedBody(ctx, runner, expected, args[i+1]); err != nil {
  203 | 			return err
  204 | 		}
  205 | 	}
  206 | 	return nil
  207 | }
  208 | 
  209 | func (l Loaded) VerifyCommittedBody(ctx context.Context, runner Runner, expected WorkspaceSnapshot, path string) error {
  210 | 	_, err := l.ReadCommittedBody(ctx, runner, expected, path)
  211 | 	return err
  212 | }
  213 | 
  214 | // ReadCommittedBody retains the verified bytes for transport, not a mutable path.
  215 | func (l Loaded) ReadCommittedBody(ctx context.Context, runner Runner, expected WorkspaceSnapshot, path string) ([]byte, error) {
  216 | 	if body, err := l.readCommittedBody(ctx, runner, expected, path); err == nil {
  217 | 		return body, nil
  218 | 	}
  219 | 	for _, assigned := range l.BodyWorkspaces {
  220 | 		if assigned.Worktree == expected.Worktree {
  221 | 			continue
  222 | 		}
  223 | 		rel, err := filepath.Rel(assigned.Worktree.Path, path)
  224 | 		if err != nil || rel == ".." || strings.HasPrefix(rel, "../") {
  225 | 			continue
  226 | 		}
  227 | 		current, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: assigned.Worktree.Path, Branch: assigned.Branch}, false)
  228 | 		if err != nil || current.Worktree != assigned.Worktree || current.Repository != assigned.Repository || current.Registration != assigned.Registration || current.RoutingDigest != assigned.RoutingDigest {
  229 | 			return nil, errors.New("seatprofile.workflow_body_workspace_changed")
  230 | 		}
  231 | 		return l.readCommittedBody(ctx, runner, assigned, path)
  232 | 	}
  233 | 	return nil, errors.New("seatprofile.workflow_body_not_committed")
  234 | }
  235 | func (l Loaded) readCommittedBody(ctx context.Context, runner Runner, expected WorkspaceSnapshot, path string) ([]byte, error) {
  236 | 	refuse := errors.New("seatprofile.workflow_body_not_committed")
  237 | 	resolved, err := filepath.EvalSymlinks(path)
  238 | 	if err != nil || !filepath.IsAbs(path) || filepath.Clean(path) != path || resolved != path {
  239 | 		return nil, refuse
  240 | 	}
  241 | 	rel, err := filepath.Rel(expected.Worktree.Path, path)
  242 | 	if err != nil || rel == ".." || strings.HasPrefix(rel, "../") {
  243 | 		return nil, refuse
  244 | 	}
  245 | 	info, err := os.Lstat(path)
  246 | 	if err != nil || !info.Mode().IsRegular() || info.Size() > 4*1024*1024 {
  247 | 		return nil, refuse
  248 | 	}
  249 | 	committed := runner.Run(ctx, l.Profile.Git.Path, []string{"cat-file", "blob", "HEAD:" + filepath.ToSlash(rel)}, l.Profile.Environment(), expected.Worktree.Path)
  250 | 	actual, err := os.ReadFile(path)
  251 | 	if err != nil || committed.Code != 0 || !bytes.Equal(committed.Stdout, actual) {
  252 | 		return nil, refuse
  253 | 	}
  254 | 	return committed.Stdout, nil
  255 | }
  256 | 
  257 | // Pins must name a commit present in this repository and exactly match the ref
  258 | // created by guarded `git fetch origin refs/pull/N/head`. This proves possession
  259 | // and fetched-head agreement, never human inspection or independent approval.
  260 | func (l Loaded) verifyWorkflowTarget(ctx context.Context, runner Runner, expected WorkspaceSnapshot, args []string) error {
  261 | 	if len(args) < 3 || args[0] != "pr" || args[1] != "review" && args[1] != "merge" {
  262 | 		return nil
  263 | 	}
  264 | 	option := "--commit"
  265 | 	if args[1] == "merge" {
  266 | 		option = "--match-head-commit"
  267 | 	}
  268 | 	sha := ""
  269 | 	for i, arg := range args {
  270 | 		if arg == option && i+1 < len(args) {
  271 | 			sha = args[i+1]
  272 | 		}
  273 | 	}
  274 | 	refuse := errors.New("seatprofile.workflow_target_not_fetched")
  275 | 	if !workflowSHA.MatchString(sha) || !workflowItem.MatchString(args[2]) {
  276 | 		return refuse
  277 | 	}
  278 | 	query := func(a ...string) Result {
  279 | 		return runner.Run(ctx, l.Profile.Git.Path, a, l.Profile.Environment(), expected.Worktree.Path)
  280 | 	}
  281 | 	object := query("cat-file", "-t", sha)
  282 | 	if object.Code != 0 || strings.TrimSpace(string(object.Stdout)) != "commit" {
  283 | 		return refuse
  284 | 	}
  285 | 	ref := fmt.Sprintf("refs/zeo/pulls/%s/head", args[2])
  286 | 	fetched := query("rev-parse", "--verify", ref)
  287 | 	if fetched.Code != 0 || strings.TrimSpace(string(fetched.Stdout)) != sha {
  288 | 		return refuse
  289 | 	}
  290 | 	return nil
  291 | }
  292 | 
  293 | // PrepareWorkflowSubmission is the last body read. The caller must submit Body
  294 | // through owned stdin; Args no longer contain any caller body pathname.
  295 | func (l Loaded) PrepareWorkflowSubmission(ctx context.Context, runner Runner, expected WorkspaceSnapshot, repository string, args []string) ([]string, []byte, bool, error) {
  296 | 	if err := l.verifyWorkflowTarget(ctx, runner, expected, args); err != nil {
  297 | 		return nil, nil, false, err
  298 | 	}
  299 | 	var body []byte
  300 | 	found := false
  301 | 	for i, arg := range args {
  302 | 		if arg == "--body-file" {
  303 | 			if found || i+1 == len(args) {
  304 | 				return nil, nil, false, errors.New("seatprofile.workflow_body_not_committed")
  305 | 			}
  306 | 			var err error
  307 | 			body, err = l.ReadCommittedBody(ctx, runner, expected, args[i+1])
  308 | 			if err != nil {
  309 | 				return nil, nil, false, err
  310 | 			}
  311 | 			found = true
  312 | 		}
  313 | 	}
  314 | 	bound, err := BoundWorkflowArguments(repository, args)
  315 | 	if err != nil {
  316 | 		return nil, nil, false, err
  317 | 	}
  318 | 	bound = append([]string(nil), bound...)
  319 | 	if found {
  320 | 		if len(args) > 1 && args[0] == "pr" && args[1] == "review" {
  321 | 			bound[len(bound)-1] = "body=@-"
  322 | 		} else {
  323 | 			for i := range bound {
  324 | 				if bound[i] == "--body-file" {
  325 | 					bound[i+1] = "-"
  326 | 				}
  327 | 			}
  328 | 		}
  329 | 	}
  330 | 	return bound, body, found, nil
  331 | }
````````

## SOURCE internal/seatprofile/workflow_boundary_test.go

Original bytes: 5864; SHA256 `9af6cce612af8bec8cc03b68b4ca577beaab4df0bd08dba4eea179f93d25d1a3`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"bytes"
    5 | 	"context"
    6 | 	"os"
    7 | 	"os/exec"
    8 | 	"path/filepath"
    9 | 	"reflect"
   10 | 	"strings"
   11 | 	"testing"
   12 | )
   13 | 
   14 | func workflowRepo(t *testing.T) (Loaded, WorkspaceSnapshot, func(...string) string) {
   15 | 	t.Helper()
   16 | 	l, _ := fixture(t)
   17 | 	work := filepath.Join(l.Profile.Home, "work")
   18 | 	if err := os.Mkdir(work, 0700); err != nil {
   19 | 		t.Fatal(err)
   20 | 	}
   21 | 	git := func(args ...string) string {
   22 | 		t.Helper()
   23 | 		r := (ExecRunner{}).Run(context.Background(), l.Profile.Git.Path, args, l.Profile.Environment(), work)
   24 | 		if r.Code != 0 {
   25 | 			t.Fatalf("git %v: %s", args, r.Stderr)
   26 | 		}
   27 | 		return strings.TrimSpace(string(r.Stdout))
   28 | 	}
   29 | 	git("init", "-b", "seat/work")
   30 | 	git("remote", "add", "origin", "https://github.com/fixture/repo.git")
   31 | 	if err := os.WriteFile(filepath.Join(work, "body.md"), []byte("Committed A\n"), 0600); err != nil {
   32 | 		t.Fatal(err)
   33 | 	}
   34 | 	git("add", "body.md")
   35 | 	git("commit", "-m", "Base")
   36 | 	w, err := l.Profile.CaptureWorkspace(context.Background(), ExecRunner{}, Workspace{Path: work, Branch: "seat/work"}, true)
   37 | 	if err != nil {
   38 | 		t.Fatal(err)
   39 | 	}
   40 | 	return l, w, git
   41 | }
   42 | 
   43 | func TestSubmissionRetainsCommittedBytesAcrossOriginalReplacement(t *testing.T) {
   44 | 	for _, action := range []string{"issue-create", "pr-create", "issue-comment", "pr-comment", "pr-review"} {
   45 | 		t.Run(action, func(t *testing.T) {
   46 | 			l, w, git := workflowRepo(t)
   47 | 			bodyPath := filepath.Join(w.Worktree.Path, "body.md")
   48 | 			// A local origin fixture exercises the real generated PR fetch argv. No network.
   49 | 			git("update-ref", "refs/pull/4/head", w.Head)
   50 | 			fetch, err := BoundFetchArguments([]string{"fetch", "origin", "refs/pull/4/head"})
   51 | 			if err != nil {
   52 | 				t.Fatal(err)
   53 | 			}
   54 | 			fetch[4] = w.Worktree.Path // replace only the audited transport destination in this fixture
   55 | 			git(fetch...)
   56 | 			args := []string{}
   57 | 			switch action {
   58 | 			case "issue-create":
   59 | 				args = []string{"issue", "create", "--title", "Title"}
   60 | 			case "pr-create":
   61 | 				args = []string{"pr", "create", "--title", "Title", "--base", "main", "--head", "seat/work"}
   62 | 			case "issue-comment":
   63 | 				args = []string{"issue", "comment", "4"}
   64 | 			case "pr-comment":
   65 | 				args = []string{"pr", "comment", "4"}
   66 | 			case "pr-review":
   67 | 				args = []string{"pr", "review", "4", "--approve", "--commit", w.Head}
   68 | 			}
   69 | 			args = append(args, "--body-file", bodyPath)
   70 | 			bound, body, hasBody, err := l.PrepareWorkflowSubmission(context.Background(), ExecRunner{}, w, "fixture/repo", args)
   71 | 			if err != nil || !hasBody {
   72 | 				t.Fatalf("prepare %v", err)
   73 | 			}
   74 | 			input, err := OwnedWorkflowInput(body)
   75 | 			if err != nil {
   76 | 				t.Fatal(err)
   77 | 			}
   78 | 			defer input.Close()
   79 | 			if _, err := os.Stat(input.Name()); !os.IsNotExist(err) {
   80 | 				t.Fatal("transport file remains named")
   81 | 			}
   82 | 			// Deterministic pause at the same boundary as terminalTool before exec.
   83 | 			if err := os.Rename(bodyPath, bodyPath+".old"); err != nil {
   84 | 				t.Fatal(err)
   85 | 			}
   86 | 			if err := os.WriteFile(bodyPath, []byte("Uncommitted B\n"), 0600); err != nil {
   87 | 				t.Fatal(err)
   88 | 			}
   89 | 			if strings.Contains(strings.Join(bound, "\x00"), bodyPath) {
   90 | 				t.Fatal("original pathname reaches transport")
   91 | 			}
   92 | 			// Consumer opens only stdin, as gh --body-file - / api -F body=@- does.
   93 | 			cmd := exec.Command("/bin/cat")
   94 | 			cmd.Stdin = input
   95 | 			got, err := cmd.Output()
   96 | 			if err != nil || !bytes.Equal(got, []byte("Committed A\n")) {
   97 | 				t.Fatalf("submitted %q %v", got, err)
   98 | 			}
   99 | 			last := bound[len(bound)-1]
  100 | 			if last != "-" && last != "body=@-" {
  101 | 				t.Fatal("transport not bound to stdin", bound)
  102 | 			}
  103 | 		})
  104 | 	}
  105 | 	// Body limits exceed pipe capacity: preparation must not wait for a reader.
  106 | 	for _, body := range [][]byte{{}, bytes.Repeat([]byte("x"), 4*1024*1024)} {
  107 | 		input, err := OwnedWorkflowInput(body)
  108 | 		if err != nil {
  109 | 			t.Fatal(err)
  110 | 		}
  111 | 		cmd := exec.Command("/bin/cat")
  112 | 		cmd.Stdin = input
  113 | 		got, err := cmd.Output()
  114 | 		input.Close()
  115 | 		if err != nil || !bytes.Equal(got, body) {
  116 | 			t.Fatal("empty/large stdin mismatch")
  117 | 		}
  118 | 	}
  119 | }
  120 | 
  121 | func TestWorkflowPinsRequireLocalCommitAndExactFetchedPRHead(t *testing.T) {
  122 | 	l, w, git := workflowRepo(t)
  123 | 	verify := func(kind, sha string) error {
  124 | 		args := []string{"pr", kind, "4", "--merge", "--match-head-commit", sha}
  125 | 		if kind == "review" {
  126 | 			args = []string{"pr", "review", "4", "--approve", "--commit", sha, "--body-file", filepath.Join(w.Worktree.Path, "body.md")}
  127 | 		}
  128 | 		return l.VerifyActionWithGrants(context.Background(), ExecRunner{}, w, "gh", args, []string{"review", "integrate"})
  129 | 	}
  130 | 	for _, kind := range []string{"review", "merge"} {
  131 | 		if verify(kind, w.Head) == nil {
  132 | 			t.Fatal("unfetched target accepted")
  133 | 		}
  134 | 		if verify(kind, strings.Repeat("f", 40)) == nil {
  135 | 			t.Fatal("missing commit accepted")
  136 | 		}
  137 | 	}
  138 | 	git("update-ref", "refs/pull/4/head", w.Head)
  139 | 	args, err := BoundFetchArguments([]string{"fetch", "origin", "refs/pull/4/head"})
  140 | 	if err != nil {
  141 | 		t.Fatal(err)
  142 | 	}
  143 | 	want := []string{"fetch", "--no-recurse-submodules", "--no-tags", "--refmap=", "origin", "+refs/pull/4/head:refs/zeo/pulls/4/head"}
  144 | 	if !reflect.DeepEqual(args, want) {
  145 | 		t.Fatal(args)
  146 | 	}
  147 | 	args[4] = w.Worktree.Path
  148 | 	git(args...)
  149 | 	for _, kind := range []string{"review", "merge"} {
  150 | 		if err := verify(kind, w.Head); err != nil {
  151 | 			t.Fatal(err)
  152 | 		}
  153 | 	}
  154 | 	git("commit", "--allow-empty", "-m", "Later")
  155 | 	later := git("rev-parse", "HEAD")
  156 | 	for _, kind := range []string{"review", "merge"} {
  157 | 		if verify(kind, later) == nil {
  158 | 			t.Fatal("unfetched later commit accepted")
  159 | 		}
  160 | 	}
  161 | 	git("update-ref", "refs/pull/4/head", later)
  162 | 	git(args...)
  163 | 	for _, kind := range []string{"review", "merge"} {
  164 | 		if verify(kind, w.Head) == nil {
  165 | 			t.Fatal("stale ancestor accepted")
  166 | 		}
  167 | 		if err := verify(kind, later); err != nil {
  168 | 			t.Fatal(err)
  169 | 		}
  170 | 	}
  171 | 	blob := git("rev-parse", "HEAD:body.md")
  172 | 	git("update-ref", "refs/zeo/pulls/4/head", blob)
  173 | 	for _, kind := range []string{"review", "merge"} {
  174 | 		if verify(kind, blob) == nil {
  175 | 			t.Fatal("noncommit object accepted")
  176 | 		}
  177 | 	}
  178 | }
````````

## SOURCE internal/seatprofile/workflow_input.go

Original bytes: 782; SHA256 `5bdc75b01a0b747482bcd1d52eeb699ef9169c1d053fac2c2989910aa6e16eff`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"errors"
    5 | 	"os"
    6 | )
    7 | 
    8 | // The file is unlinked before writing and only this process's open descriptor
    9 | // survives. gh reads fd 0 after exec; it never reopens the caller's body path.
   10 | // A file, rather than a prefilled pipe, supports the maximum body without blocking.
   11 | func OwnedWorkflowInput(body []byte) (*os.File, error) {
   12 | 	refuse := errors.New("terminal.workflow_input_unavailable")
   13 | 	file, err := os.CreateTemp("", "zeo-workflow-input-*")
   14 | 	if err != nil {
   15 | 		return nil, refuse
   16 | 	}
   17 | 	if err := os.Remove(file.Name()); err != nil {
   18 | 		file.Close()
   19 | 		return nil, refuse
   20 | 	}
   21 | 	if _, err := file.Write(body); err != nil {
   22 | 		file.Close()
   23 | 		return nil, refuse
   24 | 	}
   25 | 	if _, err := file.Seek(0, 0); err != nil {
   26 | 		file.Close()
   27 | 		return nil, refuse
   28 | 	}
   29 | 	return file, nil
   30 | }
````````

## SOURCE internal/seatprofile/workflow_test.go

Original bytes: 5867; SHA256 `bda6e0eeaa1ec86f0338cce096ea300b8028d238c40309876a4ced36cdf34a64`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"reflect"
    8 | 	"strings"
    9 | 	"testing"
   10 | )
   11 | 
   12 | func TestWorkflowPermissionsAreExplicitAndTargetsBound(t *testing.T) {
   13 | 	sha := strings.Repeat("a", 40)
   14 | 	for _, tc := range []struct {
   15 | 		tool, grant string
   16 | 		args        []string
   17 | 	}{
   18 | 		{"git", "integrate", []string{"merge", "--no-ff", "--no-edit", sha}},
   19 | 		{"git", "integrate", []string{"merge", "--abort"}},
   20 | 		{"git", "integrate", []string{"cherry-pick", "--no-edit", sha}},
   21 | 		{"git", "integrate", []string{"cherry-pick", "--continue"}},
   22 | 		{"gh", "propose", []string{"pr", "create", "--title", "Change", "--body-file", "/work/brief.md", "--base", "main", "--head", "seat/work"}},
   23 | 		{"gh", "propose", []string{"issue", "create", "--title", "Brief", "--body-file", "/work/brief.md"}},
   24 | 		{"gh", "propose", []string{"issue", "comment", "602", "--body-file", "/work/brief.md"}},
   25 | 		{"gh", "review", []string{"pr", "review", "4", "--approve", "--commit", sha, "--body-file", "/work/review.md"}},
   26 | 		{"gh", "integrate", []string{"pr", "merge", "4", "--merge", "--match-head-commit", sha}},
   27 | 	} {
   28 | 		if err := ValidateWorkflowArguments("seat/work", tc.tool, tc.args, []string{tc.grant}); err != nil {
   29 | 			t.Fatalf("valid action %v: %v", tc.args, err)
   30 | 		}
   31 | 		if ValidateWorkflowArguments("seat/work", tc.tool, tc.args, nil) == nil {
   32 | 			t.Fatalf("implicit grant %v", tc.args)
   33 | 		}
   34 | 	}
   35 | 	for _, args := range [][]string{
   36 | 		{"pr", "review", "4", "--approve", "--body-file", "/work/r.md"},
   37 | 		{"pr", "review", "https://github.com/foreign/repo/pull/4", "--approve", "--commit", sha, "--body-file", "/work/r.md"},
   38 | 		{"pr", "review", "4", "--approve", "--comment", "--commit", sha, "--body-file", "/work/r.md"},
   39 | 		{"pr", "review", "4", "--approve", "--commit", sha, "--body-file", "/work/r.md", "--repo", "foreign/repo"},
   40 | 		{"pr", "merge", "4", "--merge", "--match-head-commit", sha, "--admin"},
   41 | 		{"pr", "merge", "4", "--merge", "--match-head-commit", "HEAD"},
   42 | 		{"pr", "merge", "4", "--merge", "--match-head-commit", sha, "--delete-branch"},
   43 | 		{"pr", "create", "--title", "Change", "--body-file", "/work/b.md", "--base", "main", "--head", "foreign:other"},
   44 | 		{"issue", "create", "--title", "Brief", "--body-file", "/work/b.md", "--title", "Duplicate"},
   45 | 		{"issue", "create", "--title", "Brief", "--body-f", "/work/b.md"},
   46 | 		{"api", "repos/o/r/pulls/1/reviews", "--method", "POST"},
   47 | 	} {
   48 | 		if ValidateWorkflowArguments("seat/work", "gh", args, []string{"propose", "review", "integrate"}) == nil {
   49 | 			t.Fatalf("escape accepted %v", args)
   50 | 		}
   51 | 	}
   52 | 	for _, grants := range [][]string{{"master"}, {"review", "review"}, {"all"}} {
   53 | 		if ValidateWorkflowArguments("seat/work", "git", []string{"status"}, grants) == nil {
   54 | 			t.Fatal("invalid grant accepted")
   55 | 		}
   56 | 	}
   57 | 	args := []string{"pr", "review", "4", "--approve", "--commit", sha, "--body-file", "/work/review.md"}
   58 | 	got, err := BoundWorkflowArguments("owner/repo", args)
   59 | 	want := []string{"api", "repos/owner/repo/pulls/4/reviews", "--method", "POST", "-f", "event=APPROVE", "-f", "commit_id=" + sha, "-F", "body=@/work/review.md"}
   60 | 	if err != nil || !reflect.DeepEqual(got, want) {
   61 | 		t.Fatalf("review target not pinned: %v %v", got, err)
   62 | 	}
   63 | }
   64 | 
   65 | func TestWorkflowRequiresCommittedBodyAndPreservesWorkspace(t *testing.T) {
   66 | 	l, _ := fixture(t)
   67 | 	ctx, runner := context.Background(), ExecRunner{}
   68 | 	work := filepath.Join(l.Profile.Home, "work")
   69 | 	if err := os.Mkdir(work, 0700); err != nil {
   70 | 		t.Fatal(err)
   71 | 	}
   72 | 	git := func(args ...string) string {
   73 | 		t.Helper()
   74 | 		r := runner.Run(ctx, l.Profile.Git.Path, args, l.Profile.Environment(), work)
   75 | 		if r.Code != 0 {
   76 | 			t.Fatalf("fixture git %v failed", args)
   77 | 		}
   78 | 		return strings.TrimSpace(string(r.Stdout))
   79 | 	}
   80 | 	git("init", "-b", "seat/work")
   81 | 	git("remote", "add", "origin", "https://github.com/fixture/repo.git")
   82 | 	body := filepath.Join(work, "brief.md")
   83 | 	if err := os.WriteFile(body, []byte("Committed proposal\n"), 0600); err != nil {
   84 | 		t.Fatal(err)
   85 | 	}
   86 | 	git("add", "--", "brief.md")
   87 | 	git("commit", "-m", "Brief", "--", "brief.md")
   88 | 	expected, err := l.Profile.CaptureWorkspace(ctx, runner, Workspace{Path: work, Branch: "seat/work"}, true)
   89 | 	if err != nil {
   90 | 		t.Fatal(err)
   91 | 	}
   92 | 	args := []string{"issue", "create", "--title", "Brief", "--body-file", body}
   93 | 	verify := func() error { return l.VerifyActionWithGrants(ctx, runner, expected, "gh", args, []string{"propose"}) }
   94 | 	if err := verify(); err != nil {
   95 | 		t.Fatal("committed body refused", err)
   96 | 	}
   97 | 	if err := os.WriteFile(body, []byte("Changed\n"), 0600); err != nil {
   98 | 		t.Fatal(err)
   99 | 	}
  100 | 	if verify() == nil {
  101 | 		t.Fatal("uncommitted brief accepted")
  102 | 	}
  103 | 	git("update-index", "--assume-unchanged", "--", "brief.md")
  104 | 	if verify() == nil {
  105 | 		t.Fatal("index-hidden uncommitted brief accepted")
  106 | 	}
  107 | 	git("update-index", "--no-assume-unchanged", "--", "brief.md")
  108 | 	git("checkout", "--", "brief.md")
  109 | 	alias := filepath.Join(work, "alias.md")
  110 | 	if err := os.Symlink(body, alias); err != nil {
  111 | 		t.Fatal(err)
  112 | 	}
  113 | 	args[len(args)-1] = alias
  114 | 	if verify() == nil {
  115 | 		t.Fatal("symlink body accepted")
  116 | 	}
  117 | 	args[len(args)-1] = filepath.Join(l.Profile.Home, "outside.md")
  118 | 	if err := os.WriteFile(args[len(args)-1], []byte("Outside"), 0600); err != nil {
  119 | 		t.Fatal(err)
  120 | 	}
  121 | 	if verify() == nil {
  122 | 		t.Fatal("outside brief accepted")
  123 | 	}
  124 | 	args[len(args)-1] = body
  125 | 	git("checkout", "-b", "unassigned")
  126 | 	if verify() == nil {
  127 | 		t.Fatal("wrong branch accepted")
  128 | 	}
  129 | 	git("commit", "--allow-empty", "-m", "Integration input")
  130 | 	head := git("rev-parse", "HEAD")
  131 | 	git("checkout", "seat/work")
  132 | 	merge := []string{"merge", "--no-ff", "--no-edit", head}
  133 | 	if err := l.VerifyActionWithGrants(ctx, runner, expected, "git", merge, []string{"integrate"}); err != nil {
  134 | 		t.Fatal(err)
  135 | 	}
  136 | 	git(merge...)
  137 | 	if git("branch", "--show-current") != "seat/work" {
  138 | 		t.Fatal("integration changed assignment")
  139 | 	}
  140 | 	if err := verify(); err != nil {
  141 | 		t.Fatal("integration broke body/workspace verification", err)
  142 | 	}
  143 | }
````````

## SOURCE internal/seatprofile/workspace.go

Original bytes: 7245; SHA256 `3184dc825a581a4e1a21578359bbacef7769fca9656ba66e5046c9a643294d14`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"errors"
    6 | 	"net/url"
    7 | 	"path/filepath"
    8 | 	"regexp"
    9 | 	"strings"
   10 | )
   11 | 
   12 | var repositoryPath = regexp.MustCompile(`^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$`)
   13 | 
   14 | type Workspace struct {
   15 | 	Path   string `json:"path"`
   16 | 	Branch string `json:"branch"`
   17 | 	Head   string `json:"head,omitempty"`
   18 | }
   19 | 
   20 | // VerifyWorkspace checks the actual checkout and local/worktree Git configuration
   21 | // with the same environment used by the child. An optional Head pins launch to a
   22 | // reviewed revision; later explicit actions may omit Head but still bind Branch.
   23 | func (p Profile) VerifyWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) error {
   24 | 	return p.verifyWorkspace(ctx, runner, workspace, clean, false)
   25 | }
   26 | 
   27 | func (p Profile) verifyWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean, allowRebase bool) error {
   28 | 	if runner == nil || workspace.Branch == "" || workspace.Branch == "main" || workspace.Branch == "master" || !singleLine(workspace.Branch) {
   29 | 		return errors.New("seatprofile.workspace_branch_invalid")
   30 | 	}
   31 | 	if err := validatePath(workspace.Path, true, false, false); err != nil {
   32 | 		return errors.New("seatprofile.workspace_unsafe")
   33 | 	}
   34 | 	git := func(args ...string) (string, error) {
   35 | 		result := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
   36 | 		if result.Code != 0 {
   37 | 			return "", errors.New("seatprofile.workspace_query_failed")
   38 | 		}
   39 | 		return string(result.Stdout), nil
   40 | 	}
   41 | 	// Audit before status: a local fsmonitor command could otherwise execute
   42 | 	// while merely checking whether the checkout is clean.
   43 | 	scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
   44 | 	if err != nil {
   45 | 		return err
   46 | 	}
   47 | 	for _, scope := range scopes {
   48 | 		config, err := git("config", scope, "--no-includes", "--null", "--list")
   49 | 		if err != nil {
   50 | 			return err
   51 | 		}
   52 | 		if err := p.validateGitConfig(config); err != nil {
   53 | 			return err
   54 | 		}
   55 | 	}
   56 | 	top, err := git("rev-parse", "--show-toplevel")
   57 | 	if err != nil || strings.TrimSuffix(top, "\n") != workspace.Path {
   58 | 		return errors.New("seatprofile.workspace_root_mismatch")
   59 | 	}
   60 | 	branch, err := git("symbolic-ref", "--quiet", "--short", "HEAD")
   61 | 	rebasing := err != nil && allowRebase && !clean && p.assignedRebase(ctx, runner, workspace)
   62 | 	if rebasing {
   63 | 		branch, err = workspace.Branch, nil
   64 | 	}
   65 | 	if err != nil || strings.TrimSuffix(branch, "\n") != workspace.Branch {
   66 | 		return errors.New("seatprofile.workspace_branch_mismatch")
   67 | 	}
   68 | 	registrations, err := git("worktree", "list", "--porcelain", "-z")
   69 | 	if err != nil {
   70 | 		return err
   71 | 	}
   72 | 	matches := 0
   73 | 	for _, registration := range strings.Split(registrations, "\x00\x00") {
   74 | 		fields := strings.Split(registration, "\x00")
   75 | 		for _, field := range fields {
   76 | 			if field == "branch refs/heads/"+workspace.Branch && fields[0] != "worktree "+workspace.Path {
   77 | 				return errors.New("seatprofile.workspace_branch_shared")
   78 | 			}
   79 | 		}
   80 | 		if len(fields) > 0 && fields[0] == "worktree "+workspace.Path {
   81 | 			registeredBranch := ""
   82 | 			for _, field := range fields {
   83 | 				if strings.HasPrefix(field, "branch ") {
   84 | 					registeredBranch = strings.TrimPrefix(field, "branch ")
   85 | 				}
   86 | 			}
   87 | 			if registeredBranch != "refs/heads/"+workspace.Branch && !(rebasing && registeredBranch == "" && strings.Contains("\x00"+registration+"\x00", "\x00detached\x00")) {
   88 | 				return errors.New("seatprofile.workspace_registration_mismatch")
   89 | 			}
   90 | 			matches++
   91 | 		}
   92 | 	}
   93 | 	if matches != 1 {
   94 | 		return errors.New("seatprofile.workspace_registration_mismatch")
   95 | 	}
   96 | 	if workspace.Head != "" {
   97 | 		head, err := git("rev-parse", "--verify", "HEAD")
   98 | 		if err != nil || strings.TrimSuffix(head, "\n") != workspace.Head {
   99 | 			return errors.New("seatprofile.workspace_head_mismatch")
  100 | 		}
  101 | 	}
  102 | 	if clean {
  103 | 		status, err := git("status", "--porcelain", "--untracked-files=all")
  104 | 		if err != nil || status != "" {
  105 | 			return errors.New("seatprofile.workspace_dirty")
  106 | 		}
  107 | 	}
  108 | 	for _, kind := range []string{"GIT_AUTHOR_IDENT", "GIT_COMMITTER_IDENT"} {
  109 | 		ident, err := git("var", kind)
  110 | 		if err != nil || !strings.HasPrefix(ident, p.AuthorName+" <"+p.AuthorEmail+"> ") {
  111 | 			return errors.New("seatprofile.authorship_mismatch")
  112 | 		}
  113 | 	}
  114 | 	return nil
  115 | }
  116 | 
  117 | func (p Profile) validateGitConfig(config string) error {
  118 | 	for _, record := range strings.Split(config, "\x00") {
  119 | 		if record == "" {
  120 | 			continue
  121 | 		}
  122 | 		key, value, _ := strings.Cut(record, "\n")
  123 | 		key = strings.ToLower(key)
  124 | 		// Includes and authentication-affecting local values are refused, even if
  125 | 		// command-scope settings would currently mask them. No value enters errors.
  126 | 		if strings.HasPrefix(key, "include.") || strings.HasPrefix(key, "includeif.") || strings.HasPrefix(key, "url.") || strings.HasPrefix(key, "credential.") || strings.HasPrefix(key, "http.") || strings.HasPrefix(key, "https.") || strings.HasPrefix(key, "protocol.") || key == "core.sshcommand" || key == "core.gitproxy" || key == "core.askpass" || key == "core.fsmonitor" {
  127 | 			return errors.New("seatprofile.git_auth_override_refused")
  128 | 		}
  129 | 		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".push") || strings.HasSuffix(key, ".mirror") && value != "false" || strings.HasSuffix(key, ".proxy") || strings.HasSuffix(key, ".receivepack") || strings.HasSuffix(key, ".uploadpack")) {
  130 | 			return errors.New("seatprofile.git_push_configuration_refused")
  131 | 		}
  132 | 		if strings.HasPrefix(key, "rebase.") || strings.HasPrefix(key, "sequence.") || strings.HasPrefix(key, "filter.") || key == "diff.external" || strings.HasPrefix(key, "diff.") && (strings.HasSuffix(key, ".command") || strings.HasSuffix(key, ".textconv")) || key == "core.editor" || key == "core.pager" || strings.HasPrefix(key, "pager.") || strings.HasPrefix(key, "merge.") && strings.HasSuffix(key, ".driver") {
  133 | 			return errors.New("seatprofile.git_program_configuration_refused")
  134 | 		}
  135 | 		if strings.HasPrefix(key, "gpg.") || key == "commit.gpgsign" && value != "false" || key == "tag.gpgsign" && value != "false" || strings.HasPrefix(key, "user.signingkey") {
  136 | 			return errors.New("seatprofile.signing_policy_unsupported")
  137 | 		}
  138 | 		if strings.HasPrefix(key, "remote.") && (strings.HasSuffix(key, ".url") || strings.HasSuffix(key, ".pushurl")) && !p.allowedRemote(value) {
  139 | 			return errors.New("seatprofile.git_remote_refused")
  140 | 		}
  141 | 	}
  142 | 	return nil
  143 | }
  144 | 
  145 | func (p Profile) allowedRemote(value string) bool {
  146 | 	if !singleLine(value) {
  147 | 		return false
  148 | 	}
  149 | 	for _, host := range []string{"github.com", p.SSHRemoteHost} {
  150 | 		prefix := "git@" + host + ":"
  151 | 		if strings.HasPrefix(value, prefix) {
  152 | 			return safeRepositoryPath(strings.TrimPrefix(value, prefix))
  153 | 		}
  154 | 	}
  155 | 	u, err := url.Parse(value)
  156 | 	if err != nil || u.RawQuery != "" || u.Fragment != "" || u.RawPath != "" || u.Opaque != "" {
  157 | 		return false
  158 | 	}
  159 | 	if u.Scheme == "https" {
  160 | 		return u.Host == "github.com" && u.User == nil && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
  161 | 	}
  162 | 	if u.Scheme == "ssh" {
  163 | 		return (u.Host == "github.com" || u.Host == p.SSHRemoteHost) && u.User != nil && u.User.String() == "git" && safeRepositoryPath(strings.TrimPrefix(u.Path, "/"))
  164 | 	}
  165 | 	return false
  166 | }
  167 | 
  168 | func safeRepositoryPath(path string) bool {
  169 | 	return repositoryPath.MatchString(path) && filepath.Clean(path) == path && !strings.HasPrefix(path, "../") && !strings.HasSuffix(path, "/..") && !strings.HasPrefix(path, "./") && !strings.HasSuffix(path, "/.")
  170 | }
````````

## SOURCE internal/seatprofile/workspace_identity.go

Original bytes: 6208; SHA256 `39e8745a1dc7b065264a489cdbabaeeaaf361326bbd74eca5dab33fd21694ea3`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"encoding/json"
    6 | 	"errors"
    7 | 	"os"
    8 | 	"path/filepath"
    9 | 	"sort"
   10 | 	"strings"
   11 | 	"syscall"
   12 | )
   13 | 
   14 | type DirectoryIdentity struct {
   15 | 	Path   string `json:"path"`
   16 | 	Device uint64 `json:"device"`
   17 | 	Inode  uint64 `json:"inode"`
   18 | }
   19 | 
   20 | type WorkspaceSnapshot struct {
   21 | 	Worktree      DirectoryIdentity `json:"worktree"`
   22 | 	Repository    DirectoryIdentity `json:"repository"`
   23 | 	Registration  DirectoryIdentity `json:"registration"`
   24 | 	Branch        string            `json:"branch"`
   25 | 	Head          string            `json:"head"`
   26 | 	StatusDigest  string            `json:"status_digest"`
   27 | 	RoutingDigest string            `json:"routing_digest"`
   28 | 	Operation     string            `json:"operation,omitempty"`
   29 | }
   30 | 
   31 | func (w WorkspaceSnapshot) Digest() string {
   32 | 	data, _ := json.Marshal(w)
   33 | 	return digest(data)
   34 | }
   35 | 
   36 | func (w WorkspaceSnapshot) ReservationKey() string {
   37 | 	// Worktree directory identity survives a path rename, but a new repository
   38 | 	// copied into the old path has a different filesystem identity.
   39 | 	identity := struct {
   40 | 		Device uint64
   41 | 		Inode  uint64
   42 | 	}{w.Worktree.Device, w.Worktree.Inode}
   43 | 	data, _ := json.Marshal(identity)
   44 | 	return digest(data)
   45 | }
   46 | 
   47 | func (p Profile) CaptureWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean bool) (WorkspaceSnapshot, error) {
   48 | 	return p.captureWorkspace(ctx, runner, workspace, clean, false)
   49 | }
   50 | 
   51 | func (p Profile) captureWorkspace(ctx context.Context, runner Runner, workspace Workspace, clean, allowRebase bool) (WorkspaceSnapshot, error) {
   52 | 	// The bracketed reads below enforce cleanliness; do not perform a third
   53 | 	// full-tree status walk in the structural/configuration preflight.
   54 | 	if err := p.verifyWorkspace(ctx, runner, workspace, false, allowRebase && !clean); err != nil {
   55 | 		return WorkspaceSnapshot{}, err
   56 | 	}
   57 | 	read := func() (WorkspaceSnapshot, error) {
   58 | 		query := func(args ...string) (string, error) {
   59 | 			r := runner.Run(ctx, p.Git.Path, args, p.Environment(), workspace.Path)
   60 | 			if r.Code != 0 {
   61 | 				return "", errors.New("seatprofile.workspace_query_failed")
   62 | 			}
   63 | 			return strings.TrimSuffix(string(r.Stdout), "\n"), nil
   64 | 		}
   65 | 		work, err := directoryIdentity(workspace.Path)
   66 | 		if err != nil {
   67 | 			return WorkspaceSnapshot{}, err
   68 | 		}
   69 | 		common, err := query("rev-parse", "--git-common-dir")
   70 | 		if err != nil {
   71 | 			return WorkspaceSnapshot{}, err
   72 | 		}
   73 | 		if !filepath.IsAbs(common) {
   74 | 			common = filepath.Join(workspace.Path, common)
   75 | 		}
   76 | 		repo, err := directoryIdentity(common)
   77 | 		if err != nil {
   78 | 			return WorkspaceSnapshot{}, err
   79 | 		}
   80 | 		gitdir, err := query("rev-parse", "--absolute-git-dir")
   81 | 		if err != nil {
   82 | 			return WorkspaceSnapshot{}, err
   83 | 		}
   84 | 		registration, err := directoryIdentity(gitdir)
   85 | 		if err != nil {
   86 | 			return WorkspaceSnapshot{}, err
   87 | 		}
   88 | 		branch, err := query("symbolic-ref", "--quiet", "--short", "HEAD")
   89 | 		operation := ""
   90 | 		if err != nil && allowRebase && !clean && p.assignedRebase(ctx, runner, workspace) {
   91 | 			branch, err, operation = workspace.Branch, nil, "REBASE"
   92 | 		}
   93 | 		if err != nil {
   94 | 			return WorkspaceSnapshot{}, err
   95 | 		}
   96 | 		head, err := query("rev-parse", "--verify", "HEAD")
   97 | 		if err != nil {
   98 | 			return WorkspaceSnapshot{}, err
   99 | 		}
  100 | 		status, err := query("status", "--porcelain", "--untracked-files=all")
  101 | 		if err != nil {
  102 | 			return WorkspaceSnapshot{}, err
  103 | 		}
  104 | 		if branch != workspace.Branch || (workspace.Head != "" && head != workspace.Head) || (clean && status != "") {
  105 | 			return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed")
  106 | 		}
  107 | 		routes := []string{}
  108 | 		scopes, err := p.gitConfigScopes(ctx, runner, workspace.Path)
  109 | 		if err != nil {
  110 | 			return WorkspaceSnapshot{}, err
  111 | 		}
  112 | 		for _, scope := range scopes {
  113 | 			config, err := query("config", scope, "--no-includes", "--null", "--list")
  114 | 			if err != nil {
  115 | 				return WorkspaceSnapshot{}, err
  116 | 			}
  117 | 			if err := p.validateGitConfig(config); err != nil {
  118 | 				return WorkspaceSnapshot{}, err
  119 | 			}
  120 | 			for _, record := range strings.Split(config, "\x00") {
  121 | 				key, _, _ := strings.Cut(record, "\n")
  122 | 				key = strings.ToLower(key)
  123 | 				if strings.HasPrefix(key, "remote.") {
  124 | 					routes = append(routes, scope+"\x00"+record)
  125 | 				}
  126 | 			}
  127 | 		}
  128 | 		sort.Strings(routes)
  129 | 		return WorkspaceSnapshot{Operation: operation, Worktree: work, Repository: repo, Registration: registration, Branch: branch, Head: head, StatusDigest: digest([]byte(status)), RoutingDigest: digest([]byte(strings.Join(routes, "\x00")))}, nil
  130 | 	}
  131 | 	before, err := read()
  132 | 	if err != nil {
  133 | 		return WorkspaceSnapshot{}, err
  134 | 	}
  135 | 	after, err := read()
  136 | 	if err != nil || before != after {
  137 | 		return WorkspaceSnapshot{}, errors.New("seatprofile.workspace_changed_during_observation")
  138 | 	}
  139 | 	return after, nil
  140 | }
  141 | 
  142 | func directoryIdentity(path string) (DirectoryIdentity, error) {
  143 | 	if err := validatePath(path, true, false, false); err != nil {
  144 | 		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unsafe")
  145 | 	}
  146 | 	info, err := os.Stat(path)
  147 | 	if err != nil {
  148 | 		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
  149 | 	}
  150 | 	stat, ok := info.Sys().(*syscall.Stat_t)
  151 | 	if !ok {
  152 | 		return DirectoryIdentity{}, errors.New("seatprofile.workspace_identity_unavailable")
  153 | 	}
  154 | 	return DirectoryIdentity{Path: path, Device: uint64(stat.Dev), Inode: uint64(stat.Ino)}, nil
  155 | }
  156 | 
  157 | // OpenDirectory pins the final cwd to a checked descriptor. It does not turn
  158 | // same-UID writers into an OS security boundary or lock repository contents.
  159 | func (w WorkspaceSnapshot) OpenDirectory() (*os.File, error) {
  160 | 	for _, expected := range []DirectoryIdentity{w.Worktree, w.Repository, w.Registration} {
  161 | 		current, err := directoryIdentity(expected.Path)
  162 | 		if err != nil || current != expected {
  163 | 			return nil, errors.New("seatprofile.workspace_identity_changed")
  164 | 		}
  165 | 	}
  166 | 	file, err := os.Open(w.Worktree.Path)
  167 | 	if err != nil {
  168 | 		return nil, errors.New("seatprofile.workspace_identity_unavailable")
  169 | 	}
  170 | 	info, err := file.Stat()
  171 | 	if err != nil {
  172 | 		file.Close()
  173 | 		return nil, errors.New("seatprofile.workspace_identity_unavailable")
  174 | 	}
  175 | 	stat, ok := info.Sys().(*syscall.Stat_t)
  176 | 	if !ok || !info.IsDir() || uint64(stat.Dev) != w.Worktree.Device || uint64(stat.Ino) != w.Worktree.Inode {
  177 | 		file.Close()
  178 | 		return nil, errors.New("seatprofile.workspace_identity_changed")
  179 | 	}
  180 | 	return file, nil
  181 | }
````````

## SOURCE internal/seatprofile/workspace_identity_test.go

Original bytes: 1663; SHA256 `e513c4cb223ab7592ef250e5d439bdf5abfd8bb7b584f3b247a6297c523f98bf`.

````````text
    1 | package seatprofile
    2 | 
    3 | import (
    4 | 	"context"
    5 | 	"os"
    6 | 	"path/filepath"
    7 | 	"testing"
    8 | )
    9 | 
   10 | func TestWorkspaceSnapshotRejectsSamePathReplacementIdentity(t *testing.T) {
   11 | 	l, _ := fixture(t)
   12 | 	p := l.Profile
   13 | 	runner := ExecRunner{}
   14 | 	ctx := context.Background()
   15 | 	root := filepath.Join(p.Home, "checkout")
   16 | 	if err := os.Mkdir(root, 0o700); err != nil {
   17 | 		t.Fatal(err)
   18 | 	}
   19 | 	git := func(cwd string, args ...string) {
   20 | 		t.Helper()
   21 | 		if r := runner.Run(ctx, p.Git.Path, args, p.Environment(), cwd); r.Code != 0 {
   22 | 			t.Fatalf("git fixture failed: %v", args)
   23 | 		}
   24 | 	}
   25 | 	git(root, "init", "-b", "principal/test")
   26 | 	git(root, "commit", "--allow-empty", "-m", "Initial snapshot")
   27 | 	w := Workspace{Path: root, Branch: "principal/test"}
   28 | 	before, err := p.CaptureWorkspace(ctx, runner, w, true)
   29 | 	if err != nil {
   30 | 		t.Fatal(err)
   31 | 	}
   32 | 	again, err := p.CaptureWorkspace(ctx, runner, w, true)
   33 | 	if err != nil || before != again {
   34 | 		t.Fatal("stable snapshot changed", err)
   35 | 	}
   36 | 	moved := filepath.Join(p.Home, "moved")
   37 | 	if err := os.Rename(root, moved); err != nil {
   38 | 		t.Fatal(err)
   39 | 	}
   40 | 	git(p.Home, "clone", moved, root)
   41 | 	git(root, "remote", "remove", "origin")
   42 | 	after, err := p.CaptureWorkspace(ctx, runner, w, true)
   43 | 	if err != nil {
   44 | 		t.Fatal(err)
   45 | 	}
   46 | 	if before.Head != after.Head || before.Branch != after.Branch || before.StatusDigest != after.StatusDigest {
   47 | 		t.Fatal("fixture did not preserve branch/head/status")
   48 | 	}
   49 | 	if file, err := before.OpenDirectory(); err == nil {
   50 | 		file.Close()
   51 | 		t.Fatal("replaced directory opened by stale snapshot")
   52 | 	}
   53 | 	if before.Digest() == after.Digest() || before.ReservationKey() == after.ReservationKey() {
   54 | 		t.Fatal("replacement checkout inherited original identity")
   55 | 	}
   56 | }
````````

## Reporting worktree readback (original session checkout)

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
