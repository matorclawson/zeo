# Structured discussion reading trial

These are unchanged PNGs of the walkthrough's own active/key window on ENG-UK-0006 as `zeobuild`. Capture source **1549b458561bb0626594f72f7b75d5270a0c8f06**, 2026-10-05 around04:36:58UTC; focused native probe PASS. The source is a dated export of DuckTyper discussion768 and its cited guidance; the app has no forge credential or live transport. This is a design trial. The actual native probe result and capture source identity are beside the images.

Common chrome comes from [`WorkspaceWalkthroughView`](../../../design/workspace-walkthrough/WorkspaceWalkthrough.swift): project sidebar, snapshot-scoped search, Back/Forward, work identity, saved-copy date, Source details and related-reading footer. The sidebar's session destination is explicitly simulated. Buttons navigate locally; links open original sources only on explicit action. No task creation, message delivery, approval, merge, shell or session attachment occurs here.

1. **Deep contribution.** [`WorkspaceDiscussionView`](../../../design/workspace-walkthrough/WorkspaceDiscussionView.swift) presents contribution15of17, with source author/time/permalink, Previous/Next, contribution index, section outline and Collapse. The body is a native selectable `NSTextView` with its own scroll viewport. The selected passage and scroll are actual callbacks. This fixture seeds the deep contribution; the probe does not claim an index/menu click test.

   ![Deep contribution](01-deep-contribution.png)

2. **Cited guidance.** The footer follows the explicit source-backed reference. The entire dated guidance is readable. “Adoption has not been verified” describes its authority boundary. Source Markdown is currently displayed as selectable plain text, including table syntax; this remains a visible readability limitation for review.

   ![Cited guidance](02-cited-guidance.png)

3. **Change and evidence.** The same reader shows the source-backed change context and author-reported evidence. These statements are from the snapshot; the walkthrough does not verify current DuckTyper CI or art acceptance. Missing linked execution remains visible.

   ![Change and evidence](03-change-evidence.png)

4. **Back restoration.** Two rendered Back clicks return through guidance to the same stable contribution, actual selected range and scroll. `RetainedReading.Coordinator` retains source revision plus rendered digest and restores reading focus. This is in-memory presentation; it does not establish relaunch persistence.

   ![Back restoration](04-back-restoration.png)

5. **Collapsed contribution.** The actual Collapse/Expand controls retain contribution identity and bookmark. No GitHub reply parent is invented. The contribution index and outline help navigation; they are product controls, not wizard text.

   ![Collapsed contribution](05-collapsed-contribution.png)

6. **Updated contribution.** This visibly labelled local design scenario inserts text without writing upstream. The same source-comment ID and unique section survive; the old character selection is cleared, with “Updated since your last visit.” `WorkspaceDiscussion.swift` derives stable anchors from unique headings; duplicates are usable outline entries but cannot be safely restored. Missing anchors fall back within the same contribution.

   ![Updated contribution](06-updated-contribution.png)

7. **Unavailable reference.** Another labelled local scenario prevents following a reference as live and offers the saved guidance explicitly. Other contribution content remains readable. This is an availability presentation example, not a network-failure test.

   ![Unavailable reference](07-unavailable-reference.png)

8. **Retained guidance.** Read saved guidance shows the dated retained copy, original source identity and unavailable explanation. It does not freshen observation time or imply restored connection.

   ![Retained guidance](08-retained-guidance.png)

The native probe in [`WorkspaceReadingUITests.swift`](../../../design/workspace-walkthrough/WorkspaceReadingUITests.swift) clicks rendered glyph positions with owned native events and verifies resulting navigation plus actual native selection/scroll. Cached bitmaps locate controls only; these PNGs come from the app's own window-server image. This is not external pointer/hover qualification, the full release GUI gate, connected acceptance, or Rod's comfort verdict. Historical failed/incomplete runs remain preserved separately.

Council feedback requested: does the contribution index/outline make this long source understandable; are source/status controls quiet but discoverable; and which reading problem should be corrected first, especially plain Markdown tables versus navigation context? Rod's guided and unaided use remains the usability evidence.
