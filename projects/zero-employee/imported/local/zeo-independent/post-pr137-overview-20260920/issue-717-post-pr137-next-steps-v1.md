# Issue717 — next steps after PR137 merge

Prepared2026-09-20. This is an execution overview under the existing rulings, not a request to reconsider accepted source or repeat its qualification. Latest direction: https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5750350448 .

## Verified starting point

PR137 merged at **6f26535b63460b25665f5b4ea17f1dcd72e05b35**, now origin/main, at2026-09-20T14:16:51Z. The reviewer rodriveracom approved its exact source head3ce22ae73ad5207f599b7a7284351188c9877416 before merge (pr137.json and reviews137.json below). Its receipt-bound App check succeeded: https://github.com/rodriveracom/zero-employee/runs/106088348133 . PR132 remains OPEN and APPROVED atd5b9285caadd490269af2c8bd6b7fbbbfee8d72b; it has not been silently moved.

All five bootstrap policies are installed and unrevoked (bootstrap-inventory.json below). The governing REVOKE-10 deadline is **2026-10-03T00:00:00Z**. Three older policy documents have later times that day; those timestamps do not extend the ruling's midnight deadline. Expiry remains the fail-safe, not a reason to skip revocation when the controller is live.

## Ordered execution and ownership

1. **Codex: qualify and pin the merged-main binary.** Use a new clean worktree at6f26535b, the trusted existing dispatcher and the isolated zeoci full gate. Retain the signed receipt, source/log digests and binary artifact hash, and verify vcs.revision equals this merge and vcs.modified is false. The earlier aa59e044 binary does not stand in for this build. No candidate build or tests run on the host. This is the next agent execution task.

2. **Codex: derive the new venue document from that qualified binary and real inputs.** Re-resolve the control port file with realpath; the currently verified path is /Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config and the separate control_port_source_root is /Volumes/ZeoCI20260914/runtime-ci/colima. Storage.ColimaHome is the new /Volumes/ZeoOrg20260920/runtime-ci/colima. Keep the control home read-only, and admit exactly runtime repo2 and org repo3 with the new pool. The initial derivation may be a non-installable draft: volume UUID, newly allocated agent ID, environment digest, actual host/guest pins and clock evidence are **UNKNOWN until the corresponding operator steps produce them**. Final validation/install waits for those facts; no placeholder is presented as a real pin.

   **Operator dependencies for this document:** decide capacity for the proposed new4CPU/8GiB VM and128GiB sparse volume, then execute the reviewed provisioning and credential blocks. The capacity decision is the first operator step after the merge and can proceed while Codex qualifies the binary. Provision only the new venue, install its clock-custody drop-in, retain the900second zero-regression/capability/NTP evidence and restart recheck, and create/place the new agent credential without exposing it. Codex prepares the complete bounded scripts and reads retained outputs directly. Actual capacity, provisioning and credentials remain R11 operator acts. No DuckTyper guest, token, policy or claim is reused or changed.

3. **Codex: perform R15's PR132 reconciliation after the binary/document derivation.** Merge the current verified main into the existing approved PR132 branch without rewriting history. Its only delta beyond approved d5b9285c must be that merge; extra source edits reopen review. Run a fresh full isolated gate on the descendant, reconcile its receipt/source/log, fast-forward publish through the trusted publisher, and update PR132's description and exact-head evidence. The resulting head becomes the first standing-controller attestation target. A merge conflict that requires additional behavior changes will be reported, not disguised as a merge-only update. September27 fallback remains as ruled against the head current then.

4. **Codex prepares configuration; operator grants authority and activates.** Finalize and validate the worker/local/server/lifecycle documents against the new binary and actual venue facts, then perform the permitted runtime configuration installs. Prepare the exact standing publisher document with a30day lifetime from its actual installation, and schedule its first renewal at SOW02 opening. The operator performs publisher-authority installation and the reviewed worker/controller launchctl/first-Serve acts. Resolve required pinned execution-artifact availability before claiming readiness; no artifacts are taken from DuckTyper's VM. Each block has explicit prerequisites/readbacks; mismatches retain evidence and stop that block instead of triggering a blind retry.

5. **Codex: prove readiness and first unattended attestation.** Independently verify host/guest executable pins, the new worker's own claim, exact labels, fresh authenticated contact and scheduling enabled by Serve. Observe a real runtime pipeline assigned to the new agent and verify the distinct-pool exclusion for DuckTyper. [Pipeline45](https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/45/1) is recorded as EXPECTED_PENDING and is the current READINESS-07 candidate, not a merge failure; recheck its actual state when the venue is live. Then observe the standing controller discover/qualify the new PR132 head and post App4796237 success unattended, with exact source/receipt/log/check readback. A supported retained ci server request may trigger discovery; no handcrafted check substitutes for this proof.

6. **Operator revokes; Codex verifies and closes.** After the standing controller is demonstrably live, operator revokes all five bootstrap policies under REVOKE-10. Codex independently verifies the revocation records and refusal of subsequent use, reconciles the final PR132 lifecycle, and assembles SOW01 shipment evidence. Neither a merged PR nor an installed service alone is SOW01 SHIPPED. The Oct3midnight deadline stays visible throughout the provisioning/controller sequence.

7. **Codex: open SOW02, then handle issue719.** Carry forward the existing queue, including F13 DuckTyper clock custody, F14 a supported held exit, F15 shared-venue lint, F17 singleton control-home separation, N6 one consolidated liveBoundary, mechanical clock admission and the standing-publisher renewal. The org workflow counterpart30db0cc6 and its image preparation/qualification remain after venue-live, off SOW01's critical path. Once SOW01 is SHIPPED and SOW02 is underway, re-read and execute the latest scope of [issue719 — Adopt roborev review orchestration patterns within runtime owned CI and PR lifecycle](https://github.com/rodriveracom/org-zeroemployeeorg/issues/719).

