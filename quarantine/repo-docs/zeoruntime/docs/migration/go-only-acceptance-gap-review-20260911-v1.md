**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — source and isolated runtime evidence advanced; deployment acceptance remains open

# Independent acceptance gap review

The Python-free removal simulation passes the full Linux runtime gate in the
qualified Python-free image. That is a substantial completed proof. It does not
establish archive custody, installed-consumer retirement, native app acceptance,
or a separately received release. Those remain explicit completion obligations.

This review reads the accepted org proposal
`ZEO-RUNTIME-FULL-GO-MIGRATION-PROPOSAL-2026-09-11-REV-2.md`
(SHA256 `3aa4a4bc4b31e5c0200f7e3d3f128d03dd1b50b62698a830517601d6219f3ae1`),
the elders recovery requirement carried by runtime-go-only SOW07, SOW08–15,
and the product source and qualification records. Proposal PR689 and issue688
remain the authority; this report does not supply elders acceptance.

The source cutoff is active integration
`8d4b01662544e731a9f9fe2906fa135dd34551f4`, with proposed removal simulation
`fb92ed06b3a97c4c62053cb646e14a6251652ad9`. Later concurrent native transport,
guest retirement, publication, or archive work is outside this report until its
actual receipt is attached. No candidate executable, build, test, service change,
forge mutation, or push was performed by this reviewer. Only this new review
document is authored. The earlier acceptance-evidence revision remains historical.

## Observed evidence and its exact boundary

