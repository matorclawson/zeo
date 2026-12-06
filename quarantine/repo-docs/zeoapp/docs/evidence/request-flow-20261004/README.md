# Meeting request flow

Four actual window captures of product `53b79a3`, now merged through PR47. Synthetic meeting; practice messaging stays on this Mac. ENG-UK-0006, zeobuild, 2026-10-04 03:52:11–03:52:30 UTC. Existing ZeoCapture captured only this application's windows. Images are unchanged; the menu and composer use the full parent-window composition so the controls remain readable.

## Meeting page

![Meeting notes with a selected passage](01-meeting.png)

**Chrome:** the sidebar and toolbar frame navigation; the compact meeting title/date and All meetings link establish place. Transcript and the secondary menu remain beside the title.

**Function:** Notes is editable authored writing. Its native blue selection identifies what Ask project will use. Prepare summary derives a reviewable summary; microphone, attachment and sharing controls belong to the document. Saved reports the writing checkpoint, not Architect delivery. One guide cue sits below the notes; Skip guide removes it. The restrained Ask outline highlights the existing action. Sidebar project dots show fixture project health, not a live connection; Practice is the connection/delivery context.

Code: [meeting layout](../../../app/Operator/OperatorMeetingCapture.swift), [notes and contextual guide](../../../app/Operator/OperatorMeetingNotes.swift), [document editor](../../../app/Operator/OperatorRichEditor.swift).

## Open project selector

![Native project menu with profrod-site selected](02-open-project-selector.png)

**Chrome:** a normal native pop-up menu anchored to the labelled Project field.

**Function:** ducktyper, profrod-site and zeoapp are valid local destinations. Keyboard selected profrod-site, shown by its checkmark; the next mouse selection chose zeoapp. Local selection remains available in practice/offline mode. Missing Architect connectivity changes delivery, not the ability to keep a request for a valid project. One destination would be a plain name, without a dropdown.

Code: [OperatorAsk's native picker and chooseProject](../../../app/Operator/OperatorAsk.swift).

## Composer

![Composer showing zeoapp and the preserved instruction](03-composer.png)

**Chrome:** the popover remains beside the passage; the parent guide cue is hidden while it is open. The Project label makes destination explicit.

**Function:** the excerpt supplies context; the text field is the instruction. The visible zeoapp value, saved draft and resulting request agree. Save offline keeps the request locally; Practice explains that it is never sent to an Architect. The short teaching prompt belongs to guided use.

Code: [composer](../../../app/Operator/OperatorAsk.swift), [shell's selection-to-request wiring](../../../app/Operator/OperatorShell.swift), [request retention](../../../app/Operator/OperatorAsking.swift).

## Request detail

![Flat request detail after a local title change](04-request-detail.png)

**Chrome:** Back to notes and the secondary actions menu; a short Back hint appears only during the guided journey. The sheet has one reading hierarchy, without the previous teaching banner or nested task card.

**Function:** Blink timing follow-up is the local editable title. Project: zeoapp and Practice · Never sent describe the recorded request. Source and the subtle quotation rule identify the selected evidence. Recorded instruction remains visible after the title changes. Personal notes and Task details disclose local editing/planning tools; completion is local, not delivery. Back dismissed this sheet and restored the selected notes and editor focus.

The title change was prepared through `workspace.update` to show this state; this capture does **not** prove the Edit-title menu interaction. The immutable recorded instruction was read back unchanged.

Code: [dedicated request detail](../../../app/Operator/OperatorRequestDetail.swift), [Back and reading-position restoration](../../../app/Operator/OperatorMeetingNotes.swift), [immutable request evidence](../../../app/Operator/OperatorMessaging.swift).

## Interaction and assessment

The original compiled53b test failed its draft assertion; that failure remains in `original-test.*`. It hashed 34-byte plain selected text, although the real composer stores its 35-byte Markdown representation, including a paragraph newline. The separately identified capture harness read the actual Ask object's persisted draft: project, instruction and Markdown passage all matched. Actual Save kept one matching request/to-do; actual rendered Back restored focus/selection and completed the guide. `interaction.result` is exit0 for this **temporary capture harness**, not a rewritten original test result or full GUI gate.

Rod's identified53b native app trial is open in a separate practice fixture. Guided then different-passage unaided assessment is pending. Full hover/key/faithful screenshot qualification and connected acceptance remain separate. The earlier v2 diagnostic failed its plain-vs-Markdown comparison and is preserved on AIPEMedia1; these four images are v3.

`capture-binary-source.sha256`, the source/compile/run recipe and the log identify the harness. The compiled binary stays in the recovery artifacts on AIPEMedia1. `SHA256SUMS` covers this published evidence.
