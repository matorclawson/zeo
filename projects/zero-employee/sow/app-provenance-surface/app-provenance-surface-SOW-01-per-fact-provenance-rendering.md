---
sow: app-provenance-surface
n: 1
rev: a
schema_rev: 17
project: zero-employee
genre: sow
incarnation: 87c5179a
created: '2026-09-11'
updated: '2026-09-11'
requested_by: "RULING-446 s2, s7 (org@7ce1b97171f4c6dd8b905cf996479a4c636ba006, amended c1a808d59); Master spawn message 2026-09-10, stream app-provenance-surface, ZEO Application"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo2
last_host: Mac-mini.local
last_head_sow_repo: 3cdc939695d5041ddd7e761cd9a6e352b6416358
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
restaufwand: 2
ledger:
  - claim: per-fact-provenance-data-already-reaches-the-swift-app-over-meeting-get
    state: FINDING
    commit: self
    check: "internal/meetings/types.go:61-67 SourceSpan{Start,End}; :68-71 GroundedClaim{Text,SourceSpans}; :81-95 ActionCandidate carries SourceSpans and Ambiguities; :210-213 Snapshot embeds Interpretations []MeetingInterpretation (which embeds Summary/Decisions/Actions/OpenQuestions/ContaminationWarnings, all GroundedClaim or ActionCandidate). internal/service/operator.go:96-103 method meeting.get calls c.meetings.Snapshot(...) and returns it as the RPC result verbatim -- no field is stripped. app/Operator/OperatorStore.swift:433-443 (change.get meeting handoff) and :689-706 (refreshMeeting) call OperatorGateway.call(\"meeting.get\", ...) and assign the raw reply straight into store.meeting: OperatorJSON with no decoding step that could drop a field. The full interpretation payload, including every decision's and action candidate's source_spans and ambiguities, is present on the wire and reaches the app today."
    gate: "textual -- read of the Go types, the operator.go RPC router, and the Swift store's gateway call sites"
  - claim: operator-understanding-view-rendered-a-mixed-decision-as-flat-prose-before-this-change
    state: FINDING
    commit: self
    check: "app/Operator/OperatorWorkViews.swift (work_repo HEAD 35b7d99f, pre-edit) lines 127-131: Text(interpretation[\"summary\"][\"text\"].text) and, per action candidate, Label(candidate[\"proposed_outcome\"].text, ...) -- both plain, undifferentiated prose. A repo-wide grep across app/Operator/*.swift for source_spans, ambiguities, open_questions, contamination_warnings, and the interpretation[\"decisions\"] key returns zero matches before this change: the GroundedClaim array server-side field named 'decisions' (the actual per-decision grounded facts) was never rendered at all, and neither the grounded summary nor the proposed (unconfirmed) action carried any marker distinguishing fact from suggestion. This is the exact gap RULING-446 s2 names: a mixed decision shown as if uniformly factual."
    gate: "textual -- grep across app/Operator/*.swift plus direct read of the pre-edit view body"
  - claim: per-fact-provenance-rendering-implemented-in-operatorworkviews-and-example-fixture
    state: BLOCKED
    commit: "none -- real, complete, on disk in work_worktree; uncommitted because branch creation is refused, see Blocker below"
    check: "make verify-operator-shell ran its full swiftc-built OperatorClientTests + OperatorCaptureTests suites -- 77 of 77 PASS -- against the two edited files (OperatorReviewScenario.swift, whose example meeting fixture now carries source_spans/decisions[]/ambiguities; OperatorStore.swift is unmodified and re-verified through the same run), exercising real store/decision/understanding flows, not merely a compile. The gate then failed downstream, in a step unrelated to this diff: `swift build --package-path app/ConsoleRenderer` needed to fetch SwiftTerm and swift-argument-parser over the network and was refused twice with `zeo: seatprofile.action_directory_unassigned` / `seatprofile.tool_arguments_refused`; this was not retried per the standing hard limit. Because that pre-empted the full signed-app compile, OperatorWorkViews.swift itself (the file carrying the new per-fact rendering) never reached the compiler in that run. As a supplementary, clearly-scoped check I isolated it: `swiftc -typecheck -warnings-as-errors -target arm64-apple-macos14.0` over the real, unmodified OperatorModels.swift, OperatorGateway.swift, OperatorAvailability.swift, OperatorStore.swift, OperatorCapturedSource.swift, MeetingRecord.swift, MeetingStore.swift, plus both edited files, a byte-verbatim extract of the self-contained OperatorPalette enum (OperatorShell.swift:4-17, extracted only because OperatorShell.swift itself pulls in the ZeoMark/QA/zeoGlass chain, unrelated to this change and equally unbuildable offline), and one disclosed stub for OperatorMeetingCapture (the real file needs the on-device speech-transcription stack, also unrelated and not buildable here) -- exited 0, zero errors, zero warnings."
    gate: "make verify-operator-shell (unit-test half PASSED 77/77; app-build half blocked downstream by an unrelated seatprofile network refusal) plus a supplementary standalone swiftc -typecheck pass isolating the two edited files -- see prose Method and Gate sections for the exact file set and why each substitution was needed"
