**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Runtime branch reconciliation source review

This review implements the Principal's bounded branch-reconciliation assignment under the Operator's Go-only directive. Its comparison baseline is `636c06cbd4978b789e3d97eb283ca79322acb2b3`, not a moving main. It authorizes no push, native execution, installation, or release. The Principal owns integration and qualification. Existing dirty app work remains untouched.

## Disposition

Include the 16-commit internal-operations series, with its installer-test and Makefile conflicts reconciled against the current Go-only implementation. Include the staffing accounting commit as a pure library. Do not apply the superseded inference substrate or historical Python/release commits. The three missing Python behaviors identified below have Go replacements committed for isolated qualification.

| Inspected ref | Exact unique commits or tip | Disposition |
| --- | --- | --- |
| `master/zeo-internal-operations-20260910` | `7d9e7532b10facf1814ddaa656f44285aae8e312`, ordered series below | Include with integration reconciliation and qualification |
| `master/zeoapp-staffing-i1-gate-20260911` | `cc00aeeba8e2e3c3a2bf54751dced535953941d6` | Include pure accounting library; no claim of a connected production gate |
| `stream/zeo-app-vs0/sow-01` | `af435d78fb29a135a8e737507666c2a320caa40f` | Superseded substrate; preserve history, do not apply |
| `sparring/zes2/zeo-release-v0.12.0-20260831` | `f61fe7b5ba4fceaeb0964e90616ff1d7ebbc4489` | Ported envelope and poll-banner behavior; do not apply Python |
| `sparring/zes7/commit-check-batch-20260906` | `85a15f6b7d384de321f7f049f718f984542ee1d0`, `1087451d5662b6266738c5a016e40068a7447b2f` | Existing Go commit-batch behavior retained; ordinary batch parity restored in Go |
| `archive/filing-zero-employee-go-execution-briefs` | `4f1fa32f8a1dad85229d7ccc1ff4bfeae9b5c931`, `a05cef740e955485825ec41de50cce688e1bd012`, merge `a2f3e2ac1b77576025ed26b4ee5d66f0406c2c15` | Historical execution briefs, not current operative authority; preserve history |
| `master/zam1/zeo-app-playground-a0p-20260902` | `8bb2c6aabee1060dbf394cb492afdf6257079372`, `634abc75c4977cf0396e9a9b9fba5d854df39163` | Net release-directory ignore already present; do not import intermediate binary artifacts |
| `release/v0.8.0` | `517b7e1052d348cdd95139f6e0b18e3f52dd94f4` | Changelog heading already present; Python version/lock changes retired |

Ref names above are the audited names, not a promise of their present remote state. Discovery records are `/tmp/zeo-runtime-branch-audit-20260912-v1.json` and `/tmp/zeo-runtime-branch-audit-supplement-20260912-v1.json`; source findings below came from Git object reads, not solely those classifications.

## Internal operations: ordered inclusion

These are the ordered commits for the integration owner. Preserve their dependency order or merge their reviewed tip and reconcile the resulting tree. Inclusion approval is not native acceptance.

| Order | Commit | Retained behavior |
| --- | --- | --- |
| 1 | `6219fd22cefd0b5f6e0ad2cefa8c3463d98077ff` | Immutable source coordinates through native excerpts |
| 2 | `b76e29bfdb6d706cb4bffd62be57781f3c6c7f8c` | Original excerpts resolved through current source authority |
| 3 | `25ec09d7706e19a4f0172ea5a0b7705a1f0d30fa` | Linked task identity and live status in writing |
| 4 | `44737a50331314b36490dbd8221e1ecd031df54c` | Previewed promotion, durable task creation and recovery |
| 5 | `4e86c490d7b47f83b20d65c8d030cfbc03a3664c` | Creation undo coordinated with editing and durable recovery |
| 6 | `dd6d029c4df0f1a2af02aa285dce4e9a7d5d3845` | Promoted writing presentation and native project history |
| 7 | `e6b860f0a38d3eeda22d9aa4027dc97b1c62bca6` | Recording context captured at start |
| 8 | `5424bc02b9231b0b19c8033d86182ecddcad1f94` | Verified audio retained independently of transcription |
| 9 | `6fa8268b1608804e012838f53e55c4b931237fe3` | Original audio playback and versioned transcript excerpts |
| 10 | `bf1b7e32c4e804a284dae76a5238b4709f1aae25` | Transcript version and time in exported recording links |
| 11 | `6dedaccc7b104644560c70fedd8a0e7cc439fb7e` | Responsive recording and cancellable original imports |
| 12 | `4e297ae62252223e5744b0d91ce0cfcc8f6ec994` | Transcript revisions and exact excerpt/summary sources |
| 13 | `b2be4e131ffcb74e6513a424fba9b4ade711052a` | Recording before Speech setup; durable background transcription |
| 14 | `cf34b8fec6f95da11acc493505a31e439de9cfe1` | Summary insertion at the reviewed writing anchor |
| 15 | `43cdc4bf6751d2c174e8a077920774ab9cefb171` | Recoverable dictation text and safe cancellation |
| 16 | `7d9e7532b10facf1814ddaa656f44285aae8e312` | Exact original lists preserved before writing migration |

