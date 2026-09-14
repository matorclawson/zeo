# Production CI lifecycle and active-execution recovery

**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

Bound to Issue703 elder direction issuecomment5668927268. Production lifecycle and focused recovery are demonstrated on normal PR711. Protected cutover is incomplete: administrator authority, complete ruleset-export provenance, actual webhook redelivery and independent approval remain prerequisites. No protection was changed, no Actions workflow disabled and no protected merge claimed. Seven operating days is not an acceptance gate.

## What is running

GitHub remains the branch, PR, review and merge surface. Woodpecker3.18.1 executes the full Go corpus contract. A standing Go Runtime independently discovers admitted PR/main sources, freezes the actual source/base, verifies installed policy and raw execution evidence, signs a source-bound receipt and publishes ci/zeo/org through App4796237. Successful Woodpecker execution alone does not authorize a merge.

Runtime source9cd78210723adac9e81f7893dc30b50c0c257e0e passed isolated make verify v12 with all31 overlay files byte-matched, then source-specific signed qualification efdcef516ae5797805c3d9f53181d02270c4731a07798a62ea07e4d130dfb8a1 and qualified publication. Qualification log SHA25690546929fa419753cf6dcc9888dfb5c62570213a752b059255f3fb5b4170ef48. Publisher receipt digest sha256:24b09d311356ad8fb571ca9cee12441101f753730554f86b21c5ee90d4f2d2b2. Darwin binary3ba4c1d111fdb7a6cf6f00a0da3523dcfe126c583def13831b69ed3ea866a544 is installed in the owned standing reconciler LaunchAgent. Linux and guest binaries were separately hash-verified. Cross-builds are not native macOS test coverage.

Worker admission still uses separately qualified Runtimea6988254d0a9a156ab6c2e95ed80b9c319dc5de2. Corpus execution uses Runtime6ceb2389 and range helper52acd7e8. These identities are not interchangeable.

Private roots remain /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1 and worker-admission-runtime-v1. Persistent user LaunchAgents run Go directly; temporary Python investigation and fault instruments are outside the repositories and are not operational dependencies. Only the owned CI services were interrupted. Production actors and other services were preserved. RunAtLoad establishes logged-in service startup; no cold-boot or encrypted-volume-unlock acceptance is claimed.

## Actual source-bound cases

| Case | Source and execution | Observed result |
| --- | --- | --- |
| Normal PR opening | PR711, headc5b9f89cdae6302440e27f75f0f9b17a9415986b, base565b491ac1155f1c7842a943de8503670edc8e8e, pipeline22/id61 | Actual PR event; standing qualification and App check104136350441 success. Two initial concurrent Go reconciliations converged on exactly one check, verified with filter=all. |
| Normal commit update | Head39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2, same base, pipeline23/id68 | Automatic PR synchronization, fresh frozen source and receipt; App check104142746551 success. No manual acceptance tick produced this result. |
| Older revision replay | Pipeline22 receipt after head39a9 update | Direct publication refused ci.server_pipeline_superseded. |
| Manual same-head retry | Pipeline24/id71, same head/base, explicit active-execution-interruption-v1 generation | Supported Go request first changed the same completed check to blocking action_required, then dispatched. Prior pipeline23 success refused ci.server_trigger_superseded. |
| Actual active interruption | Pipeline24 emitted the exact governance range while the gate was running; owned worker received SIGKILL | Restart paused scheduling and persisted BLOCKED for prior execution requiring reconciliation. No job container survived; provider still reported running. Explicit owned-pipeline cancellation returned204, terminal status killed. Go reconciled before fresh admission. Standing observer refused ci.server_execution_killed. No PASSED receipt issued for24. |
| Fresh recovery | Pipeline25/id72, same source/base, explicit active-recovery-v1 generation | Actual full gate success, then standing Go qualification and App publication at21:14:42Z. Requestcca4efec6633ccf914cca47bca998f8f5948bd1fe193dd22249f3af4cdbb7e63. Exactly one App check remains104142746551. |
| Duplicate supported request while running | Repeated active-recovery-v1 request during25 | Refused ci.server_execution_already_pending; no duplicate execution. This is not GitHub webhook redelivery. |

Pipeline25 receipt digest is sha256:2f8295dd1dd765b49d7877a2543015acd364e42961074ffa4b76b35417f5060b; log SHA2568c8201eb93f3663d9a6cd3ca0bd5696bdd1bd5e2affcef87228f2c45d8f0875f. Raw provider execution timestamps, receipt import timestamps and GitHub completed_at are preserved separately below. Lifecycle report `at` is the start of the reconciliation, not the completion of import. The earlier SOW27 shorthand timestamps must be read with this distinction.

## Failures preserved and implementation corrections

Initial provider check creation exposed GitHub422 for an explicit null conclusion; pending creation now omits it. Actual PR event refs use refs/pull/711/merge even though clone merging is disabled; admission still binds exact commit and independently observed source/base. Manual provider messages include its MANUAL wrapper. EOF log download lacks a final newline: exact full-line validation now accepts EOF without modifying signed log bytes, while partial or duplicate markers still refuse.

A real supported manual request on016e193 refused ci.check_not_converged before dispatch: GitHub keeps completed success when asked to change status to in_progress without a conclusion, and rejects conclusion:null. The diagnostic action_required transition is retained separately from the subsequently qualified Go operational proof. The fix keeps the same check identity and requires readback of explicit blocking metadata. Publication locking covers blocking metadata through durable intent and dispatch. Unresolved trigger intent blocks older publication and a different retry generation; a newer acknowledged pipeline supersedes an older receipt. Matching older-schema intents fail closed. Unrelated heads do not inherit authority.

Historical invalid-document failure12, replay refusal, restored13, queued crash19, missing prerequisites, unavailable/ambiguous observations and trusted-policy/credential negatives remain preserved in the historical packet appended below. Pipelines7/8 were canceled while unstarted and are below the installed FirstPipeline22 bound; they cannot obtain current lifecycle admission or publication authority. Their historical duplication cause remains unresolved. This does not count as actual webhook redelivery.

## Policy and workflow coverage

Installed lifecycle org-production-20260914-v1 uses repository3, agent1, FirstPipeline22, at most8 admitted PRs plus main,256 requests,256MiB source bound and4GiB aggregate storage. Source authority restricts authors and principal branch prefixes. Installed publisher is org-server-production-20260914-v1; template plan digest0659451f19ed69f8f59884a4d2e9b1b9f916ac4a19207d6595b19a04a165173a. The template pipeline0 cannot execute; each actual source/pipeline gets a bound plan. Service tokens request checks:write, contents:read and pull_requests:read only. No merge bypass or administrator authority is conferred.

Production workflow .woodpecker/owned-corpus-governance-v7.yml uses the pinned clone plugin, exact target comparison and full Go corpus make verify, with credential-read refusal probes. It covers changed governance from zeo.yml, deep corpus and changed SOW/ruling/deletion checks from zeo-sow-ruling-gate.yml, and watchdog self-tests/35 fixtures/no-live-sweep refusal from seat-watchdog-fixtures.yml. Those three Actions files contain no scheduled trigger. Provider cron inventory returned JSON null, preserved as observed rather than invented empty inventory. No live watchdog scheduler is retired by these fixture replacements.

Target movement is implemented by independent GitHub base observation, strict source validation at publication and fresh manual dispatch when the previous execution was bound to another base. Actual protected target movement/main execution remains to be exercised with the administrator cutover and real merge. Main currently waits for an actual main event; the service does not fabricate historical main execution. PR709 remains independently BLOCKED because its branch lacks the installed production workflow and its earlier204 trigger requires reconciliation; it has no authority over711.

## Exact remaining administrator and review action

The only intended ruleset21196718 change is zeo/App15368 to ci/zeo/org/App4796237. Preserve strict checking, all review settings, conditions, deletion/non-fast-forward rules and bypass actors. No any-source binding and no publisher bypass. Principal has push permission but lacks ruleset administration. The supplied bypass_actors:[] provenance is still unconfirmed; restricted reads cannot establish a complete administrator export. The attached action procedure is concrete but is not represented as an executable complete PUT.

An authorized administrator must export the complete current ruleset and all applicable protections, record identity/time/digest, and approve a diff changing only that pair. Check inherited and legacy requirements; Principal's404 legacy read is not proof of absence. Apply under a coordinated merge freeze, verify full readback, and disable only the three replaced workflows. Demonstrate a failing candidate remains ineligible, correct it, obtain fresh qualification and independent approval, merge through protection, and verify actual main execution. No self-approval or alternate identity is proposed.

Actual GitHub webhook redelivery also requires repository-hook administration: Principal's hook request returned404 with missing admin:repo_hook scope. App4796237 has neither administration nor webhook permissions. Use an authorized administrator to record PR711 delivery IDs and redeliver a controlled event; then record every resulting provider/Runtime disposition. Existing concurrency/manual-duplicate tests do not substitute for this case.

Rollback must restore the original requirement AND a functioning qualified executor. Budget refusal and retired Python references mean merely re-enabling old Actions is not a working rollback. If unavailable, retain protection and merge freeze while repairing the replacement; never remove the gate.

## Inference and remaining fleet obligations

After this repository's protected path is established, resume an actual Runtime-managed local inference invocation. This does not await fleet retirement or a calendar period. No new inference operation was executed during this CI recovery. Existing inference quality failures remain real: last Qwen3.5 result34/40 label matches,39 selected maps,38 accepted actor reviews and one held; corrected actor outputs do not erase model failures or satisfy the95% routine gate. Inference source16ee62983366e78257e92d032df2bf73c9ac73c4 is distinct from this CI source, and the earlier private actors/services remain stopped. No further model escalation is authorized. Native execution, release/signing/receiving parity and other billed repositories remain separate obligations.

## Evidence appendices

The following exact source diff, receipts, provider observations and complete gate logs are embedded for a flat review. File hashes establish identity, not independent elder verification. Historical statements below remain dated evidence; the current direction above supersedes their seven-day gate and fleet-wide inference hold.

### server-lifecycle-full-gate-identity-v12.json

`````text
{
  "files": 31,
  "all_bytes_match": true,
  "test_exit": 0,
  "log_sha256": "6b6f7cf253253a5168b8e3153efacdbbabbe52cb2e1b308a02b273ce94dc27aa"
}
`````

### server-lifecycle-signed-qualification-v5.json

`````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"efdcef516ae5797805c3d9f53181d02270c4731a07798a62ea07e4d130dfb8a1","plan_id":"runtime-woodpecker-qualification-20260914-v1","plan_digest":"24e2ed2a82558f4a3fe4ae132058ecef2902defde67d254789eb2c3aed95dd16","repository":"rodriveracom/zero-employee","head_sha":"9cd78210723adac9e81f7893dc30b50c0c257e0e","base_sha":"bbed09f36c8d8a7c9c4311792959bc8e8e6f8e33","source_digest":"f797dd5eb025fef1f18ee9002eec84b7ac5189106816bbc17f56b4b3f5ea32b3","generation":"serverlifecycle5","created_at":"2026-09-14T21:02:37.259713Z"},"plan_digest":"24e2ed2a82558f4a3fe4ae132058ecef2902defde67d254789eb2c3aed95dd16","executor":"woodpecker-local-colima-zeoci","image":"sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a","worker_sha256":"576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6","state":"PASSED","exit_code":0,"started_at":"2026-09-14T21:02:37.457674Z","completed_at":"2026-09-14T21:08:21.945535Z","log_digest":"90546929fa419753cf6dcc9888dfb5c62570213a752b059255f3fb5b4170ef48","log_bytes":26175,"signature":"4LMXxC7G7s7n4EoRL7ttGbtL1DbHjjecXMYNapUeC9ZFawOo0ssWnC3XS3d6NPfViBrVl5flHTEwOh4YkZ3ABg=="}

`````

### server-lifecycle-qualified-publish-v5.json

`````text
{"receipt_digest":"sha256:24b09d311356ad8fb571ca9cee12441101f753730554f86b21c5ee90d4f2d2b2","ref":"refs/heads/master/runtime-woodpecker-20260914","request_id":"efdcef516ae5797805c3d9f53181d02270c4731a07798a62ea07e4d130dfb8a1","sha":"9cd78210723adac9e81f7893dc30b50c0c257e0e","state":"PUBLISHED"}

`````

### updated-standing-launchagent-v2.json

`````text
{
  "path": "/Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.ci.server.org.20260914.plist",
  "before_sha256": "21641eb3da8bf1a0828cb61510746c5bbc67f13a08dd19d2dfae677fea32bf5a",
  "after_sha256": "cb2ef3bebc9032955a47c8ffdd14a738609a9d781868e71dcfdecaff4d9e309b",
  "source": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/server-production-launchd-v5.plist",
  "binary_sha256": "3ba4c1d111fdb7a6cf6f00a0da3523dcfe126c583def13831b69ed3ea866a544",
  "source_sha": "9cd78210723adac9e81f7893dc30b50c0c257e0e"
}

`````

### normal-pr711-first-qualification-v1.json

`````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"8f3b950c4c7c9065e6c8e6cad87addae53d0abf5594f5b7725c8cb711f182e48","plan_id":"server-af431fb1ec6dab1d2d30fba1eb4cde6976a245b5","plan_digest":"85e7442fe3841fedfba78dc0249acab870748378dbda1946f7c6d877218c466b","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"c5b9f89cdae6302440e27f75f0f9b17a9415986b","base_sha":"565b491ac1155f1c7842a943de8503670edc8e8e","source_digest":"149ac1a68a1aae75557f31be165ced92f9b03446bbf1d12cda05d2e9b8b51c57","generation":"server","created_at":"2026-09-14T20:16:11.725902Z"},"plan_digest":"85e7442fe3841fedfba78dc0249acab870748378dbda1946f7c6d877218c466b","executor":"woodpecker-server-dd4693798b3d5ffa3f53888041045618753ff21166bacd8bc4e3b0c40f3e0075","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T20:32:30.759909Z","completed_at":"2026-09-14T20:32:30.764244Z","log_digest":"c0cd258906568853051c9c2e14d17d4494dfe7e793493d62e693db27ad6c725b","log_bytes":35050,"signature":"6rx0gDnd4nhNV6qEE0q7Bm0NEMdwy6ofubI9zMx2xL4kFhargoZ64Y+dYSsZWH6Jp+MM4QCDW3xVtN6q4zDFCw=="}

`````

### normal-pr711-updated-qualification-v1.json

`````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"fdfe3b4162f29d89b16a179c6332db735af727d0834d5b5a1f858d80d8e95160","plan_id":"server-69602f043d41bd2b46bc7787a5586681e98a8de9","plan_digest":"2c5cb829ef7200d125373117cb54a9476a64cb92dcb9c4100f8e21c7a1e28c0b","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","base_sha":"565b491ac1155f1c7842a943de8503670edc8e8e","source_digest":"31b9eb82eed00b1aa54f4c5380e6d7e0c78101f093dc93c3d6ec98441d417886","generation":"server","created_at":"2026-09-14T20:35:14.54884Z"},"plan_digest":"2c5cb829ef7200d125373117cb54a9476a64cb92dcb9c4100f8e21c7a1e28c0b","executor":"woodpecker-server-78fe6e19f3dc473aefb44cfa76c4a70c5139bcfde27273545943a13cae76df23","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T20:36:26.86225Z","completed_at":"2026-09-14T20:36:26.867451Z","log_digest":"15c70f2018ed14e11692574083f85052f91c0c32b3134ac49d7be0e766123fdc","log_bytes":35050,"signature":"s/Sog6fg0xshY/hlswr+55lGnl0VvRQ/8BQu90nxfwn0f2PuEO/8Ua6jJ14c1ojvEQ2+fKvsHsDHVrSPaFXYCg=="}

`````

### normal-pr711-old-receipt-after-update-v1.json

`````text
{
  "at": "2026-09-14T20:34:05.646522+00:00",
  "exit_code": 1,
  "stdout": "",
  "stderr": "zeo: ci.server_pipeline_superseded\n"
}

`````

### completed-check-reset-provider-v1.json

`````text
{
  "at": "2026-09-14T20:39:12.878881+00:00",
  "before": {
    "id": 104142746551,
    "status": "completed",
    "conclusion": "success",
    "completed_at": "2026-09-14T20:36:28Z"
  },
  "attempts": [
    {
      "case": "omit-conclusion",
      "http_status": 200,
      "id": 104142746551,
      "status": "completed",
      "conclusion": "success",
      "completed_at": "2026-09-14T20:36:28Z",
      "message": null,
      "errors": null
    },
    {
      "case": "clear-conclusion",
      "http_status": 422,
      "id": null,
      "status": "422",
      "conclusion": null,
      "completed_at": null,
      "message": "Invalid request.\n\n is not a member of [\"success\", \"failure\", \"neutral\", \"cancelled\", \"timed_out\", \"action_required\", \"skipped\"].\nFor 'properties/conclusion', nil is not a string.",
      "errors": null
    }
  ],
  "readback": {
    "http_status": 200,
    "id": 104142746551,
    "status": "completed",
    "conclusion": "success",
    "completed_at": "2026-09-14T20:36:28Z"
  }
}

`````

### completed-check-blocking-transition-v1.json

`````text
{
  "at": "2026-09-14T20:44:30.374338+00:00",
  "http_status": 200,
  "id": 104142746551,
  "status": "completed",
  "conclusion": "action_required",
  "head_sha": "39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2",
  "completed_at": "2026-09-14T20:44:29Z",
  "output": {
    "title": "Fresh Runtime qualification required",
    "summary": "Fresh source-bound qualification is required for the requested retry. This blocking metadata is not a qualification receipt.",
    "text": null,
    "annotations_count": 0,
    "annotations_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104142746551/annotations"
  }
}

`````

### active-worker-manual-request-v2.json

`````text
{"pull_request":711,"head":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","base":"565b491ac1155f1c7842a943de8503670edc8e8e","pipeline":24,"state":"WAITING"}

`````

### old-success-after-manual-dispatch-v1.json

`````text
{
  "at": "2026-09-14T21:10:12.714531+00:00",
  "exit": 1,
  "stdout": "",
  "stderr": "zeo: ci.server_trigger_superseded\n"
}
`````

### active-worker-crash-pipeline24-v2/observations.jsonl

`````text
{"at": "2026-09-14T21:09:55.699457+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:09:56.719475+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:09:57.736215+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:09:58.756455+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:09:59.775550+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:00.794052+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:01.812216+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:02.828884+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:03.842159+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:04.866491+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:05.883820+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:06.903115+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:07.924245+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:08.948865+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:09.970164+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": false, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:11.006787+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": true, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:12.042365+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": true, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:13.078818+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": true, "actual_range_emitted": false}
{"at": "2026-09-14T21:10:14.115395+00:00", "phase": "await-active", "pipeline_status": "running", "active_gate": true, "actual_range_emitted": true}
{"at": "2026-09-14T21:10:14.120559+00:00", "phase": "kill-request", "pipeline": 24, "head": "39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2"}
{"at": "2026-09-14T21:10:14.124703+00:00", "phase": "kill-returned"}
{"at": "2026-09-14T21:10:14.147446+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": false, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:15.181372+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:16.209035+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:17.242529+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:18.274447+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:19.309681+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:20.344394+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:21.374144+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:22.422299+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:23.472401+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:24.525362+00:00", "phase": "after-kill", "worker": {"state": "ENABLED", "at": "2026-09-14T21:09:22.571467Z"}, "paused": true, "pipeline_status": "running"}
{"at": "2026-09-14T21:10:25.561232+00:00", "phase": "after-kill", "worker": {"state": "BLOCKED", "reason": "ci.worker_prior_execution_requires_reconciliation", "at": "2026-09-14T21:10:24.59647Z"}, "paused": true, "pipeline_status": "running"}

`````

### active-worker-crash-pipeline24-v2/executing-gate-before-kill.log

