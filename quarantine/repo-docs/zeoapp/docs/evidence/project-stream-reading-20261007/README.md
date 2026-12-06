# Actual project and stream reading captures

These images were captured on ENG-UK-0006 as `zeobuild` on 7 October 2026, with Rod confirming attendance and foreground availability. The separately identified capture runner uses the unchanged UI/model sources at `c5f3f994f189b658dc6e597c3e1d2a1d0c6ed614`. The original trial and capture bundles, all capture inputs and the 25,061 screened source files were checked against their preserved hashes before opening a window. This is a dated, read-only source copy, without a live Architect connection. No private assessment writing is included.

The actual owned window was active and keyed; the capture found visible Contributions and Newest first controls. That establishes faithful capture, not pointer delivery, smoothness, human acceptance or release qualification. The images have not been redesigned or composited.

![Actual reader at 1380 by 850 points](real768-wide.png)

The far-left navigation and top window controls come from `OperatorShell.swift`: app chrome, destination navigation and actions, outside the source contribution. The Offline label and saved-source footer state connection/provenance information. This trial does not turn a saved issue state into current execution, checks or merge authority.

`OperatorThreads.swift` supplies the ticket search, ticket list and selected-ticket header. Search fields are editable local reading inputs. Ticket titles, comment counts and saved issue state are informational source metadata. Blue links and bordered actions navigate or change the local reading view; they do not submit a message.

`OperatorReadingLocationBrowser.swift` supplies the organization disclosures. Opening an organization reveals projects, then streams. Choosing a scope filters the ticket list. A project scope exposes New personal to-do list; its association is local personal organization, not Runtime admission. The three organization rows are collapsed in this capture. Only explicit source associations are used: 950 of 962 conversations remain organization-wide/unassigned, pending authoritative owner mappings.

`OperatorThreads.swift` supplies the Contributions outline. Each full row is a selection button; the blue background and leading bar identify the selected contribution. Newest first changes order across the paged conversation. All categories filters declared document kinds across the whole conversation. Date separators and unread dots are reading information. Category badges are informational, not buttons. `OperatorReadingMetadata.swift` derives them from declared source metadata; an untyped contribution is Discussion. This screenshot does not demonstrate a SOW or ruling badge merely because its prose contains the word “ruling.”

The right pane is the selected source contribution. Its heading, attribution, category and original Markdown are selectable information, not editable human writing. Older/Newer move to adjacent contributions; Source opens the exact original. `OperatorReadingSummaryPanel` in `OperatorReadingSummary.swift` provides a distinct generated-information panel and the Summarize this contribution action. It uses the existing local runtime/model and presents descriptions/takeaways with expandable exact source quotes. This capture precedes generation; it does not show a generated result. The actual-model receipt is separate.

![Actual reader at 1000 by 760 points](real768-narrow.png)

**Observed compact-layout defect:** the current stacked layout gives the outline too little height after its controls and paging footer. Contribution rows disappear from view. The selected text remains available below, but this is not acceptable navigation at this size. The source cause is `contributionBrowser` allocating `min(280, availableHeight * 0.4)` to the outline when the remaining content width is below 780 points. The next correction must keep a useful contribution list and a readable selected contribution, with an explicit transition at compact sizes. This image is failure evidence, not responsive-layout acceptance.

Both captures also show a long source-derived subject repeated as the reading heading and in the original body. Review whether the title extraction should prefer a shorter source title and whether its visual prominence competes with the contribution itself. The native app logged an NSTableView reentrant-delegate warning on opening; it did not exit. That warning remains an unresolved diagnostic, not a proven crash cause.

Capture PNG SHA-256:

- Wide: `dd82147d3761243cf84471f50e968c0c71b07873eaf19eacc0c6b3e013aea549`
- Compact: `b118396d925bc31c3c48dbf80f7b630b0388242788cd2208ada1db7cf6333da1`

Native, real-data projection and actual local-model qualification belong to source `c5f3f99`; a later documentation-only commit publishes these images without changing that executed source. The normal qualified trial was opened separately in a fresh private assessment directory. Earlier assessment apps remain untouched.