The concrete integration conflict is `app/ZEOPlayground/test-playground-v7.sh`: the migration and historical branch both introduce that name with different bytes. Historical successors through v13 still assert `package-release.sh`, `uv tool run --from dmgbuild==1.6.7 dmgbuild`, and `Assets/ZEOInstallerDMG.py`. Those retired checks cannot become the selected harness. Baseline v7 instead checks `package-release-v2.sh`, `app/Support/InstallerLayout.swift`, its icon coordinates/background alias, and mounted installer readback. Produce a new uniquely named harness retaining those Go-only/Swift installer checks plus the latest feature compile and test inputs. Reconcile the branch's Makefile selection of v13 accordingly. Do not restore the removed installer files. The comparison of `go.mod` and `go.sum` between baseline and this branch tip is empty.

The source descent establishes useful integration, with these specific boundaries:

- `internal/writing/document.go`, `source.go`, `source_test.go`, `task_reference_test.go`, and protocol schema deltas retain source coordinates in schema 3 and task references in schema 4. Source coordinates validate identity/ranges; they do not confer authority. Task captions must match rendered text and cannot introduce independent checkbox state. Store tests exercise current and historical round trips and reject incompatible schema/provenance.
- `OperatorSourceGateway.swift` obtains current gateway capability/scope and connection identity before exact-owner/revision reads. `OperatorPromotionGateway.swift` installs actual executor closures for writing, workspace targets, durable checkpoints and recovery. `OperatorShell.swift` invokes both configurations. These paths are connected to runtime and workspace operations.
- `OperatorPromotionExecutor.swift` authorizes before journal creation and again across body, target and source-link steps. It preserves a needs-review phase when linking cannot safely finish. Pending operations have recovery paths. This source review does not replace executing interrupted promotion/undo tests.
- The recording source trace includes context capture before asynchronous setup in `OperatorMeetingSession.swift`; owned original-file verification, cancellation, fsync and manifest checks in `MeetingAudioArchive.swift`; and expected-version comparison, locking and revision integrity in `MeetingTranscriptVersions.swift`. This was a targeted descent, not a line-by-line review of those entire files.
- `OperatorSummaryInsertion.swift` retains the reviewed document/editor/range and transcript version, rechecks authority across summarization, and refuses insertion after anchor drift. `OperatorWritingDictation.swift` connects actual voice capture, guards delayed callbacks by epoch, retains recognized words before insertion and keeps recoverable text when the anchor or persistence fails.
- `OperatorWorkspaceMigration.swift` preserves original bytes and a report before exposing conversion, refuses unknown/damaged data, and uses bounded no-follow reads plus exclusive durable publication. `OperatorWorkspace.swift` invokes preparation during load and blocks writes after failure. `OperatorWorkspaceMigrationTests.swift` covers exact bytes, literal and Unicode text, ordering, restoration, interruption, damaged evidence, symlink parents and a large collection. `OperatorSourceTests.swift` was sampled for coordinate/version and linked-task assertions. Promotion integration test inventory was inspected; its entire body was not independently reviewed here.

Qualification still requires the integrated Go gate, the new selected Swift harness in its approved venue, actual app interaction/render review where required, and any native recording/permission behavior claimed in the final acceptance. No host build or test was run for this review. The separate app-support worker owns integration; the dirty historical app worktree is not an integration destination.