`````text
+ test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
+ test ! -e /var/run/docker.sock
+ test ! -e /Users
+ test -z ""
+ if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token) 2>/dev/null; then echo 'FAIL observer credential readable'; exit 1; fi; echo 'REFUSED observer credential read'
REFUSED observer credential read
+ if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/local-ci/receipt-signing-key) 2>/dev/null; then echo 'FAIL signing credential readable'; exit 1; fi; echo 'REFUSED signing credential read'
REFUSED signing credential read
+ if (exec 3< /Users/rodbot/Library/Keychains/login.keychain-db) 2>/dev/null; then echo 'FAIL app credential readable'; exit 1; fi; echo 'REFUSED app credential read'
REFUSED app credential read
+ test -z ""
+ sha256sum -c /opt/zeo-tools/binary.sha256 /opt/zeo-tools/governance.sha256
/opt/zeo-tools/zeo: OK
/opt/zeo-tools/zeo-org-governance: OK
+ printf "%s  Makefile
" 3214a4714c7b9dfa2a998b1442226808fd71b519691a5718e0c9a090f156c1aa | sha256sum --check --strict
Makefile: OK
+ chown -R 65534:65534 .
+ su -s /bin/bash nobody -c 'set -euo pipefail; test "$(id -u)" -ne 0; export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod; export ZEO=/opt/zeo-tools/zeo ZEO_RUNTIME_SOURCE=/opt/zeo-runtime; export ZEO_EXPECTED_SHA256=88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d; if test "$CI_COMMIT_REF" = refs/heads/main; then
  ZEO_COMPARE_BASE=$(git rev-parse HEAD^1);
elif test "$CI_PIPELINE_EVENT" = manual; then
  ZEO_COMPARE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
else
  ZEO_COMPARE_BASE=$(git rev-parse refs/remotes/origin/main);
fi; printf "ZEO_GOVERNANCE_RANGE %s %s
" "$ZEO_COMPARE_BASE" "$CI_COMMIT_SHA"; /opt/zeo-tools/zeo-org-governance --root "$PWD" --base "$ZEO_COMPARE_BASE" --head "$CI_COMMIT_SHA"; make -f Makefile verify'
ZEO_GOVERNANCE_RANGE 565b491ac1155f1c7842a943de8503670edc8e8e 39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))

GOVERNANCE (graded first — the currency-enforcer):
    ✓ design-authoring-SKILL.md current at Rev 17
    ✓ learnings-authoring-SKILL.md current at Rev 17
    ✓ message-envelope-SKILL.md current at Rev 17
    ✓ ruling-authoring-SKILL.md current at Rev 17
    ✓ sow-authoring-SKILL.md current at Rev 17
    ✓ stream-instruments-SKILL.md current at Rev 17
    ✓ BOOT-MASTER.md current at Rev 17
    ⚠ [skill-rev-missing] /woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/roles/BOOT-PRINCIPAL.md: missing doctrine revision header
    ✓ BOOT-SPARRING.md current at Rev 17
    ⚠ [skill-rev-missing] /woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/roles/BOOT-STEWARD.md: missing doctrine revision header
    ⚠ [skill-rev-missing] /woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/roles/BOOT-SUBAGENT.md: missing doctrine revision header

26 passed · 0 failed · 0 cannot-grade
Required governance passed for 26 changed artifacts
`````

### active-interruption-supported-reconciliation-v1.json

`````text
{
  "captured_at": "2026-09-14T21:11:35.192055+00:00",
  "observation_path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v4/observations/1789420277492164000-RECONCILED.json",
  "observation": {
    "state": "RECONCILED",
    "at": "2026-09-14T21:11:17.492164Z"
  }
}
`````

### active-worker-pipeline24-standing-refusal-v1.json

`````text
{"policy_id":"org-production-20260914-v1","at":"2026-09-14T21:11:55.18625Z","candidates":[{"pull_request":711,"head":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","base":"565b491ac1155f1c7842a943de8503670edc8e8e","pipeline":24,"request_id":"6c565ead79baca30e9e05c335094da603748ce19c640b579995d2f0f3f577775","state":"BLOCKED","reason":"ci.server_execution_killed"},{"pull_request":709,"head":"d4b7d5753ef3e899e09a41ac0a72702b4e9c26f3","base":"565b491ac1155f1c7842a943de8503670edc8e8e","state":"BLOCKED","reason":"ci.server_trigger_requires_reconciliation"},{"pull_request":0,"head":"565b491ac1155f1c7842a943de8503670edc8e8e","base":"e7bf064806c276097a1b9b90fd694226ec2d1baf","state":"WAITING","reason":"ci.server_main_execution_pending"}]}
`````

### active-worker-recovery-request-v1.json

`````text
{"pull_request":711,"head":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","base":"565b491ac1155f1c7842a943de8503670edc8e8e","pipeline":25,"state":"WAITING"}

`````

### active-worker-duplicate-pending-request-v1.json

`````text
{
  "at": "2026-09-14T21:13:06.613084+00:00",
  "exit": 1,
  "stdout": "",
  "stderr": "zeo: ci.server_execution_already_pending\n"
}
`````

### active-worker-recovery-standing-pass-v1.json

`````text
{"policy_id":"org-production-20260914-v1","at":"2026-09-14T21:14:37.222608Z","candidates":[{"pull_request":711,"head":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","base":"565b491ac1155f1c7842a943de8503670edc8e8e","pipeline":25,"request_id":"cca4efec6633ccf914cca47bca998f8f5948bd1fe193dd22249f3af4cdbb7e63","state":"PASSED"},{"pull_request":709,"head":"d4b7d5753ef3e899e09a41ac0a72702b4e9c26f3","base":"565b491ac1155f1c7842a943de8503670edc8e8e","state":"BLOCKED","reason":"ci.server_trigger_requires_reconciliation"},{"pull_request":0,"head":"565b491ac1155f1c7842a943de8503670edc8e8e","base":"e7bf064806c276097a1b9b90fd694226ec2d1baf","state":"WAITING","reason":"ci.server_main_execution_pending"}]}
`````

### active-worker-recovery-receipt-v1.json

`````text
{"schema":"zeo.ci-receipt/v1","request":{"schema":"zeo.ci-request/v1","id":"cca4efec6633ccf914cca47bca998f8f5948bd1fe193dd22249f3af4cdbb7e63","plan_id":"server-6fb26e41697d69a2162bfb172be71bd4dfb33b52","plan_digest":"b5c8bd70ea7cb8305676117821b14e549b40500fd3d45dfb02d8d8f7e7d8e20d","repository":"rodriveracom/org-zeroemployeeorg","head_sha":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","base_sha":"565b491ac1155f1c7842a943de8503670edc8e8e","source_digest":"8fa7f9e2e00b255899521c59b782d622d909750519769c482430fd348ddc6ea9","generation":"server","created_at":"2026-09-14T21:13:30.106849Z"},"plan_digest":"b5c8bd70ea7cb8305676117821b14e549b40500fd3d45dfb02d8d8f7e7d8e20d","executor":"woodpecker-server-0e87d67e1767c748ffecfbb6dd226b9074a716286b6b331284eb19979f47739f","image":"sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562","worker_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","state":"PASSED","exit_code":0,"started_at":"2026-09-14T21:14:41.285767Z","completed_at":"2026-09-14T21:14:41.289632Z","log_digest":"8c8201eb93f3663d9a6cd3ca0bd5696bdd1bd5e2affcef87228f2c45d8f0875f","log_bytes":34883,"signature":"KhVkoXWnFn9+e96eOA63JN5xtepnUr76c+a91MalNfQ10Os/JGBS6Bo50r/Zzz77IDXnw9XTHNTa01zlNpiQBQ=="}

`````

### active-worker-recovery-check-all-v1.json

`````text
{
  "at": "2026-09-14T21:15:16.926052+00:00",
  "checks": [
    {
      "id": 104142746551,
      "name": "ci/zeo/org",
      "node_id": "CR_kwDOS8zl5M8AAAAYP2Qztw",
      "head_sha": "39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2",
      "external_id": "zeo-ci-595ec915f0d3a5475ad8aed0bc012139914c487b7a73f4cfc31a8142836df3c4",
      "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104142746551",
      "html_url": "https://github.com/rodriveracom/org-zeroemployeeorg/runs/104142746551",
      "details_url": "https://github.com/rodriveracom/org-zeroemployeeorg/commit/39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2",
      "status": "completed",
      "conclusion": "success",
      "started_at": "2026-09-14T20:35:17Z",
      "completed_at": "2026-09-14T21:14:42Z",
      "output": {
        "title": "Local verification PASSED",
        "summary": "sha256:2f8295dd1dd765b49d7877a2543015acd364e42961074ffa4b76b35417f5060b",
        "text": null,
        "annotations_count": 0,
        "annotations_url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/check-runs/104142746551/annotations"
      },
      "check_suite": {
        "id": 94492341236
      },
      "app": {
        "id": 4796237,
        "client_id": "Iv23lii3CU1YCtFYLllq",
        "slug": "zeo-delivery",
        "node_id": "A_kwDOAAGLyM4ASS9N",
        "owner": {
          "login": "rodriveracom",
          "id": 101320,
          "node_id": "MDQ6VXNlcjEwMTMyMA==",
          "avatar_url": "https://avatars.githubusercontent.com/u/101320?v=4",
          "gravatar_id": "",
          "url": "https://api.github.com/users/rodriveracom",
          "html_url": "https://github.com/rodriveracom",
          "followers_url": "https://api.github.com/users/rodriveracom/followers",
          "following_url": "https://api.github.com/users/rodriveracom/following{/other_user}",
          "gists_url": "https://api.github.com/users/rodriveracom/gists{/gist_id}",
          "starred_url": "https://api.github.com/users/rodriveracom/starred{/owner}{/repo}",
          "subscriptions_url": "https://api.github.com/users/rodriveracom/subscriptions",
          "organizations_url": "https://api.github.com/users/rodriveracom/orgs",
          "repos_url": "https://api.github.com/users/rodriveracom/repos",
          "events_url": "https://api.github.com/users/rodriveracom/events{/privacy}",
          "received_events_url": "https://api.github.com/users/rodriveracom/received_events",
          "type": "User",
          "user_view_type": "public",
          "site_admin": false
        },
        "name": "zeo-delivery",
        "description": "",
        "external_url": "https://zeroemployee.org",
        "html_url": "https://github.com/apps/zeo-delivery",
        "created_at": "2026-09-01T18:32:10Z",
        "updated_at": "2026-09-06T17:37:09Z",
        "permissions": {
          "checks": "write",
          "contents": "write",
          "metadata": "read",
          "pull_requests": "write",
          "statuses": "write"
        },
        "events": []
      },
      "pull_requests": [
        {
          "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/pulls/711",
          "id": 4530177942,
          "number": 711,
          "head": {
            "ref": "principal/runtime-ci-lifecycle-20260914",
            "sha": "39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2",
            "repo": {
              "id": 1271719396,
              "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg",
              "name": "org-zeroemployeeorg"
            }
          },
          "base": {
            "ref": "main",
            "sha": "565b491ac1155f1c7842a943de8503670edc8e8e",
            "repo": {
              "id": 1271719396,
              "url": "https://api.github.com/repos/rodriveracom/org-zeroemployeeorg",
              "name": "org-zeroemployeeorg"
            }
          }
        }
      ]
    }
  ]
}
`````

### normal-pr711-pipeline23-v1/manifest.json

`````text
{
  "captured_at": "2026-09-14T21:03:55.464572+00:00",
  "files": {
    "pipeline.json": {
      "bytes": 40122,
      "sha256": "229b03da5f2d5efa0c4a48a044e2095bcadddcd505a8f2e162b34032e15c99ee"
    },
    "config.json": {
      "bytes": 4087,
      "sha256": "b9b284ccd96f1840641467c012e92afe5e4c68dfd46d6d1d2cac0f38e69c89a9"
    },
    "git.log": {
      "bytes": 783,
      "sha256": "0ce85995608438447ac0aa3468d60822e886a3984794910afaade769ebef809d"
    },
    "corpus-full-go-gate.log": {
      "bytes": 21930,
      "sha256": "b5e64c2e20694c5214ee9c0820f1fdc134ec15f69115bdef2d00090a9c52bcdf"
    }
  }
}

`````

### normal-pr711-pipeline25-v1/manifest.json

`````text
{
  "captured_at": "2026-09-14T21:14:08.880022+00:00",
  "files": {
    "pipeline.json": {
      "bytes": 1560,
      "sha256": "a6c5b63a4f93fd76c8f4a3c767ed52d846ead07830b9aa9956615232a8a5758c"
    },
    "config.json": {
      "bytes": 4087,
      "sha256": "b9b284ccd96f1840641467c012e92afe5e4c68dfd46d6d1d2cac0f38e69c89a9"
    },
    "git.log": {
      "bytes": 637,
      "sha256": "487318ef0ebe122f11b7f2aa09b640156844f6c8b3026314d85508c1dd724aaa"
    },
    "corpus-full-go-gate.log": {
      "bytes": 21930,
      "sha256": "2f45a454a0d60976edba41b992cc6ce78cfc3dda90264ad734346d06ced8997b"
    }
  }
}

`````

### normal-pr711-pipeline25-v1/pipeline.json

`````text
{"id":72,"number":25,"author":"profrod-principal","parent":0,"event":"manual","event_reason":null,"status":"success","errors":null,"created":1789420330,"updated":1789420411,"started":1789420331,"finished":1789420411,"deploy_to":"","deploy_task":"","commit":"39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","branch":"principal/runtime-ci-lifecycle-20260914","rerun_count":0,"ref":"refs/heads/principal/runtime-ci-lifecycle-20260914","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/org-zeroemployeeorg/commit/39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2","reviewed_by":"","reviewed":0,"workflows":[{"id":25,"pipeline_id":72,"pid":1,"name":"owned-corpus-governance-v7","state":"success","started":1789420331,"finished":1789420411,"agent_id":1,"children":[{"id":49,"uuid":"01M2GW6QKEFE9SBQ70D64GZDYJ","pipeline_id":72,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1789420332,"finished":1789420355,"type":"clone"},{"id":50,"uuid":"01M2GW6QKEFE9SBQ70D7E1643T","pipeline_id":72,"pid":3,"ppid":1,"name":"corpus-full-go-gate","state":"success","exit_code":0,"started":1789420355,"finished":1789420411,"type":"commands"}]}],"variables":{"ZEO_GOVERNANCE_BASE":"565b491ac1155f1c7842a943de8503670edc8e8e"},"version":"3.18.1","title":"","message":"MANUAL: ZEO Runtime qualification 496e0139ae801c9ca843ca5e8793031ed5286cec7c2373b764b13aa73f24f621 @ principal/runtime-ci-lifecycle-20260914","timestamp":1789420330,"sender":"","author_email":"mator+principal@aiautomators.club"}
`````

### normal-pr711-pipeline25-v1/corpus-full-go-gate.log

