**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — isolated behavioral and native qualification pending

# Recovered internal operations integration

Candidate `b8aa687c69af77de37b425eca2f1736ccfd54e07` preserves the original sixteen-commit feature series as its second parent. Its first parent is the current Go-only integration `96d73694907de9c06a8b7461b33792f0eb1c6406`; its second parent is `7d9e7532b10facf1814ddaa656f44285aae8e312`. Their common base is `2d2728e48b7893ecd0cb835283704b9b1caa42c8`. No original feature commit was rewritten, squashed or dropped. This is an implementation handoff, not a behavioral or rendered acceptance record.

The Principal authorized this merge in a new, exclusively owned worktree, including the normal Git merge commit required to preserve both parents. The complete index was enumerated by path and blob before commit, contained only the assigned app, writing, protocol and Makefile scope, and passed the static pre-commit hook without bypass. No candidate code, Go tests, Swift compiler, app, signer or service ran on the host.

## Integration decisions

Three merge conflicts were resolved. The Makefile invokes the new `app/ZEOPlayground/test-playground-v14.sh`. That script retains the latest v13 feature test sources, invocations and architecture assertions, with the installer assertion block copied from the current Go-only v7. It therefore checks `package-release-v2.sh` and `app/Support/InstallerLayout.swift`, including APFS, icon coordinates, background alias, Applications link and mounted-image readback. Current Go-only v7 remains byte-identical to the first parent.

`OperatorWorkspaceViews.swift` retains the recovered project recording rows and the current local-only `configurationRuntimeRoot` argument to `OperatorProjectTeam`. The automatically merged `OperatorWorkViews.swift` retains the current claim citation and ambiguity presentation alongside the recovered feature changes. No fresh authority check was replaced with saved provenance: `OperatorShell.swift` still invokes `configureSourceAccess` and `configurePromotions`; `OperatorSourceGateway.swift` still obtains fresh `hello` authority and exact-revision `writing.get` data.

Two inherited trailing blank lines failed the existing whitespace gate. `OperatorTranscriptCorrection.swift` loses only its extra EOF blank line. Historical `test-recording-transcriber-v2.sh` remains in its original ancestry; the active successor v3 has the identical body, a dated provenance comment and normalized EOF. The Makefile invokes v3. This does not change its audio fixture, compiler inputs, execution or transcript assertions.

Historical playground v8–v13 copies are omitted from the active tree under the Principal's explicit reconciliation policy. Their behavior is carried by v14 and their exact original bytes remain in the second-parent history. The historical v7 name belongs to different bytes from current Go-only v7; both original objects are preserved by the merge's parents.

## Feature and executable-check mapping

Every row below names an original ancestor retained by the merge. Test names identify the carried executable checks; their presence and invocation are statically inspected, not counted as passing behavior.

| Original commit | Preserved feature | Retained check path or invocation |
| --- | --- | --- |
| `6219fd22cefd0b5f6e0ad2cefa8c3463d98077ff` | Immutable body and recording source coordinates through native excerpts and clipboard | `OperatorSourceTests.swift`, `internal/writing/source_test.go`, document-tests |
| `b76e29bfdb6d706cb4bffd62be57781f3c6c7f8c` | Original-source resolution under fresh authority, exact revision and source range | `OperatorSourceGatewayTests.swift`, source-gateway-tests |
| `25ec09d7706e19a4f0172ea5a0b7705a1f0d30fa` | Real task identity and live status in writing without a second authored checkbox | `internal/writing/task_reference_test.go`, `OperatorSourceTests.swift` |
| `44737a50331314b36490dbd8221e1ecd031df54c` | Previewed promotion, durable task/project creation and recovery | `OperatorPromotionTests.swift`, `OperatorPromotionIntegrationTests.swift`, promotion-tests |
| `4e86c490d7b47f83b20d65c8d030cfbc03a3664c` | Creation undo coordinated with native edits and durable recovery | Promotion integration tests; `OperatorPromotionUndo.swift` and native history inputs retained |
| `dd6d029c4df0f1a2af02aa285dce4e9a7d5d3845` | Promotion preview presentation and native project history | Promotion and workspace tests; preview and native-history source retained |
| `e6b860f0a38d3eeda22d9aa4027dc97b1c62bca6` | Recording work context captured before asynchronous startup | `OperatorMeetingSessionTests.swift`, meeting-session-tests |
| `5424bc02b9231b0b19c8033d86182ecddcad1f94` | Verified original audio archived independently from transcription | `MeetingAudioArchiveTests.swift`, meeting-audio-tests |
| `6fa8268b1608804e012838f53e55c4b931237fe3` | Original audio playback and versioned transcript excerpts | `MeetingAudioPlaybackTests.swift`, archived-audio-tests, capture-tests |
| `bf1b7e32c4e804a284dae76a5238b4709f1aae25` | Exported recording links retain transcript version and time | `OperatorCaptureTests.swift`, document export and source tests |
| `6dedaccc7b104644560c70fedd8a0e7cc439fb7e` | Responsive recording, cancellable original import and serialized transcript writes | `MeetingImportTests.swift`, `MeetingTranscriptWriterTests.swift`, recording-companion-tests |
| `4e297ae62252223e5744b0d91ce0cfcc8f6ec994` | Immutable transcript revisions, attribution and exact excerpt/summary sources | `MeetingTranscriptVersionTests.swift`, transcript-correction-field-tests |
| `b2be4e131ffcb74e6513a424fba9b4ade711052a` | Recording starts before speech setup; durable background transcription resumes | `MeetingStartupTests.swift`, `MeetingTranscriptionJobTests.swift`, `OperatorMeetingTranscriptionSessionTests.swift` |
| `cf34b8fec6f95da11acc493505a31e439de9cfe1` | Reviewed summary insertion at exact writing anchors | `app/Operator/test-summary-insertion-v2.sh` invokes `OperatorSummaryInsertionTests.swift` |
| `43cdc4bf6751d2c174e8a077920774ab9cefb171` | Recoverable writing dictation and safe cancellation | `app/Operator/test-writing-dictation-v1.sh`, `VoiceCaptureLifecycleTests.swift` |
| `7d9e7532b10facf1814ddaa656f44285aae8e312` | Original legacy lists and reports preserved before writing migration | `app/Operator/test-legacy-writing-v1.sh`, `OperatorWorkspaceMigrationTests.swift` |

