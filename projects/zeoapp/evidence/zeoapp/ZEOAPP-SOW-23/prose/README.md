# On-screen prose inventory, origin/main 37ff7078

**Summary.** This inventory has 349 rows of on-screen prose across 55 source files in `app/Operator` on `origin/main` (37ff7078). By kind: 175 are state-messages, 95 explain the interface, 77 are storage or plumbing talk, and 2 are record references. Both record references are in the Info panel: "contract v1 §5" on Records and "contract v1 §3" on Threads. No SOW, ruling or § citation reaches the main content area. By proposal: 154 shorten (3 words or fewer), 85 remove, 55 become a glyph with the text on hover, 7 move to Info, and 48 keep. Every keep is a state-message that tells the operator what went wrong and how to fix it, or an honesty state such as Not delivered, Review example or Changes could not be saved. By area: Today, to-dos and the notes editor 67; Money and Organizations 56; the dev-only Editorial newsletter view 51; Meetings 39; Team and consoles 25; the decision page 23; Settings 23; Capture and Ask Zeo 16; Intake 9; Threads 9; Records 8; the Project page 8; the Cockpit 7; alerts 6; sidebar 2. The main operator screens (Cockpit, Intake, Project, Records, Threads and sidebar) account for 43 rows. Twenty-one of those are storage, runtime or stand-in sentences. Most of them go once the pages share one snapshot glyph and the Outbox status. Every row was checked against `git show origin/main:<path>` at the cited line. The four Settings shortcut rows (OperatorControls.swift:137-140) put a label and a value on one line, as `LabeledContent("Quick Find", value: "⌘F")`.

**Scope and conventions.** Source: `app/Operator/*.swift` on `origin/main` (37ff7078a470). `OperatorScreens.swift` and `app/OperatorTests` are skipped. Every `file:line` is a path under `app/Operator/` and points at the line that holds the literal. Where the literal is a stored value (for example `message = "..."`, an error enum or a status string), the row cites the literal and the area says where it is rendered. `{x}` marks an interpolation, `a / b` marks alternatives from one expression, `…` at the end of a row means the text is truncated here, and `[hover]` marks a `.help` tooltip. Tooltips are listed only when they carry storage or runtime talk, because hover is the channel the rule allows. Content, fixture data, headings and plain control labels are skipped. Control labels are listed only when they embed a shortcut or an explanation.

Kinds: **explains-interface**, **storage-or-plumbing**, **record-reference** and **state-message**. Proposals: **remove**, **glyph + hover** (SF Symbol and hover text), **move to Info** (⌥⌘I), **shorten to** (3 words or fewer) and **keep** (with a reason).

## Sidebar and window chrome

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorShell.swift:399 | Example / Connected / Offline (caption beside the sidebar status dot) | state-message | glyph + hover: keep only the dot (`circle.fill`, green or grey); hover "Connected" / "Offline" / "Review example" |
| OperatorShell.swift:204 | Review example [Leave example] | state-message | keep: example data must never be mistaken for live work. It is one line with one button. |