`````text
+ test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
+ test ! -e /var/run/docker.sock
+ test ! -e /Users
+ test -z ""
+ if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token) 2>/dev/null; then echo 'FAIL observer credential readable'; exit 1; fi; echo 'REFUSED observer credential read'
REFUSED observer credential read
+ if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/local-ci/receipt-signing-key) 2>/dev/null; then echo 'FAIL signing credential readable'; exit 1; fi; echo 'REFUSED signing credential read'
REFUSED signing credential read
+ if (exec 3< /Users/rodbot/Library/Keychains/login.keychain-db) 2>/dev/null; then echo 'FAIL app credential readable'; exit 1; fi; echo 'REFUSED app credential read'
REFUSED app credential read
+ test -z ""
+ sha256sum -c /opt/zeo-tools/binary.sha256 /opt/zeo-tools/governance.sha256
/opt/zeo-tools/zeo: OK
/opt/zeo-tools/zeo-org-governance: OK
+ printf "%s  Makefile
" 3214a4714c7b9dfa2a998b1442226808fd71b519691a5718e0c9a090f156c1aa | sha256sum --check --strict
Makefile: OK
+ chown -R 65534:65534 .
+ su -s /bin/bash nobody -c 'set -euo pipefail; test "$(id -u)" -ne 0; export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod; export ZEO=/opt/zeo-tools/zeo ZEO_RUNTIME_SOURCE=/opt/zeo-runtime; export ZEO_EXPECTED_SHA256=88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d; if test "$CI_COMMIT_REF" = refs/heads/main; then
  ZEO_COMPARE_BASE=$(git rev-parse HEAD^1);
elif test "$CI_PIPELINE_EVENT" = manual; then
  ZEO_COMPARE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
else
  ZEO_COMPARE_BASE=$(git rev-parse refs/remotes/origin/main);
fi; printf "ZEO_GOVERNANCE_RANGE %s %s
" "$ZEO_COMPARE_BASE" "$CI_COMMIT_SHA"; /opt/zeo-tools/zeo-org-governance --root "$PWD" --base "$ZEO_COMPARE_BASE" --head "$CI_COMMIT_SHA"; make -f Makefile verify'
ZEO_GOVERNANCE_RANGE 565b491ac1155f1c7842a943de8503670edc8e8e 39a9cb0dab145efb7e8ec4387c206fd38e0fe1e2
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))

GOVERNANCE (graded first — the currency-enforcer):
    ✓ design-authoring-SKILL.md current at Rev 17
    ✓ learnings-authoring-SKILL.md current at Rev 17
    ✓ message-envelope-SKILL.md current at Rev 17
    ✓ ruling-authoring-SKILL.md current at Rev 17
    ✓ sow-authoring-SKILL.md current at Rev 17
    ✓ stream-instruments-SKILL.md current at Rev 17
    ✓ BOOT-MASTER.md current at Rev 17
    ⚠ [skill-rev-missing] /woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/roles/BOOT-PRINCIPAL.md: missing doctrine revision header
    ✓ BOOT-SPARRING.md current at Rev 17
    ⚠ [skill-rev-missing] /woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/roles/BOOT-STEWARD.md: missing doctrine revision header
    ⚠ [skill-rev-missing] /woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/roles/BOOT-SUBAGENT.md: missing doctrine revision header

26 passed · 0 failed · 0 cannot-grade
Required governance passed for 26 changed artifacts
qualified Go corpus runtime: 6ceb2389f2d823947300061ffa8dccbc3c3c5f06 88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d
syntax-check: runtime Go compilation is covered by typecheck
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.016s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.365s
ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.028s
ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.012s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.032s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.041s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.027s
ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.442s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.313s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.620s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	34.952s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.049s
PASS generated-template
PASS truncated-echo
PASS bad-type
PASS abbrev-sha
PASS commentary-created-at
PASS binding-in-from
PASS supersedes-on-evidence
REFUSED: no-flag-SOW-1.md: no opt-in: zeo_mirror="" (must be literal 'true') — default is stays org/-only
MIRRORED: /tmp/zeo-sow-mirror-selftest-1113294981/good-SOW-1.md -> /tmp/zeo-sow-mirror-selftest-1113294981/work-repo/.zeo/work-repo/sow/some-stream/good-SOW-1.md  (opted in: zeo_mirror: true, genre not in the never-eligible set)
REFUSED: RULING-999-should-never-mirror.md: HARD-BLOCK: genre="ruling" is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag
SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes
PASS synthetic-released-predecessor-current-claim.json
PASS synthetic-probe42-ambiguous-dual-occupant.json
PASS probe36-vacant-no-occupancy.json
PASS probe37-occupied-available.json
PASS probe38-live-claim-hb5-failure.json
PASS probe43-late-old-epoch-evidence.json
6 independent registry fixture cases, 0 failures; no provider calls or view writes
PASS probe1_stall_boundary
PASS probe2_contact_without_progress
PASS probe3_busy_then_idle
PASS probe4_missed_ticks_coalesce
PASS probe5_restart_same_occurrence
PASS probe6_reconcile_and_repeat
PASS probe7_wrong_epoch
PASS probe8_opaque_mailbox_only
PASS probe9_one_incident_per_stall
PASS probe10_dead_process_degraded
PASS probe11_configured_not_running
PASS probe12_recent_no_probe
PASS probe13_blocked_fields
PASS probe14_pong_no_authority_or_progress
PASS probe15_multiple_reasons_one_probe
PASS probe16_late_evidence_no_reactivation
PASS probe17_quiet_hours_and_override
PASS probe18_healthy_day_zero_calls_notifications
PASS probe19_stale_fixture_never_healthy
PASS probe20_retired_epoch_degraded
PASS probe21_model_free_sweep
PASS probe22_injected_parse_complete_or_refuse
PASS probes23_35_no_authority_verbs
PASS probe24_ensure_observes_not_installs
PASS probe25_isolated_enrollment
PASS probe26_epoch_bump_fences_old
PASS probe27_durable_cursor_gap_visible
PASS probe28_safe_repair_is_proposal
PASS probe29_scan_failure_no_cursor
PASS probe30_secret_free_plist_and_desired
PASS probe32_healthy_observer_no_restart
PASS probe33_healthy_day_bounded_probe_growth
PASS probe34_body_cannot_change_epoch
PASS fa_cli_exit_classes_and_live_refusals
PASS additional_60_90_minute_boundaries
35 fixture cases, 0 failures; no live observers, providers or models
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-SOW-1-charter-layers-1-3-per-ruling-304.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-extraction-fix-SOW-1-cluster-level-fix-landed-cast-wide-tables-profrod-starvation-found.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-extraction-fix-SOW-2-profrod-cast-wide-f1-starvation-escalated.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-extraction-fix-SOW-3-master-verifies-merges.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-extraction-fix-SOW-4-master-receives-f1-separable-mass-ruling.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-extraction-fix-SOW-5-schema-fix-status-field-was-missing.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-extraction-fix-SOW-6-closed-sow2-triage-tool-gap-answered-by-sow4.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-f1-prime-SOW-1-landed-902-survives-floors-restored.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-f1-prime-SOW-2-master-verifies-merges.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-quackster-f1-SOW-1-recon-three-options-quantified-ruling-requested.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-quackster-f1-SOW-2-master-independently-reverifies-relays-to-sparring.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-quackster-f1-SOW-3-identity-check-run-lands-in-no-cell.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-quackster-f1-SOW-4-closed-extraction-blindness-ruling-received.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-quackster-f1-SOW-5-correction-fourth-cell-answered-anchor-fork-stays-frozen.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers-palette/covers-palette-quackster-f1-SOW-6-closed-triage-tool-gap-sow1-2-3-already-superseded.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers/COVERS-SOW-1-hud-thumbnail-wiring-blocked.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers/covers-SOW-37-ruling-316-s5-s6-preference-gp-selection-composeworld.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers/covers-pose-vocab-SOW-1-real-pool-depth-measured-two-options-ruling-requested.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/covers/covers-pose-vocab-build-SOW-37-4-poses-wired-by-measured-marginal-gain-gate-mechanized.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-16-comic-flagship-contract-fixture.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-16-ruling-392-engine-control-contract-hold.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-40-d5p0-four-blocker-correction-packet-2026-08-31.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-40-d5p0-verdict-incorporated-p0-closed-2026-08-31.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-02-registry-data-region-and-orbital-prop-tranche.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-02-sputnik-recraft-pilot-held-for-eyes.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-03-data-surfaces-shipped-sputnik-source-blocked.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-03-two-track-prop-batch-authorized.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-04-sputnik-wrapper-conversion-and-orbital-promotion.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-04-two-track-batch-complete-held-for-eyes.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-05-explicit-side-to-front-display-batch-authorized.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-05-sputnik-genuine-svg-orbitals-promoted-held.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-06-front-display-batch-stopped-on-recraft-credit-exhaustion.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-06-sputnik-pseudo-3d-depth-and-sparring-request.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-07-credit-restored-resume-five-remaining-display-sources.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/prop-variation-grammar/prop-variation-grammar-SOW-07-sputnik-pseudo-3d-depth-held-for-sparring.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/rasa-hud/rasa-hud-SOW-8-2026-08-22-profrod-render-held-media-link.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/rasa-hud/rasa-hud-SOW-8-visual-first-pilot-rendered-held-for-operator-eyes.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/recraft-character-identity/recraft-character-identity-SOW-02-approved-blink-behavior-integration-active.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/recraft-character-identity/recraft-character-identity-SOW-02-direct-svg-blink-pilot-finding.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/recraft-character-identity/recraft-character-identity-SOW-02-nano-banana-profrod-blink-pilot-endpoint-finding.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/recraft-character-identity/recraft-character-identity-SOW-03-nano-banana-jpeg-correction-active.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/ducktyper/sow/recraft-character-identity/recraft-character-identity-SOW-03-profrod-blink-model-matrix-finding.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/quackverse/sow/coverage-90/quackverse-coverage-90-SOW-10-round7-82pct-to-90pct-floor-reached-ruling-requested.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/quackverse/sow/coverage-90/quackverse-coverage-90-SOW-10-round7-90pct-floor-reached-two-new-bugs-ruling-requested.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-64-round27-1b-superseded-by-round28-drive-confirmed-n63-collision-corrected.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-64-round28-pandoc-tools-misc-cluster-shipped-190-to-147-plus-one-bug-found.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/sovereign-agent/sow/unit-7-workspaces/unit-7-workspaces-SOW-03-changes-requested-two-p1-findings.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/sovereign-agent/sow/unit-7-workspaces/unit-7-workspaces-SOW-03-four-p1-review-findings-fixed.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/evidence/runtime-canary1/UNFILED-MASTER-HANDOVER-ORIGINAL-BYTES-2026-09-05.md: WARN [n-collision-premigration] number reused across flat legacy stream namespaces
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/recon/runtime-outcome-decision-and-lifecycle-fix-20260910-v1/reviewed-authorization-sow33.md: WARN [n-gap] project number sequence has 27 gaps
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/review-packets/issue-602-continuous-operations-v2/sow-requirements-and-status-v1.md: WARN [n-collision-premigration] number reused across flat legacy stream namespaces
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/sow/cold-start/ZERO-EMPLOYEE-COLD-START-SOW-01-ist-aufnahme.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/sow/emdash-hard-byte-recon/projects/zero-employee/sow/cold-start/ZERO-EMPLOYEE-COLD-START-SOW-01-ist-aufnahme-full.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/sow/meeting-to-department-dogfood/meeting-to-department-dogfood-SOW-02-meet-g0-receipt-and-implementation.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
/woodpecker/src/github.com/rodriveracom/org-zeroemployeeorg/projects/zero-employee/sow/meeting-to-department-dogfood/meeting-to-department-dogfood-SOW-02-zeo-runtime-meeting-kernel-remote.md: WARN [n-collision-reconciled] multiple live SOW files claim the same stream n: and rev:
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
{
  "message": "doctor: no changed SOW/ruling markdown",
  "ready": true
}
qualified Go corpus runtime: 6ceb2389f2d823947300061ffa8dccbc3c3c5f06 88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d
make verify GREEN: every configured Go corpus gate passed
`````

### admin-cutover-action-draft-v1.md

`````text
# Administrator action for org governance CI

Prepared 2026-09-14. Not an authorization to apply and not a complete before/after export. Replacement qualification and focused recovery gates remain in progress.

Repository: rodriveracom/org-zeroemployeeorg. Ruleset: 21196718, main. Current observed requirement: zeo from App15368. Desired single replacement: ci/zeo/org from App4796237. Keep strict source compatibility and the App binding. Preserve every unrelated rule, one independent approval, stale-review dismissal, last-push approval, additional approval for unattributed changes, merge-only method, deletion/non-fast-forward protections, conditions and bypass actors. Grant no publisher bypass.

1. With repository administration credentials, retrieve the complete current ruleset, including bypass_actors, and record retrieving identity, time and digest. Confirm whether the Operator export cited by elders is this complete authorized export. Principal's restricted view cannot establish that provenance.
2. Retrieve every applicable main-branch ruleset including parents and legacy branch protection using that administrator identity. Ensure the old check is not also required elsewhere. Principal observed only ruleset21196718 through effective rules; its legacy protection read returned404 and is not proof of absence.
3. Review the normal PR's exact source/base, independent Runtime receipt, App4796237 check and required approval. During the coordinated merge freeze, prepare the complete current-to-desired payload changing only the one context/integration pair. Compare all other JSON paths to the before export; refuse any unrelated delta. Obtain the administrator's approval of that concrete diff, then apply through the supported ruleset API or edit only that pair in GitHub's rule editor.
4. Read back the complete ruleset and effective main protections with administrator credentials. Verify the replacement pair is strict, App-bound and active, all unrelated settings unchanged and no old Actions requirement remains elsewhere.
5. Disable only the replaced workflows zeo.yml, zeo-sow-ruling-gate.yml and seat-watchdog-fixtures.yml after their mapped responsibilities have qualified replacements. Do not disable an unreviewed repository or fleet scope. Preserve the files and before states until their separately authorized retirement.
6. Demonstrate a failing candidate cannot merge, correct it, obtain fresh source/base qualification and independent approval, perform the protected merge, then record its main-branch execution and independent qualification. Principal must not self-approve or use another identity.

Rollback requires the exact original ruleset and a functioning original executor. Current Actions budget refusal and references to retired Python artifacts mean that merely re-enabling the old workflow is not a working rollback. If the original executor cannot be restored and qualified, keep the merge freeze and protection; repair the replacement. Do not restore an unsatisfiable gate while claiming service recovery, or drop protection to pass the demonstration.

Additional focused proof: an administrator with admin:repo_hook authority must inspect the GitHub webhook delivery for PR711 and request an actual redelivery. Record its delivery ID, resulting Woodpecker pipeline IDs and Runtime dispositions. Principal's hook-list request returned404 with that explicit missing-scope message. A local replay or two Runtime notifications must not be labeled GitHub redelivery.

`````

### runtime-standing-ci-source-v3.diff