The complete native shell build still compiles the app source globs, including all new source, promotion, recording, transcript and dictation files. `verify-operator-shell` carries the new standalone suites and their binary invocations. The Go runtime gate and native bootstrap safety targets remain unchanged. No dependency was added: `go.mod` and `go.sum` match the first parent and recovered tip.

## Static evidence and remaining proof

The original series changes 111 paths from its common base. Of these, 99 match the recovered tip byte for byte in the candidate. Five differ for the explicitly described integration decisions: Makefile, the two workspace/work views, the EOF-only transcript correction and the colliding v7 harness. Seven historical script paths are absent from the active tree: playground v8–v13 and recording-transcriber v2. Two newly named scripts carry their retained behavior. This accounts for every original changed path; none was silently pruned.

The final candidate changes 105 paths relative to the Go-only first parent. All Makefile literal Swift and shell inputs exist. The eight added shell scripts pass `bash -n`. The four imported Go source/test files pass installed `gofmt -l` inspection. The staged whitespace check and static pre-commit gate pass. No tracked interpreter source extension was found; the changed operational scripts contain no retired installer or interpreter invocation. These are bounded static observations. The complete Go no-Python scanner, including embedded source, execution sinks, symlink and archive closure, remains part of the isolated gate.

The Principal must qualify this exact candidate, or a recorded successor, through the isolated full Go gate, including writing/service protocol compatibility and repository checks. Native qualification must run `app-test` and `verify-operator-shell` in the approved macOS venue with the pinned renderer dependencies, then exercise the local summary and recording transcription targets where their platform/model prerequisites are admitted. Real-window checks must cover source navigation and revoked access, task links, promotion/undo/recovery, recording context and playback, transcript correction/version selection, summary insertion, dictation cancellation/recovery and legacy migration. Static source preservation does not establish the success of any of those behaviors or the quality of their rendered presentation.

Independent source-descent context is recorded in `docs/migration/go-only-runtime-branch-reconciliation-review-20260912-v1.md`, committed separately at `3f6e00905cafe544593fa29bd7d45b5dca67edc5`; the Principal owns that report's integration.

## Additional historical custody appendix

The existing archive closure for the accepted a3 history does **not** establish archive custody of this recovered, previously unmerged lineage. The Principal must append and verify this lineage's custody before deleting original refs or completing cleanup. This merge retains the original source commits locally; it does not claim publication to the archived repository.

These original paths are relative to `app/ZEOPlayground/`. Blob IDs are from recovered tip `7d9e7532b10facf1814ddaa656f44285aae8e312`; introducing commits remain its ancestors.

| Historical path | Exact Git blob | Introducing commit |
| --- | --- | --- |
| `test-playground-v7.sh` | `5d80aca61e69149b19861dafb8b18bfd6bb5457b` | `5424bc02b9231b0b19c8033d86182ecddcad1f94` |
| `test-playground-v8.sh` | `e96502707d13e8c1eb224237b80e3284c0af700d` | `6dedaccc7b104644560c70fedd8a0e7cc439fb7e` |
| `test-playground-v9.sh` | `07f8d3c30dcf91ab047efe15c322f07da9bdb797` | `6dedaccc7b104644560c70fedd8a0e7cc439fb7e` |
| `test-playground-v10.sh` | `4d3eca0fccbd05151e7d16f80a5de6008db3b06d` | `4e297ae62252223e5744b0d91ce0cfcc8f6ec994` |
| `test-playground-v11.sh` | `ab3a94c2b0e37b39398c9f0412fe2e58b75d8337` | `b2be4e131ffcb74e6513a424fba9b4ade711052a` |
| `test-playground-v12.sh` | `a2fb7aaa48a69d2079cda0580e8bee990aeb1063` | `43cdc4bf6751d2c174e8a077920774ab9cefb171` |
| `test-playground-v13.sh` | `1c623b304633d57e57cd0a58c80cb7df0604b2cf` | `7d9e7532b10facf1814ddaa656f44285aae8e312` |
| `test-recording-transcriber-v2.sh` | `03a417c26e536a5bc94fe700c445013ead2ed659` | `6dedaccc7b104644560c70fedd8a0e7cc439fb7e` |

The original tree remains directly inspectable with Git object reads even though the active successor tree excludes the obsolete files. Historical scripts are evidence; run the Makefile-selected successors for active qualification.
