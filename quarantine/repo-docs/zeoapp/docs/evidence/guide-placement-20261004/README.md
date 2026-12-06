# Separate the walkthrough from meeting controls

Rod reported that “Select the words you want to act on” looked like permanent UI and sat awkwardly at the bottom of the meeting. The temporary guide now sits immediately above the notes editor, with an explicit **Interactive guide** header, progress, lightbulb and a subtle bordered tint. It remains an interactive walkthrough of the real app.

| View | App chrome and functions | Temporary teaching |
|---|---|---|
| Before: selected notes | Notes header, Ask project, Requests and authored notes. | A plain instruction row and Skip at the bottom looked like ordinary controls. |
| Selection step | The same notes editor remains editable; Ask requires a real selection. | The labelled guide sits next to the editor. It explains dragging across words. Select first paragraph is an optional real selection action; Skip dismisses the guide. |
| Words selected | Ask project is enabled, with its existing restrained outline. | The next instruction points to Ask project above; selection advances progress from the real editor, without a Next-button simulation. |
| Guide dismissed | Notes, Ask project and Requests continue to work. | No walkthrough panel or reserved footer remains after completion. |

The composer and request-detail functions are unchanged. The parent guide remains invisible, disabled and absent from accessibility while their popover/sheet is open, so only one teaching surface is exposed. No notes, requests, delivery semantics or shared preferences were reset by this change.

Code: [meeting notes and scoped guide](../../../app/Operator/OperatorMeetingNotes.swift), [guide progress](../../../app/Operator/OperatorMeetingGuide.swift), [actual Ask and saved drafts](../../../app/Operator/OperatorAsk.swift).

The images are unedited ZeoCapture window-server images of our own synthetic fixture, not private operator writing. Before and after selected-note images use the same logical state; the extra selection and dismissed images show how the temporary guide differs from the app. Local-title demonstration in any retained full-flow receipt was prepared with workspace.update and does not prove an Edit-menu click.

Validation receipts will identify the tested product commit, native result and separate capture harness. Full hover/key/faithful screen qualification, connected acceptance and Rod’s guided/unaided comfort verdict remain separate.


## Initial candidate: layout is not accepted

Native checks and the permanent hosted journey passed on aa10af9. The separate capture harness passed 12:06:02–12:06:22Z and produced the actual images below. Visual inspection found a remaining defect: while the guide is visible, the meeting content moves far down the window and leaves a large blank area above it. The guide-dismissed state returns to the expected top position. These are diagnostic images of the first candidate, not a claim of visual acceptance. The layout is being corrected before the change is called ready.

The old and new selected-note frames show the same logical state; the additional unselected and dismissed frames show the guide's lifecycle. Date, generated fixture identities and local request counts can differ between runs. The large whitespace is visible in the new images, not cropped away.

**Before: selected notes, ordinary footer instruction**

![Before selected notes](before-meeting-selected.png)

**First candidate: choose words — labelled guide, incorrect page position**

![First candidate selection](00-guide-selection.png)

**First candidate: words selected — next real action, incorrect page position**

![First candidate selected](01-meeting.png)

**First candidate: guide dismissed — ordinary meeting controls remain**

![Guide dismissed](05-guide-dismissed.png)

Other captured states: [native project menu](02-open-project-selector.png), [composer](03-composer.png), [request detail](04-request-detail.png). Their product behavior is unchanged; the temporary harness demonstrates the local title state through workspace.update, not a menu-edit interaction.