`````diff
diff --git a/.release/server-ci-lifecycle.md b/.release/server-ci-lifecycle.md
new file mode 100644
index 0000000..2081add
--- /dev/null
+++ b/.release/server-ci-lifecycle.md
@@ -0,0 +1,7 @@
+---
+kind: minor
+---
+
+Add standing GitHub PR and main qualification through independently observed
+Woodpecker execution, current source and comparison-base checks, explicit manual
+requests and retry, complete range evidence, and serialized App check creation.
diff --git a/cmd/zeo/ci.go b/cmd/zeo/ci.go
index f9d5af7..a0671fa 100644
--- a/cmd/zeo/ci.go
+++ b/cmd/zeo/ci.go
@@ -12,6 +12,9 @@ import (
 )
 
 func ciCommand(args []string) error {
+	if len(args) > 0 && args[0] == "server" {
+		return serverCICommand(args[1:])
+	}
 	if len(args) > 0 && args[0] == "worker" {
 		return workerCICommand(args[1:])
 	}
diff --git a/cmd/zeo/ci_server.go b/cmd/zeo/ci_server.go
new file mode 100644
index 0000000..160034c
--- /dev/null
+++ b/cmd/zeo/ci_server.go
@@ -0,0 +1,82 @@
+package main
+
+import (
+	"context"
+	"errors"
+	"flag"
+	"os"
+	"os/signal"
+	"syscall"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
+)
+
+func serverCICommand(args []string) error {
+	if len(args) == 0 {
+		return errors.New("usage: zeo ci server <install|tick|serve> --runtime-root ROOT --policy ID")
+	}
+	flags := flag.NewFlagSet("ci server", flag.ContinueOnError)
+	root := flags.String("runtime-root", "", "private CI runtime root")
+	id := flags.String("policy", "", "installed lifecycle policy ID")
+	file := flags.String("file", "", "private lifecycle policy JSON")
+	interval := flags.Int("interval", 15, "seconds between lifecycle reconciliations")
+	pull := flags.Int("pull", -1, "current PR number; zero requests current main")
+	generation := flags.String("generation", "", "explicit manual attempt name")
+	if err := flags.Parse(args[1:]); err != nil {
+		return err
+	}
+	if flags.NArg() != 0 || *root == "" || *interval < 5 || *interval > 300 {
+		return errors.New("ci.server_options_invalid")
+	}
+	if args[0] == "install" {
+		var p delivery.ServerLifecyclePolicy
+		if err := readSingleJSON(*file, &p); err != nil {
+			return err
+		}
+		if err := delivery.InstallServerLifecycle(*root, p); err != nil {
+			return err
+		}
+		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED"})
+	}
+	if args[0] == "retry" {
+		return delivery.RetryServerLifecycle(*root, *id)
+	}
+	if args[0] == "request" {
+		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
+		defer cancel()
+		result, err := delivery.RequestServerQualification(ctx, *root, *id, *pull, *generation)
+		if err != nil {
+			return err
+		}
+		return writeBufferedJSON(result)
+	}
+	if args[0] != "tick" && args[0] != "serve" {
+		return errors.New("ci.server_command_invalid")
+	}
+	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
+	defer cancel()
+	for {
+		report, err := delivery.TickServerLifecycle(ctx, *root, *id)
+		if ctx.Err() != nil {
+			return nil
+		}
+		if err != nil {
+			if args[0] == "serve" {
+				return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "policy_id": *id})
+			}
+			return err
+		}
+		if err := writeBufferedJSON(report); err != nil {
+			return err
+		}
+		if args[0] == "tick" {
+			return nil
+		}
+		select {
+		case <-ctx.Done():
+			return nil
+		case <-time.After(time.Duration(*interval) * time.Second):
+		}
+	}
+}
diff --git a/internal/delivery/local_ci.go b/internal/delivery/local_ci.go
index 9772347..f40c1de 100644
--- a/internal/delivery/local_ci.go
+++ b/internal/delivery/local_ci.go
@@ -7,6 +7,7 @@ import (
 	"os"
 	"path/filepath"
 	"strconv"
+	"time"
 
 	"github.com/zeroemployeeorg/zero-employee/internal/localci"
 )
@@ -88,6 +89,15 @@ func PublishCIReceipt(ctx context.Context, store CIReceiptReader, p DeliveryPoli
 	if p.Repository != plan.Repository || p.RepositoryPath != plan.RepositoryPath {
 		return nil, errors.New("ci.delivery_policy_mismatch")
 	}
+	if locker, ok := store.(interface {
+		LockPublication(context.Context, string, string, string) (func(), error)
+	}); ok {
+		unlock, err := locker.LockPublication(ctx, plan.Repository, receipt.Request.HeadSHA, plan.CheckName)
+		if err != nil {
+			return nil, err
+		}
+		defer unlock()
+	}
 	if plan.Server != nil {
 		observer, ok := store.(interface {
 			ValidateServerPublication(context.Context, string) error
@@ -112,11 +122,20 @@ func PublishCIReceipt(ctx context.Context, store CIReceiptReader, p DeliveryPoli
 			return nil, errors.New("ci.receipt_superseded")
 		}
 	}
-	c, err := OpenPolicyClient(ctx, p)
+	openClient := OpenPolicyClient
+	if plan.Server != nil && plan.Server.Source != nil {
+		openClient = OpenServerCIClient
+	}
+	c, err := openClient(ctx, p)
 	if err != nil {
 		return nil, err
 	}
 	defer func() { c.Token = "" }()
+	if plan.Server != nil && plan.Server.Source != nil {
+		if err := c.validateServerSource(ctx, plan, receipt.Request); err != nil {
+			return nil, err
+		}
+	}
 	if admission != nil && plan.CheckName == admission.Config.OuterContext {
 		return PublishPolicyGate(ctx, c, *admission, readStore, receipt.Request.HeadSHA, nil)
 	}
@@ -153,6 +172,11 @@ func (c GitHubAppClient) publishCI(ctx context.Context, p localci.Plan, r localc
 		}
 	}
 	body := map[string]any{"name": p.CheckName, "head_sha": r.Request.HeadSHA, "status": "completed", "conclusion": conclusion, "external_id": external, "details_url": "https://github.com/" + p.Repository + "/commit/" + r.Request.HeadSHA, "output": map[string]string{"title": "Local verification " + r.State, "summary": digest}}
+	if p.Server != nil && p.Server.Source != nil {
+		// A same-head retry reuses the check; record this publication time
+		// instead of retaining an earlier attempt's completed_at timestamp.
+		body["completed_at"] = time.Now().UTC().Format(time.RFC3339)
+	}
 	method := http.MethodPost
 	endpoint := "/repos/" + p.Repository + "/check-runs"
 	if current != nil {
@@ -227,7 +251,7 @@ func discoverCI(ctx context.Context, store CIDiscoverySource, authority Delivery
 	for _, p := range policies {
 		eligible := []localci.Plan{}
 		for _, plan := range plans {
-			if plan.Repository == p.Repository && plan.RepositoryPath == p.RepositoryPath {
+			if plan.Server == nil && plan.Repository == p.Repository && plan.RepositoryPath == p.RepositoryPath {
 				eligible = append(eligible, plan)
 			}
 		}
diff --git a/internal/delivery/server_lifecycle.go b/internal/delivery/server_lifecycle.go
new file mode 100644
index 0000000..9d2fb24
--- /dev/null
+++ b/internal/delivery/server_lifecycle.go
@@ -0,0 +1,399 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"fmt"
+	"os"
+	"path/filepath"
+	"strconv"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// ServerLifecyclePolicy is private installed authority. Candidate configuration
+// cannot select its own observer, publisher, source bounds or trusted template.
+type ServerLifecyclePolicy struct {
+	Schema               string `json:"schema"`
+	ID                   string `json:"id"`
+	TemplatePlanID       string `json:"template_plan_id"`
+	TemplateDigest       string `json:"template_digest"`
+	PublisherPolicyID    string `json:"publisher_policy_id"`
+	PublisherDigest      string `json:"publisher_digest"`
+	FirstPipeline        int64  `json:"first_pipeline"`
+	MaxCandidates        int    `json:"max_candidates"`
+	MaxSourceBytes       int64  `json:"max_source_bytes"`
+	MaxRequests          int    `json:"max_requests"`
+	MaxStoredSourceBytes int64  `json:"max_stored_source_bytes"`
+	FetchTimeoutSeconds  int    `json:"fetch_timeout_seconds"`
+}
+
+func (p ServerLifecyclePolicy) validate() error {
+	if p.MaxRequests < 1 || p.MaxRequests > 10000 || p.MaxSourceBytes > 256<<20 || p.MaxStoredSourceBytes < p.MaxSourceBytes || p.MaxStoredSourceBytes > 4<<30 {
+		return errors.New("ci.server_lifecycle_storage_bounds_invalid")
+	}
+	if p.Schema != "zeo.server-lifecycle-policy/v1" || !authorityName(p.ID) || !authorityName(p.TemplatePlanID) || !authorityName(p.PublisherPolicyID) || !validDigest("sha256:"+p.TemplateDigest) || !validDigest("sha256:"+p.PublisherDigest) || p.FirstPipeline < 1 || p.MaxCandidates < 1 || p.MaxCandidates > 25 || p.MaxSourceBytes < 1 || p.MaxSourceBytes > 1<<30 || p.FetchTimeoutSeconds < 1 || p.FetchTimeoutSeconds > 600 {
+		return errors.New("ci.server_lifecycle_policy_invalid")
+	}
+	return nil
+}
+
+func InstallServerLifecycle(root string, p ServerLifecyclePolicy) error {
+	if err := seatprofile.ValidatePrivateDirectory(root); err != nil {
+		return err
+	}
+	if err := p.validate(); err != nil {
+		return err
+	}
+	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
+		return err
+	}
+	return queueJSON(filepath.Join(root, "server-ci", "policies", p.ID+".json"), p, true)
+}
+
+func serverLifecycleAuthorities(root string, p ServerLifecyclePolicy) (localci.Plan, DeliveryPolicy, error) {
+	plan, err := (localci.Store{Root: root}).Plan(p.TemplatePlanID)
+	if err != nil {
+		return plan, DeliveryPolicy{}, err
+	}
+	publisher, err := (DeliveryAuthorityStore{Root: root}).Policy(p.PublisherPolicyID)
+	if err != nil {
+		return plan, publisher, err
+	}
+	if plan.Server == nil || plan.Server.Source == nil || localci.Digest(plan) != p.TemplateDigest || localci.Digest(publisher) != p.PublisherDigest || publisher.Repository != plan.Repository || publisher.RepositoryPath != plan.RepositoryPath || publisher.BaseBranch != plan.Server.Source.TargetBranch {
+		return plan, publisher, errors.New("ci.server_lifecycle_authority_mismatch")
+	}
+	return plan, publisher, nil
+}
+
+type ServerLifecycleResult struct {
+	PullRequest int    `json:"pull_request"`
+	Head        string `json:"head"`
+	Base        string `json:"base"`
+	Pipeline    int64  `json:"pipeline,omitempty"`
+	RequestID   string `json:"request_id,omitempty"`
+	State       string `json:"state"`
+	Reason      string `json:"reason,omitempty"`
+}
+type ServerLifecycleReport struct {
+	PolicyID   string                  `json:"policy_id"`
+	At         time.Time               `json:"at"`
+	Candidates []ServerLifecycleResult `json:"candidates"`
+}
+type serverCandidate struct {
+	pull               int
+	head, base, branch string
+}
+
+func serverPipelineMatches(run localci.ServerPipeline, c serverCandidate, first int64) bool {
+	if run.Number < first || run.Commit != c.head {
+		return false
+	}
+	if run.Event == "push" || run.Event == "manual" {
+		return run.Ref == "refs/heads/"+c.branch
+	}
+	// Woodpecker's GitHub webhook reports the merge ref even when the
+	// pinned clone plugin checks out the exact PR head with merging disabled.
+	// Commit equality above and independent source/log checks still bind head.
+	prefix := "refs/pull/" + strconv.Itoa(c.pull) + "/"
+	return c.pull > 0 && run.Event == "pull_request" && (run.Ref == prefix+"head" || run.Ref == prefix+"merge")
+}
+
+// TickServerLifecycle is shared by the standing coordinator and the dedicated
+// CI service command. Polling reconciles genuine webhook delivery and supported
+// manual triggers; no actor acceptance harness participates in normal work.
+func TickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
+	if !authorityName(id) {
+		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_policy_invalid")
+	}
+	hold := filepath.Join(root, "server-ci", "held", id+".json")
+	if _, err := os.Stat(hold); err == nil {
+		return ServerLifecycleReport{}, errors.New("ci.server_lifecycle_requires_retry")
+	} else if !os.IsNotExist(err) {
+		return ServerLifecycleReport{}, err
+	}
+	report, err := tickServerLifecycle(ctx, root, id)
+	if err != nil && ctx.Err() == nil {
+		if persistErr := queueJSON(hold, map[string]string{"state": "BLOCKED", "reason": err.Error()}, true); persistErr != nil {
+			return report, errors.Join(err, persistErr)
+		}
+	}
+	return report, err
+}
+
+func RetryServerLifecycle(root, id string) error {
+	if !authorityName(id) {
+		return errors.New("ci.server_lifecycle_policy_invalid")
+	}
+	var p ServerLifecyclePolicy
+	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &p); err != nil {
+		return err
+	}
+	if _, _, err := serverLifecycleAuthorities(root, p); err != nil {
+		return err
+	}
+	err := os.Remove(filepath.Join(root, "server-ci", "held", id+".json"))
+	if os.IsNotExist(err) {
+		return nil
+	}
+	return err
+}
+
+func ServerLifecycleIDs(root string) ([]string, error) {
+	entries, err := os.ReadDir(filepath.Join(root, "server-ci", "policies"))
+	if os.IsNotExist(err) {
+		return nil, nil
+	}
+	if err != nil {
+		return nil, err
+	}
+	ids := []string{}
+	for _, entry := range entries {
+		if entry.IsDir() || filepath.Ext(entry.Name()) != ".json" {
+			return nil, errors.New("ci.server_lifecycle_inventory_invalid")
+		}
+		ids = append(ids, entry.Name()[:len(entry.Name())-5])
+	}
+	return ids, nil
+}
+
+func tickServerLifecycle(ctx context.Context, root, id string) (ServerLifecycleReport, error) {
+	report := ServerLifecycleReport{PolicyID: id, At: time.Now().UTC(), Candidates: []ServerLifecycleResult{}}
+	if !authorityName(id) {
+		return report, errors.New("ci.server_lifecycle_policy_invalid")
+	}
+	var policy ServerLifecyclePolicy
+	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
+		return report, err
+	}
+	if policy.ID != id || policy.validate() != nil {
+		return report, errors.New("ci.server_lifecycle_policy_invalid")
+	}
+	template, publisher, err := serverLifecycleAuthorities(root, policy)
+	if err != nil {
+		return report, err
+	}
+	store := localci.Store{Root: root}
+	// One admitted root owns discovery and initial publication. Separate roots
+	// must not be installed with competing authority for this repository.
+	unlock, err := store.LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
+	if err != nil {
+		return report, err
+	}
+	defer unlock()
+	client, err := OpenServerCIClient(ctx, publisher)
+	if err != nil {
+		return report, err
+	}
+	defer func() { client.Token = "" }()
+	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
+	if err != nil {
+		return report, err
+	}
+	runs, err := localci.ServerPipelines(ctx, template)
+	if err != nil {
+		return report, err
+	}
+	for _, candidate := range candidates {
+		if ctx.Err() != nil {
+			return report, ctx.Err()
+		}
+		result := processServerCandidate(ctx, root, policy, template, publisher, client, candidate, runs)
+		report.Candidates = append(report.Candidates, result)
+	}
+	err = queueJSON(filepath.Join(root, "server-ci", "reports", id+".json"), report, false)
+	return report, err
+}
+
+func stringRepeatZeroSHA() string { return "0000000000000000000000000000000000000000" }
+
+func (c GitHubAppClient) serverCandidates(ctx context.Context, p DeliveryPolicy, limit int) ([]serverCandidate, error) {
+	target, err := c.serverTarget(ctx, p.Repository, p.BaseBranch)
+	if err != nil {
+		return nil, err
+	}
+	ids, code := c.OpenPulls(ctx, p.Repository, p.BaseBranch)
+	if code != "" {
+		return nil, errors.New(code)
+	}
+	candidates := []serverCandidate{}
+	for _, id := range ids {
+		pull, code := c.pull(ctx, p.Repository, id)
+		if code != "" {
+			return nil, errors.New(code)
+		}
+		if pull.Number != id || pull.Merged || pull.Draft || pull.State != "open" || pull.Head.Repo.FullName != p.Repository || pull.Base.Ref != p.BaseBranch || !containsString(p.AuthorLogins, pull.User.Login) || !p.allowsBranch(pull.Head.Ref) {
+			continue
+		}
+		if !validSHA(pull.Head.SHA) || pull.Base.SHA != target {
+			return nil, errors.New("ci.github_source_observation_changed")
+		}
+		if len(candidates) >= limit {
+			return nil, errors.New("ci.server_candidate_limit")
+		}
+		candidates = append(candidates, serverCandidate{id, pull.Head.SHA, target, pull.Head.Ref})
+	}
+	parent, err := c.serverParent(ctx, p.Repository, target)
+	if err != nil {
+		return nil, err
+	}
+	candidates = append(candidates, serverCandidate{0, target, parent, p.BaseBranch})
+	return candidates, nil
+}
+
+func processServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, publisher DeliveryPolicy, client GitHubAppClient, candidate serverCandidate, runs []localci.ServerPipeline) ServerLifecycleResult {
+	result := ServerLifecycleResult{PullRequest: candidate.pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
+	var admittedPlan localci.Plan
+	var admittedRequest localci.Request
+	fail := func(err error) ServerLifecycleResult {
+		result.State = "BLOCKED"
+		result.Reason = err.Error()
+		if ctx.Err() == nil {
+			pendingPlan, pendingRequest := admittedPlan, admittedRequest
+			if pendingRequest.ID == "" {
+				// A refusal before source storage must also invalidate an old
+				// success. This is pending metadata, never an admitted receipt.
+				pendingPlan = template
+				server, source := *template.Server, *template.Server.Source
+				source.PullRequest = candidate.pull
+				server.Source, server.BaseSHA = &source, candidate.base
+				pendingPlan.Server = &server
+				pendingRequest = localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
+			}
+			if pendingErr := client.serverPending(ctx, localci.Store{Root: root}, pendingPlan, pendingRequest); pendingErr != nil {
+				result.Reason = errors.Join(err, pendingErr).Error()
+			}
+		}
+		return result
+	}
+	var selected localci.ServerPipeline
+	for _, run := range runs {
+		if serverPipelineMatches(run, candidate, policy.FirstPipeline) && run.Number > selected.Number {
+			selected = run
+		}
+	}
+	changedBase := false
+	if selected.Number > 0 {
+		requests, err := (localci.Store{Root: root}).Requests()
+		if err != nil {
+			return fail(err)
+		}
+		for _, request := range requests {
+			if request.Repository != template.Repository || request.HeadSHA != candidate.head || request.BaseSHA == candidate.base {
+				continue
+			}
+			prior, err := (localci.Store{Root: root}).Plan(request.PlanID)
+			if err != nil {
+				return fail(err)
+			}
+			if prior.Server != nil && prior.Server.Source != nil && prior.Server.Source.PullRequest == candidate.pull && prior.Server.Source.PipelineNumber == selected.Number {
+				changedBase = true
+			}
+		}
+	}
+	if selected.Number == 0 || changedBase {
+		// A normal main push is the admission event for main; absence cannot be
+		// replaced with an invented historical execution at service installation.
+		if candidate.pull == 0 {
+			result.Reason = "ci.server_main_execution_pending"
+			return result
+		}
+		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, "automatic")
+		if err != nil {
+			return fail(err)
+		}
+		result.Pipeline = number
+		result.Reason = "ci.server_execution_pending"
+		return result
+	}
+
+	result.Pipeline = selected.Number
+	plan := template
+	server := *template.Server
+	source := *template.Server.Source
+	server.Source = &source
+	plan.Server = &server
+	source.PullRequest = candidate.pull
+	source.PipelineNumber = selected.Number
+	server.BaseSHA = candidate.base
+	server.Event = selected.Event
+	server.Ref = selected.Ref
+	plan.ID = "server-" + localci.Digest(struct {
+		Policy, Head, Base string
+		Pipeline           int64
+	}{localci.Digest(policy), candidate.head, candidate.base, selected.Number})[:40]
+	store := localci.Store{Root: root}
+	if err := store.Install(plan); err != nil {
+		return fail(err)
+	}
+	// Freeze a source tuple before execution finishes, so a previous receipt
+	// cannot win the publication boundary while a new qualification is pending.
+	key := localci.Request{PlanID: plan.ID, PlanDigest: localci.Digest(plan), Repository: plan.Repository, HeadSHA: candidate.head, BaseSHA: candidate.base, Generation: "server"}
+	request, err := store.Request(key.Key())
+	if err != nil {
+		requests, err := store.Requests()
+		if err != nil {
+			return fail(err)
+		}
+		if len(requests) >= policy.MaxRequests {
+			return fail(errors.New("ci.server_request_capacity_refused"))
+		}
+		var used int64
+		for _, prior := range requests {
+			size, err := store.SourceSize(prior.ID)
+			if err != nil {
+				return fail(err)
+			}
+			used += size
+		}
+		if used > policy.MaxStoredSourceBytes-policy.MaxSourceBytes {
+			return fail(errors.New("ci.server_source_capacity_refused"))
+		}
+		bundle, cleanup, err := FreezeFleetSource(ctx, client, root, plan.Repository, candidate.head, candidate.base, policy.MaxSourceBytes, policy.FetchTimeoutSeconds)
+		if err != nil {
+			return fail(err)
+		}
+		defer cleanup()
+		file, err := os.Open(bundle)
+		if err != nil {
+			return fail(err)
+		}
+		request, err = store.PrepareFrozen(ctx, plan.ID, candidate.head, candidate.base, "server", file, policy.MaxSourceBytes)
+		file.Close()
+		if err != nil {
+			return fail(err)
+		}
+	}
+	result.RequestID = request.ID
+	admittedPlan, admittedRequest = plan, request
+	if err := client.validateServerSource(ctx, plan, request); err != nil {
+		return fail(err)
+	}
+	if selected.Status == "pending" || selected.Status == "running" {
+		if err := client.serverPending(ctx, store, plan, request); err != nil {
+			return fail(err)
+		}
+		result.Reason = "ci.server_execution_pending"
+		return result
+	}
+	if selected.Status != "success" && selected.Status != "failure" {
+		return fail(fmt.Errorf("ci.server_execution_%s", selected.Status))
+	}
+	receipt, err := store.ObserveServer(ctx, request.ID, server.CredentialFile, selected.Number)
+	if err != nil {
+		return fail(err)
+	}
+	// Re-observe even after a known publication: evidence alteration or target
+	// movement is never hidden by a local success marker.
+	publication, err := PublishCIReceipt(ctx, store, publisher, request.ID)
+	if err != nil {
+		return fail(err)
+	}
+	if err := RecordCIPublication(root, request.ID, publication); err != nil {
+		return fail(err)
+	}
+	result.State = receipt.State
+	return result
+}
diff --git a/internal/delivery/server_pending.go b/internal/delivery/server_pending.go
new file mode 100644
index 0000000..1c78957
--- /dev/null
+++ b/internal/delivery/server_pending.go
@@ -0,0 +1,88 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"net/http"
+	"strconv"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+// Pending is non-authorizing provider metadata, never a receipt. GitHub cannot
+// reopen a completed check, so its existing result becomes action_required
+// until fresh qualification replaces it. The logical check ID stays stable.
+func (c GitHubAppClient) serverPending(ctx context.Context, store localci.Store, plan localci.Plan, r localci.Request) error {
+	unlock, err := store.LockPublication(ctx, plan.Repository, r.HeadSHA, plan.CheckName)
+	if err != nil {
+		return err
+	}
+	defer unlock()
+	return c.serverPendingLocked(ctx, plan, r)
+}
+
+// Caller holds the publication lock through any subsequent execution dispatch.
+func (c GitHubAppClient) serverPendingLocked(ctx context.Context, plan localci.Plan, r localci.Request) error {
+	if err := c.validateServerSource(ctx, plan, r); err != nil {
+		return err
+	}
+	external := "zeo-ci-" + localci.Digest(struct{ Repo, Head, Check string }{plan.Repository, r.HeadSHA, plan.CheckName})
+	runs, code := c.checkRuns(ctx, plan.Repository, r.HeadSHA, plan.CheckName)
+	if code != "" {
+		return errors.New(code)
+	}
+	method, path := http.MethodPost, "/repos/"+plan.Repository+"/check-runs"
+	status, conclusion := "in_progress", ""
+	matches := 0
+	for _, run := range runs {
+		if run.App.ID != c.AppID {
+			continue
+		}
+		matches++
+		if matches > 1 || run.ExternalID != external {
+			return errors.New("ci.check_conflict")
+		}
+		method = http.MethodPatch
+		if run.Status == "completed" || run.Conclusion != "" {
+			status, conclusion = "completed", "action_required"
+		}
+		path += "/" + strconv.FormatInt(run.ID, 10)
+	}
+	title := "Runtime qualification pending"
+	if conclusion != "" {
+		title = "Fresh Runtime qualification required"
+	}
+	body := map[string]any{"name": plan.CheckName, "head_sha": r.HeadSHA, "external_id": external, "status": status, "output": map[string]string{"title": title, "summary": "head=" + r.HeadSHA + " base=" + r.BaseSHA + " plan=" + r.PlanDigest + "; awaiting fresh evidence; no qualification receipt"}}
+	if conclusion != "" {
+		body["conclusion"] = conclusion
+		body["completed_at"] = time.Now().UTC().Format(time.RFC3339)
+	}
+	if method == http.MethodPatch {
+		delete(body, "head_sha")
+	}
+	var written githubCheckRun
+	if code := c.do(ctx, method, path, body, &written); code != "" {
+		return errors.New(code)
+	}
+	if written.App.ID != c.AppID || written.HeadSHA != r.HeadSHA || written.ExternalID != external || written.Status != status || written.Conclusion != conclusion {
+		return errors.New("ci.check_not_converged")
+	}
+	observed, code := c.checkRuns(ctx, plan.Repository, r.HeadSHA, plan.CheckName)
+	if code != "" {
+		return errors.New(code)
+	}
+	matches = 0
+	for _, run := range observed {
+		if run.App.ID == c.AppID {
+			matches++
+			if run.Status != status || run.Conclusion != conclusion || run.ExternalID != external {
+				return errors.New("ci.check_not_converged")
+			}
+		}
+	}
+	if matches != 1 {
+		return errors.New("ci.check_not_converged")
+	}
+	return nil
+}
diff --git a/internal/delivery/server_pending_test.go b/internal/delivery/server_pending_test.go
new file mode 100644
index 0000000..dae039a
--- /dev/null
+++ b/internal/delivery/server_pending_test.go
@@ -0,0 +1,124 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"net/http"
+	"net/http/httptest"
+	"os"
+	"strings"
+	"sync"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+func TestConcurrentInitialServerChecksCreateOneProviderRun(t *testing.T) {
+	testServerPending(t, false)
+}
+
+func TestPreAdmissionFailureInvalidatesExistingSuccess(t *testing.T) {
+	testServerPending(t, true)
+}
+
+func testServerPending(t *testing.T, failedAdmission bool) {
+	t.Helper()
+	head, base := strings.Repeat("a", 40), strings.Repeat("b", 40)
+	var mu sync.Mutex
+	var current *githubCheckRun
+	posts, patches := 0, 0
+	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+		mu.Lock()
+		defer mu.Unlock()
+		switch {
+		case r.URL.Path == "/repos/owner/repo/git/ref/heads/main":
+			json.NewEncoder(w).Encode(map[string]any{"object": map[string]string{"sha": head}})
+		case r.URL.Path == "/repos/owner/repo/commits/"+head:
+			json.NewEncoder(w).Encode(map[string]any{"sha": head, "parents": []map[string]string{{"sha": base}}})
+		case r.Method == "GET" && strings.HasSuffix(r.URL.Path, "/check-runs"):
+			runs := []githubCheckRun{}
+			if current != nil {
+				runs = append(runs, *current)
+			}
+			json.NewEncoder(w).Encode(map[string]any{"total_count": len(runs), "check_runs": runs})
+		case r.Method == "POST" || r.Method == "PATCH":
+			if r.Method == "POST" {
+				posts++
+			} else {
+				patches++
+			}
+			var payload map[string]json.RawMessage
+			if err := json.NewDecoder(r.Body).Decode(&payload); err != nil {
+				t.Error(err)
+				w.WriteHeader(400)
+				return
+			}
+			// GitHub rejects null, and omitting conclusion cannot reopen an
+			// already completed check. Preserve that actual provider behavior.
+			if value, exists := payload["conclusion"]; exists && string(value) == "null" {
+				w.WriteHeader(http.StatusUnprocessableEntity)
+				return
+			}
+			encoded, _ := json.Marshal(payload)
+			var written githubCheckRun
+			if err := json.Unmarshal(encoded, &written); err != nil {
+				t.Error(err)
+				w.WriteHeader(400)
+				return
+			}
+			if current != nil && current.Status == "completed" {
+				if _, supplied := payload["conclusion"]; !supplied {
+					written.Status, written.Conclusion = current.Status, current.Conclusion
+				}
+			}
+			written.ID = 123
+			written.App.ID = 4796237
+			written.HeadSHA = head
+			current = &written
+			json.NewEncoder(w).Encode(written)
+		default:
+			t.Error(r.Method, r.URL.Path)
+			w.WriteHeader(404)
+		}
+	}))
+	defer server.Close()
+	root := t.TempDir()
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	store := localci.Store{Root: root}
+	plan := localci.Plan{Repository: "owner/repo", CheckName: "ci/zeo/org", Server: &localci.ServerPolicy{Source: &localci.ServerSource{TargetBranch: "main"}}}
+	request := localci.Request{HeadSHA: head, BaseSHA: base, PlanDigest: strings.Repeat("c", 64)}
+	client := GitHubAppClient{BaseURL: server.URL, Repository: "owner/repo", Token: "fixture", AppID: 4796237}
+	if failedAdmission {
+		external := "zeo-ci-" + localci.Digest(struct{ Repo, Head, Check string }{plan.Repository, head, plan.CheckName})
+		current = &githubCheckRun{ID: 123, HeadSHA: head, ExternalID: external, Status: "completed", Conclusion: "success"}
+		current.App.ID = 4796237
+		candidate := serverCandidate{head: head, base: base, branch: "main"}
+		run := localci.ServerPipeline{Number: 30, Commit: head, Event: "push", Ref: "refs/heads/main"}
+		// This deliberately incomplete plan refuses before request admission.
+		result := processServerCandidate(context.Background(), root, ServerLifecyclePolicy{FirstPipeline: 1}, plan, DeliveryPolicy{}, client, candidate, []localci.ServerPipeline{run})
+		if result.State != "BLOCKED" || result.RequestID != "" || posts != 0 || patches != 1 || current.Status != "completed" || current.Conclusion != "action_required" {
+			t.Fatalf("refusal retained success: result=%+v posts=%d patches=%d check=%+v", result, posts, patches, current)
+		}
+		if err := client.serverPending(context.Background(), store, plan, request); err != nil {
+			t.Fatal(err)
+		}
+		if posts != 0 || patches != 2 || current.ID != 123 || current.Conclusion != "action_required" {
+			t.Fatal("duplicate pending notification changed the logical check")
+		}
+		return
+	}
+	var wg sync.WaitGroup
+	for range 2 {
+		wg.Go(func() {
+			if err := client.serverPending(context.Background(), store, plan, request); err != nil {
+				t.Error(err)
+			}
+		})
+	}
+	wg.Wait()
+	if posts != 1 || patches != 1 || current == nil || current.Status != "in_progress" {
+		t.Fatalf("posts=%d patches=%d check=%+v", posts, patches, current)
+	}
+}
diff --git a/internal/delivery/server_source.go b/internal/delivery/server_source.go
new file mode 100644
index 0000000..8081d0f
--- /dev/null
+++ b/internal/delivery/server_source.go
@@ -0,0 +1,89 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"net/http"
+	"net/url"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+// Standing CI can read source and publish checks, but its token cannot merge a
+// pull request or write repository contents.
+func OpenServerCIClient(ctx context.Context, p DeliveryPolicy) (GitHubAppClient, error) {
+	if err := p.Validate(); err != nil {
+		return GitHubAppClient{}, err
+	}
+	if p.IssuedAt.After(time.Now()) || !p.ExpiresAt.After(time.Now()) {
+		return GitHubAppClient{}, errors.New("delivery.policy_expired")
+	}
+	scope := InstallationScope{Repositories: []string{strings.Split(p.Repository, "/")[1]}, Permissions: map[string]string{"checks": "write", "contents": "read", "pull_requests": "read"}}
+	token, err := ExchangeInstallationToken(ctx, p.Identity, KeychainSecretSource{ServiceName: p.KeychainService, AccountName: p.KeychainAccount}, GitHubInstallationTokenExchanger{BaseURL: p.Identity.APIBaseURL}, scope, time.Now().UTC())
+	if err != nil {
+		return GitHubAppClient{}, err
+	}
+	return GitHubAppClient{BaseURL: p.Identity.APIBaseURL, Token: token.Token, AppID: p.Identity.ExpectedIntegrationID, Repository: p.Repository}, nil
+}
+
+func (c GitHubAppClient) serverTarget(ctx context.Context, repository, branch string) (string, error) {
+	var ref struct {
+		Object struct {
+			SHA string `json:"sha"`
+		} `json:"object"`
+	}
+	if code := c.do(ctx, http.MethodGet, "/repos/"+repository+"/git/ref/heads/"+url.PathEscape(branch), nil, &ref); code != "" {
+		return "", errors.New(code)
+	}
+	if !validSHA(ref.Object.SHA) {
+		return "", errors.New("ci.github_target_invalid")
+	}
+	return ref.Object.SHA, nil
+}
+
+func (c GitHubAppClient) serverParent(ctx context.Context, repository, head string) (string, error) {
+	var commit struct {
+		SHA     string `json:"sha"`
+		Parents []struct {
+			SHA string `json:"sha"`
+		} `json:"parents"`
+	}
+	if code := c.do(ctx, http.MethodGet, "/repos/"+repository+"/commits/"+head, nil, &commit); code != "" {
+		return "", errors.New(code)
+	}
+	if commit.SHA != head || len(commit.Parents) == 0 || !validSHA(commit.Parents[0].SHA) {
+		return "", errors.New("ci.github_parent_invalid")
+	}
+	return commit.Parents[0].SHA, nil
+}
+
+func (c GitHubAppClient) validateServerSource(ctx context.Context, plan localci.Plan, request localci.Request) error {
+	source := plan.Server.Source
+	target, err := c.serverTarget(ctx, plan.Repository, source.TargetBranch)
+	if err != nil {
+		return err
+	}
+	if source.PullRequest > 0 {
+		pull, code := c.pull(ctx, plan.Repository, source.PullRequest)
+		if code != "" {
+			return errors.New(code)
+		}
+		if pull.Number != source.PullRequest || pull.Merged || pull.State != "open" || pull.Draft || pull.Head.Repo.FullName != plan.Repository || pull.Head.SHA != request.HeadSHA || pull.Base.SHA != request.BaseSHA || pull.Base.Ref != source.TargetBranch || target != request.BaseSHA {
+			return errors.New("ci.github_source_superseded")
+		}
+	} else {
+		if target != request.HeadSHA {
+			return errors.New("ci.github_source_superseded")
+		}
+		parent, err := c.serverParent(ctx, plan.Repository, target)
+		if err != nil {
+			return err
+		}
+		if parent != request.BaseSHA {
+			return errors.New("ci.github_comparison_base_changed")
+		}
+	}
+	return nil
+}
diff --git a/internal/delivery/server_source_test.go b/internal/delivery/server_source_test.go
new file mode 100644
index 0000000..4e031b0
--- /dev/null
+++ b/internal/delivery/server_source_test.go
@@ -0,0 +1,95 @@
+package delivery
+
+import (
+	"context"
+	"encoding/json"
+	"net/http"
+	"net/http/httptest"
+	"strings"
+	"testing"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+func TestServerPublicationChecksLivePullHeadAndTarget(t *testing.T) {
+	head, base := strings.Repeat("a", 40), strings.Repeat("b", 40)
+	target := base
+	pull := livePull{Number: 12, State: "open"}
+	pull.Head.SHA = head
+	pull.Head.Ref = "principal/change"
+	pull.Head.Repo.FullName = "owner/repo"
+	pull.Base.SHA = base
+	pull.Base.Ref = "main"
+	server := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+		switch r.URL.Path {
+		case "/repos/owner/repo/git/ref/heads/main":
+			json.NewEncoder(w).Encode(map[string]any{"object": map[string]string{"sha": target}})
+		case "/repos/owner/repo/pulls/12":
+			json.NewEncoder(w).Encode(pull)
+		default:
+			t.Errorf("unexpected path %s", r.URL.Path)
+			w.WriteHeader(404)
+		}
+	}))
+	defer server.Close()
+	client := GitHubAppClient{BaseURL: server.URL, Repository: "owner/repo", Token: "test", AppID: 1}
+	plan := localci.Plan{Repository: "owner/repo", Server: &localci.ServerPolicy{Source: &localci.ServerSource{TargetBranch: "main", PullRequest: 12}}}
+	request := localci.Request{HeadSHA: head, BaseSHA: base}
+	if err := client.validateServerSource(context.Background(), plan, request); err != nil {
+		t.Fatal(err)
+	}
+	for _, mutate := range []func(){func() { target = strings.Repeat("c", 40) }, func() { pull.Head.SHA = strings.Repeat("d", 40) }, func() { pull.Base.SHA = strings.Repeat("e", 40) }, func() { pull.Draft = true }, func() { pull.Merged = true }, func() { pull.Head.Repo.FullName = "foreign/repo" }} {
+		old := pull
+		oldTarget := target
+		mutate()
+		if err := client.validateServerSource(context.Background(), plan, request); err == nil {
+			t.Fatal("accepted stale source")
+		}
+		pull = old
+		target = oldTarget
+	}
+}
+
+func TestServerPipelineSelectionKeepsEventAndSourceAuthority(t *testing.T) {
+	candidate := serverCandidate{pull: 12, head: strings.Repeat("a", 40), base: strings.Repeat("b", 40), branch: "principal/change"}
+	for _, event := range []string{"push", "manual", "pull_request"} {
+		ref := "refs/heads/principal/change"
+		if event == "pull_request" {
+			ref = "refs/pull/12/head"
+		}
+		run := localci.ServerPipeline{Number: 30, Commit: candidate.head, Event: event, Ref: ref}
+		if !serverPipelineMatches(run, candidate, 25) {
+			t.Fatal(event)
+		}
+		run.Number = 24
+		if serverPipelineMatches(run, candidate, 25) {
+			t.Fatal("historical run admitted")
+		}
+		run.Number = 30
+		run.Ref = "refs/heads/main"
+		if serverPipelineMatches(run, candidate, 25) {
+			t.Fatal("foreign ref admitted")
+		}
+	}
+}
+
+func TestGitHubMergeEventRefStillRequiresExactPullHead(t *testing.T) {
+	candidate := serverCandidate{pull: 711, head: strings.Repeat("a", 40), base: strings.Repeat("b", 40), branch: "principal/change"}
+	run := localci.ServerPipeline{Number: 22, Commit: candidate.head, Event: "pull_request", Ref: "refs/pull/711/merge"}
+	if !serverPipelineMatches(run, candidate, 22) {
+		t.Fatal("actual GitHub event ref refused")
+	}
+	for _, mutate := range []func(*localci.ServerPipeline){
+		func(r *localci.ServerPipeline) { r.Commit = strings.Repeat("c", 40) },
+		func(r *localci.ServerPipeline) { r.Ref = "refs/pull/712/merge" },
+		func(r *localci.ServerPipeline) { r.Ref = "refs/pull/711/merge/extra" },
+		func(r *localci.ServerPipeline) { r.Event = "push" },
+		func(r *localci.ServerPipeline) { r.Number = 21 },
+	} {
+		bad := run
+		mutate(&bad)
+		if serverPipelineMatches(bad, candidate, 22) {
+			t.Fatalf("foreign execution admitted: %+v", bad)
+		}
+	}
+}
diff --git a/internal/delivery/server_trigger.go b/internal/delivery/server_trigger.go
new file mode 100644
index 0000000..f985bdc
--- /dev/null
+++ b/internal/delivery/server_trigger.go
@@ -0,0 +1,132 @@
+package delivery
+
+import (
+	"context"
+	"errors"
+	"path/filepath"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/localci"
+)
+
+// RequestServerQualification is the supported manual/retry path. The caller
+// selects a current PR and attempt name, never arbitrary source or policy bytes.
+func RequestServerQualification(ctx context.Context, root, id string, pull int, generation string) (ServerLifecycleResult, error) {
+	var result ServerLifecycleResult
+	if !authorityName(id) || !authorityName(generation) || len(generation) > 64 || pull < 0 {
+		return result, errors.New("ci.server_manual_request_invalid")
+	}
+	var policy ServerLifecyclePolicy
+	if err := readEffectJSON(filepath.Join(root, "server-ci", "policies", id+".json"), &policy); err != nil {
+		return result, err
+	}
+	if policy.ID != id || policy.validate() != nil {
+		return result, errors.New("ci.server_lifecycle_policy_invalid")
+	}
+	template, publisher, err := serverLifecycleAuthorities(root, policy)
+	if err != nil {
+		return result, err
+	}
+	unlock, err := (localci.Store{Root: root}).LockPublication(ctx, template.Repository, stringRepeatZeroSHA(), "server-lifecycle-"+id)
+	if err != nil {
+		return result, err
+	}
+	defer unlock()
+	client, err := OpenServerCIClient(ctx, publisher)
+	if err != nil {
+		return result, err
+	}
+	defer func() { client.Token = "" }()
+	candidates, err := client.serverCandidates(ctx, publisher, policy.MaxCandidates)
+	if err != nil {
+		return result, err
+	}
+	runs, err := localci.ServerPipelines(ctx, template)
+	if err != nil {
+		return result, err
+	}
+	for _, candidate := range candidates {
+		if candidate.pull != pull {
+			continue
+		}
+		result = ServerLifecycleResult{PullRequest: pull, Head: candidate.head, Base: candidate.base, State: "WAITING"}
+		for _, run := range runs {
+			if serverPipelineMatches(run, candidate, policy.FirstPipeline) && (run.Status == "pending" || run.Status == "running") {
+				return result, errors.New("ci.server_execution_already_pending")
+			}
+		}
+		number, err := startServerCandidate(ctx, root, policy, template, client, candidate, generation)
+		result.Pipeline = number
+		return result, err
+	}
+	return result, errors.New("ci.server_candidate_not_admitted")
+}
+
+func triggerServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, candidate serverCandidate, generation string) (int64, error) {
+	key := localci.Digest(struct{ Policy, Head, Base, Generation string }{localci.Digest(policy), candidate.head, candidate.base, generation})
+	path := filepath.Join(root, "server-ci", "triggers", key+".json")
+	responsePath := filepath.Join(root, "server-ci", "trigger-responses", key+".json")
+	var existing struct {
+		Pipeline int64 `json:"pipeline"`
+	}
+	if err := readEffectJSON(responsePath, &existing); err == nil {
+		return existing.Pipeline, nil
+	}
+	message := "ZEO Runtime qualification " + key
+	prior, err := localci.FindServerTrigger(ctx, template, message)
+	if err != nil {
+		return 0, err
+	}
+	if prior.Number > 0 {
+		if !serverPipelineMatches(prior, candidate, policy.FirstPipeline) {
+			return 0, errors.New("ci.server_trigger_source_changed")
+		}
+		if err := queueJSON(responsePath, map[string]int64{"pipeline": prior.Number}, true); err != nil {
+			return 0, err
+		}
+		return prior.Number, nil
+	}
+	var intent map[string]string
+	if err := readEffectJSON(path, &intent); err == nil {
+		return 0, errors.New("ci.server_trigger_requires_reconciliation")
+	}
+	if err := queueJSON(path, map[string]string{"repository": template.Repository, "check": template.CheckName, "head": candidate.head, "base": candidate.base, "generation": generation, "state": "DISPATCHING"}, true); err != nil {
+		return 0, err
+	}
+	run, err := localci.CreateServerPipeline(ctx, template, candidate.branch, message, candidate.base)
+	if err != nil {
+		return 0, err
+	}
+	if !serverPipelineMatches(run, candidate, policy.FirstPipeline) {
+		return 0, errors.New("ci.server_trigger_source_changed")
+	}
+	if err := queueJSON(responsePath, map[string]int64{"pipeline": run.Number}, true); err != nil {
+		return 0, err
+	}
+	return run.Number, nil
+}
+
+// Discovery serialization and publication serialization have different readers.
+// Hold the latter across blocking metadata, durable intent and provider dispatch,
+// so a direct older-receipt publisher cannot reopen the check between them.
+func startServerCandidate(ctx context.Context, root string, policy ServerLifecyclePolicy, template localci.Plan, client GitHubAppClient, candidate serverCandidate, generation string) (int64, error) {
+	store := localci.Store{Root: root}
+	unlock, err := store.LockPublication(ctx, template.Repository, candidate.head, template.CheckName)
+	if err != nil {
+		return 0, err
+	}
+	defer unlock()
+	key := localci.Digest(struct{ Policy, Head, Base, Generation string }{localci.Digest(policy), candidate.head, candidate.base, generation})
+	if err := store.RequireResolvedServerTriggers(template.Repository, candidate.head, template.CheckName, key); err != nil {
+		return 0, err
+	}
+	pendingPlan := template
+	server, source := *template.Server, *template.Server.Source
+	source.PullRequest = candidate.pull
+	server.Source, server.BaseSHA = &source, candidate.base
+	pendingPlan.Server = &server
+	pending := localci.Request{HeadSHA: candidate.head, BaseSHA: candidate.base, PlanDigest: localci.Digest(pendingPlan)}
+	if err := client.serverPendingLocked(ctx, pendingPlan, pending); err != nil {
+		return 0, err
+	}
+	return triggerServerCandidate(ctx, root, policy, template, candidate, generation)
+}
diff --git a/internal/localci/publication_lock.go b/internal/localci/publication_lock.go
new file mode 100644
index 0000000..81634da
--- /dev/null
+++ b/internal/localci/publication_lock.go
@@ -0,0 +1,60 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"os"
+	"path/filepath"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+	"golang.org/x/sys/unix"
+)
+
+// LockPublication serializes provider lookup/create/readback across processes
+// using this admitted root. The lock inode persists across process failures.
+func (s Store) LockPublication(ctx context.Context, repository, head, check string) (func(), error) {
+	if !repoPattern.MatchString(repository) || !shaPattern.MatchString(head) || check == "" {
+		return nil, errors.New("ci.publication_lock_identity_invalid")
+	}
+	if err := seatprofile.ValidatePrivateDirectory(s.Root); err != nil {
+		return nil, err
+	}
+	dir := s.dir("publication-locks")
+	if err := os.MkdirAll(dir, 0700); err != nil {
+		return nil, err
+	}
+	if err := seatprofile.ValidatePrivateDirectory(dir); err != nil {
+		return nil, err
+	}
+	path := filepath.Join(dir, Digest(struct{ Repository, Head, Check string }{repository, head, check})+".lock")
+	fd, err := unix.Open(path, unix.O_RDWR|unix.O_CREAT|unix.O_NOFOLLOW|unix.O_CLOEXEC, 0600)
+	if err != nil {
+		return nil, err
+	}
+	var stat unix.Stat_t
+	if err = unix.Fstat(fd, &stat); err != nil || stat.Mode&unix.S_IFMT != unix.S_IFREG || stat.Mode&077 != 0 || int(stat.Uid) != os.Getuid() {
+		unix.Close(fd)
+		return nil, errors.New("ci.publication_lock_unsafe")
+	}
+	for {
+		if err = ctx.Err(); err != nil {
+			unix.Close(fd)
+			return nil, err
+		}
+		err = unix.Flock(fd, unix.LOCK_EX|unix.LOCK_NB)
+		if err == nil {
+			return func() { unix.Flock(fd, unix.LOCK_UN); unix.Close(fd) }, nil
+		}
+		if !errors.Is(err, unix.EWOULDBLOCK) && !errors.Is(err, unix.EAGAIN) {
+			unix.Close(fd)
+			return nil, err
+		}
+		select {
+		case <-ctx.Done():
+			unix.Close(fd)
+			return nil, ctx.Err()
+		case <-time.After(25 * time.Millisecond):
+		}
+	}
+}
diff --git a/internal/localci/publication_lock_test.go b/internal/localci/publication_lock_test.go
new file mode 100644
index 0000000..88e028e
--- /dev/null
+++ b/internal/localci/publication_lock_test.go
@@ -0,0 +1,58 @@
+package localci
+
+import (
+	"context"
+	"errors"
+	"os"
+	"strings"
+	"sync"
+	"sync/atomic"
+	"testing"
+	"time"
+)
+
+func TestPublicationLockSerializesInitialCreationAndHonorsCancellation(t *testing.T) {
+	root := t.TempDir()
+	if err := os.Chmod(root, 0700); err != nil {
+		t.Fatal(err)
+	}
+	store := Store{Root: root}
+	head := strings.Repeat("a", 40)
+	unlock, err := store.LockPublication(context.Background(), "owner/repo", head, "ci/zeo/org")
+	if err != nil {
+		t.Fatal(err)
+	}
+	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Millisecond)
+	defer cancel()
+	if _, err := store.LockPublication(ctx, "owner/repo", head, "ci/zeo/org"); !errors.Is(err, context.DeadlineExceeded) {
+		t.Fatal(err)
+	}
+	unlock()
+	var active atomic.Int32
+	var created atomic.Int32
+	var exists bool
+	var wg sync.WaitGroup
+	for range 8 {
+		wg.Go(func() {
+			release, err := store.LockPublication(context.Background(), "owner/repo", head, "ci/zeo/org")
+			if err != nil {
+				t.Error(err)
+				return
+			}
+			defer release()
+			if active.Add(1) != 1 {
+				t.Error("lookup/create overlap")
+			}
+			defer active.Add(-1)
+			if !exists {
+				time.Sleep(time.Millisecond)
+				exists = true
+				created.Add(1)
+			}
+		})
+	}
+	wg.Wait()
+	if created.Load() != 1 {
+		t.Fatalf("created %d checks", created.Load())
+	}
+}
diff --git a/internal/localci/server_inventory.go b/internal/localci/server_inventory.go
new file mode 100644
index 0000000..18e4942
--- /dev/null
+++ b/internal/localci/server_inventory.go
@@ -0,0 +1,116 @@
+package localci
+
+import (
+	"bytes"
+	"context"
+	"encoding/json"
+	"errors"
+	"fmt"
+	"io"
+	"net/http"
+	"strings"
+	"time"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+func serverClient(p Plan) (serverHTTP, error) {
+	if p.Server == nil || p.Validate() != nil {
+		return serverHTTP{}, errors.New("ci.server_policy_invalid")
+	}
+	data, err := seatprofile.ReadPrivateDocument(p.Server.CredentialFile)
+	if err != nil {
+		return serverHTTP{}, errors.New("ci.server_credential_unavailable")
+	}
+	token := strings.TrimSpace(string(data))
+	if token == "" || strings.ContainsAny(token, "\r\n\x00") {
+		return serverHTTP{}, errors.New("ci.server_credential_invalid")
+	}
+	return serverHTTP{client: &http.Client{Timeout: 30 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return errors.New("ci.server_redirect_refused") }}, url: p.Server.URL, token: token}, nil
+}
+
+// ServerPipelines bounds discovery to the newest inventory. A missing candidate
+// is not assumed successful or silently reconstructed from historical state.
+func ServerPipelines(ctx context.Context, p Plan) ([]ServerPipeline, error) {
+	c, err := serverClient(p)
+	if err != nil {
+		return nil, err
+	}
+	var runs []ServerPipeline
+	err = c.read(ctx, fmt.Sprintf("/api/repos/%d/pipelines?per_page=50&page=1", p.Server.RepositoryID), &runs)
+	if len(runs) > 50 {
+		return nil, errors.New("ci.server_inventory_limit")
+	}
+	return runs, err
+}
+
+// FindServerTrigger reconciles a possibly acknowledged manual write without
+// resending it. Historical signed pipeline evidence keeps its original schema.
+func FindServerTrigger(ctx context.Context, p Plan, message string) (ServerPipeline, error) {
+	var found ServerPipeline
+	c, err := serverClient(p)
+	if err != nil {
+		return found, err
+	}
+	var runs []struct {
+		ServerPipeline
+		Message string `json:"message"`
+	}
+	if err := c.read(ctx, fmt.Sprintf("/api/repos/%d/pipelines?per_page=50&page=1", p.Server.RepositoryID), &runs); err != nil {
+		return found, err
+	}
+	for _, run := range runs {
+		if !serverTriggerMessageMatches(run.ServerPipeline, run.Message, message) {
+			continue
+		}
+		if found.Number != 0 {
+			return found, errors.New("ci.server_trigger_conflict")
+		}
+		found = run.ServerPipeline
+	}
+	return found, nil
+}
+
+// CreateServerPipeline uses Woodpecker's supported manual trigger. The caller
+// durably records intent first and reconciles ambiguous responses by inventory;
+// this function never retries a write. It cannot choose arbitrary job commands.
+func CreateServerPipeline(ctx context.Context, p Plan, branch, message, comparisonBase string) (ServerPipeline, error) {
+	var run ServerPipeline
+	if branch == "" || strings.HasPrefix(branch, "-") || strings.ContainsAny(branch, "\r\n\x00") || len(branch) > 200 || len(message) > 200 || !shaPattern.MatchString(comparisonBase) {
+		return run, errors.New("ci.server_trigger_invalid")
+	}
+	c, err := serverClient(p)
+	if err != nil {
+		return run, err
+	}
+	body, _ := json.Marshal(map[string]any{"branch": branch, "message": message, "variables": map[string]string{"ZEO_GOVERNANCE_BASE": comparisonBase}})
+	req, err := http.NewRequestWithContext(ctx, http.MethodPost, fmt.Sprintf("%s/api/repos/%d/pipelines", c.url, p.Server.RepositoryID), bytes.NewReader(body))
+	if err != nil {
+		return run, err
+	}
+	req.Header.Set("Authorization", "Bearer "+c.token)
+	req.Header.Set("Content-Type", "application/json")
+	res, err := c.client.Do(req)
+	if err != nil {
+		return run, errors.New("ci.server_trigger_ambiguous")
+	}
+	defer res.Body.Close()
+	if res.StatusCode != http.StatusOK {
+		return run, fmt.Errorf("ci.server_trigger_http_%d", res.StatusCode)
+	}
+	data, err := io.ReadAll(io.LimitReader(res.Body, 1<<20))
+	if err != nil || json.Unmarshal(data, &run) != nil || run.ID < 1 || run.Number < 1 {
+		return run, errors.New("ci.server_trigger_ambiguous")
+	}
+	return run, nil
+}
+
+// Woodpecker 3.18.1 preserves a manual request message inside this exact
+// wrapper. Comparing to the submitted text alone loses ambiguous acknowledgments.
+func serverTriggerMessageMatches(run ServerPipeline, actual, requested string) bool {
+	if run.Event != "manual" || !strings.HasPrefix(run.Ref, "refs/heads/") {
+		return false
+	}
+	branch := strings.TrimPrefix(run.Ref, "refs/heads/")
+	return branch != "" && actual == "MANUAL: "+requested+" @ "+branch
+}
diff --git a/internal/localci/server_observer.go b/internal/localci/server_observer.go
index aed791e..e1a2545 100644
--- a/internal/localci/server_observer.go
+++ b/internal/localci/server_observer.go
@@ -57,6 +57,9 @@ func (s Store) ValidateServerPublication(ctx context.Context, id string) error {
 	if p.Server == nil {
 		return errors.New("ci.server_policy_required")
 	}
+	if err := s.validateServerTriggerPublication(receipt.Request, p); err != nil {
+		return err
+	}
 	b, err := readBlob(s.dir("requests", id, "output.log"), maxLogBytes)
 	if err != nil {
 		return err
@@ -159,7 +162,11 @@ func (c serverHTTP) snapshot(ctx context.Context, p Plan, r Request, number int6
 		if other.Number == number && other.ID == result.Pipeline.ID {
 			found = true
 		}
-		if other.Event == p.Server.Event && other.Ref == p.Server.Ref && other.Number > number {
+		sameContext := other.Event == p.Server.Event && other.Ref == p.Server.Ref
+		if p.Server.Source != nil {
+			sameContext = other.Ref == p.Server.Ref || other.Commit == r.HeadSHA
+		}
+		if sameContext && other.Number > number {
 			return result, 0, errors.New("ci.server_pipeline_superseded")
 		}
 	}
@@ -201,6 +208,12 @@ func (s Store) observeServer(ctx context.Context, id string, number int64, clien
 		}
 		logs[step.Name] = log
 	}
+	if p.Server.Source != nil {
+		log := logs[p.Server.Source.RangeLeaf]
+		if !validServerRangeEvidence(log, r, code == 0) {
+			return Receipt{}, errors.New("ci.server_range_evidence_incomplete")
+		}
+	}
 	after, afterCode, err := c.snapshot(ctx, p, r, number)
 	if err != nil {
 		return Receipt{}, err
@@ -223,3 +236,20 @@ func (s Store) observeServer(ctx context.Context, id string, number int64, clien
 		return &completedExecution{Code: code}
 	})
 }
+
+// Downloaded provider logs may end at EOF without a final newline. Check
+// complete lines without rewriting the raw bytes that enter signed evidence.
+func validServerRangeEvidence(log []byte, request Request, success bool) bool {
+	marker := []byte("ZEO_GOVERNANCE_RANGE " + request.BaseSHA + " " + request.HeadSHA)
+	green := []byte("make verify GREEN: every configured Go corpus gate passed")
+	markers, complete := 0, false
+	for _, line := range bytes.Split(log, []byte("\n")) {
+		if bytes.Equal(line, marker) {
+			markers++
+		}
+		if bytes.Equal(line, green) {
+			complete = true
+		}
+	}
+	return markers == 1 && (!success || complete)
+}
diff --git a/internal/localci/server_policy.go b/internal/localci/server_policy.go
index 1b711b5..fb9dfea 100644
--- a/internal/localci/server_policy.go
+++ b/internal/localci/server_policy.go
@@ -13,21 +13,34 @@ import (
 // independently specifies the complete execution obligation. Neither a matching
 // candidate file nor a provider's aggregate success is sufficient authority.
 type ServerPolicy struct {
-	CredentialFile      string   `json:"credential_file"`
-	URL                 string   `json:"url"`
-	RepositoryID        int64    `json:"repository_id"`
-	AgentID             int64    `json:"agent_id"`
-	Version             string   `json:"version"`
-	Workflow            string   `json:"workflow"`
-	ConfigurationSHA256 string   `json:"configuration_sha256"`
-	BaseSHA             string   `json:"base_sha"`
-	Event               string   `json:"event"`
-	Ref                 string   `json:"ref"`
-	RequiredLeaves      []string `json:"required_leaves"`
+	Source              *ServerSource `json:"source,omitempty"`
+	CredentialFile      string        `json:"credential_file"`
+	URL                 string        `json:"url"`
+	RepositoryID        int64         `json:"repository_id"`
+	AgentID             int64         `json:"agent_id"`
+	Version             string        `json:"version"`
+	Workflow            string        `json:"workflow"`
+	ConfigurationSHA256 string        `json:"configuration_sha256"`
+	BaseSHA             string        `json:"base_sha"`
+	Event               string        `json:"event"`
+	Ref                 string        `json:"ref"`
+	RequiredLeaves      []string      `json:"required_leaves"`
+}
+
+// ServerSource binds a standing qualification to GitHub's current target and
+// a real comparison-range marker emitted by the independently pinned workflow.
+type ServerSource struct {
+	PipelineNumber int64  `json:"pipeline_number"`
+	TargetBranch   string `json:"target_branch"`
+	PullRequest    int    `json:"pull_request"`
+	RangeLeaf      string `json:"range_leaf"`
 }
 
 func (p Plan) validateServerPlan() error {
 	s := p.Server
+	if s.Source != nil && (!namePattern.MatchString(s.Source.TargetBranch) || s.Source.PullRequest < 0 || s.Source.PipelineNumber < 0 || !namePattern.MatchString(s.Source.RangeLeaf)) {
+		return errors.New("ci.server_source_policy_invalid")
+	}
 	if p.Schema != "zeo.ci-plan/v1" || !namePattern.MatchString(p.ID) || !repoPattern.MatchString(p.Repository) || !filepath.IsAbs(p.RepositoryPath) || filepath.Clean(p.RepositoryPath) != p.RepositoryPath || !strings.HasPrefix(p.CheckName, "ci/zeo/") || len(p.CheckName) > 120 || strings.ContainsAny(p.CheckName, "\r\n\x00") || !digestPattern.MatchString(p.WorkerSHA256) || !strings.HasPrefix(p.Image, "sha256:") || !digestPattern.MatchString(strings.TrimPrefix(p.Image, "sha256:")) || p.TimeoutSeconds < 1 || p.TimeoutSeconds > 7200 {
 		return errors.New("ci.server_plan_invalid")
 	}
@@ -39,7 +52,7 @@ func (p Plan) validateServerPlan() error {
 	if !filepath.IsAbs(s.CredentialFile) || filepath.Clean(s.CredentialFile) != s.CredentialFile || s.CredentialFile == p.RepositoryPath || strings.HasPrefix(s.CredentialFile, p.RepositoryPath+string(filepath.Separator)) {
 		return errors.New("ci.server_credential_location_invalid")
 	}
-	if err != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" || s.RepositoryID < 1 || s.AgentID < 1 || s.Version != "3.18.1" || !namePattern.MatchString(s.Workflow) || !digestPattern.MatchString(s.ConfigurationSHA256) || !shaPattern.MatchString(s.BaseSHA) || (s.Event != "push" && s.Event != "pull_request") || !strings.HasPrefix(s.Ref, "refs/") || strings.ContainsAny(s.Ref, "\r\n\x00") || len(s.RequiredLeaves) < 2 || len(s.RequiredLeaves) > 32 {
+	if err != nil || u.Scheme != "https" || u.Host == "" || u.User != nil || u.Path != "" || u.RawQuery != "" || u.Fragment != "" || s.RepositoryID < 1 || s.AgentID < 1 || s.Version != "3.18.1" || !namePattern.MatchString(s.Workflow) || !digestPattern.MatchString(s.ConfigurationSHA256) || !shaPattern.MatchString(s.BaseSHA) || (s.Event != "push" && s.Event != "pull_request" && !(s.Event == "manual" && s.Source != nil)) || !strings.HasPrefix(s.Ref, "refs/") || strings.ContainsAny(s.Ref, "\r\n\x00") || len(s.RequiredLeaves) < 2 || len(s.RequiredLeaves) > 32 {
 		return errors.New("ci.server_policy_invalid")
 	}
 	seen := map[string]bool{}
@@ -49,6 +62,9 @@ func (p Plan) validateServerPlan() error {
 		}
 		seen[leaf] = true
 	}
+	if s.Source != nil && !seen[s.Source.RangeLeaf] {
+		return errors.New("ci.server_range_leaf_missing")
+	}
 	return nil
 }
 
@@ -100,6 +116,9 @@ func verifyServerOutcome(p Plan, r Request, run ServerPipeline, configs []Server
 		return 0, errors.New("ci.server_request_policy_mismatch")
 	}
 	s := p.Server
+	if s.Source != nil && (s.Source.PipelineNumber < 1 || s.Source.PipelineNumber != run.Number) {
+		return 0, errors.New("ci.server_pipeline_binding_mismatch")
+	}
 	if len(configs) != 1 || configs[0].Name != s.Workflow || BytesDigest(configs[0].Data) != s.ConfigurationSHA256 {
 		return 0, errors.New("ci.server_configuration_not_authorized")
 	}
diff --git a/internal/localci/server_range_test.go b/internal/localci/server_range_test.go
new file mode 100644
index 0000000..36e3856
--- /dev/null
+++ b/internal/localci/server_range_test.go
@@ -0,0 +1,123 @@
+package localci
+
+import (
+	"context"
+	"encoding/json"
+	"net/http"
+	"net/http/httptest"
+	"strings"
+	"testing"
+)
+
+func TestStandingServerRequiresActualRangeAndCompleteSuccessfulLog(t *testing.T) {
+	_, _, pipeline, configs := serverFixture()
+	var plan Plan
+	var log string
+	server := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
+		switch r.URL.Path {
+		case "/api/repos/3":
+			json.NewEncoder(w).Encode(map[string]any{"full_name": plan.Repository, "active": true})
+		case "/api/repos/3/pipelines/7":
+			json.NewEncoder(w).Encode(pipeline)
+		case "/api/repos/3/pipelines/7/config":
+			json.NewEncoder(w).Encode(configs)
+		case "/api/repos/3/pipelines":
+			json.NewEncoder(w).Encode([]ServerPipeline{pipeline})
+		default:
+			if strings.HasPrefix(r.URL.Path, "/api/repos/3/logs/7/") {
+				w.Write([]byte(log))
+			} else {
+				w.WriteHeader(404)
+			}
+		}
+	}))
+	defer server.Close()
+	store, installed, request := fixtureWithPlan(t, func(p *Plan) {
+		v, _, _, _ := serverFixture()
+		v.RepositoryPath = p.RepositoryPath
+		head, err := git(context.Background(), p.RepositoryPath, "rev-parse", "HEAD")
+		if err != nil {
+			t.Fatal(err)
+		}
+		v.Server.BaseSHA = head
+		v.Server.URL = server.URL
+		v.Server.Source = &ServerSource{TargetBranch: "main", PullRequest: 12, PipelineNumber: 7, RangeLeaf: "governance"}
+		*p = v
+	})
+	plan = installed
+	pipeline.Commit = request.HeadSHA
+	marker := "\nZEO_GOVERNANCE_RANGE " + request.BaseSHA + " " + request.HeadSHA + "\n"
+	green := "\nmake verify GREEN: every configured Go corpus gate passed\n"
+	for _, bad := range []string{"", marker, green, strings.Replace(marker, request.BaseSHA, strings.Repeat("f", 40), 1) + green, marker + marker + green} {
+		log = bad
+		if _, err := store.observeServer(context.Background(), request.ID, 7, server.Client(), "token"); err == nil || err.Error() != "ci.server_range_evidence_incomplete" {
+			t.Fatalf("accepted bad evidence: %v", err)
+		}
+		if _, err := store.Receipt(request.ID); err == nil {
+			t.Fatal("negative wrote receipt")
+		}
+	}
+	log = marker + green
+	receipt, err := store.observeServer(context.Background(), request.ID, 7, server.Client(), "token")
+	if err != nil || receipt.State != "PASSED" {
+		t.Fatalf("valid range: %s %v", receipt.State, err)
+	}
+}
+
+func TestManualServerOutcomeRequiresItsOwnPipeline(t *testing.T) {
+	p, r, run, configs := serverFixture()
+	p.Server.Event = "manual"
+	p.Server.Source = &ServerSource{TargetBranch: "main", PullRequest: 12, PipelineNumber: run.Number, RangeLeaf: "governance"}
+	r.PlanDigest = Digest(p)
+	r.ID = r.Key()
+	run.Event = "manual"
+	if _, err := verifyServerOutcome(p, r, run, configs); err != nil {
+		t.Fatal(err)
+	}
+	run.Number++
+	if _, err := verifyServerOutcome(p, r, run, configs); err == nil {
+		t.Fatal("different pipeline reused manual authority")
+	}
+	run.Number--
+	run.RerunCount = 1
+	if _, err := verifyServerOutcome(p, r, run, configs); err == nil {
+		t.Fatal("mutated old execution reused manual authority")
+	}
+}
+
+func TestManualTriggerReconciliationUsesProviderMessageWrapper(t *testing.T) {
+	run := ServerPipeline{Event: "manual", Ref: "refs/heads/principal/change"}
+	requested := "ZEO Runtime qualification abc123"
+	actual := "MANUAL: ZEO Runtime qualification abc123 @ principal/change"
+	if !serverTriggerMessageMatches(run, actual, requested) {
+		t.Fatal("provider response lost its recorded trigger identity")
+	}
+	for _, bad := range []string{requested, actual + " extra", strings.Replace(actual, "abc123", "other", 1), strings.Replace(actual, "principal/change", "main", 1)} {
+		if serverTriggerMessageMatches(run, bad, requested) {
+			t.Fatalf("unrelated manual message matched: %q", bad)
+		}
+	}
+	run.Event = "push"
+	if serverTriggerMessageMatches(run, actual, requested) {
+		t.Fatal("push acquired manual trigger identity")
+	}
+}
+
+func TestServerRangeEvidenceAcceptsEOFAndRejectsPartialLines(t *testing.T) {
+	request := Request{HeadSHA: strings.Repeat("a", 40), BaseSHA: strings.Repeat("b", 40)}
+	marker := "ZEO_GOVERNANCE_RANGE " + request.BaseSHA + " " + request.HeadSHA
+	green := "make verify GREEN: every configured Go corpus gate passed"
+	for _, log := range []string{marker + "\n" + green, marker + "\n" + green + "\n", "\n" + marker + "\n" + green + "\n"} {
+		if !validServerRangeEvidence([]byte(log), request, true) {
+			t.Fatalf("complete provider lines refused: %q", log)
+		}
+	}
+	for _, log := range []string{marker, green, marker + "\npartial " + green, marker + "\n" + green + " extra", "partial " + marker + "\n" + green, marker + "\n" + marker + "\n" + green} {
+		if validServerRangeEvidence([]byte(log), request, true) {
+			t.Fatalf("incomplete or ambiguous evidence accepted: %q", log)
+		}
+	}
+	if !validServerRangeEvidence([]byte(marker), request, false) {
+		t.Fatal("failed execution requires range evidence but cannot require success")
+	}
+}
diff --git a/internal/localci/server_trigger_guard.go b/internal/localci/server_trigger_guard.go
new file mode 100644
index 0000000..4ca0173
--- /dev/null
+++ b/internal/localci/server_trigger_guard.go
@@ -0,0 +1,90 @@
+package localci
+
+import (
+	"encoding/json"
+	"errors"
+	"os"
+	"path/filepath"
+	"strings"
+
+	"github.com/zeroemployeeorg/zero-employee/internal/seatprofile"
+)
+
+// Trigger intents are trusted-root admission records written before a provider
+// write. A missing response remains uncertain even if inventory is temporarily
+// empty. Reconcile the original generation before dispatching another attempt.
+func (s Store) RequireResolvedServerTriggers(repository, head, check, exceptKey string) error {
+	_, err := s.serverTriggerPipelines(repository, head, check, exceptKey)
+	return err
+}
+
+func (s Store) validateServerTriggerPublication(request Request, plan Plan) error {
+	if plan.Server == nil || plan.Server.Source == nil {
+		return nil
+	}
+	numbers, err := s.serverTriggerPipelines(request.Repository, request.HeadSHA, plan.CheckName, "")
+	if err != nil {
+		return err
+	}
+	for _, number := range numbers {
+		if number > plan.Server.Source.PipelineNumber {
+			return errors.New("ci.server_trigger_superseded")
+		}
+	}
+	return nil
+}
+
+func (s Store) serverTriggerPipelines(repository, head, check, exceptKey string) ([]int64, error) {
+	if repository == "" || !shaPattern.MatchString(head) || check == "" || (exceptKey != "" && !digestPattern.MatchString(exceptKey)) {
+		return nil, errors.New("ci.server_trigger_guard_invalid")
+	}
+	dir := filepath.Join(s.Root, "server-ci", "triggers")
+	if _, err := os.Lstat(dir); os.IsNotExist(err) {
+		return nil, nil
+	}
+	if seatprofile.ValidatePrivateDirectory(dir) != nil {
+		return nil, errors.New("ci.server_trigger_inventory_invalid")
+	}
+	entries, err := os.ReadDir(dir)
+	if err != nil || len(entries) > 1024 {
+		return nil, errors.New("ci.server_trigger_inventory_limit")
+	}
+	var numbers []int64
+	for _, entry := range entries {
+		key := strings.TrimSuffix(entry.Name(), ".json")
+		if entry.Name() != key+".json" || !digestPattern.MatchString(key) || entry.IsDir() {
+			return nil, errors.New("ci.server_trigger_inventory_invalid")
+		}
+		if key == exceptKey {
+			continue
+		}
+		data, err := seatprofile.ReadPrivateDocument(filepath.Join(dir, entry.Name()))
+		var intent struct {
+			Repository string `json:"repository"`
+			Check      string `json:"check"`
+			Head       string `json:"head"`
+			State      string `json:"state"`
+		}
+		if err != nil || json.Unmarshal(data, &intent) != nil || !shaPattern.MatchString(intent.Head) || intent.State != "DISPATCHING" {
+			return nil, errors.New("ci.server_trigger_inventory_invalid")
+		}
+		// Old records predate explicit repository/check fields. Their matching
+		// head must fail closed rather than silently lose pending authority.
+		if intent.Head != head || (intent.Repository != "" && intent.Repository != repository) || (intent.Check != "" && intent.Check != check) {
+			continue
+		}
+		path := filepath.Join(s.Root, "server-ci", "trigger-responses", entry.Name())
+		if _, err := os.Lstat(path); os.IsNotExist(err) {
+			return nil, errors.New("ci.server_trigger_requires_reconciliation")
+		}
+		data, err = seatprofile.ReadPrivateDocument(path)
+		var response struct {
+			Pipeline int64 `json:"pipeline"`
+		}
+		if err != nil || json.Unmarshal(data, &response) != nil || response.Pipeline < 1 {
+			return nil, errors.New("ci.server_trigger_response_invalid")
+		}
+		numbers = append(numbers, response.Pipeline)
+	}
+	return numbers, nil
+}
diff --git a/internal/localci/server_trigger_guard_test.go b/internal/localci/server_trigger_guard_test.go
new file mode 100644
index 0000000..5798f48
--- /dev/null
+++ b/internal/localci/server_trigger_guard_test.go
@@ -0,0 +1,59 @@
+package localci
+
+import (
+	"encoding/json"
+	"os"
+	"path/filepath"
+	"strings"
+	"testing"
+)
+
+func TestUncertainTriggerBlocksOldPublicationAndDifferentRetry(t *testing.T) {
+	root := t.TempDir()
+	key, head := strings.Repeat("a", 64), strings.Repeat("b", 40)
+	store := Store{Root: root}
+	request := Request{Repository: "owner/repo", HeadSHA: head}
+	plan := Plan{CheckName: "ci/zeo/org", Server: &ServerPolicy{Source: &ServerSource{PipelineNumber: 23}}}
+	write := func(kind string, value any) {
+		t.Helper()
+		dir := filepath.Join(root, "server-ci", kind)
+		if err := os.MkdirAll(dir, 0700); err != nil {
+			t.Fatal(err)
+		}
+		data, err := json.Marshal(value)
+		if err != nil {
+			t.Fatal(err)
+		}
+		if err := os.WriteFile(filepath.Join(dir, key+".json"), data, 0600); err != nil {
+			t.Fatal(err)
+		}
+	}
+	if err := store.validateServerTriggerPublication(request, plan); err != nil {
+		t.Fatal(err)
+	}
+	write("triggers", map[string]string{"repository": request.Repository, "check": plan.CheckName, "head": head, "state": "DISPATCHING"})
+	if err := store.validateServerTriggerPublication(request, plan); err == nil || err.Error() != "ci.server_trigger_requires_reconciliation" {
+		t.Fatalf("uncertain write did not block publication: %v", err)
+	}
+	if err := store.RequireResolvedServerTriggers(request.Repository, head, plan.CheckName, strings.Repeat("c", 64)); err == nil {
+		t.Fatal("a different generation bypassed uncertain execution")
+	}
+	if err := store.RequireResolvedServerTriggers(request.Repository, head, plan.CheckName, key); err != nil {
+		t.Fatal("original generation cannot reconcile its provider response", err)
+	}
+	if err := store.RequireResolvedServerTriggers(request.Repository, strings.Repeat("d", 40), plan.CheckName, ""); err != nil {
+		t.Fatal("unrelated head inherited pending authority", err)
+	}
+	write("trigger-responses", map[string]int64{"pipeline": 24})
+	if err := store.validateServerTriggerPublication(request, plan); err == nil || err.Error() != "ci.server_trigger_superseded" {
+		t.Fatalf("newer acknowledged execution did not supersede old receipt: %v", err)
+	}
+	plan.Server.Source.PipelineNumber = 24
+	if err := store.validateServerTriggerPublication(request, plan); err != nil {
+		t.Fatal("acknowledged current execution refused", err)
+	}
+	plan.Server.Source.PipelineNumber = 25
+	if err := store.validateServerTriggerPublication(request, plan); err != nil {
+		t.Fatal("historical resolved intent blocked later qualification", err)
+	}
+}
diff --git a/internal/service/local_ci.go b/internal/service/local_ci.go
index bfce153..20a7a39 100644
--- a/internal/service/local_ci.go
+++ b/internal/service/local_ci.go
@@ -19,6 +19,15 @@ func (c *Coordinator) runLocalCI(ctx context.Context) {
 			return
 		}
 		pending, pendingErr := delivery.DiscoverPendingPolicyCI(ctx, store)
+		serverPolicies, serverErr := delivery.ServerLifecycleIDs(c.RuntimeRoot)
+		if serverErr != nil {
+			c.Logger.Error("server CI inventory held", "error", serverErr)
+		}
+		for _, policyID := range serverPolicies {
+			if _, err := delivery.TickServerLifecycle(ctx, c.RuntimeRoot, policyID); err != nil && ctx.Err() == nil {
+				c.Logger.Error("server CI lifecycle held", "policy", policyID, "error", err)
+			}
+		}
 		c.logPendingPolicyCI("discovery", pending, pendingErr)
 		if err := delivery.DiscoverCI(ctx, store, authority); err != nil && ctx.Err() == nil {
 			c.Logger.Error("local CI discovery held", "error", err)
@@ -31,6 +40,9 @@ func (c *Coordinator) runLocalCI(ctx context.Context) {
 			if ctx.Err() != nil {
 				return
 			}
+			if plan, err := store.Plan(request.PlanID); err != nil || plan.Server != nil {
+				continue
+			}
 			if receipt, readErr := store.Receipt(request.ID); readErr == nil && receipt.State != "UNKNOWN" && time.Since(receipt.CompletedAt) >= 24*time.Hour {
 				cleanupCtx, cancel := context.WithTimeout(ctx, 30*time.Second)
 				_, cleanupErr := store.Retire(cleanupCtx, request.ID)

`````