## Cockpit

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorCockpit.swift:76 | Nothing is waiting on you | state-message | keep: it appears only when every source could be read, so "none" never looks like "can't tell" |
| OperatorCockpit.swift:78 | The Cockpit fills as the runtime serves projects, seats and intake. | storage-or-plumbing | remove |
| OperatorCockpit.swift:79 | No failing checks, reviews, blocked seats or decisions. | explains-interface | remove |
| OperatorCockpit.swift:93 | Stand-in: snapshots of GitHub and the records until the runtime serves projects, seats and intake. | storage-or-plumbing | glyph + hover: `clock.arrow.circlepath` in the page title bar, hover "Snapshot · taken {time}"; source details go to Info |
| OperatorCockpit.swift:125 | Unavailable (in place of a group's count; the reason is on hover) | state-message | keep: already one word with the reason on hover |
| OperatorCockpit.swift:132 | No changes in the last 14 days | explains-interface | remove (the "Older unresolved (n)" link and its hover already say this) |
| OperatorCockpit.swift:30 | [hover] Grey: something you sent is kept on this Mac, not delivered yet | storage-or-plumbing | shorten to "Not delivered" |

## Intake (including the Send to Project sheet and the seat picker)

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorCockpit.swift:339 | Paste the Claude app's output, an email or feedback. It is kept exactly as pasted. | explains-interface | shorten to "Paste" |
| OperatorCockpit.swift:376 | Delivered / Not delivered (status on each Outbox row) | state-message | keep: this is the honesty state for every sent item, and it is a status, not a sentence |
| OperatorCockpit.swift:384 | Not delivered — the runtime isn't serving intake yet. What you send is kept on this Mac, exactly as pasted. | storage-or-plumbing | remove (each Outbox row already says Not delivered) |
| OperatorCockpit.swift:400 | Kept for {project}. Not delivered — the runtime isn't serving intake yet. | storage-or-plumbing | remove (the new Outbox row carries the state) |
| OperatorCockpit.swift:401 | It could not be kept on this Mac. | state-message | shorten to "Could not save" |
| OperatorCockpit.swift:584 | Not delivered — the runtime isn't serving intake yet. It is kept on this Mac, exactly as shown, until it is. | storage-or-plumbing | remove |
| OperatorCockpit.swift:592 | It could not be kept on this Mac. (Send sheet) | state-message | shorten to "Could not save" |
| OperatorCockpit.swift:702 | Seats come from the runtime | storage-or-plumbing | remove (the disabled picker reads "None yet" and has a hover) |
| OperatorCockpit.swift:705 | [hover] The runtime doesn't serve seats yet, so this goes to the project, not to a seat. | storage-or-plumbing | shorten to "Goes to project" |

## Project page

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorCockpit.swift:226 | CI unavailable (reason on hover) | state-message | keep: two words with the reason on hover |
| OperatorCockpit.swift:232 | No open pull requests. | state-message | shorten to "None" |
| OperatorWorkStore.swift:82 | Unavailable: the runtime has no GitHub read identity yet, so it can't read pull requests or checks. (shown under Pull requests) | storage-or-plumbing | glyph + hover: `circle.dashed` beside "Pull requests"; hover "Unavailable: no GitHub read identity" |
| OperatorCockpit.swift:251 | This project isn't in the stand-in snapshot. | storage-or-plumbing | glyph + hover: `questionmark.folder`, hover "Not in the current snapshot" |
| OperatorCockpit.swift:253 | Seats come from the runtime, which doesn't serve them yet. | storage-or-plumbing | remove (hide the Seats group until the runtime serves seats) |
| OperatorCockpit.swift:257 | No records for this project in the snapshot. | storage-or-plumbing | shorten to "No records" |
| OperatorCockpit.swift:259 | No open work. Finished streams are under Show all. | explains-interface | shorten to "No open work" |
| OperatorCockpit.swift:297 | Stand-in: a snapshot of GitHub until the runtime serves projects and seats. | storage-or-plumbing | glyph + hover: the same title-bar glyph as the Cockpit (`clock.arrow.circlepath`, "Snapshot · taken {time}") |

## Records

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorRecords.swift:29 | Records come from the runtime. Until it serves them, a stand-in snapshot goes in ~/Library/Application Support/Zeo/StandIn/records. | storage-or-plumbing | move to Info (the empty state keeps "No records yet" and its glyph) |
| OperatorRecordsStore.swift:107 | The records snapshot could not be read. (in the same empty state) | state-message | shorten to "Records unreadable" |
| OperatorRecords.swift:34 | Stand-in: a snapshot of the records repo, until the runtime serves records. Details with ⌥⌘I. | storage-or-plumbing | glyph + hover: `clock.arrow.circlepath` in the title bar, hover "Snapshot · taken {time}" |
| OperatorRecords.swift:78 | records.relay stand-in (contract v1 §5) (Info panel, Source row) | record-reference | shorten to "records.relay snapshot" |
| OperatorRecords.swift:83 | not in this snapshot / exact bytes, sha256 matches / sha256 does not match (Info panel) | state-message | keep: a verification result, already in Info where plumbing belongs |
| OperatorRecords.swift:148 | Too large for the snapshot | storage-or-plumbing | shorten to "Too large" |
| OperatorRecords.swift:149 | {size}. It opens here once the runtime serves records. | storage-or-plumbing | move to Info (Info already shows Bytes); drop the sentence |
| OperatorRecords.swift:159 | Use ↑ and ↓ in the list, or filter with ⌘L. Drag projects and streams to reorder them. | explains-interface | remove |

## Threads

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorThreads.swift:26 | Threads come from the runtime. Until it serves them, a stand-in snapshot goes in ~/Library/Application Support/Zeo/StandIn/threads. | storage-or-plumbing | move to Info |
| OperatorThreads.swift:34 | Stand-in: the issues the operator named, until the runtime serves threads. Your replies stay on this Mac. Details with ⌥⌘I. | storage-or-plumbing | glyph + hover: `clock.arrow.circlepath` in the title bar, hover "Snapshot · taken {time}" |
| OperatorThreads.swift:67 | thread.list and thread.get stand-in (contract v1 §3) (Info panel, Contract row) | record-reference | shorten to "thread.list stand-in" |
| OperatorThreads.swift:68 | Read from each message's header, so every seat's name is a claim (Info panel) | explains-interface | shorten to "Claimed, not proven" |
| OperatorThreads.swift:135 | Drag threads to reorder them. | explains-interface | remove |
| OperatorThreads.swift:159 | (claimed) (after a seat's name) | state-message | glyph + hover: `person.crop.circle.badge.questionmark`, hover "Name as the seat gives it; not proven" |
| OperatorThreads.swift:160 | on this Mac only (on a local reply) | storage-or-plumbing | glyph + hover: `icloud.slash`, hover "Not delivered" |
| OperatorThreads.swift:205 | Markdown · stays on this Mac until the runtime serves messaging | storage-or-plumbing | remove |
| OperatorThreads.swift:218 | The reply could not be saved on this Mac. | state-message | shorten to "Could not save" |

## Meetings (list, recording, saved meeting, notes, transcript review)

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorWorkViews.swift:282 | Ready for your next conversation | explains-interface | remove (the card becomes the Record button alone) |
| OperatorWorkViews.swift:283 | Let the people in the conversation know you’re recording. Zeo saves audio and the transcript on your Mac; you choose … | explains-interface | shorten to "Announce the recording" |
| OperatorWorkViews.swift:285 | macOS will ask for microphone and call-audio access the first time. Call audio includes Zoom, Meet and other apps; Zeo … | explains-interface | remove |
| OperatorWorkViews.swift:328 | on this Mac (end of every meeting row's date line) | storage-or-plumbing | remove |
| OperatorWorkViews.swift:362 | Paste the conversation here… (placeholder) | explains-interface | shorten to "Transcript" |
| OperatorWorkViews.swift:367 | Review example · nothing is sent | state-message | remove (the Review example bar already says it) |
| OperatorWorkViews.swift:376 | Send this transcript to the selected organization to prepare work. Nothing is sent until you choose Send. | explains-interface | remove |
| OperatorStore.swift:540 | Use Try meeting intake for the predefined review scenario. Arbitrary text is not interpreted in an example. | explains-interface | remove |
| OperatorStore.swift:544 | Choose the organization and project receiving this meeting. | explains-interface | remove (Send is already disabled until a destination is chosen) |
| OperatorStore.swift:579 | Meeting received. Proposed understanding will appear when the runtime has prepared it. | storage-or-plumbing | shorten to "Meeting received" |
| OperatorMeetingCapture.swift:54 | You can move on, or start another recording. | explains-interface | remove |
| OperatorMeetingCapture.swift:95 | Recording on this Mac (bottom recording bar) | storage-or-plumbing | shorten to "Recording" |
| OperatorMeetingCapture.swift:136 | Audio saved · Transcription needs attention (bottom bar notice) | state-message | glyph + hover: `exclamationmark.triangle`, hover "Transcription needs attention · audio saved" |
| OperatorMeetingCapture.swift:208 | No transcript is available for this recording. | state-message | shorten to "No transcript" |
| OperatorMeetingCapture.swift:209 | This connection can’t open the recording’s workspace. | state-message | glyph + hover: `lock`, hover "No access to this workspace" |
| OperatorMeetingCapture.swift:231 | The saved transcript could not be verified. Your files are unchanged. | state-message | shorten to "Transcript unverified" |
| OperatorMeetingCapture.swift:269 | This connection can’t transcribe the recording’s workspace. | state-message | glyph + hover: `lock`, hover "No access to this workspace" |
| OperatorMeetingCapture.swift:285 | Transcription could not finish. Your audio is saved. | state-message | shorten to "Transcription failed" |
| OperatorMeetingCapture.swift:289 | A new transcript is ready to review. | state-message | shorten to "New transcript" |
| OperatorMeetingCapture.swift:303 | Transcript history could not be verified. This version remains open. | state-message | shorten to "History unavailable" |
| OperatorMeetingCapture.swift:318 | This transcript version could not be opened. The current view is unchanged. | state-message | shorten to "Version unavailable" |
| OperatorMeetingCapture.swift:324 | Audio wasn’t retained for this recording. | storage-or-plumbing | glyph + hover: `speaker.slash`, hover "No audio kept" |
| OperatorMeetingCapture.swift:346 | No audio reached this recording. | state-message | glyph + hover: `speaker.slash`, hover "No audio recorded" |
| OperatorMeetingCapture.swift:347 | The saved audio is unavailable or could not be verified. The transcript is unchanged. | state-message | glyph + hover: `speaker.slash`, hover "Audio unavailable" |
| OperatorRecordingPlayer.swift:32 | No audio in this interval | state-message | shorten to "No audio here" |
| OperatorMeetingSession.swift:52 | This work could not be linked to the recording. (also :74) | state-message | shorten to "Could not link" |
| OperatorMeetingSession.swift:135 | Some transcription progress could not be read. Your recordings are unchanged. | state-message | shorten to "Progress unreadable" |
| OperatorMeetingSession.swift:139 | The meeting library could not be read. Your saved files are unchanged. | state-message | shorten to "Meetings unreadable" |
| OperatorMeetingSession.swift:145 | Transcription could not be queued. Your audio and transcript are retained. | state-message | shorten to "Could not transcribe" |
| OperatorMeetingSession.swift:155 | Transcription could not be paused. Your recording is retained. | state-message | shorten to "Could not pause" |
| OperatorMeetingSession.swift:162 | Transcription could not be restarted. Your recording is retained. | state-message | shorten to "Could not resume" |
| OperatorTranscriptReview.swift:41 | Earlier versions stay in history. | explains-interface | remove |
| OperatorTranscriptReview.swift:56 | The current transcript could not be opened. Both versions are retained. | state-message | shorten to "Could not open" |
| OperatorTranscriptReview.swift:71 | The transcript changed while this review was open. Both versions are retained. | state-message | shorten to "Transcript changed" |
| OperatorLocalCapabilities.swift:110 | Saved beside the source on this Mac, prepared {date}. These notes do not commission or send work. | storage-or-plumbing | shorten to "Prepared {date}" |
| OperatorLocalCapabilities.swift:117 | Preparing notes on this Mac from the saved transcript… | storage-or-plumbing | shorten to "Preparing notes…" |
| OperatorLocalCapabilities.swift:122 | Notes are prepared by a model that runs on this Mac. Download it once; your source never leaves this Mac. | storage-or-plumbing | glyph + hover: `lock.laptopcomputer`, hover "Runs on this Mac" |
| OperatorLocalCapabilities.swift:126 | Prepare an overview and next actions from the saved transcript. Your source stays on this Mac. | explains-interface | remove (the button says Create notes) |
| OperatorLocalCapabilities.swift:166 | Stopped. The original transcript is preserved. | state-message | shorten to "Stopped" |

## Today, to-dos and lists (including the notes editor)

The first block is `store.message`, the caption under Today (OperatorWorkspaceViews.swift:134). It is also shown on the decision page (OperatorWorkViews.swift:73).

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorStore.swift:21 | Connect your runtime to see the work prepared for you. | explains-interface | remove (the sidebar dot shows Offline) |
| OperatorStore.swift:88 | Saved view · reconnecting to verify what changed. | storage-or-plumbing | glyph + hover: `arrow.triangle.2.circlepath`, hover "Reconnecting" |
| OperatorStore.swift:831 | Reconnecting to verify live work. | storage-or-plumbing | glyph + hover: `arrow.triangle.2.circlepath`, hover "Reconnecting" |
| OperatorStore.swift:260 | This work changed or is no longer available. Review the current records. | state-message | shorten to "Work changed" |
| OperatorStore.swift:264 | Your availability needs updating before another plan can be ratified. | state-message | shorten to "Update availability first" |
| OperatorStore.swift:485 | The prepared change does not match this work. | state-message | shorten to "Change mismatch" |
| OperatorStore.swift:515 | Submission is being reconciled. No completion is assumed. | state-message | glyph + hover: `clock.arrow.circlepath`, hover "Submission pending" |
| OperatorStore.swift:335 | Review example · the plan is ratified. No external action is authorized. | state-message | shorten to "Plan set" |
| OperatorStore.swift:810 | Review example · simulated calendar and outcomes. Nothing is sent. | state-message | remove (the Review example bar says it) |
| OperatorModels.swift:269 | The connection file is incomplete. Check the enrolled runtime settings. | state-message | keep: says what is wrong and how to fix it |
| OperatorModels.swift:270 | Zeo cannot reach the runtime. Saved work remains available to inspect. | storage-or-plumbing | glyph + hover: the sidebar dot, hover "Offline" |
| OperatorModels.swift:271 | The runtime reply could not be verified. No success is assumed. | state-message | shorten to "Reply unverified" |
| OperatorModels.swift:272 | This is not the enrolled runtime. Reconnect using its paired connection. | state-message | keep: the fix is the operator's |
| OperatorModels.swift:273 | The runtime response exceeded the supported size. | storage-or-plumbing | shorten to "Response too large" |
| OperatorModels.swift:277 | The plan changed. Review its updated proposal before continuing. | state-message | keep: the next step must be read |
| OperatorModels.swift:278 | This connection no longer permits the action. Check its enrollment. | state-message | keep: the fix is the operator's |
| OperatorModels.swift:279 | This decision window has passed. Zeo needs a fresh plan. | state-message | shorten to "Window passed" |
| OperatorModels.swift:281 | Calendar does not cover every decision window in this plan. No availability was changed. | state-message | shorten to "Calendar incomplete" |
| OperatorModels.swift:283 | Submission is being reconciled. Retry the same decision to check its receipt. | state-message | keep: it is the only recovery path |
| OperatorModels.swift:284 | The runtime could not complete this action. Nothing is assumed complete. | state-message | shorten to "Action failed" |
| OperatorWorkspace.swift:123 | Your lists could not be opened. The original file is preserved. | state-message | shorten to "Lists unreadable" |
| OperatorWorkspace.swift:152 | Changes could not be saved. Check available storage and try again. (also :170, :187) | state-message | keep: unsaved changes are at risk, and the fix is the operator's |
| OperatorWorkspace.swift:329 | The next to-do could not be saved. Your current to-do is unchanged. | state-message | shorten to "Repeat not saved" |
| OperatorWorkspace.swift:365 | This to-do could not be copied. The original is unchanged. | state-message | shorten to "Not duplicated" |
| OperatorWorkspaceMigration.swift:9 | These lists contain data this version cannot safely migrate. The original is preserved. | state-message | keep: it blocks every list and must be read |
| OperatorWorkspaceMigration.swift:10 | The lists changed while their backup was being prepared. Reopen Zeo to load the current version. | state-message | keep: the fix is the operator's |
| OperatorWorkspaceMigration.swift:11 | The original lists could not be backed up and verified. Check available storage, then reopen Zeo. | state-message | keep: the fix is the operator's |
| OperatorCockpit.swift:542 | Not delivered (pill on a to-do row sent with Send to Project) | state-message | glyph + hover: `tray.and.arrow.up`, hover "Not delivered · {project}" |
| OperatorCockpit.swift:543 | [hover] Sent to {project}. The runtime isn't serving intake yet, so it is kept on this Mac. | storage-or-plumbing | shorten to "Not delivered · {project}" |
| OperatorRichEditor.swift:88 | Add notes, links or files… (notes placeholder on every to-do card) | explains-interface | shorten to "Notes" |
| OperatorRichEditor.swift:45 | Two versions retained (disclosure; also :53) | storage-or-plumbing | shorten to "Two versions" |
| OperatorWritingSync.swift:37 | Connecting… (save state, OperatorRichEditor.swift:27) | state-message | glyph + hover: `arrow.triangle.2.circlepath`, hover "Connecting" |
| OperatorDocumentStore.swift:138 | Recovered on this Mac / Two versions retained · choose which to continue (save state) | storage-or-plumbing | glyph + hover: `arrow.uturn.backward.circle` "Recovered"; `square.on.square` "Two versions" |
| OperatorDocumentStore.swift:145 | This body needs a newer editor. Its original is preserved. | state-message | glyph + hover: `lock`, hover "Needs a newer Zeo" |
| OperatorDocumentStore.swift:146 | This body could not be opened. Its original is preserved. | state-message | shorten to "Could not open" |
| OperatorDocumentStore.swift:341 | Saved on this Mac · two versions retained | storage-or-plumbing | glyph + hover: `square.on.square`, hover "Two versions" |
| OperatorDocumentStore.swift:357 | Could not save. Your text is still here — copy, export or retry. | state-message | shorten to "Not saved" (the Copy text and Retry buttons follow it) |
| OperatorWritingSync.swift:68 | Saved on this Mac · waiting to sync (also :73, :158, :176) | storage-or-plumbing | glyph + hover: `icloud.and.arrow.up`, hover "Waiting to sync" |
| OperatorWritingSync.swift:121 | Saved on this Mac · two versions retained (also :127) | storage-or-plumbing | glyph + hover: `square.on.square`, hover "Two versions" |
| OperatorWritingSync.swift:180 | Saved on this Mac · reconnect to sync | storage-or-plumbing | glyph + hover: `icloud.slash`, hover "Offline" |
| OperatorWritingSync.swift:181 | Sync state could not be opened. Your local draft is preserved. | storage-or-plumbing | glyph + hover: `exclamationmark.icloud`, hover "Sync unavailable" |
| OperatorWritingSync.swift:197 | Could not save the conflict choice. Both versions remain here. | state-message | shorten to "Choice not saved" |
| OperatorDocumentStore.swift:148 | Attachments could not be reopened. Their originals are preserved. (activity line, OperatorRichEditor.swift:37) | state-message | shorten to "Attachments unavailable" |
| OperatorDocumentStore.swift:150 | A pending paste could not be reopened. Its original is preserved. | state-message | shorten to "Paste unavailable" |
| OperatorDocumentStore.swift:217 | Could not add: {names} | state-message | keep: names the files that failed |
| OperatorDocumentStore.swift:234 | This paste could not be inserted. Try again or paste plain text; the source clipboard has not changed. | state-message | shorten to "Paste failed" |
| OperatorSourceActions.swift:58 | The clipboard changed. Copy the excerpt again. | state-message | shorten to "Copy again" |
| OperatorSourceResolution.swift:104 | This original version is unavailable with the current connection. The excerpt is still here. | state-message | glyph + hover: `lock`, hover "Original unavailable" |
| OperatorRichAttachments.swift:58 | This copied content needs a newer editor. | state-message | shorten to "Needs newer Zeo" |
| OperatorRichAttachments.swift:63 | The original files are not available in this workspace. | state-message | shorten to "Originals unavailable" |
| OperatorRichEditor.swift:447 | This item follows its task’s status. | explains-interface | remove (the linked checkbox gets `link` with the hover "Follows its to-do") |
| OperatorTaskLinks.swift:26 | This task is unavailable on this Mac. | storage-or-plumbing | remove (the link is already styled as unavailable and has the tooltip at :20) |
| OperatorWritingClipboard.swift:128 | This clipboard format could not be inserted. Its source has not changed. | state-message | shorten to "Format unsupported" |
| OperatorPromotionUndo.swift:11 | This work has changed since it was created. Keep the work and unlink it from the original writing instead. | state-message | keep: it names the only way forward |
| OperatorPromotionPlan.swift:7 | This selection already refers to a task. | state-message | shorten to "Already linked" |
| OperatorPromotionPlan.swift:8 | The original writing changed. Review its current text before adding the task link. | state-message | shorten to "Writing changed" |
| OperatorSourceSelection.swift:8 | Select the text to use. | explains-interface | remove (disable the command until there is a selection) |
| OperatorSourceSelection.swift:9 | The writing changed. Select its current text to continue. | state-message | shorten to "Writing changed" |
| OperatorSourceSelection.swift:10 | The original version could not be saved. Your writing is still here. | state-message | shorten to "Could not save" |
| OperatorWritingDictation.swift:51 | Finish the current edit before dictating. | explains-interface | remove (disable Dictate and give the reason on hover) |
| OperatorWritingDictation.swift:109 | Dictated text is saved. Place the cursor, then insert it. | explains-interface | remove (the "Insert dictated text" link is the state) |
| OperatorWritingDictation.swift:110 | Dictated text could not be saved. Copy it or retry. | state-message | shorten to "Dictation not saved" |
| OperatorSummaryInsertion.swift:43 | Open this writing and place the cursor where the summary belongs. | explains-interface | remove (disable "Use cursor position" and give the reason on hover) |
| OperatorRichEditor.swift:666 | Read-only: converting back would lose {losses}. (Markdown Source sheet) | state-message | glyph + hover: `lock`, hover "Read-only · would lose {losses}" |
| OperatorRichEditor.swift:677 | ⌘↩ converts it back into the note; ⌘Z then undoes that. / Select and copy it as you like. | explains-interface | remove |
| OperatorRichEditor.swift:636 | Show Markdown Source (no note, record or message has focus) (Edit menu item) | explains-interface | shorten to "Show Markdown Source" (the disabled state is enough) |
| OperatorRichTable.swift:68 | Continue below table · Control-Return (table context menu) | explains-interface | shorten to "Continue Below Table" (give the item its key equivalent instead) |

## Today: decision page, understanding and details

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorWorkViews.swift:54 | This decision is recorded. Its history remains available. | explains-interface | shorten to "Decided" |
| OperatorWorkViews.swift:59 | What your approval does | explains-interface | shorten to "If approved" |
| OperatorWorkViews.swift:66 | Saved view · reconnect before deciding | storage-or-plumbing | glyph + hover: `wifi.slash`, hover "Offline · reconnect to decide" |
| OperatorWorkViews.swift:85 | This review example sends nothing. (appended to the confirmation dialog) | state-message | remove (the Review example bar says it) |
| OperatorWorkViews.swift:122 | Source-cited claim · {n} source passage(s) | explains-interface | glyph + hover: `text.quote`, hover "{n} source passages" |
| OperatorWorkViews.swift:123 | Unverified claim · source passage needed | state-message | glyph + hover: `questionmark.circle`, hover "Unverified: no source passage" |
| OperatorWorkViews.swift:141 | The original transcript is not loaded. | state-message | shorten to "Transcript not loaded" |
| OperatorWorkViews.swift:146 | The source is available. The runtime has not yet prepared a grounded understanding. | storage-or-plumbing | shorten to "Not yet understood" |
| OperatorWorkViews.swift:164 | Interpretation suggestion · not a grounded fact | explains-interface | glyph + hover: `sparkles`, hover "Suggestion, not a grounded fact" |
| OperatorWorkViews.swift:180 | Waiting for a revised understanding | state-message | shorten to "Awaiting revision" |
| OperatorWorkViews.swift:189 | The original source is preserved. This proposed action has not been commissioned. | explains-interface | remove |
| OperatorWorkViews.swift:216 | Confirms this understanding. Sending or publishing still needs a separate decision. | explains-interface | remove (make the sentence the `.help` of "Confirm this understanding") |
| OperatorWorkViews.swift:226 | Add your correction. The original conversation stays intact, and this action waits for a revised understanding. | explains-interface | remove |
| OperatorStore.swift:151 | The prepared artifact is not available yet. | state-message | shorten to "Not prepared yet" |
| OperatorStore.swift:602 | Write the correction in no more than 4,000 bytes. | storage-or-plumbing | shorten to "Too long" |
| OperatorStore.swift:615 | No matching grounded understanding is available yet. | state-message | shorten to "Not ready yet" |
| OperatorStore.swift:619 | An unresolved detail needs attention before this understanding can be confirmed. | state-message | shorten to "Resolve ambiguity first" |
| OperatorStore.swift:624 | This understanding already has a recorded decision. Its source is preserved. | state-message | shorten to "Already decided" |
| OperatorStore.swift:684 | Your correction is recorded. A revised understanding is still needed; this action cannot commission work. | state-message | shorten to "Correction recorded" |
| OperatorStore.swift:689 | Understanding confirmed. Publication still needs a separate decision. | state-message | shorten to "Understanding confirmed" |
| OperatorStore.swift:690 | This proposed understanding was declined. It cannot commission work. The original source is preserved. | state-message | shorten to "Declined" |
| OperatorWorkDetails.swift:41 | Open a decision to inspect its source, prepared result and recorded identity. | explains-interface | remove |
| OperatorWorkDetails.swift:49 | The conversation and prepared result stay with this work. | explains-interface | remove |

## Settings (including the downloads sheet, Reminders and the dry run)

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorControls.swift:137 | Quick Find ⌘F | explains-interface | remove (the shortcut lives in its menu) |
| OperatorControls.swift:138 | New To-Do ⌘N | explains-interface | remove (the shortcut lives in its menu) |
| OperatorControls.swift:139 | Ask Zeo from any app ⌥Space | explains-interface | remove (list the global chord in the app menu) |
| OperatorControls.swift:140 | Record from any app ⌃⌥R | explains-interface | remove (list the global chord in the app menu) |
| OperatorControls.swift:170 | No Zeo model download is needed to transcribe meetings. | explains-interface | remove |
| OperatorControls.swift:193 | Kept on this Mac across updates and reinstalls. | storage-or-plumbing | remove |
| OperatorControls.swift:197 | See which notes would move to markdown text without losing anything, and what the rest would lose. Nothing is changed. | explains-interface | remove (make it the hover of "Run the Dry Run…") |
| OperatorControls.swift:211 | Your saved meetings stay. You can download these models again whenever you need them. (Remove alert) | explains-interface | shorten to "Meetings are kept" |
| OperatorControls.swift:236 | Starts at the scheduled time while Zeo is running. Meetings have guests or a call link; all-day events are excluded. The … | explains-interface | remove (make it the toggle's hover) |
| OperatorControls.swift:240 | Protect appointments from work scheduling (button) | explains-interface | shorten to "Protect appointments" |
| OperatorCalendar.swift:7 | Calendar is not connected. | state-message | shorten to "Not connected" |
| OperatorCalendar.swift:36 | Allow Calendar access in System Settings. | state-message | keep: the fix is outside Zeo |
| OperatorCalendar.swift:39 | Calendar could not be opened. | state-message | shorten to "Calendar unavailable" |
| OperatorCalendarRecording.swift:47 | Finish recording setup to record calendar meetings automatically. | state-message | shorten to "Finish recording setup" |
| OperatorCalendarRecording.swift:55 | Could not start the scheduled recording. Open Meetings to retry. | state-message | keep: a missed recording must be seen, and the text says how to recover |
| OperatorReminderImport.swift:31 | Unfinished reminders become Inbox to-dos. Existing reminders stay in Apple Reminders; importing again does not duplicate them. | explains-interface | remove (make it the hover of "Import To-Dos") |
| OperatorReminderImport.swift:20 | Allow Reminders access in System Settings. | state-message | keep: the fix is outside Zeo |
| OperatorReminderImport.swift:21 | Reminders could not be opened. | state-message | shorten to "Reminders unavailable" |
| OperatorControls.swift:306 | Nothing was changed. {n} notes read: {k} would move to markdown losslessly, {m} would stay as they are. | explains-interface | shorten to "{k} of {n} move" |
| OperatorNotesDryRun.swift:26 | Nothing was changed. {n} notes read; {k} would move … (repeated in the report body in the same sheet) | explains-interface | remove |
| OperatorLocalCapabilities.swift:22 | Meeting transcription · Built into macOS (downloads sheet) | explains-interface | remove (Settings already shows it) |
| OperatorLocalCapabilities.swift:32 | Installed on this Mac | storage-or-plumbing | shorten to "Installed" |
| OperatorLocalCapabilities.swift:61 | Downloads stay in Application Support when you update or reinstall Zeo. | storage-or-plumbing | remove |

## Money and Organizations

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorOrganizations.swift:19 | Shared work, financial records and month preparation use your organization’s connection. | explains-interface | remove |
| OperatorOrganizations.swift:19 | This connection has no assigned work scopes. Your organization can provide an updated connection file. | state-message | shorten to "No scopes assigned" |
| OperatorOrganizations.swift:31 | {project} · Transactions, documents & month preparation | explains-interface | shorten to "{project}" |
| OperatorMoneyViews.swift:28 | Opening saved records… | storage-or-plumbing | shorten to "Opening…" |
| OperatorMoneyViews.swift:46 | Saved view · reconnect to change records | storage-or-plumbing | glyph + hover: `wifi.slash`, hover "Offline · read-only" |
| OperatorMoneyViews.swift:113 | Saved observation · {observed_at} | storage-or-plumbing | glyph + hover: `wifi.slash`, hover "Observed {time}" |
| OperatorMoneyViews.swift:180 | Booked movements for this month · currencies separate · not profit or accounting entries | explains-interface | move to Info |
| OperatorMoneyViews.swift:209 | Drop an original here, or add a document. | explains-interface | remove |
| OperatorMoneyViews.swift:279 | No unresolved questions in this view. / No questions recorded yet. | state-message | shorten to "No questions" |
| OperatorMoneyViews.swift:315 | Proposed fact · settlement not established | state-message | glyph + hover: `questionmark.circle`, hover "Proposed · not settled" |
| OperatorMoneyViews.swift:328 | Start with the legal entity, its accounts, and the format agreed with your accountant. Original statements and documents … | explains-interface | remove |
| OperatorMoneyViews.swift:328 | Reconnect your organization to set up records. | state-message | keep: says how to fix |
| OperatorMoneyForms.swift:112 | Recognizable reference, not credentials (placeholder) | explains-interface | glyph + hover: `lock.shield` on the field, hover "Never credentials" |
| OperatorMoneyForms.swift:116 | The work these records support (placeholder) | explains-interface | shorten to "Work" |
| OperatorMoneyForms.swift:117 | Source reference for portable package and correction format (placeholder) | explains-interface | shorten to "Source reference" |
| OperatorMoneyForms.swift:120 | Portable package v1 · correction v1. A different accountant format requires its agreed adapter before a real-month trial. | storage-or-plumbing | move to Info |
| OperatorMoneyForms.swift:128 | Column numbers · first column is 1 | explains-interface | remove (use the placeholder "1" in each column field) |
| OperatorMoneyForms.swift:132 | Amounts use a decimal point and minus for money out. Pending rows remain separate from booked cash. Every rejected … | explains-interface | remove |
| OperatorMoneyForms.swift:147 | One atomic correction. No assignment rule is created. | explains-interface | remove |
| OperatorMoneyForms.swift:152 | Package {n} · {month}. A response never marks the external books closed or filed. | explains-interface | shorten to "Package {n} · {month}" |
| OperatorMoneyForms.swift:170 | Only future rows matching this account, currency and exact merchant are eligible. Changing the rule marks affected … | explains-interface | remove |
| OperatorMoneyForms.swift:174 | A captured fact is a proposal until source evidence establishes what happened. | explains-interface | remove |
| OperatorMoneyForms.swift:192 | Remaining payment and invoice amounts are checked before saving. Repeat to allocate to another invoice. | explains-interface | remove |
| OperatorMoneyForms.swift:207 | Prepare a question from this saved note. / Use this saved note as the explanation. The missing evidence stays open. | explains-interface | remove |
| OperatorMoneyForms.swift:219 | The original stays unchanged. Linked records are flagged for review. | explains-interface | remove |
| OperatorMoneyForms.swift:253 | Choose a currency and its decimal places. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:256 | Enter the exact amount with a decimal point. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:259 | That amount is outside the supported exact range. | state-message | shorten to "Amount out of range" |
| OperatorMoneyForms.swift:279 | Complete and verify the entity, accounts, work context and intake agreement. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:286 | Choose the original statement and its account. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:294 | Add the basis for this correction. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:298 | Choose the attributable response file. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:303 | This is not a correction v1 return file. | state-message | shorten to "Not a correction file" |
| OperatorMoneyForms.swift:305 | The correction file could not be read. Its original is retained. | state-message | shorten to "File unreadable" |
| OperatorMoneyForms.swift:308 | Enter minutes, or zero for an unknown interval. | state-message | keep: a validation that names the fix |
| OperatorMoneyForms.swift:337 | The note is still saving. Your writing stays here. | state-message | shorten to "Still saving" |
| OperatorMoneyForms.swift:339 | Add an explanation first. | state-message | keep: a validation that names the fix |
| OperatorMoneyReview.swift:62 | No evidence linked yet. | state-message | shorten to "No evidence" |
| OperatorMoneyReview.swift:152 | Interruptions are excluded. An unconfirmed interval remains unknown. | explains-interface | remove |
| OperatorMoneyStore.swift:100 | The saved financial view could not be opened. | state-message | shorten to "Records unreadable" |
| OperatorMoneyStore.swift:115 | Financial preparation is unavailable on this connection. Your organization needs the current Zeo runtime. | storage-or-plumbing | shorten to "Needs runtime update" |
| OperatorMoneyStore.swift:204 | Money needs a connected runtime with financial preparation support. / Saved view · reconnect to change records. | storage-or-plumbing | glyph + hover: `wifi.slash`, hover "Offline · read-only" |
| OperatorMoneyStore.swift:227 | The accountant’s correction refers to an older version. The response is saved for review. | state-message | keep: the operator must act on it |
| OperatorMoneyStore.swift:228 | The response is saved, but its record reference does not match this package. An accountant question remains open. | state-message | keep: the operator must act on it |
| OperatorMoneyStore.swift:242 | This record changed. Refresh it before saving your correction. | state-message | keep: names the fix |
| OperatorMoneyStore.swift:243 | The amounts must match exactly and stay within the available payment or invoice. | state-message | keep: names the fix |
| OperatorMoneyStore.swift:244 | Complete the source coverage and resolve the listed blockers before preparing a package. | state-message | keep: names the fix |
| OperatorMoneyStore.swift:245 | Confirm the statement’s date format, signed amounts, and columns. | state-message | keep: names the fix |
| OperatorMoneyStore.swift:246 | This action is outside the connected account’s verified scope. | state-message | shorten to "Outside your scope" |
| OperatorMoneyStore.swift:247 | Check the required fields and source references. | state-message | keep: names the fix |
| OperatorMoneyStore.swift:248 | The runtime could not confirm this change. Your draft and retry reference are retained. | state-message | shorten to "Change unconfirmed" (the "Retry pending change" button follows) |
| OperatorMoneyStore.swift:271 | Import paused · source retained | state-message | shorten to "Import paused" |
| OperatorMoneyStore.swift:281 | The file could not be imported. Originals must be 32 MB or smaller. | storage-or-plumbing | shorten to "Import failed" (put the size limit on hover) |
| OperatorMoneyStore.swift:319 | This original has not been saved on this Mac. Reconnect to retrieve it. | storage-or-plumbing | glyph + hover: `icloud.slash`, hover "Reconnect to open" |
| OperatorMoneyStore.swift:332 | Exported · handoff and accountant review not yet recorded | state-message | shorten to "Exported" |
| OperatorMoneyStore.swift:333 | The package could not be exported. Its prepared version remains available. | state-message | shorten to "Export failed" |

## Editorial and other

### Capture sheet and Ask Zeo

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorControls.swift:57 | This connection can’t open the original in {project}. | state-message | glyph + hover: `lock`, hover "No access to {project}" |
| OperatorControls.swift:97 | Preparing speech on this Mac… | storage-or-plumbing | shorten to "Preparing speech…" |
| OperatorCapturePublication.swift:74 | This connection cannot file the original in another workspace. | state-message | glyph + hover: `lock`, hover "Cannot file here" |
| OperatorCapturePublication.swift:106 | Saved on this Mac · waiting to share | storage-or-plumbing | glyph + hover: `icloud.and.arrow.up`, hover "Waiting to share" |
| OperatorCapturePublication.swift:130 | A shared capture has the same identifier as local writing. Both originals are preserved. | storage-or-plumbing | glyph + hover: `exclamationmark.triangle`, hover "Identifier clash" |
| OperatorWritingCapture.swift:82 | Your captures could not be opened. Their original files are preserved. | state-message | shorten to "Captures unreadable" |
| OperatorWritingCapture.swift:213 | Captures could not be saved. Sharing will resume after storage is available. | state-message | shorten to "Captures not saved" |
| OperatorWritingCapture.swift:237 | Captures could not be saved. Your writing remains open. Retry after checking storage. | state-message | keep: unsaved writing, and a Retry button follows |
| OperatorWritingCapture.swift:247 | Captures could not be saved. Their prior version is preserved. | state-message | shorten to "Captures not saved" |
| OperatorStore.swift:744 | Here is your week. Appointments, protected time and decision windows stay distinct. | explains-interface | remove |
| OperatorStore.swift:747 | Your meeting source and proposed understanding are here. | explains-interface | remove |
| OperatorStore.swift:750 | Here is the recorded work. A receipt records an effect, not outcome acceptance. | explains-interface | remove |
| OperatorStore.swift:754 | No current work is established by the available records. | state-message | shorten to "No current work" |
| OperatorStore.swift:762 | Opening the recorded work. No action has been authorized. | explains-interface | remove |
| OperatorStore.swift:765 | Ask about this week, meetings, history, or a recorded work title. This command field does not authorize effects. | explains-interface | remove |
| OperatorPromotionRecoveryStatus.swift:9 | Finishing created work… / Creation needs attention | state-message | keep: a half-finished creation must be visible, and the text is already short |

### Alerts over notes and transcripts

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorDocumentExport.swift:181 | Your text remains in Zeo. You can copy it or choose another folder. | explains-interface | remove (the title "This export could not be saved" stays) |
| OperatorRecordingExcerpt.swift:67 | The transcript and your clipboard are unchanged. | explains-interface | remove |
| OperatorRecordingExcerpt.swift:121 | The excerpt is retained. Its exact transcript version must be available with the current connection. | storage-or-plumbing | remove |
| OperatorSourceResolution.swift:139 | Your excerpt is retained. Reconnect to the original workspace or restore the missing file. | state-message | keep: names the fix |
| OperatorRichEditor.swift:544 | Use a web address, email link or Zeo link. | state-message | keep: names the fix |
| OperatorPromotionUndoUI.swift:57 | Reconnect to its workspace, then retry. The saved creation is retained. | state-message | shorten to "Reconnect, then retry" |

### Team and consoles (the Team popover on a runtime project; the console appears only with Settings › Show actor consoles)

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorTeamConfigurationView.swift:25 | No team seats are configured for this project. | state-message | shorten to "No seats" |
| OperatorTeamConfigurationView.swift:57 | A replacement is already recorded with this choice. Retry preparing that successor, then start it separately. | explains-interface | remove |
| OperatorTeamConfigurationView.swift:58 | This actor is retired. Prepare its successor with the selected vendor and model; start it separately. | explains-interface | remove (the status label already shows the state) |
| OperatorTeamConfigurationView.swift:65 | Active actors keep their current vendor and model. Only retired actors can have a replacement prepared here. | explains-interface | remove (disabled pickers, with the reason on hover) |
| OperatorTeamConfigurationView.swift:68 | No approved vendor and model choices are installed on this runtime. | state-message | shorten to "No choices installed" |
| OperatorTeamConfigurationView.swift:71 | Provider sign-in is unverified here. Complete sign-in in the actor’s console before use. | state-message | glyph + hover: `person.badge.key`, hover "Sign-in unverified" |
| OperatorTeamConfigurationView.swift:74 | The runtime could not report actor start status. | state-message | shorten to "Status unavailable" |
| OperatorTeamConfiguration.swift:80 | Connect to this project’s local runtime to configure its team. | state-message | keep: names the fix |
| OperatorTeamConfiguration.swift:81 | The runtime returned an invalid team. Refresh to try again. | state-message | keep: names the fix |
| OperatorTeamConfiguration.swift:82 | The saved team differs from your choices. Refresh to inspect the current configuration. | state-message | keep: names the fix |
| OperatorTeamConfiguration.swift:159 | Team saved. Saving does not start actors. | explains-interface | shorten to "Team saved" |
| OperatorTeamConfiguration.swift:181 | Replacement prepared for {seat}. Preparing does not start the actor. | explains-interface | shorten to "Replacement prepared" |
| OperatorTeamSocketTransport.swift:20 | Team configuration is unavailable. Reconnect to the runtime and refresh. | state-message | keep: names the fix |
| OperatorTeamSocketTransport.swift:21 | The runtime could not complete this team request. Refresh to check its current configuration. | state-message | shorten to "Request failed" |
| OperatorProjectTeam.swift:48 | Actor consoles are reconnecting. | storage-or-plumbing | glyph + hover: `arrow.triangle.2.circlepath`, hover "Reconnecting" |
| OperatorWorkDetails.swift:122 | Choose your local console runtime in Settings. Only explicitly admitted panes will appear. | explains-interface | shorten to "No console runtime" |
| OperatorWorkDetails.swift:131 | Read-only mirror · source pane size preserved · closing this view leaves the actor running | explains-interface | glyph + hover: `eye`, hover "Read-only mirror" |
| OperatorWorkDetails.swift:171 | The selected console is no longer admitted. Choose a current seat. | state-message | shorten to "No longer admitted" |
| OperatorWorkDetails.swift:176 | No admitted consoles match this context. | state-message | shorten to "No consoles" |
| OperatorWorkDetails.swift:177 | Choose an admitted seat. Its label is a configured reference, not proof of authority. | explains-interface | remove |
| OperatorWorkDetails.swift:205 | Display paused. Permission is still checked. | explains-interface | shorten to "Paused" |
| OperatorWorkDetails.swift:206 | Observed {time} · {c} × {r} cells. Scroll to inspect the full source pane. | explains-interface | shorten to "Observed {time}" |
| OperatorConsoleGeometry.swift:81 | Window size owned here · source redrawn at {w} × {h} cells · input remains read-only | storage-or-plumbing | glyph + hover: `arrow.up.left.and.arrow.down.right`, hover "Size owned here · {w} × {h}" |
| OperatorConsoleGeometry.swift:105 | Size ownership released. The actor keeps running. | explains-interface | shorten to "Size released" |
| OperatorConsoleGeometry.swift:106 | Release is not confirmed. Size ownership expires without renewal. | state-message | shorten to "Release unconfirmed" |

### Editorial: newsletter review

This view appears only when `ZEO_OPERATOR_REVIEW_SCENARIO=Newsletter` is set (OperatorShell.swift:296). No Settings path reaches it.

| file:line | on-screen text | kind | proposal |
|---|---|---|---|
| OperatorEditorialReview.swift:75 | Newsroom loopback mock · synthetic data, no Runtime actions / Pinned Newsroom fixtures · no service or provider … | storage-or-plumbing | glyph + hover: `testtube.2`, hover "Mock data" / "Fixtures" |
| OperatorEditorialView.swift:24 | Today placement is illustrative. Runtime work and actions are not connected. | storage-or-plumbing | remove |
| OperatorEditorialView.swift:32 | Saved source view · refreshing a complete snapshot is required. | storage-or-plumbing | glyph + hover: `arrow.clockwise`, hover "Refresh required" |
| OperatorEditorialView.swift:40 | Supplied fixture alternatives, not one execution timeline or a recorded approval. | explains-interface | remove |
| OperatorEditorialView.swift:56 | Rich layout, tables, images and active links are not preserved in delivery. The original rich revision stays … | explains-interface | shorten to "Formatting is dropped" |
| OperatorEditorialView.swift:67 | Removed from the source feed · local edits and immutable history retained | state-message | shorten to "Removed from feed" |
| OperatorEditorialView.swift:69 | V1 editing saves plain text. Rich layout, tables, images and active links are not preserved in delivery. | explains-interface | glyph + hover: `text.alignleft`, hover "Plain text only" |
| OperatorEditorialView.swift:72 | Unsaved changes / Acknowledged mock revision / Pinned fixture revision | state-message | shorten to "Unsaved" (move the mock and fixture variants to Info) |
| OperatorEditorialView.swift:95 | Your editing above is preserved. Compare it with the current revision: | explains-interface | remove |
| OperatorEditorialView.swift:98 | The new base has {n} source references. Keeping your edits retains your subject/body and uses this base's provenance. | explains-interface | move to Info |
| OperatorEditorialView.swift:110 | Preview of pending edits; save before any action. / Content for this revision; no provider draft has been requested. | explains-interface | remove |
| OperatorEditorialView.swift:116 | Provider template styling is not shown. This is not a WYSIWYG or delivered-email preview. | explains-interface | remove |
| OperatorEditorialView.swift:129 | No source evidence references on this revision. | state-message | shorten to "No sources" |
| OperatorEditorialView.swift:145 | Original bytes are preserved. Images, scripts and links are not loaded here. | storage-or-plumbing | remove |
| OperatorEditorialView.swift:157 | Runtime admission is not connected. Saving content is not approval; no provider operation is available here. | storage-or-plumbing | glyph + hover: hover on the disabled "Create provider draft…", "Not connected" |
| OperatorEditorialView.swift:177 | Decision reference synchronized with Newsroom / Decision synchronization pending | storage-or-plumbing | glyph + hover: `checkmark.icloud` / `clock`, hover "Synced" / "Sync pending" |
| OperatorEditorialView.swift:179 | Receipt history has gaps: {ranges} | state-message | keep: a gap in the receipt history must be seen |
| OperatorEditorialView.swift:180 | Awaiting execution receipt | state-message | shorten to "Awaiting receipt" |
| OperatorEditorialView.swift:184 | Verified browser draft link unavailable | state-message | shorten to "No draft link" |
| OperatorEditorialView.swift:187 | Observed content: {digest} / Provider content evidence unavailable | storage-or-plumbing | move to Info |
| OperatorEditorialView.swift:190 | Publication not authorized · delivery not observed | state-message | glyph + hover: `xmark.circle`, hover "Not published · not delivered" |
| OperatorEditorialReview.swift:49 | Loading pinned development fixtures… | storage-or-plumbing | shorten to "Loading…" |
| OperatorEditorialReview.swift:155 | Synthetic mock content loaded. Saving writes to the mock's database; it is not connected acceptance. | storage-or-plumbing | remove |
| OperatorEditorialReview.swift:161 | Fixture editing is saved locally. Use the explicit loopback mock to exercise durable revision writes. | storage-or-plumbing | remove |
| OperatorEditorialReview.swift:165 | Development content unavailable: {error}. No live or fixture fallback was substituted. | state-message | shorten to "Content unavailable" |
| OperatorEditorialReview.swift:199 | Unsaved edits · no approval or provider request. | state-message | shorten to "Unsaved edits" |
| OperatorEditorialReview.swift:206 | Local recovery storage failed. Keep this review open and repair storage before saving. | state-message | keep: edits are at risk |
| OperatorEditorialReview.swift:208 | Editing is unavailable while a consequential request is unresolved. | state-message | shorten to "Request unresolved" |
| OperatorEditorialReview.swift:213 | Local editing could not be saved to recovery storage. | storage-or-plumbing | shorten to "Not saved" |
| OperatorEditorialReview.swift:220 | Confirm saving as plain text; original rich formatting will not be used in delivery. | explains-interface | remove (the dialog asks the question) |
| OperatorEditorialReview.swift:226 | Use a subject of 1–500 characters and body of 1–100,000 characters before saving. | state-message | keep: a validation that names the fix |
| OperatorEditorialReview.swift:245 | Newsroom mock acknowledged immutable revision {id}. This is not approval. | storage-or-plumbing | shorten to "Revision saved" |
| OperatorEditorialReview.swift:255 | Newer revision found. Your editing is preserved; compare before saving against the new base. | state-message | shorten to "Newer revision found" |
| OperatorEditorialReview.swift:256 | Revision conflict; current content could not be retrieved. Your edits and save request are retained. | state-message | shorten to "Revision conflict" |
| OperatorEditorialReview.swift:263 | Newsroom rejected this save without creating a revision. Correct the content and save again; your editing is preserved. | state-message | shorten to "Save rejected" |
| OperatorEditorialReview.swift:264 | Rejected save could not be cleared from recovery storage; repair local storage before retrying. | state-message | keep: storage must be repaired before retrying |
| OperatorEditorialReview.swift:266 | Save acknowledgement is unresolved. Check the same saved request; your edits remain local. {error} | state-message | shorten to "Save unconfirmed" |
| OperatorEditorialReview.swift:278 | Ready to save your text against the newer base and its source references. Review Sources before saving. / Using … | explains-interface | remove |
| OperatorEditorialReview.swift:279 | Conflict recovery could not be preserved locally. | state-message | shorten to "Recovery not saved" |
| OperatorEditorialReview.swift:288 | This item was removed from the source feed. Local edits and historical revisions remain available. / Source feed … | storage-or-plumbing | remove (the label at OperatorEditorialView.swift:67 covers removal) |
| OperatorEditorialReview.swift:289 | Refresh failed; cache and pending edits retained. {error} | state-message | shorten to "Refresh failed" |
| OperatorEditorialReview.swift:353 | Opened the immutable snapshot revision. Refresh to inspect a newer head. | explains-interface | remove |
| OperatorEditorialReview.swift:354 | Could not open this newsletter revision. {error} | state-message | shorten to "Could not open" |
| OperatorEditorialReview.swift:386 | Historical revision unavailable: {error} | state-message | shorten to "Revision unavailable" |
| OperatorEditorialReview.swift:391 | This is a fixture evidence reference. Scoped evidence retrieval requires the loopback mock or later enrollment. | storage-or-plumbing | remove |
| OperatorEditorialReview.swift:399 | Evidence is unavailable in this scope. {error} | state-message | shorten to "Evidence unavailable" |
| OperatorEditorialNewsroom.swift:222 | This proposal changed while you were editing. Your edits remain local. Reload the current revision and compare … | state-message | shorten to "Proposal changed" |
| OperatorEditorialNewsroom.swift:223 | Newsroom refused the request (HTTP {status}). Your local edits are retained. | state-message | shorten to "Request refused" |
| OperatorEditorialNewsroom.swift:224 | Newsroom returned an oversized response. Your local edits are retained. | storage-or-plumbing | shorten to "Response too large" |
| OperatorEditorialNewsroom.swift:225 | Newsroom history has advanced beyond this cursor. Reload a snapshot; local edits are retained. | storage-or-plumbing | shorten to "Reload needed" |
| OperatorEditorialNewsroom.swift:226 | The Newsroom response or connection could not be verified. Your local edits are retained. | state-message | shorten to "Unverified response" |

## Found in passing (not rows)

- **Views not mounted on main.** `OperatorWaitingBand` (OperatorRecords.swift:237; the prose at lines 247 to 264, such as "Rulings, blocked seats and threads appear here once the runtime serves them."), `OperatorHistory` (OperatorWorkViews.swift:393) and `OperatorCalendar` (OperatorCalendar.swift:66) are never instantiated. OperatorShell.swift:240 notes that Today no longer repeats the waiting band. Their prose never reaches the screen. They are candidates for deletion, not rewording.
- **Prose outside app/Operator.** Settings › On this Mac and the downloads sheet render `LocalCapability.title` and `.detail` (OperatorControls.swift:175-176, OperatorLocalCapabilities.swift:27-28). Those strings live in `app/ZEOPlayground/LocalComponents.swift`. Meeting capture statuses, warnings and permission reasons (`capture.processingMessage`, `.warning`, `.callAudioRecovery`, `.failed(reason)` and `.denied(reason)`) come from the capture module. Both need the same pass.
- **Rule 3, a document is not a field.** Notes are drawn with the editable hairline, as `.operatorEditable(focused: false)` at OperatorRichEditor.swift:64, whose comment reads "Notes … look like an input". The Threads composer (OperatorThreads.swift:203) and the Markdown Source editor (OperatorRichEditor.swift:673) use the same hairline.
- **Rule 2, one prominent control.** A saved meeting shows four peer buttons: "Correct transcript…", "Create notes", "Prepare work…" (prominent) and "Show in Finder" (OperatorMeetingCapture.swift:187-198). On the decision page, each candidate carries a bordered "Confirm this understanding" (OperatorWorkViews.swift:195) under the prominent "Submit for review".
- **Record references** exist only in the two Info rows listed (OperatorRecords.swift:78 and OperatorThreads.swift:67). Every other `r10 §…` or `SOW-16 §…` is in a code comment, for example OperatorControls.swift:195, and never reaches the screen.

## Top 10 removals by visibility

1. **Stand-in footers on the Cockpit, Project, Records and Threads pages** (OperatorCockpit.swift:93 and :297, OperatorRecords.swift:34, OperatorThreads.swift:34). Replace all four with one title-bar glyph (`clock.arrow.circlepath`, hover "Snapshot · taken {time}").
2. **Intake footer and send notice** (OperatorCockpit.swift:384 and :400). The Outbox row's "Not delivered" already carries the state.
3. **Intake placeholder** "Paste the Claude app's output, an email or feedback. It is kept exactly as pasted." (OperatorCockpit.swift:339). Shorten to "Paste".
4. **The notes placeholder on every to-do card** "Add notes, links or files…" (OperatorRichEditor.swift:88), and the "Saved on this Mac · …" save-state captions (OperatorWritingSync.swift:68/121/180, OperatorDocumentStore.swift:138/341). Show silence when saved and a glyph otherwise.
5. **Sidebar footer word** "Connected / Offline / Example" (OperatorShell.swift:399). Keep the dot and put the word on hover.
6. **Today caption** "Connect your runtime to see the work prepared for you." and "Saved view · reconnecting to verify what changed." (OperatorStore.swift:21 and :88). The sidebar dot or a reconnect glyph says it.
7. **Project page runtime sentences** "Seats come from the runtime, which doesn't serve them yet." (OperatorCockpit.swift:253), the GitHub read-identity sentence (OperatorWorkStore.swift:82) and "No open work. Finished streams are under Show all." (OperatorCockpit.swift:259).
8. **Meeting page storage talk:** "on this Mac" on every meeting row (OperatorWorkViews.swift:328), "Recording on this Mac" in the recording bar (OperatorMeetingCapture.swift:95), the setup card's two paragraphs (OperatorWorkViews.swift:283 and :285), and the composer's "Send this transcript… Nothing is sent until you choose Send." (OperatorWorkViews.swift:376).
9. **Cockpit empty-state and group sentences** "The Cockpit fills as the runtime serves…" / "No failing checks, reviews, blocked seats or decisions." (OperatorCockpit.swift:78 and :79) and "No changes in the last 14 days" (:132).
10. **The seat picker's caption** "Seats come from the runtime" under every Intake and Send sheet (OperatorCockpit.swift:702), together with the Send sheet's "Not delivered — the runtime isn't serving intake yet…" (OperatorCockpit.swift:584). Runners-up: the Records and Threads empty-detail instructions ("Use ↑ and ↓ in the list…", "Drag threads to reorder them."; OperatorRecords.swift:159, OperatorThreads.swift:135) and the Threads composer caption "Markdown · stays on this Mac until the runtime serves messaging" (OperatorThreads.swift:205).