Receipt locations below are relative to
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests/`.
Each request directory contains `receipt.json` and `output.log`. For R1–R5 this
review read receipt identity/result fields and independently matched the complete
log's SHA256 to `log_digest`. R1's whole log was read; older scope is additionally
grounded in the immutable SOW and specialist reviews. This is not a fresh
cryptographic signature verification: trusted controller receipt admission and
publication verification remain the Principal's separate boundary.

| ID | Exact request and source | Observed result and limit |
| --- | --- | --- |
| R1 | `326cb72a11bea8c213cfac943657fddcecd019b8acf36ab077bea4d62d26286a`, source `fb92ed06b3a97c4c62053cb646e14a6251652ad9` | PASSED, exit0, completed `2026-09-11T21:44:15.317564Z`; image `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`. Full `make verify`, registry, formatting, vet, race, release-fragment, host-safety and no-Python checks. Actual package/interpreter/linkage checks; no Docker socket or host share exposed to candidate. Builds clean-source Darwin arm64 controller and Linux arm64 guest helper. Native app remains explicitly PLANNED in registry. No four-platform release packaging, native execution, installed helper or real retirement in this request. |
| R2 | `1ae92bdd15532c7d940758bc0a71c1f2390f2b91d38a3eb1607fdb885e5b22ef`, source `108e8c10b99f72d563f597c58bd08e80e042e724` | PASSED full removal-simulation gate at an older exact source; includes direct-file recovery correction. SOW14 enumerates 56 passing packages, six without tests, zero failures and 42 existing host-safety advisories. It does not prove the old builder image lacked Python. |
| R3 | `a9efacffddc81cd0f6b1070709422d8f86577731226a0ecd17fb70258ca037c1`, source `108e8c10b99f72d563f597c58bd08e80e042e724` | PASSED all 32 command/platform builds, four inspected archives and Linux arm64 empty-root smoke. Eight executable identities, alias, init/scaffold repeat, board/cost, valid/refused receipts and MCP worked without Python, shell, source or package manager in the unprivileged root. Explicit `daemon_service=NOT_QUALIFIED`, `receiving_release_G20=false`; no real procfs, native app or signed package. |
| R4 | `1463f0d5de7493d3b7c4e3a29d862054cc7fcfb8d03674aa688236bd9e3eb992`, source `85d6bc0cc3c00522695253aa297f20bfaab99926` | PASSED Go gate plus explicitly enabled actual five-step project-path replacement using real tmux and candidate CLI. Survivor kernel identity checked before/after retirement, after successor launch and after relay resolution; successor's actual injected managed root, exact projection bytes and no fallback registry checked. This is an isolated synthetic project, not migration of the installed operating writer or its existing accepted work. R1's ordinary suite does not rerun this opt-in proof. |
| R5 | `8da17f0bc1b3410b8e0c282ae2d1efd53831204d434e119aa6d2a5de825f2f7f`, capture source `77ca47dc367c3e241cbcd456a44275e84660dc05`, oracle baseline `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` | PASSED isolated frozen-reference capture: 266 lint reports and 155 tooling cases. Hash-bound neutral fixtures now run mandatorily in ordinary Go tests, hence R1 tests their comparison. Historical first mismatch receipt remains FAILED; its expected fixture was not rewritten. Only three named lint inputs carry the authorized malformed/duplicate-metadata refusal correction. |

Exact plan/log digests:

| ID | Plan SHA256 | Full log SHA256 |
| --- | --- | --- |
| R1 | `69a6dba9ee8bb119358c2614e9948ba30c5c277246af1edbdaddf05938a477f7` | `e6c573cb653f3adc3298abf63128859847257255e0ea38f4313a43782f6777fe` |
| R2 | `a2dc18fc86d7f229a77794506928e21d731f863c285f553d8bf81988e95ccbfd` | `f2ab01a6f1b69684c3d9aa65fdf338cc36bb98642ceb555b2e7f626534c60189` |
| R3 | `3e611e0c90ba000f51efc1e5393018c9f2a92e390b2b0e573acbb9907aed420a` | `819ce21b471c8904ff7aaaea76d7afbdf0f64e67f54de55a35a19ce85319d81a` |
| R4 | `6ad2b45ac24875e58b2c425ab25348d2d0cd97cb34863ab7d27bf5e799e32a45` | `69e7bb3e83e6455af181d381038262fe7c00d747551904aa5f57aa6f5893ce3d` |
| R5 | `f214d0cdf4cf4b0c1b53d68d8fd8d8878a203c35b0dbc44d43b9e0a7300d4101` | `2506e8722f3714299bccca5df858a621439990c97591ad05865ce02d57c8bb33` |

R1's built controller digest is
`9217788a82ccc919eca098e20981fbef9b917b499a0a15e040c32fe5f7c78f0f`;
guest helper digest is
`7fa296ce58cab317e709d9053392ff5364149cad06430a15bb27ee552dec1455`.
Both embedded identities report R1's exact clean source. Receiving those files,
admitting a trusted controller/helper and invoking actual retirement are further
actions. R3's archive digests and clean-root receipt are retained in SOW14; they
must not be relabeled as artifacts of R1.

## G01–G21 remaining matrix

“Observed” below grades the named scope only. An open final disposition or real
deployment witness is not a claim that the implemented behavior is defective.

| Gate | Concrete implementation and observed proof | Required remaining action |
| --- | --- | --- |
| G01 — complete behavior/artifact disposition | `cmd/zeo` routes shared `internal/authoring`, `corpus`, `corpusmutation`, `orientation`, `tooling`, `sessiontools`, `workspacetools`, `relay` and `mcp`; support commands replace build/archive/app/transition tools. Inventory maps 190 Python sources, 120 test files, three disguised programs, 108 consumer views; retirement plan binds 262 paths. R1 proves compiled/current Go tests. | Publish a resolved delta from inventory's stale IN_PROGRESS rows: retained behavior, test-invariant witness, obsolete disposition and actual caller owner for every family. File/function counts and replacement package names are not invariant parity. Preserve oracle provenance, not generators. No newly discovered omission is asserted by the lack of a completed ledger. |
| G02 — no implementation retained | `internal/repositorycheck/python.go`, `verify-no-python` and the exact 262-path simulation; R1/R2 pass final tracked-tree content checks for their simulation SHAs. | Import only after archive/replacement conditions, then run the mandatory scan on the actual final publication SHA. Active integration still retains the old implementation at this cutoff. |
| G03 — prevention and negative controls | `python_hardening_test.go` and `check_test.go`: source/disguised code, executable Go/Swift/shell invocations, workflows, nested archives, links, expansion limits and inert-data/prose controls. R1 passes this package and real tree scan. | Bounded requirement observed in simulation. Preserve mandatory wiring and exact-source receipt after further changes; do not substitute suffix-only grep or exemptions. |
| G04 — all shipped payloads inspected | `.github/workflows/publish.yml`, `internal/releasesupport`, `zeo check inspect-artifact`; R3 has all four runtime tar archives and all companions inspected. | Rebuild/inspect the selected final source. Qualify extracted native runtime pkg and Swift app DMG/app-support closures with native tooling; opaque-format refusal must not be treated as successful inspection. Neither R1's two binaries nor R3's tarballs establish the native payload closure. |
| G05 — no-interpreter installation/service | Embedded resources and the real packaged command graph work in R3's empty unprivileged root. R1 additionally proves a Python-free build image. | Start the supported actual daemon/service from a received install with real required OS facilities; prove representative end-to-end behavior without runtime checkout/Python/package manager. R3 deliberately did not mount procfs and did not start a qualified daemon. |
| G06 — complete Go/platform gate and workers | `Makefile:61–73,197–211`, repository hooks, Go check/bootstrap tools, local/native CI code. R1 full gate and correct image pass. | Admit received controller/helper and prove real scoped guest retirement and refusal paths. Run separately required native/app gates: registry PLANNED means the umbrella green excludes them. CI publisher transition remains held on its provider contract below. |
| G07 — CLI/MCP observable compatibility | `cmd/zeo` compatibility routing and corpus render tests; `cmd/zeo/mcp_integration_test.go` reaches durable shared store; `internal/mcp/server_test.go` checks malformed input, notifications and read-view refusal. R1 and R3 provide bounded CLI/MCP execution. | Close final flag/alias/exit/human/JSON caller matrix and actual supported MCP client negotiation/schema/error/tool-call proof. Specific review target: `internal/mcp/server.go:64–69` echoes every nonempty requested protocol version; current tests establish no supported/unsupported-version policy. Basic initialize/list success does not resolve that contract. |
| G08 — historical data semantics | `internal/corpus/oracle_test.go` uses 266 immutable legacy reports; `internal/migrate` retains sanitized corpus/datetime oracle; `internal/relay/message_decode_test.go` checks omitted/null/false/zero and strict schema; tooling receipt oracle checks canonical bytes. R1 plus R5 passes these bounded cases. | Retain the independently produced fixtures and exactly named safety corrections. Final invariant ledger must link any historical shape outside these fixtures rather than asserting every schema from the 266-count alone. Final selected source must rerun mandatory comparisons. |
| G09 — tolerant reads, strict authority | `relay/read_view.go` and `read_view_test.go` cover clean empty, corrupt/partial records, unrelated inboxes, unsupported claims and safe-root refusals; strict decoder and authority path remain separate. R1 passes; R4 uses actual CLI projection. | Tie retired invariant families to these witnesses; receiving/live caller checks must preserve incomplete/error versus successful-empty behavior. No source blocker newly identified in this bounded assessment. |
| G10 — collision/stale/lease/budget safety | `relay/relay_test.go` covers principal promotion, changed receiver, reclaimed delivery, dead-letter budget, stale evidence; `project_projection_test.go` checks metadata and current preimages under shared `principal.lock`. R1 passes. | Record final per-invariant positive and refusal mapping, including org/project collisions. During installed transition validate actual identities and binding, not only test fixtures. |
| G11 — concurrent writers and crash boundaries | `relay/project_projection_test.go` exercises actual cross-process CLI lock/stale observation; `relay_test.go` cross-process promoters; `delivery/effect_concurrent_test.go` kills a submitting child before receipt; runtimecutover journal/staging/epoch tests cover recovery. R1 passes. | Carry the actual selected-source concurrency/crash witnesses into final evidence. Complete the native process-interruption witness below; package-injected host/fault callbacks alone do not establish live writer fencing or independent offline recovery. |
| G12 — every active consumer reaches Go | Same binary alias/PATH wiring, Go bridge/bootstrap/pin wrappers and current operations-v7 are implemented; R4 resolves through actual injected managed root without fallback. | Enumerate and change installed `zeo`/`sow-lint` uv aliases, operating Python launcher, org skills/hooks/MCP callers and each production/canary definition by actual status. For each record resolved path, digest/version and real invocation, then retire its old runtime dependency. Do not uninstall shared system Python. Source deletion alone closes none of these installed entries. |
| G13 — existing-state cutover and repeat recovery | `cmd/zeo-cutover`, signed authority, `runtimecutover` immutable journal/epochs/snapshots and actual `relay.Store` rehearsal are implemented. R1 tests pass; independent cutover rev6 found no remaining bounded source blocker at `515fd3f`. R4 proves the strengthened synthetic console replacement sequence. | Rehearse real process interruption using existing-seat-shaped state and signed offline recovery with both relays unavailable; then execute separately authorized live cutover preserving actual seats/inbox/receipts/coordination. Record custody and no duplicate/lost work. Test restoration/refencing with new accepted work and advanced acknowledgement, and crash before the new epoch binding. Unsupported rollback remains explicit. |
| G14 — token/cost/resource numeric provenance | `internal/tooling/{tokenizer,cost,receipt}.go`, embedded vocabulary/rates and mandatory `TestFrozenToolingDifferential`: 67 token, 60 cost, 28 receipt cases from R5, compared in R1. | Close resource-estimate and downstream numeric family mapping beyond this bounded corpus; any intentional estimator change needs the accepted versioned contract, not widened tolerances or regenerated Go answers. No new discrepancy observed. |
| G15 — resources without source checkout | `authoring/scaffold.go` embeds templates; tokenizer validates fixed vocabulary digest; release manifests bind companions/source/build metadata. R3 init/scaffold/idempotence outside checkout passes; R1 resource/manifest refusal tests pass. | Inspect resource closure in final received runtime/app packages and exercise missing/tampered resource/manifest refusal there. No archive checkout may become an installation dependency. |
| G16 — Swift/native preservation | `cmd/zeo-app-support`, `app/Support/InstallerLayout.swift`, `test-operator-console-v2.sh`, `package-release-v2.sh`, `test-playground-v7.sh`; R1 passes Go support tests. Hosted native workflow pins image/Xcode and compiles app/helper plus Swift suites. | Obtain actual native execution receipts. Hosted ad-hoc/no-launch compile is only a subset: real socket/launchd/restart/app integration, signed window/screenshots/OCR, independent DS_Store/APFS/Finder layout and Operator perceptual verdict remain. Protected native transport work underway is not yet evidence. |
| G17 — independent private archived repository | Full a3 baseline history staged as 748 commits/1265 tip paths; local fsck and bundle verification recorded in SOW09. Exact original retirement bytes verified by Principal. | Existing access request remains pending. After G21 disposition, transfer exact approved refs, independently fetch/clone and compare refs/history/blob-mode manifest, retain licence/provenance and then verify private plus archived repository state. Local bundle is not a second archived repository. |
| G18 — exact-source gate/review/publication | R1 is full exact-source signed-controller evidence for its simulation; source reviews and immutable reports retained. `internal/publish` supplies trusted publication boundary. | Bind final selected head, required plans, artifact/source identities and independent review to actual trusted publication receipt. SOW15 allows qualified simulation draft publication for hosted qualification; that does not authorize active/main retirement or deployment before their conditions. Later implementation commits cannot inherit R1 unchanged. |
| G19 — installed enforcement | `internal/sessiontools/hooks_test.go`, `repositorycheck/hook_contract_test.go` use real disposable hook execution and test staged-index, missing tool, unsafe symlink, refusal and valid cases; R1 passes. | Execute actual installed provider PreToolUse, commit/push and host-safety controls after migration: valid action succeeds, prohibited action and missing/incompatible/tampered tool refuse, zero side effects. Disposable hooks or source presence cannot certify provider loading or org installation. |
| G20 — separately received release | Runtime package/signing helper and `runtime-release-distribution-2026-09-11-REV-2.md` specify exact commands, companion manifests, Developer ID, notarization and recipient checks; app DMG remains separate Swift product. R3 explicitly says G20 false. | Use intended distribution to deliver the actual versioned macOS/Linux release to approved separate recipients. Verify independent source/artifact/integrity and native signing/Gatekeeper, installed ownership/aliases, service/CLI/MCP, upgrade and interrupted upgrade. Builder chroot, hosted compile or notarization alone cannot substitute. |
| G21 — pre-transfer history inspection | Archive audit request `3e567f48bb1ce54786cc0b5b80a232fc39b3fb8e65ab20eb70b0b93cb400712b` recorded 748 commits/2840 trees/3336 blobs, scanner exit3 review_required. SOW14 adopts independent disposition: 91 non-secret and 26 synthetic findings, 22 held findings across 12 distinct values. Original report/content remain unchanged. | Resolve the existing provenance question and access prerequisite; bind permitted transfer to the exact inspected refs/reachable object closure, tool version/scope/result/dispositions. Account for the separately inventoried reference-qualification evidence if transferred. Match independent destination content at G17. No values in reports, history rewrite or universal absence claim. |

## Elders recovery contract and operational sequencing

The three extra obligations are implemented but only partly observed:

1. **Durable writer/transition/recovery record:** standalone cutover plan,
   journal, fenced snapshots and fresh restored-writer custody epochs exist.
   R1 includes their package tests. Held original directory capabilities,
   preserved private policy and verified staging were independently reviewed in
   cutover rev4–6. The Principal-approved trust boundary covers distinct-UID
   actors and cooperating writers; hostile arbitrary same-UID/root control is
   explicitly outside its guarantee.
2. **Separately authorized recovery independent of both relays:** the
   `zeo-cutover` binary and signed action-bound authority implement this route.
   `TestActualRelayStoreInterruptedCutoverOfflineRecovery` exercises real store
   state with an injected host and counted transport; it is not an operating
   service failure with both relay executables removed/unavailable. Qualify the
   separately held recovery binary, approval/trust inputs and real interruption.
3. **Interrupted switch without lost/duplicate accepted work before live cutover:**
   R4 is useful real-process console evidence; it does not perform the offline
   runtime transition. The native rehearsal must include completed/acknowledged,
   pending and effect-with-missing-completion work, preserve actual bytes/counts,
   stop safely on ambiguity and repeat recovery without another effect. Include
   restored-old/new-work/advanced-ack scenarios and stopped/running writer crash
   boundaries around epoch publication/binding. Then use the same qualified
   mechanism for installed custody; never infer actual state preservation from a
   green synthetic queue.

The CI policy transition has a separate unresolved architecture prerequisite.
`runtimecutover/ci.go` production mutation refuses
`ErrCIConditionalMutationUnsupported`; `ci_conditional_test.go` checks zero
production writes. The accepted strict signed-preimage/no-overwrite requirement
still lacks a qualified provider-side conditional/fencing mechanism. Green
injected-provider tests, a closer reread, or helper retirement do not close it.
Preparation, offline approval and read-only reconciliation remain useful. Follow
the recorded Principal decision in
`go-only-ci-conditional-mutation-decision-20260911-rev1.md`; do not silently
cancel that operational scope or weaken protections to make CI appear migrated.

The actionable order is: complete the resolved behavior/caller ledger and MCP
contract proof; qualify received CI helper/controller and actual scoped guest
retirement; obtain native/app and offline interrupted-cutover receipts; resolve
archive dispositions/access and verify independent archived custody; qualify
final received distribution and installed enforcement/consumers; bind retirement
and publication to the final required receipts. Independent tracks may proceed
concurrently, including SOW15's authorized draft simulation publication.

Original predecessor PR111 staffing requirements remain separate: 69 SA, 13 MX,
16 scenarios and five actual operating days. A Go-only gate, calendar passage
or migration closeout cannot count as those receipts. Preserve their owner and
evidence chain while finishing this migration.