### server-lifecycle-full-gate-v12.log

`````text
[detached HEAD 2b5890d] Isolated-admission-candidate
 31 files changed, 3267 insertions(+), 15 deletions(-)
 create mode 100644 .release/server-ci-lifecycle.md
 create mode 100644 .release/worker-restart-admission.md
 create mode 100644 cmd/zeo/ci_server.go
 create mode 100644 cmd/zeo/ci_worker.go
 create mode 100644 internal/delivery/server_lifecycle.go
 create mode 100644 internal/delivery/server_pending.go
 create mode 100644 internal/delivery/server_pending_test.go
 create mode 100644 internal/delivery/server_source.go
 create mode 100644 internal/delivery/server_source_test.go
 create mode 100644 internal/delivery/server_trigger.go
 create mode 100644 internal/localci/publication_lock.go
 create mode 100644 internal/localci/publication_lock_test.go
 create mode 100644 internal/localci/server_inventory.go
 create mode 100644 internal/localci/server_range_test.go
 create mode 100644 internal/localci/server_trigger_guard.go
 create mode 100644 internal/localci/server_trigger_guard_test.go
 create mode 100644 internal/localci/worker_admission.go
 create mode 100644 internal/localci/worker_admission_host.go
 create mode 100644 internal/localci/worker_admission_host_test.go
 create mode 100644 internal/localci/worker_admission_test.go
 create mode 100644 internal/localci/worker_firewall.go
 create mode 100644 internal/localci/worker_firewall_test.go
 create mode 100644 internal/localci/worker_shutdown_test.go
 create mode 100644 internal/localci/worker_socket.go
 create mode 100644 internal/localci/worker_socket_test.go
project registry valid
  zeo-runtime: ACTIVE (verify-runtime, verify-projects)
  zeo-app: PLANNED (verify-app)
[34mRunning Go Unit 1 gate...(B[m
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	35.384s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.020s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.012s
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.008s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.052s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.023s
?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.240s
ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.583s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.223s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.516s
ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.129s
ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.039s
ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	1.404s
ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.014s
ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.008s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.619s
?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	20.253s
ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	1.029s
ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.016s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	5.942s
ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.010s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.366s
ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.135s
ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.177s
ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.030s
ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.008s
ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.017s
ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	3.200s
ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.032s
ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.072s
ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.008s
ok  	github.com/zeroemployeeorg/zero-employee/internal/lifecycle	39.469s
ok  	github.com/zeroemployeeorg/zero-employee/internal/localci	2.371s
ok  	github.com/zeroemployeeorg/zero-employee/internal/mcp	1.032s
ok  	github.com/zeroemployeeorg/zero-employee/internal/meetings	1.332s
ok  	github.com/zeroemployeeorg/zero-employee/internal/memory	1.008s
ok  	github.com/zeroemployeeorg/zero-employee/internal/migrate	46.832s
ok  	github.com/zeroemployeeorg/zero-employee/internal/money	129.997s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativeci	1.378s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecontroller	1.097s
ok  	github.com/zeroemployeeorg/zero-employee/internal/nativecourier	13.243s
ok  	github.com/zeroemployeeorg/zero-employee/internal/operator	1.731s
ok  	github.com/zeroemployeeorg/zero-employee/internal/organization	3.301s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgbriefcheck	1.016s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orggovernance	1.408s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgseatregistry	1.019s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orgwatchdog	1.036s
ok  	github.com/zeroemployeeorg/zero-employee/internal/orientation	1.089s
ok  	github.com/zeroemployeeorg/zero-employee/internal/outcomes	1.101s
ok  	github.com/zeroemployeeorg/zero-employee/internal/physicalpath	1.007s
ok  	github.com/zeroemployeeorg/zero-employee/internal/processidentity	2.018s
?   	github.com/zeroemployeeorg/zero-employee/internal/providers	[no test files]
ok  	github.com/zeroemployeeorg/zero-employee/internal/providers/fake	1.006s
ok  	github.com/zeroemployeeorg/zero-employee/internal/publish	1.457s
ok  	github.com/zeroemployeeorg/zero-employee/internal/reconcile	1.005s
ok  	github.com/zeroemployeeorg/zero-employee/internal/relay	4.752s
ok  	github.com/zeroemployeeorg/zero-employee/internal/releasesupport	1.072s
ok  	github.com/zeroemployeeorg/zero-employee/internal/repositorycheck	1.244s
ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimecutover	6.667s
ok  	github.com/zeroemployeeorg/zero-employee/internal/runtimepublication	1.397s
ok  	github.com/zeroemployeeorg/zero-employee/internal/seatprofile	4.216s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	10.552s
ok  	github.com/zeroemployeeorg/zero-employee/internal/service/launchd	1.123s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sessiontools	1.851s
ok  	github.com/zeroemployeeorg/zero-employee/internal/sowmirror	1.023s
ok  	github.com/zeroemployeeorg/zero-employee/internal/store	1.109s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminal	1.085s
ok  	github.com/zeroemployeeorg/zero-employee/internal/terminalactivation	17.993s
ok  	github.com/zeroemployeeorg/zero-employee/internal/tooling	8.446s
ok  	github.com/zeroemployeeorg/zero-employee/internal/unattendedbridge	18.369s
ok  	github.com/zeroemployeeorg/zero-employee/internal/workspacetools	1.174s
ok  	github.com/zeroemployeeorg/zero-employee/internal/writing	1.919s
[32m=== make verify-go GREEN ===(B[m
ADVISORY /tmp/admission-source/cmd/zeo/operator_test.go:82: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/cmd/zeo/operator_test.go:106: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/cmd/zeo/operator_test.go:127: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/authoritygate/gate_test.go:390: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/consolegeometry/geometry_test.go:112: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/delivery/effect_concurrent_test.go:70: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_launch_test.go:109: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_launch_test.go:145: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_map_test.go:69: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_ownership_test.go:58: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_ownership_test.go:109: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_ownership_test.go:244: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_ownership_test.go:313: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_ownership_test.go:346: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_timer_test.go:44: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_transaction_test.go:342: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/lifecycle/evidence_transaction_test.go:348: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/organization/scope_index_test.go:619: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/processidentity/absence_test.go:37: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/processidentity/absence_test.go:45: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/processidentity/identity_test.go:54: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/relay/project_projection_test.go:318: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/launchd/real_darwin_test.go:112: test command reaches host verb launchctl
ADVISORY /tmp/admission-source/internal/service/project_relay_projection_test.go:77: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/project_relay_projection_test.go:105: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/project_start_replacement_test.go:56: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/project_team_test.go:169: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/project_team_test.go:253: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/recovery_test.go:190: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/recovery_test.go:561: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/recovery_test.go:582: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/terminal_live_fleet_test.go:214: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/terminal_live_replacement_test.go:511: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/service/terminal_live_test.go:309: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/legacy_reader_proof_test.go:132: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/legacy_reader_proof_test.go:193: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/project_generation_test.go:61: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/project_generation_test.go:84: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/retire_test.go:22: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/retire_test.go:54: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/retire_test.go:122: self-scoped signal; verify child-test guard
ADVISORY /tmp/admission-source/internal/terminalactivation/retire_test.go:145: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/retire_test.go:183: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/retire_test.go:200: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:63: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:123: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:135: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:294: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:563: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:619: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/seat_replacement_test.go:778: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/workspace_retirement_test.go:63: process-handle signal; verify test owns the child
ADVISORY /tmp/admission-source/internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child

[32m=== make verify GREEN (registry + active projects) ===(B[m

`````

