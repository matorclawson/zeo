# Meeting notes → project request → to-do: council visual review

Rod reports that `profrod-site` and `zeoapp` are greyed out in the project picker and that the task view, especially “This is your to-do”, feels out of place. **Operator usability is not accepted.** This packet shows the implemented flow, identifies what the controls do, and asks the council for concrete improvements. These are unmodified screenshots of native windows with synthetic writing, not proposed designs or screenshots of Rod's notes.

## Source, execution and evidence limits

Product source is [merged main `5c76478bf629a7ab2c27b7f3d466921060216400`](https://github.com/rodriveracom/zeoapp/tree/5c76478bf629a7ab2c27b7f3d466921060216400). Its `app/Operator` product files are unchanged from frozen `1b8eff79648c6f2f5e2cbe26c416e79efb3f3c91`; PR44 changes the hosted test, Makefile and capture script. PR43 and PR44 were merged by Rod. The full **window-free** native gate passed on PR44 head `e36c8530e24cace6e87eb32913ee14b1ca7a5822`, ENG-UK-0006 / nonadmin `zeobuild`, Xcode27.1(27A9269), SDK27.0, 01:03:05Z–01:12:00Z, 535s, exit0. Window portions were compiled but skipped. Native log SHA256: `7b56836714cf1290af0f89dbdc87e359108b7e12163a40c9861d00423c4be72e`.

The seven flow frames were captured on the same authorized host/account, finishing 2026-10-04T01:23:49Z, using the unchanged product source and an isolated full-shell hosted harness. Its [source](OperatorMeetingFlowCapture-20261004.swift), [compile recipe](zeoapp-compile-meeting-flow-capture-20261004.sh), [log](meeting-flow-capture-20261004.log), [result](meeting-flow-capture-20261004.result) and file hashes accompany the images. The existing ZeoCapture helper captures only identified windows owned by this synthetic process. No human notes, enrollment data, credentials, signing keys or provisioning files are included. The separate open human practice app and its writing/outbox are retained on the host.

The journey performs the actual composer save, opens the matching to-do, clicks the rendered **Back to notes** control through the app event queue, and asserts sheet dismissal, guide completion, restored editor focus/selection, one durable request/to-do and stable request markers. The project change in frame03 is a direct menu action, **not a mouse-selection test**. Frame04 intentionally captures the inactive parent of an open modal; it is not a key-window qualification. Frame07 dismisses the guide on the same passage; it is **not** a different-passage unaided operator assessment.

Popover captures02/03 include their parent and transparent canvas as returned by the capture helper; their framing is less useful than the full main-window and sheet captures. No cropping, compositing, recolouring or generated replacement has been applied. This visual review does not replace the six populated hover/key/faithful screen checks. The prior preflight remains INCOMPLETE: six not-key, two no-hover, zero unfaithful, pointer untrusted. A merge or these images does not establish release GUI or connected acceptance.

## Shared application chrome

Chrome means the persistent application frame around the current work: window controls, toolbar, sidebar, navigation and status. It contains real functions, not decorative mock controls. [OperatorShell.swift:219](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorShell.swift#L219) defines Record, Capture and the Help menu that restarts this guide; the system split view supplies the sidebar toggle. [The sidebar at line410](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorShell.swift#L410) groups Capture, Planning, Running and Done. Their rows navigate; the project health dots describe CI/review evidence, **not whether an Architect is online**. In these images the manifest/health content is synthetic.

The compact **Offline** menu at the lower left comes from [OperatorShell.swift:472](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorShell.swift#L472) and [OperatorConnectionStatus.swift](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorConnectionStatus.swift). Ordinary mode offers Work offline, Go online and connection settings; practice suppresses network-changing actions. Online requires a connection and Architect route through ZEO-RT, not just project presence. These screenshots are **Practice: no Architect connection, never sent**. The prototype sidebar label remains Offline, while the composer and request badge give the stronger practice explanation. That distinction needs to be readable without inference.

## 01 · Select words in saved meeting notes

![Selected meeting notes and guide](01-selected-notes.png)

**Purpose:** keep writing in its meeting context and choose the exact words to delegate. **Chrome:** the shared application frame, Meetings heading, All meetings navigation, Record/Add and Transcript actions. **Functional content:** the editable, checkpointed notes document; its selected first sentence; writing tools and saved status; Prepare summary; and the enabled Ask project button. [OperatorMeetingNotes.swift:45](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorMeetingNotes.swift#L45) disables Ask without a nonempty selection. Summary controls appear when a final transcript segment exists.

**Onboarding:** the bottom guide is a real state-driven action card, not a slideshow. At step2 its Ask project action opens the same composer as the notes button. The accent outline highlights the editor without intercepting clicks. [OperatorMeetingGuideView.swift:13](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorMeetingGuideView.swift#L13) fixes the card at144pt to keep the viewport stable. **Design problem:** the large footer and duplicated Ask controls compete with the document; smaller guidance must still retain selection and reading position.

## 02 · Write the instruction and choose its project

![Native project-request composer](02-ask-composer.png)

**Purpose:** pair an instruction with the selected passage and a named destination before keeping the request. **Chrome:** the translucent native popover and meeting still visible behind it. **Functional content:** selected-passage quote, editable instruction, project dropdown, Save offline action, contextual practice/delivery explanation. [OperatorAsk.swift:162](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorAsk.swift#L162) builds a400pt vertical native stack, a13pt quote,14pt instruction field growing from one to five lines, and12pt project control. Longer quotes can be expanded. Blank instructions disable the save action; ⌘Return uses the same action.

**Onboarding:** an extra instruction line inside the popover repeats the bottom step3 guide, followed by a second delivery explanation. [refreshDelivery at line244](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorAsk.swift#L244) chooses Send versus Save offline from the actual selected-project route. In practice it explicitly says never sent to an Architect. **Design problem:** the project picker is tiny relative to its importance, and instruction, guide and delivery promises form three separate teaching surfaces.

## 03 · Project change: unresolved control evidence

![Composer after invoking another project item](03-project-changed.png)

**Purpose:** allow another named project to receive the same instruction/passage. The functional controls are those in frame02. The capture harness invokes the `profrod-site` menu action; the later kept request/to-do names `profrod-site`. **The visible token still reads `ducktyper` in this frame.** Do not use this image to claim that the picker visibly confirms a changed destination or that real pointer selection works. This discrepancy is part of the investigation, alongside Rod's greyed-out choices.

[OperatorShell.swift:658](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorShell.swift#L658) obtains names from `work.projects`, not live Architect presence. [OperatorAsk.swift:228](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorAsk.swift#L228) rebuilds the dropdown, assigning each item the `choose` target/action. [choose at line270](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorAsk.swift#L270) changes the project, refreshes the composer and saves the draft. There is no explicit availability rule disabling these project items. Absence of an Architect connection should affect delivery wording/queuing, not silently make an otherwise valid local destination unselectable.

Rod's report is recorded as an unresolved defect. Standalone native component probes showed the items enabled and selected another project through menu keyboard events. A later SwiftUI-scene probe captured grey choices (frame09), demonstrating why the standalone component result cannot qualify the hosted app. No product fix or unavailable-project explanation is claimed from those probes.

## 04 · Meeting context behind the opened to-do

![Inactive meeting parent while its task sheet is open](04-request-kept.png)

**Purpose:** preserve the original meeting while displaying the request's matching to-do. **Chrome:** the same meeting navigation, now dimmed because its modal child is open. **Functional content:** original selected passage, request-status annotation and Sent to-dos menu. [OperatorMeetingNotes.swift:61](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorMeetingNotes.swift#L61) opens the task matching its request ID. [OperatorAsking.swift:11](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorAsking.swift#L11) keeps the request durably before creating its task; title is the instruction's first line, body contains the quote and project/meeting provenance.

The filename is historical: this capture was taken **after** the guide opened the sheet, already at step5. It does not show the intermediate step4 Open to-do action. Parent `key=false` is recorded explicitly. **Design problem:** the parent guide remains visible while a second teaching banner occupies the modal, creating redundant guidance and visual layering.

## 05 · The task sheet Rod called out

![Task sheet with repeated onboarding and expanded task editor](05-todo-sheet.png)

**Purpose:** inspect and edit the to-do associated with the kept request, then return to exactly the selected notes. **Chrome:** native modal surface, dimmed meeting behind it, Back to notes at top left. **Onboarding:** the pale “This is your to-do…” banner appears only during the guide's returning step for this exact request. It is teaching copy, not task content, delivery status or a product heading. [OperatorMeetingNotes.swift:101](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorMeetingNotes.swift#L101) fixes the sheet at640×520pt with24pt padding and wraps a reused task row in a scroll view.

**Functional task controls:** the checkbox completes/reopens the local task; the editable title contains the operator instruction; the rich body preserves the selected words and source provenance; writing/recording/attachment/share tools belong to that editor; Tags, When, deadline flag, move-to-list and repeat menus update task organization. They are implemented by [OperatorTaskRow at line399](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorWorkspaceViews.swift#L399) and [its editor at line477](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorWorkspaceViews.swift#L477), rather than a dedicated meeting-request detail view. The task's paper card, padding and metadata controls were designed for an expanded list row and are nested here inside another large surface.

The paperplane and **Practice · Kept On This Mac** badge come from [OperatorSentBadge at line618](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorCockpit.swift#L618). They reflect the matched outbox request's durable local-only state. A paperplane does not establish delivery or a live recipient. The body names `profrod-site` from the synthetic meeting, confirming the kept request's destination; the spelling underline is ordinary native text checking.

**Design problem:** outer modal, guide banner, inner task card, inset rich editor and bottom guide all establish competing boundaries. The destination is buried in an editable body sentence while the top badge dominates the row. Generic scheduling controls compete with the immediate “inspect request → return” task. The large blank lower area and active title caret weaken the sense of a coherent detail screen. This is a concrete failure of visual hierarchy, despite functioning persistence/navigation in the hosted test.

## 06 · Return to notes without losing the passage

![Back in original notes with guide complete](06-back-to-notes.png)

**Purpose:** continue writing where the request began. **Chrome:** shared meeting frame. **Functional content:** sheet dismissed; original selected sentence and focus restored; request marker, practice state and Sent to-dos remain. The bottom card confirms completion and offers Finish. [OperatorMeetingNotes.swift:156](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorMeetingNotes.swift#L156) captures reading position before opening and restores it in `returnToNotes`; guide completion requires the editor to regain focus. The log asserts these conditions after the actual Back click.

**Design problem:** the144pt footer still consumes space after completion. Completion guidance should make the next independent attempt obvious without concealing status or moving the reading position unexpectedly. This automated success does not override Rod's difficulty using the workflow.

## 07 · Guide dismissed: ordinary working view

![Notes with the guide dismissed](07-guide-dismissed.png)

**Purpose:** ordinary continued writing, with replay available through Help. **Chrome:** shared frame, no teaching footer. **Functional content:** the selected passage, persisted request marker/status, Sent to-dos and ordinary Ask project action remain. `guide.finish()` hides the guide; it does not send again, delete the request or remove the task. [OperatorMeetingGuideView.swift:65](https://github.com/rodriveracom/zeoapp/blob/5c76478bf629a7ab2c27b7f3d466921060216400/app/Operator/OperatorMeetingGuideView.swift#L65) supplies the Finish action; Help restarts it.

This image retains the same selected passage. **A different passage, chosen by Rod without coaching, is still unaccepted.** The captured ordinary view helps assess whether Ask and Sent to-dos remain discoverable after the teaching surface disappears.

## 08 · Appendix: expanded native picker component

![Standalone native picker menu](08-native-picker-component.png)

This is an actual210×116px native menu capture from a **standalone AppKit component**, not the greyed-out menu Rod saw and not an entire hosted app. Its entries were enabled; queued Down/Return events selected `profrod-site`. The accompanying component logs preserve that result. It cannot prove the full app is correct.

## 09 · Appendix: picker under a SwiftUI app lifecycle

![Grey project choices in an isolated SwiftUI scene](09-swiftui-picker-scene.png)

This native window capture shows the same `OperatorAsk` component under a SwiftUI `App` lifecycle, with synthetic practice state. The alternate choices appear grey, consistent with Rod's report. Before menu tracking, the diagnostic logged all items enabled with explicit `OperatorAsk` targets and `choose:` actions. The probe captured the menu but did not complete selection; its owned30second timeout ended with exit3. Two earlier startup attempts hung before usable evidence and only those owned synthetic processes were terminated; the human app remained open. This is **visual reproduction, not a passing selection or product-fix test**. Automatic menu validation during tracking is the current hypothesis; a comparison with automatic enabling disabled belongs to a bounded diagnostic, followed by an actual hosted fix/regression if confirmed. [Source](project-picker-scene-20261004.swift), [log](project-picker-scene-20261004.log), [result](project-picker-scene-20261004.result).

## Advice requested from the council

1. Recommend a concrete task-detail hierarchy for frame05: instruction/title, selected quote, destination, delivery state and Back. Which generic editing/scheduling actions should remain visible, and which belong behind a disclosure? Preserve real editability and task identity.
2. Recommend one interactive teaching surface per step. Should the returning hint attach to Back rather than a full-width banner, and should the parent footer disappear or quiet down while its sheet is open? Preserve selection/scroll restoration and skip/replay without accidental send.
3. Define project-picker behavior explicitly: valid local destinations remain selectable in Offline/practice; truly invalid/unavailable destinations need a visible reason, and a picker with no alternative should not advertise a choice. Specify a clear selected-project label and how to distinguish destination availability from an Architect route. Rod's reported greying and the frame03 label discrepancy require actual full-app reproduction and a focused fix, not assumed service absence.
4. Identify the first two layout/copy changes that best bring this flow into the app's established native visual language. Please refer to frame numbers and the linked implementation, rather than suggesting a wholesale redesign detached from the functions.

Acceptance after a change remains separate: exact-source native evidence; actual hosted project selection/save/matching to-do/Back; unchanged-artifact screen qualification as applicable; then Rod's guided and different-passage unaided comfort assessment. No agent merge, production signing, deployment, account migration or live Runtime admission is requested by this packet.