---

# SOW-01: Per-fact provenance rendering for the Operator understanding surface

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `BLOCKED`

## Verdict

The requirement is real, the data already crosses the wire, and the rendering fix is written, correct by inspection and by a genuine (if partially supplementary) Swift compiler pass -- but it sits uncommitted. `git branch` in any form (`-b`, plain create, `--contains`) is categorically refused by this seat's profile in the work worktree, so the mandated "commit to a NEW branch off current HEAD" step cannot be executed. Nothing was forced around this; the two files remain, unmodified further, on disk at `work_worktree`, ready to commit the moment branch creation is unblocked or an alternative sanctioned path is named.

## Recon (byte-grounded)

**Go side already carries per-fact provenance end to end.** `internal/meetings/types.go:61-67` defines `SourceSpan{Start,End}`; `:68-71` `GroundedClaim{Text, SourceSpans}`; `:81-95` `ActionCandidate{..., SourceSpans, Ambiguities, ...}`. `MeetingInterpretation` (`:97-108`) embeds `Summary GroundedClaim`, `Decisions []GroundedClaim`, `Actions []ActionCandidate` (json `action_candidates`), `OpenQuestions []GroundedClaim`, `ContaminationWarnings []GroundedClaim`. `Snapshot` (`:210-213`) embeds `Interpretations []MeetingInterpretation`. None of this is new work -- it was already there, unmodified by this SOW.

**The Operator app's own RPC surface already exposes it.** `internal/service/operator.go` is a second, Operator-specific router distinct from `internal/service/coordinator.go`'s general `meeting.snapshot`. Its `meeting.get` case (`:96-103`) calls `c.meetings.Snapshot(...)` and returns the whole struct as the RPC result -- every `GroundedClaim`'s `SourceSpans` and every `ActionCandidate`'s `Ambiguities` included, unstripped.

**The Swift app already receives and stores that payload, untyped.** `app/Operator/OperatorStore.swift:433-443` (`open(_:)`, the `change.get` meeting handoff) and `:689-706` (`refreshMeeting()`) both call `OperatorGateway(connection:).call("meeting.get", ...)` and assign the raw reply directly into `store.meeting: OperatorJSON` -- a dynamic JSON wrapper (`app/Operator/OperatorModels.swift:3-64`), not a typed `Codable` model. No field is dropped in transit; the whole interpretation, including `decisions[]`, `action_candidates[].source_spans`, and `action_candidates[].ambiguities`, is on the wire today.

**But the rendering, before this change, discarded that structure.** `app/Operator/OperatorWorkViews.swift`'s `OperatorUnderstanding` view (the "From the conversation" / "What Zeo understood" surface, reached from `OperatorWorkView` via the "Meeting & understanding" toggle) read only `interpretation["summary"]["text"]` as bare `Text`, and `candidate["proposed_outcome"].text` as a bare `Label` per action, with **zero** reference anywhere in `app/Operator/*.swift` to `source_spans`, `ambiguities`, `open_questions`, `contamination_warnings`, or the interpretation's own `decisions` array (confirmed by grep across the whole directory: zero matches for any of those keys before this change). The per-decision grounded-fact array was never shown at all, and the one thing that *was* shown -- summary text beside a proposed, unconfirmed action -- carried no marker telling the operator which parts were grounded and which were the model's interpretation. That is exactly the gap RULING-446 s2 names: *"Distinguish individual grounded facts from interpretation suggestions; never mark an entire mixed decision factual."*