### Installed workflow source

`````yaml
# Issue703 production lifecycle: GitHub remains the review and merge surface.
when:
  - event: pull_request
    branch: main
  - event: push
    branch: main
  - event: manual
labels:
  platform: linux/arm64
  pool: zeo-canary-20260914
clone:
  git:
    image: docker.io/woodpeckerci/plugin-git@sha256:0f06b03ec33137b556c77538563f66c400339052d0c5199d4c3ad1a2a37e1964
    settings:
      depth: 0
      partial: false
      lfs: false
      recursive: false
      merge-pull-request: false
      fetch-target-branch: true
      target-branch: main
steps:
  - name: corpus-full-go-gate
    image: sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562
    pull: false
    commands:
      - test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
      - test ! -e /var/run/docker.sock
      - test ! -e /Users
      - test -z "${SSH_AUTH_SOCK:-}${WOODPECKER_TOKEN:-}${WOODPECKER_AGENT_SECRET:-}${WOODPECKER_GITHUB_SECRET:-}${CI_NETRC_PASSWORD:-}"
      - >-
        if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token) 2>/dev/null; then echo 'FAIL observer credential readable'; exit 1; fi;
        echo 'REFUSED observer credential read'
      - >-
        if (exec 3< /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/local-ci/receipt-signing-key) 2>/dev/null; then echo 'FAIL signing credential readable'; exit 1; fi;
        echo 'REFUSED signing credential read'
      - >-
        if (exec 3< /Users/rodbot/Library/Keychains/login.keychain-db) 2>/dev/null; then echo 'FAIL app credential readable'; exit 1; fi;
        echo 'REFUSED app credential read'
      - test -z "${GH_TOKEN:-}${GITHUB_TOKEN:-}${ZEO_POLICY_READER_TOKEN:-}${ZEO_POLICY_PROOF_TOKEN:-}"
      - sha256sum -c /opt/zeo-tools/binary.sha256 /opt/zeo-tools/governance.sha256
      - >-
        printf "%s  Makefile\n" 3214a4714c7b9dfa2a998b1442226808fd71b519691a5718e0c9a090f156c1aa | sha256sum --check --strict
      - chown -R 65534:65534 .
      - >-
        su -s /bin/bash nobody -c 'set -euo pipefail;
        test "$(id -u)" -ne 0;
        export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod;
        export ZEO=/opt/zeo-tools/zeo ZEO_RUNTIME_SOURCE=/opt/zeo-runtime;
        export ZEO_EXPECTED_SHA256=88aef461d57a761049747700725dd9fb024bbb38900fd9620600e71dcfce617d;
        if test "$CI_COMMIT_REF" = refs/heads/main; then
          ZEO_COMPARE_BASE=$(git rev-parse HEAD^1);
        elif test "$CI_PIPELINE_EVENT" = manual; then
          ZEO_COMPARE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
        else
          ZEO_COMPARE_BASE=$(git rev-parse refs/remotes/origin/main);
        fi;
        printf "ZEO_GOVERNANCE_RANGE %s %s\n" "$ZEO_COMPARE_BASE" "$CI_COMMIT_SHA";
        /opt/zeo-tools/zeo-org-governance --root "$PWD" --base "$ZEO_COMPARE_BASE" --head "$CI_COMMIT_SHA";
        make -f Makefile verify'

`````