## Reporting and decision boundaries

Codex owns qualification, receipt reconciliation, configuration authoring, PR updates and receipt-gated publication. Those are not terminal tasks to hand back to the operator. R11's capacity/provisioning/credential, authority, activation and revocation rows remain explicit; independent GitHub review stays in the reviewer seat. The operator need not relay files or logs Codex can read on mac-mini. Elders receive milestones, concrete deviations and downloadable flat Markdown evidence on717. No new ruling is requested by this overview.

No post-merge binary qualification, venue provisioning, PR132 source change, activation or revocation is claimed in this overview; those are the work ahead.

## pr137.json

SHA256 023e2705af1429526a0497d3c818fefd45e2b76bced8836b6341fff02109d0df

```text
pr137.json:1: {"headRefOid":"3ce22ae73ad5207f599b7a7284351188c9877416","mergeCommit":{"oid":"6f26535b63460b25665f5b4ea17f1dcd72e05b35"},"mergedAt":"2026-09-20T14:16:51Z","state":"MERGED"}
```

## reviews137.json

SHA256 ad174bf9a6630ad2f5e1b661ff0d3803e1aea4e40c93655b29c77a0124882c19

```text
reviews137.json:1: [{"id":5260482829,"node_id":"PRR_kwDOTyiKvc8AAAABOYyZDQ","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"body":"","state":"DISMISSED","html_url":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260482829","pull_request_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137","author_association":"OWNER","_links":{"html":{"href":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260482829"},"pull_request":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137"}},"submitted_at":"2026-09-20T11:40:35Z","commit_id":"da801d1116b5d978dd66c15383ceda0bf6362443"},{"id":5260796420,"node_id":"PRR_kwDOTyiKvc8AAAABOZFiBA","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"body":"","state":"APPROVED","html_url":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260796420","pull_request_url":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137","author_association":"OWNER","_links":{"html":{"href":"https://github.com/rodriveracom/zero-employee/pull/137#pullrequestreview-5260796420"},"pull_request":{"href":"https://api.github.com/repos/rodriveracom/zero-employee/pulls/137"}},"submitted_at":"2026-09-20T14:16:42Z","commit_id":"3ce22ae73ad5207f599b7a7284351188c9877416"}]
```

## pr132.json

SHA256 561ad8a55aab39d1cd8a452baf4358112e9dad65f6ce9b6a6686aa804e33d1d3

```text
pr132.json:1: {"headRefOid":"d5b9285caadd490269af2c8bd6b7fbbbfee8d72b","reviewDecision":"APPROVED","state":"OPEN"}
```

## bootstrap-inventory.json

SHA256 de159311e4fa78a9375d1c90ca5efc46c6f90a70aeea0db1cd93bea3204e8ae7

```text
bootstrap-inventory.json:1: [
bootstrap-inventory.json:2:   {
bootstrap-inventory.json:3:     "id": "ci-woodpecker-gate-bootstrap-20260919-v1",
bootstrap-inventory.json:4:     "installed": true,
bootstrap-inventory.json:5:     "revoked": false,
bootstrap-inventory.json:6:     "document_expiry": "2026-10-03T16:44:31Z",
bootstrap-inventory.json:7:     "governing_revocation_deadline": "2026-10-03T00:00:00Z"
bootstrap-inventory.json:8:   },
bootstrap-inventory.json:9:   {
bootstrap-inventory.json:10:     "id": "ci-pr133-bootstrap-20260919-v1",
bootstrap-inventory.json:11:     "installed": true,
bootstrap-inventory.json:12:     "revoked": false,
bootstrap-inventory.json:13:     "document_expiry": "2026-10-03T20:04:02Z",
bootstrap-inventory.json:14:     "governing_revocation_deadline": "2026-10-03T00:00:00Z"
bootstrap-inventory.json:15:   },
bootstrap-inventory.json:16:   {
bootstrap-inventory.json:17:     "id": "ci-worker-v2-bootstrap-20260919-v1",
bootstrap-inventory.json:18:     "installed": true,
bootstrap-inventory.json:19:     "revoked": false,
bootstrap-inventory.json:20:     "document_expiry": "2026-10-03T20:26:35Z",
bootstrap-inventory.json:21:     "governing_revocation_deadline": "2026-10-03T00:00:00Z"
bootstrap-inventory.json:22:   },
bootstrap-inventory.json:23:   {
bootstrap-inventory.json:24:     "id": "ci-worker-v2-migration-bootstrap-20260920-v1",
bootstrap-inventory.json:25:     "installed": true,
bootstrap-inventory.json:26:     "revoked": false,
bootstrap-inventory.json:27:     "document_expiry": "2026-10-03T00:00:00Z",
bootstrap-inventory.json:28:     "governing_revocation_deadline": "2026-10-03T00:00:00Z"
bootstrap-inventory.json:29:   },
bootstrap-inventory.json:30:   {
bootstrap-inventory.json:31:     "id": "ci-fresh-venue-bootstrap-20260920-v1",
bootstrap-inventory.json:32:     "installed": true,
bootstrap-inventory.json:33:     "revoked": false,
bootstrap-inventory.json:34:     "document_expiry": "2026-10-03T00:00:00Z",
bootstrap-inventory.json:35:     "governing_revocation_deadline": "2026-10-03T00:00:00Z"
bootstrap-inventory.json:36:   }
bootstrap-inventory.json:37: ]
```

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