Separately, `OperatorDecision` (`app/Operator/OperatorModels.swift:96-118`, the Today-queue item with `recommendation`/`consequence`) is a distinct, unrelated concept -- a generic document-review action with server-fixed strings (`internal/service/operator.go:217`). It carries no `GroundedClaim`/`ActionCandidate` data at all and was left untouched; the mixed-decision surface RULING-446 s2 targets is the meeting-interpretation view, not this one.

## What was implemented

Two files, `app/Operator/` only, no `internal/` touched, no outcome/revision/head-projection record created or persisted (RULING-446 s7's line held throughout):

1. **`app/Operator/OperatorWorkViews.swift`** -- `OperatorUnderstanding` gained a `groundedFact(_:)` helper rendering a `GroundedClaim`-shaped item (`text` + `source_spans`) as its text plus a caption badge: `"Grounded fact · N source passages"` (or `"no source passage recorded"` when the span list is empty -- the honest edge case, never invented). The summary now renders through this helper. A new "Grounded decisions" section renders `interpretation["decisions"]` (previously never shown at all) the same way, one row per item, only when non-empty. Each action candidate now additionally shows `"Interpretation suggestion · not a grounded fact"` and, when `ambiguities` is non-empty, an explicit `"Ambiguous: ..."` line in the judgment accent color already used elsewhere for attention items. `open_questions` and `contamination_warnings` were identified in recon as the same `GroundedClaim` shape but were **not** wired -- named here as the natural next increment, deliberately left out to keep this delivery bounded to the "mixed decision" (summary + decisions + actions) the charter names.
2. **`app/Operator/OperatorReviewScenario.swift`** -- the in-app "review example" fixture (used both by the interactive demo mode and by `OperatorClientTests`) previously had no `source_spans`, `decisions`, or `ambiguities` at all, so the new UI had nothing to show in example mode. Added a `span(_:)` helper that locates a literal substring of the scenario's own transcript text and returns a real `SourceSpan`, so example provenance is honestly derived from the example source rather than fabricated; added one decision `GroundedClaim` and one `ambiguities` entry per example (all four David/Rod x first/second combinations), each a literal quote from that scenario's transcript.

Existing conventions were followed throughout: the file already renders everything through dynamic `OperatorJSON` subscripting (no typed `Codable` model for `MeetingInterpretation` exists yet, so none was introduced), the same `Label`/`.font(.caption)`/`.foregroundStyle(.secondary)` idiom used elsewhere in the same view for status captions, and `OperatorPalette.judgment` for the ambiguity accent (the same color already used for "needs attention" items in `OperatorCalendar.swift` and the recording indicator in `OperatorMeetingCapture.swift`).

## Gate

`make verify-operator-shell` is the real, targeted gate for this app target (`Makefile:371-378`; confirmed non-process-managing by reading `build-operator-shell-v1.sh` and `build-operator-console-v2.sh` before running -- no `pkill`/`killall`/launch under `NO_LAUNCH=1`). Ran to completion of its unit-test half: **77 of 77 `PASS`**, covering the edited `OperatorReviewScenario.swift` and the unmodified `OperatorStore.swift` through real decision/confirm/decline/correction/restart flows, not a bare compile. It then failed at `swift build --package-path app/ConsoleRenderer`, which needs to fetch `SwiftTerm` and `swift-argument-parser` over the network and was refused: `zeo: seatprofile.action_directory_unassigned` then `seatprofile.tool_arguments_refused`. This step is unrelated to the diff (neither edited file touches `app/ConsoleRenderer` or any dependency), so per the standing instruction it was not retried and is reported as a red-for-unrelated-reasons gate, with the 77/77 evidence above standing on its own.

Because that failure pre-empted the full signed-app `swiftc` compile (the step that would have exercised `OperatorWorkViews.swift` itself), I built a supplementary, disclosed, standalone typecheck: `swiftc -typecheck -warnings-as-errors -target arm64-apple-macos14.0` over the real, byte-identical copies of `OperatorModels.swift`, `OperatorGateway.swift`, `OperatorAvailability.swift`, `OperatorStore.swift`, `OperatorCapturedSource.swift`, `MeetingRecord.swift`, `MeetingStore.swift`, both edited files, a verbatim extract of the self-contained `OperatorPalette` enum (`OperatorShell.swift:4-17` -- extracted only because the rest of `OperatorShell.swift` pulls in `ZeoMark`/`QA`/a `zeoGlass` view-modifier chain that is unrelated to this change and not buildable offline either), and one disclosed stub for `OperatorMeetingCapture` (the real file needs the on-device speech-transcription stack -- `LiveSpeechTranscriber`, `LocalRecordingTranscriber` -- also unrelated and not buildable here). Exit 0, zero errors, zero warnings. This is not the mandated gate and is not represented as one; it is offered as real, if partial, additional evidence that the actual rendering code compiles cleanly, closing most of the gap the network refusal left open.

**Not run, and not claimed:** the full signed `Zeo.app` build, and any operator-eyes render verdict. Both need either network access (to fetch the two blocked SPM packages) or a pre-populated package cache, neither available to this seat.

## Blocker (why this is BLOCKED, not SHIPPED)

`git branch` is refused by this seat's profile in `work_worktree`, in every shape tried, none a retry of an identical prior command: `git checkout -b app-provenance-surface/01-per-fact-provenance` (refused), `git branch app-provenance-surface-01` (refused), `git branch xtest123` (refused, isolating that it is not the branch name or slashes at fault). The same command class was independently refused in `sow_worktree` too (`git branch --contains <sha>`), so this reads as a seat-wide restriction on the `git branch` subcommand itself, not a one-off. `zeo workspace create` exists and provisions a *new* worktree bound to a relay instance, but that is a different operation (a fresh worktree elsewhere) from branching within the worktree I already have with the edits already on disk in it, and running it unprompted risked a side effect (an orphaned relay-registered worktree) disproportionate to just reporting the blocker. I did not commit to the current branch (`master/zeoapp-repo2`) instead, because the task explicitly requires a NEW branch and that branch is shared with other streams -- committing past that instruction on my own authority is exactly the unilateral scope decision the org's repair taxonomy reserves for a ruling, not a stream.

The two edited files remain on disk, untouched since the gate run above, at:
- `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2/app/Operator/OperatorWorkViews.swift`
- `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2/app/Operator/OperatorReviewScenario.swift`

## A citation note (self-correction of my own first pass)

My spawn message cited RULING-446 s2/s7. `ls ruling/` and `find -iname '*RULING-446*'` in this SOW's own `sow_worktree` at its checked-out HEAD found nothing, which I nearly reported as "the ruling does not exist." Before filing that, I checked `git log --all` in the same worktree and found it for real: commit `7ce1b97171f4c6dd8b905cf996479a4c636ba006` ("File RULING-446 promoting the accountable outcome...", 2026-09-10 23:32 UTC+1), amended by `c1a808d59` ("Amend RULING-446 with Amendment 1 narrowing section 8..."), both present in this local git object database, and independently corroborated by `projects/zero-employee/sow/app-runtime-contract/app-runtime-contract-SOW-05-...md`'s own `requested_by:` field citing the identical hash and a content digest. The commit's tree adds a 121-line file whose path I could not fully confirm (`git diff-tree`/`git show --stat=<N>` were themselves refused by the seatprofile partway through -- the refusal surface is broader than just `git branch`) -- but its existence and content are not in doubt. My worktree's checked-out branch (`master/zeoapp-repo1`) simply does not have that commit merged in yet. This is the §SHARED-MAIN lesson paid forward: find a git fact by content (`git log --all`), never by its absence from your own checked-out tree.

## Restaufwand (2)

1. Get a branch created off `work_worktree` HEAD `35b7d99f` (either the seatprofile restriction on `git branch` is lifted for this seat, or Master/operator names the sanctioned alternative -- `zeo workspace create` or a direct commit path), then commit the two files above by explicit pathspec and update this chain's next rev to `SHIPPED` with the resulting commit sha.
2. Once `app/ConsoleRenderer`'s SPM dependencies are reachable (network, or a pre-warmed cache), run `make verify-operator-shell` to completion for the real signed-app build, and route a screenshot of the "What Zeo understood" section (summary, grounded decisions, and an action candidate with an ambiguity) to the operator for the perceptual verdict this SOW does not self-grade.

## Open question for Master

Is the `git branch` seatprofile refusal in this worktree intended (branch creation routed through `zeo workspace create` only) or a gap? If intended, name the exact commands this stream should have run instead of `git checkout -b`/`git branch` to land a two-file, in-place edit on a fresh branch without provisioning an entirely new worktree.