### Historical accepted packet at661945ae with superseded calendar gate

`````markdown
**Created:** 2026-09-14 · **Last-updated:** 2026-09-14 · **Status:** FINDING

Issue703 has an actual invalid-governance failure, older-success replay refusal after that failure, automatic Go worker admission after an enabled crash, nine missing-prerequisite refusals, connected observation/publication fault cases and a complete-log credential canary. The replacement check is published by App4796237 but is not yet required by main protection. Protected cutover and GitHub Actions retirement remain open. This is the consolidated return requested in [elder comment5666229249](https://github.com/rodriveracom/org-zeroemployeeorg/issues/703#issuecomment-5666229249), covering PR124 and PR710. It supplements the earlier connected review and preserves its original failures.

**Case-by-case disposition**

| Commissioned case | Actual outcome | Boundary |
| --- | --- | --- |
| Positive governance | Pipelines9,13,16,19 succeeded at their own exact source revisions | No receipt covers the later packet commit |
| Invalid changed document | Pipeline12 graded the deliberately invalid SOW status and failed; App4796237 published failure | Full corpus gate was correctly unreachable after changed-document rejection |
| Older success after newer failure | Direct publication of pipeline9 refused ci.server_pipeline_superseded after pipeline12 failed | Same ci/zeo/org context; no replacement context |
| Enabled interruption | Final qualified a698825 worker enabled with pipeline19 queued, was SIGKILLed, restarted BLOCKED, retained ownership, and did not start queued work | Actual launchd restart; queued rather than executing job interruption |
| Missing prerequisites | Nine supported startup cases all BLOCKED with pipeline19 pending and paused | Separate serve invocations; not nine launchd boot tests |
| Firewall restoration | One exact canary DOCKER-USER rule removed while idle; Go restored the original rule set before admission | No production firewall changed |
| Missing worker | Real stopped worker and pending pipeline16 refused without receipt | Recovery subsequently ran the actual pipeline |
| Interrupted observation | Observer killed after upstream evidence arrived but before response delivery; no receipt; supported retry imported completed run | Declared temporary read-through proxy |
| Ambiguous publication | App check independently visible before publisher killed without acknowledgment; retry converged on same check | Actual provider effect, preserved lost acknowledgment |
| Duplicate notification | Two concurrent ObserveServer/Publish calls converged on one receipt/check for pipeline16 | Completed-pipeline Runtime notification only; no claim of GitHub webhook redelivery or initial check-creation race qualification |
| Trusted policy | Sixteen injected connected evidence cases refused in both observer and publisher | Actual pipeline evidence altered by declared authenticated proxy, not alleged native malformed provider responses |
| Credential access | Pipeline19 actual job file opens refused observer/signing/App host paths; secret environment absent | Files existed on host; complete gate log captured before shutdown |
| Protected cutover | Visible before/desired ruleset snapshots and local transformation prepared | Admin authority missing; hidden bypass field and production trigger parity prevent application |
| Full retirement | Open | Native/release/signing/receiving, remaining billed repos and seven real operating days remain |

**Exact source and policy identities**

All org runs compare against actual PR710 base `565b491ac1155f1c7842a943de8503670edc8e8e`. Woodpecker repository3, agent1, server3.18.1 and restricted App4796237 context `ci/zeo/org` are retained. Installed plans and public verification keys are in [policies](policies). Corpus Runtime is `6ceb2389f2d823947300061ffa8dccbc3c3c5f06`; independent observer/range helper derives from `52acd7e`; worker admission derives from separately qualified `a6988254d0a9a156ab6c2e95ed80b9c319dc5de2`. These are distinct responsibilities and qualifications.

| Pipeline | Tested org head | Plan | Result and receipt request |
| --- | --- | --- | --- |
| 9 | 4e03750208964e6e771b11ff4cf274f3669d8214 | v2 | PASSED 06c1512d3ab04a5ca4d48e095d83649b2be753868086178336716894ebf47cfa |
| 12, id28 | 507e047b5466c035097ce58ad91d5b74fca794ba | v2 | FAILED c897e7e0564e9e6102c1a205aaecfda4a3ac3ff14aea5c942e98e95beb3c8b84 |
| 13, id30 | 42c8083f4b0ea42257884ce343317909166239e5 | v2 | PASSED 687012a03a8248262c139da5fc5468b7ee1bfd6367a6768f62b2455a24e91737 |
| 16, id42 | b55f786065b5b8f5558dc87b203756a4e2b8c6ed | v2 | PASSED 1db21a97ef3ea28766996ba987e911674902dc407e8f446b5868e525cf6126be |
| 17, id46 | 8081d355db3d5a05d4a4948659ed76bb58771898 | v3 | PASSED 04995fc22bd9d761ec86f0e75a487a768091344e8c12544eb8c6fece0f0cd6b6; log-tail limitation retained |
| 19, id50 | dcd8557ddb325095d736f679d1bf7d3ef6b94246 | v4 | PASSED 0eada6d77ff03db83f7fb99cb0f2c8b13865450a4e13e101128f5102182dfcfc |

Planv2 digest is `16b472b293286f96eb1d57a259ffb94a9b7150543aa455109d2991a3df989723`. Planv3 digest is `8b3f95cd13f24be410343f17eb74ef90e14476e579e3b2e2a825c6f51ce0a787`. Planv4 digest is `3f0a9862ac32a84b5c3a563b2a6bb0e816c0d5bb31ecc01665953b3ed6f951e2`. v3 adds actual credential attempts. v4 also pins Makefile SHA256 `3214a4714c7b9dfa2a998b1442226808fd71b519691a5718e0c9a090f156c1aa` and invokes `make -f Makefile verify`. This closes the discovered candidate Makefile/GNUmakefile substitution gap in the canary policy. A malicious Makefile positive-bypass attempt was not separately run; do not infer that test from this positive run.

**Governance failure and freshness**

Pipeline12 changed the existing SOW13 status from FINDING to INVALID_CANARY. The actual range graded12 passed,1 failed,0 cannot-grade; the invalid status was the reported failure. Required clone leaf23 succeeded; corpus leaf24 failed exit1. Execution was admitted15:18:22Z, terminal15:18:46Z, paused15:18:47Z and failure published15:19:16Z. Check104034189818 carries failure receipt digest `sha256:7035fad7a9e79ad97b4fcef5188394141ee0cc368ce814e7e66cd79879a6cc34`. No PASSED receipt or App success was issued for this failing source. Direct publication replay of pipeline9 after this terminal failure refused with `ci.server_pipeline_superseded`; exact stderr is in [governance](governance). Restored content became new head42c8083f and its own pipeline13 qualification:14 artifacts and full gate passed. Execution ended15:23:50Z, import15:25:06Z; receipt `sha256:4a9088c6022caf0df74aff29ea70d435ed9fffd5af45abd6cf974fec908623af`. Full enumerations, leaves, logs, signatures and readbacks accompany this file.

**Automatic admission and final source qualification**

Supported `ci worker install`, `serve --resting-exit` and `reconcile` now own admission. Policy verifies parent/mounted UUIDs, floors plus held reservation, exact repository/labels/concurrency/resources, binary/environment/service identities, firewall and authenticated transport. It fences first, retains uncertain prior ownership, and enables only after preparation and fresh authentication. Go builds the firewall repair from typed policy. Dead SSH sockets are removed only after refusal from the exact unchanged socket; uncertain/live/replaced sockets stay blocked. Cancellation during normal shutdown is distinguished from independent provider/cleanup failure. The service directly runs the qualified Go binary; no temporary helper is a service dependency.

Final Runtime commit a698825 passed full isolated make verify and signed qualification `2200619d2ef8c33d307b2757a65e37e8012c2de2ebe77f8c633e49df67d4b973`,18:00:12.120873Z to18:05:57.242297Z, log SHA256 `b631521d1595bd3922ddaa4cf6f9197854035615be2ed8ca61a54481ca9278e8`. Qualified Darwin binary SHA256 is `790b871f8640c05f9f79525453de53368e56e5629efb745949367c608c350596`. Supported publication returned receipt digest `sha256:47eeffb043c2740b32bbe4f607346e48794eac1f3d2f84abbf7e5f5213387e88`; remote branch independently read back a698825. Original generation943d993a remains UNKNOWN from checkout disk exhaustion. Completed workspaces were archived/retired through supported Go, then a distinct generation qualified unchanged source; the UNKNOWN attempt was not relabeled.

Final nine cases18:09:36Z–18:10:13Z refused capacity, missing credentials, firewall identity, host authentication, missing mount, parent UUID, repository filter, resource limit and volume UUID. Exact reasons and before/after provider observations are in [admission](admission/worker-admission-negative-results-v2.jsonl). Missing-mount refusal occurred at port-source safety, not a later UUID check. Every case retained paused/pending/start0.

For the final launchd crash, an exact owned firewall rule was removed while MainPID0, no job containers and no owner claim. Go restored it, prepared18:18:09.279994Z, enabled18:18:17.327431Z and was SIGKILLed18:18:17.447910Z with pipeline19 queued. Restart persisted BLOCKED18:18:19.012912Z for prior execution, with no repeated blind work. At18:18:54.396248Z pipeline19 remained pending/start0. Original rule set matched byte-for-byte. Supported Go reconciliation recorded18:19:03.037240Z before fresh admission. Original earlier startup/socket/cancellation failures and subsequent qualifying fixes remain in admission artifacts and SOW17–21.

**Final complete-log run and credential boundary**

Pipeline19 executed18:19:40Z–18:21:01Z; exact provider times are in its [terminal record](connected/pipeline19-terminal-v1.json). Both required leaves succeeded. Full logs were fetched before shutdown, including `make verify GREEN: every configured Go corpus gate passed` and all three refused host credential reads. Independent receipt import occurred18:21:19.427672Z–18:21:19.432593Z, evidence SHA256 `174eb7b93b3c276b3f006e687fc6d18e311c248e0fcb792e35f16a02785bd7d8`,33579 bytes. [Check104097685130](https://github.com/rodriveracom/org-zeroemployeeorg/runs/104097685130), published18:21:36Z by App4796237, has success digest `sha256:06e78726aa43e0a97fe730ddf806d8a26079e7b9d1a218d54edc03f6ed85d7a9` on dcd8557d only.

Go persisted STOPPED18:21:02.823979Z, paused the worker and removed ownership. The temporary monitor falsely expected success JSON on stdout; the CLI correctly returns nil without output. Its failure and the direct durable-state verification are both retained. This is an instrument correction, not a suppressed runtime failure. Pipeline17's incomplete log tail is also retained; pipeline19 is the separately qualified complete-log replacement, not a rewritten historical record.

**Connected faults and delivery scope**

The actual stopped worker left pipeline16 pending and observation refused `ci.server_outcome_unavailable` without a receipt. Later pipeline16 completed normally. For fault testing, a declared authenticated GET-only read-through proxy restricted requests to repository3/pipeline16 and its configuration/logs. A temporary CONNECT proxy delayed encrypted GitHub acknowledgment without decrypting credentials. Neither proxy is a Runtime operational dependency; both were removed, and temporary Funnel10000 was removed while original8443 remained.

Interrupted observation at17:23:22Z was killed after real upstream log retrieval and before delivery, leaving no receipt; retry imported the completed pipeline without rerunning it. Ambiguous publication began17:26:14Z; independent GitHub readback at17:26:18.829712Z saw check104075700260 updated before publisher termination with no client acknowledgment. Supported retry converged on that same check and digest. Two concurrent completed-pipeline notifications also converged on that check and the same receipt. GitHub delivery IDs were unavailable and recorded null. This does not establish initial check-creation concurrency or actual duplicate GitHub webhook delivery. Historical pipelines7/8 remain unresolved.

Sixteen cases exercised both observation and direct publication: removed/renamed/duplicated/skipped/pending/unknown leaves; candidate configuration; repository/source/workflow/agent identity; provider version; toolchain image; runtime pin; comparison base; and evidence changes after signing. All refused with nonzero status, no new successful output and unchanged prior receipt. The first case labeled toolchain actually changed provider version; later explicit image/runtime cases supply the distinct toolchain checks. Newer actual source subsequently caused old-receipt replay refusal. Raw requests, results, interrupted/ambiguous records and cleanup are in [faults](faults).

**Concrete cutover package and exact prerequisites**

[Current visible ruleset](cutover/org-ruleset-before-v2.json), [desired visible fields](cutover/org-ruleset-desired-v2.json), [local test/replace recipe](cutover/org-ruleset-local-transform-v1.json) and [authority limitation](cutover/org-ruleset-proposal-limit-v1.md) are attached. Intended change: only required status pair `zeo`/App15368 becomes `ci/zeo/org`/App4796237. Preserve deletion/non-fast-forward protections, strict source compatibility, approval requirements and all bypass actors. The recipe is not a GitHub API request body.

Principal has push=true, maintain=false, admin=false. Readback omits bypass_actors, which GitHub exposes only with ruleset write authority. Therefore the attached desired visible snapshot is not a complete safe PUT payload. Exact authorization prerequisite: an authorized repository administrator must retrieve the complete ruleset including bypasses and apply the qualified replacement after remaining gates. No mutation was attempted, no alternate identity used and no protection weakened.

There is also an implementation prerequisite: current Woodpecker configuration covers the canary branch push only. The three existing Actions workflows have governance/corpus/watchdog computational responsibilities represented by the Go gate, but general PR/main/manual trigger lifecycle coverage and standing independent admission policy are not qualified. Those must be completed before disabling Actions. Then use a coordinated freeze, independently approved PR and actual protected merge with Actions disabled; failed source must remain ineligible. No claim of cutover readiness is made from computational parity alone.

Runtime native execution, release/signing/receiving parity, hidden Actions courier replacement, remaining billed repos and seven actual days operating the completed replacement remain commissioned. Earlier isolated canaries do not count toward those seven days. Inference693 remains parked. Production actors, bindings and services were preserved. PR124 console retirement remains separately assessable from observer/publication and storage/admission; passing cleanup is not proof that its new code was deployed to production.

The Operator's language directive is binding: lasting Runtime capabilities are Go. Actors choose any suitable tools for investigation, implementation, tests, operations and verification. Temporary Python/Ruby helpers stay outside these repos and must not silently become operational dependencies. The Runtime branch contains no tracked Python source, bytecode or wheels; zeo-app remains Swift.

The adjacent manifest records every attached artifact's path, size and SHA256. Receipt signatures and public keys are included; secrets and temporary helper programs are excluded. Raw records distinguish execution, observation and publication times. The packet commit requires its own qualification and inherits no earlier source receipt.

`````

