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