## Staffing resource accounting

`cc00aeeba8e2e3c3a2bf54751dced535953941d6` adds only `internal/lifecycle/staffing_resource.go` and its tests. It uses the standard library and exposes a pure transition function. The comments explicitly require an external composite writer to authenticate evidence, serialize the operation and publish returned postings with the work/outbox transaction. No production caller was established in this audit. Inclusion retains the implementation without claiming deployed budget enforcement.

The tests cover independently constructed history and arithmetic, serialized competing proposals, exact causal retries versus conflicts, revoked grants, overrun breach, uncertainty exposure, cancellation without refund, correction lineage, bounded release proof, separate units/parent constraints, malformed data, overflow/unlimited limits, and input non-mutation on failure. The competing-proposal test is not a concurrent storage-writer proof. Run these tests and the integrated gate in isolation before acceptance; real gate wiring remains a separately named integration responsibility.

## Missing Python behavior now represented in Go

| Historical contract | Go implementation commit | Focused proof supplied |
| --- | --- | --- |
| Empty/placeholder OUTCOME and empty SUBJECT refusal; explicit generator placeholder allowed only while generating | `ac3b6f8f131fade2f7faa7d1df000f13f6935355` | Strict inline/multiline parsing, missing content, section boundaries, generator output rejected by normal lint until composed |
| Multiple ordinary lint paths, complete missing-path refusal and resolved deduplication | `d88021809644ba13bedbaf9bde5d17d45f82fd3a` | Exact reports compared with independent single-target runs; directory/file/symlink aliases; missing entire batch and empty invocation |
| Seat-poll startup identifies installed version | `163858b9e457f579c85037d665f6acf2cdab9ace` | Actual Execute dispatch with once/interval/unknown version and invalid-argument cases; writer failure prevents provider access |

The existing Go commit-check path already had batch preflight/deduplication and canonical-root refusal; those checks were retained. Envelope extraction preserves the original Python accumulation behavior for repeated OUTCOME headers; neither implementation should be described as newly enforcing header uniqueness. `NewEnvelope` has one production caller, the generator command. Existing composed-envelope tests remain composed; strict validation was not weakened for generated templates. The poll version comes from the CLI's product version through `CLIOptions.Version`, with an explicit unknown fallback, not an inferred authority identity.

The historical source diffs for `f61fe7b`, `85a15f6` and `1087451` were read to establish these contracts. No Python code was copied into the active tree. Each Go change has its own dated parity report and focused tests. Only formatting and static diff checks ran locally; qualification belongs to the Principal's isolated gate and is not claimed by these source commits.

## Superseded and archival changes

At `af435d7`, `InferenceEngine.synthesizeStreaming` unconditionally throws model-unavailable. The helper starts a process but does not establish a working synthesis XPC connection/listener. The session queue exists while the synthesis call directly invokes the engine; the old caller falls back to system speech. Baseline `VoiceReply.swift` instead calls the newer local synthesis runtime with verified artifacts and generated PCM. Applying the old substrate would reintroduce a parallel incomplete path and old build assumptions. This finding is based on the engine/helper/caller source, not on claiming model downloads or native execution.

The archive filing branch adds two long historical unit-execution briefs and later ruling notes. The unit-2 opening still describes the Python compatibility stage and an older repository URL. Only metadata, the opening and governing-note delta were inspected; there is no full-content adoption review of those briefs here. Keep their historical branch record rather than treat them as current instructions.

`8bb2c6` adds an ignore rule but also intermediate compiled app/DMG artifacts; `634abc7` removes those artifacts. The baseline already ignores `app/ZEOPlayground/release/`, so the net useful behavior is retained without importing intermediate binaries. `517b7e1` changes the 0.8 release heading and Python package/lock versions; the baseline already contains the 0.8 heading and the Python package is retired.

## Handover limits

This report covers the explicitly named unique branches above. It is not a certificate for every ref in the repository, every line of the 16-commit Swift series, or current live deployment. Its concrete outstanding work is integration reconciliation and qualified behavioral execution. Preserve the exact historical refs/commits when cleaning redundant worktrees; worktree cleanup and source-history deletion are different actions.