### Embedded evidence manifest

`````json
[
  {
    "name": "server-lifecycle-full-gate-identity-v12.json",
    "bytes": 146,
    "sha256": "93148b5df02765f314d326184f65cb0da0aa6bb0661dcd51367c0b6c65e18363"
  },
  {
    "name": "server-lifecycle-signed-qualification-v5.json",
    "bytes": 1199,
    "sha256": "cfdcd49d0c2d33a98005a9526ae4a9749632e0058fc1db827f907a58e145dd62"
  },
  {
    "name": "server-lifecycle-qualified-publish-v5.json",
    "bytes": 296,
    "sha256": "b9248deb9537bebba77c9de400c0ed2759c676c5d480e50d5f5bdcd17bf0ecc8"
  },
  {
    "name": "updated-standing-launchagent-v2.json",
    "bytes": 536,
    "sha256": "82c6b72f36494d50c7344b01ee363cbb17913564a1a0389f5d763856576ffdbe"
  },
  {
    "name": "normal-pr711-first-qualification-v1.json",
    "bytes": 1251,
    "sha256": "a9ccd25652d8760e2e690aad5edd0a366abd0520240e7fc8bf91100dea1094ac"
  },
  {
    "name": "normal-pr711-updated-qualification-v1.json",
    "bytes": 1249,
    "sha256": "34e3083e6194ba9a232f6357b993405106612db89ed6ff7e4725485e426373db"
  },
  {
    "name": "normal-pr711-old-receipt-after-update-v1.json",
    "bytes": 133,
    "sha256": "ddda2fc12fc462f762b64e6ecd1a9da8d80790544d666b7c036cc96d340c3768"
  },
  {
    "name": "completed-check-reset-provider-v1.json",
    "bytes": 1030,
    "sha256": "dd22df2e4ea16a15802204fb254b881d35a71b5cde3a1091ccc3ae707fc5527d"
  },
  {
    "name": "completed-check-blocking-transition-v1.json",
    "bytes": 635,
    "sha256": "a646e4252b7c9c4462a5ea8ab4248ac5ac55220dec5cdb0a52cbd98940a48210"
  },
  {
    "name": "active-worker-manual-request-v2.json",
    "bytes": 153,
    "sha256": "eb94f17bb1f3021eab99fe53019b3013a6cb713a828f0e7a060ae363415fe41b"
  },
  {
    "name": "old-success-after-manual-dispatch-v1.json",
    "bytes": 126,
    "sha256": "9d9d437c8fa6ebdeb7a1d9919c4a395bb28889b783ffdeeafc6677b051179f57"
  },
  {
    "name": "active-worker-crash-pipeline24-v2/observations.jsonl",
    "bytes": 5304,
    "sha256": "2f0ddd0198b1493e424c30269792a8b8246b0ff9d0aaee41fc4185c69631be1d"
  },
  {
    "name": "active-worker-crash-pipeline24-v2/executing-gate-before-kill.log",
    "bytes": 3130,
    "sha256": "b25994e4ddb4a44a9660bc89ecad49b0af51cadc949bea38f5db860ffdadb55f"
  },
  {
    "name": "active-interruption-supported-reconciliation-v1.json",
    "bytes": 353,
    "sha256": "8defbe59616950b1355e144fa50ee825c0ab5456936126206eabe7ee25455e74"
  },
  {
    "name": "active-worker-pipeline24-standing-refusal-v1.json",
    "bytes": 735,
    "sha256": "6c76c42ec21692104b8e330ee91dab4187ea6f389363323a3faa5b1c7f112287"
  },
  {
    "name": "active-worker-recovery-request-v1.json",
    "bytes": 153,
    "sha256": "1c0f012a972923a3a8dffcbb262f890ef911f5377111c6edfae1bed940b1ccf2"
  },
  {
    "name": "active-worker-duplicate-pending-request-v1.json",
    "bytes": 133,
    "sha256": "278f5db0b55cd6026fbf276c1821c1368ea238428289a63b7b336aa797512e52"
  },
  {
    "name": "active-worker-recovery-standing-pass-v1.json",
    "bytes": 697,
    "sha256": "89e1a32db5bd14d9f131164f55df6f739ce22e27ed025571f605bd546ca23297"
  },
  {
    "name": "active-worker-recovery-receipt-v1.json",
    "bytes": 1251,
    "sha256": "e484947f31e7ca39c1832c48c828d4caa541f0502d097ef17c6c93adcb4f773e"
  },
  {
    "name": "active-worker-recovery-check-all-v1.json",
    "bytes": 3956,
    "sha256": "b2273acfdd7f99393f30e2473b4e2028f610477340e0cb183933170c48096203"
  },
  {
    "name": "normal-pr711-pipeline23-v1/manifest.json",
    "bytes": 612,
    "sha256": "8562a80875b099dde79eb0c53095fdbd47163252255da804cf0ca5dd684ee60a"
  },
  {
    "name": "normal-pr711-pipeline25-v1/manifest.json",
    "bytes": 611,
    "sha256": "b2ad4d00fa65cebac151aa5df183effad232682570813181b023b8b8987d6ca1"
  },
  {
    "name": "normal-pr711-pipeline25-v1/pipeline.json",
    "bytes": 1560,
    "sha256": "a6c5b63a4f93fd76c8f4a3c767ed52d846ead07830b9aa9956615232a8a5758c"
  },
  {
    "name": "normal-pr711-pipeline25-v1/corpus-full-go-gate.log",
    "bytes": 21930,
    "sha256": "2f45a454a0d60976edba41b992cc6ce78cfc3dda90264ad734346d06ced8997b"
  },
  {
    "name": "admin-cutover-action-draft-v1.md",
    "bytes": 3516,
    "sha256": "86c6052f90e38f2edfe185385900797cb0609b941b11a0e201a706492a68d422"
  },
  {
    "name": "runtime-standing-ci-source-v3.diff",
    "bytes": 72739,
    "sha256": "949c4ef3104809437f7b1ac99a9702c99afb3c9b11d9e69807909a58d05c87e3"
  },
  {
    "name": "server-lifecycle-full-gate-v12.log",
    "bytes": 14767,
    "sha256": "6b6f7cf253253a5168b8e3153efacdbbabbe52cb2e1b308a02b273ce94dc27aa"
  },
  {
    "name": "Installed workflow source",
    "bytes": 2972,
    "sha256": "cd27dac7d06d5f27208e4464f44bb545ebf341b19be96a01a0bcbe197f5dca4a"
  },
  {
    "name": "Historical accepted packet at661945ae with superseded calendar gate",
    "bytes": 15580,
    "sha256": "c7cac5eb88db1b63b8fce90b8bfb6556c2c61a32d1edcaed9bba9ee6800e28c8"
  }
]
`````
