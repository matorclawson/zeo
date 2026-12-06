# Meeting guide and request flow

Rod found that the selection instruction blended into ordinary UI and sat awkwardly below his writing. The elders then recommended a bounded visual pass: keep the improved picker and flat detail, fix the guide layout, compact the notes controls, distinguish Practice saving, and tighten the detail hierarchy.

These are unchanged window-server PNGs from product source **51bba6e51809fa1048a7a122c4fd09f361e809da**, captured on ENG-UK-0006 as zeobuild, **13:16:51–13:17:10Z on October 4**. The six-view journey passed with active/key owned synthetic windows. It exercised native keyboard/mouse project choice, actual composer draft/save, exactly one matching retained request/to-do, rendered Back, restored focus/selection, and guide completion. The local-title example uses `workspace.update`, not an Edit-menu click. Messaging is Practice: no live Architect, and the request is never sent.

The guide and ordinary page use the same **1000 × 772-point viewport** and **2000 × 1648-pixel capture**. The short guided document measures395.5points; dismissed348.5points. Both start at scroll origin0. The heading remains near the top. The earlier guide candidate’s large blank area was rejected despite interaction passes; its [original images](../guide-placement-20261004/README.md) remain unchanged.

The Transcript inspector had wrapped the scrolling document and distorted its preferred height. `OperatorSavedMeeting` now hosts that inspector on its bounded ScrollView. Embedded recording views retain their existing content. Capture/setup notices and imported-meeting messages remain above/below the saved meeting. The native editor’s caret/scroll behaviour is unchanged; an isolated diagnostic ruled it out.

This gallery records actual visual/interaction evidence, not full hover qualification, connected acceptance or Rod’s guided/unaided usability verdict. The final native gate and expanded permanent hosted regression are recorded separately in PR49.

## Before: selected words and footer teaching

![Before](before-meeting-selected.png)

The earlier page had a separate Notes/Ask row, summary/Requests row, writing-actions row, then the writing and plain footer instruction. Rod’s criticism concerns that teaching cue’s identity and position. This baseline is a different historical source; its same logical first-paragraph selection supports the comparison, not an exact timestamp/window-state equality claim.

## Guide: select a passage

![Select a passage](00-guide-selection.png)

Permanent chrome is the sidebar, toolbar, All meetings navigation, meeting title/date and Transcript/meeting menu. The compact Notes row contains dictation, a secondary Notes actions menu, save status, summary, request access when present, and Ask project. Files/copy/export are grouped under Notes actions; summary no longer occupies a separate band. Those existing actions retain their implementations; this capture does not claim fresh exercise of microphone, file attachment or summary generation.

The tinted **Guide · 2 of 5** row is temporary teaching. “Select a passage in your notes” describes a real selection. Select first paragraph remains a secondary shortcut that selects actual editor text. Skip stops teaching. Ask is disabled until words are selected. The instruction’s concise label and separate surface distinguish it from permanent controls.

## Guide: selected passage and next action

![Selected passage](01-meeting.png)

The actual first paragraph is selected. Ask project is enabled; the guide says “Choose Ask project to give an instruction.” It observes the editor’s selection. It does not manufacture a request or substitute a Next slide for work.

## Native destination menu

![Project menu](02-open-project-selector.png)

The menu is the actual NSPopUpButton tracking window over our owned composer. The journey chooses profrod-site by keyboard, then zeoapp by mouse; both preserve the instruction and saved draft. These synthetic local destinations are selectable in Practice. Their names do not establish a connection to an Architect.

## Practice composer

![Composer](03-composer.png)

Project selection, the retained quotation, instruction field and primary save action are functional. Practice says “Stays on this Mac. Never sent” and the button says **Save practice request**. Real offline requests retain their existing queue-policy wording. “What should this project do?” now sits directly above the field it asks the operator to fill. The parent teaching row remains invisible/disabled/hidden from accessibility while this composer teaches the instruction step.

## Request detail

![Request detail](04-request-detail.png)

The flat sheet is an inspection surface. The local to-do title is shown above grouped project/delivery status, followed by **Original instruction** and the source quotation. Renaming the local to-do does not alter that instruction. Personal notes and Task details remain collapsed. List membership lives under Task details and is labelled “List: …”; it no longer floats without context. The sheet measures its content within320–600points and scrolls longer content.

Back returns to the meeting and restores the selected passage and focus. The small return hint is guide-only. The menu retains title editing and local completion/duplication. The screenshot includes the sheet’s owned window-server composition; no crop or bitmap editing conceals its surroundings. The diagnostic cached bitmap used to locate Back is separate and is not published as a faithful screenshot.

## Guide completed: ordinary notes

![Ordinary notes](05-guide-dismissed.png)

Teaching has disappeared. The compact notes toolbar and document remain, with the retained Practice request’s native margin mark. The heading stays in the same position. The real saved request/to-do remains accessible from Requests; this is not a completion claim for the requested project work.

## Source responsibilities

- [OperatorMeetingNotes](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorMeetingNotes.swift): meeting actions, contextual guide, selection, request opening and return.
- [OperatorRichEditor](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorRichEditor.swift): one notes toolbar, grouped secondary actions, real document and retained request marks.
- [OperatorMeetingCapture](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorMeetingCapture.swift) and [OperatorWorkViews](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorWorkViews.swift): viewport/Transcript hosting, saved meeting, library and capture/message preservation.
- [OperatorAsk](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorAsk.swift) and [OperatorConnectionStatus](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorConnectionStatus.swift): native destination control, instruction/save and Practice/online/offline wording.
- [OperatorRequestDetail](https://github.com/rodriveracom/zeoapp/blob/51bba6e51809fa1048a7a122c4fd09f361e809da/app/Operator/OperatorRequestDetail.swift): original request evidence, local task fields, measured sheet and Back.

[PNG hashes](SHA256SUMS) bind the published images. All are synthetic fixtures. Rod’s private practice app/root remains untouched and is not the fixture photographed here.
