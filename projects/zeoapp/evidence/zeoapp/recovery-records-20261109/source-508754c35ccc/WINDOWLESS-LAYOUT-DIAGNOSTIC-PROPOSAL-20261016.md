---
genre: evidence
project: zeoapp
sow: zeoapp
n: 295
created: 2026-10-16
status: LOCAL_NOT_ACCEPTED
---
# Windowless layout diagnostic proposal

sow: zeoapp#295. Requested by Architect final message ans_0e5febca9e7f4c86.
State: SOURCE PROPOSAL ONLY; native feasibility NOT_RUN. Approved App source
0befdd9065f374f117649a408b373b12ecabb71a remains unchanged.

The useful candidate is an unattached NSHostingView rendered with AppKit's
bitmapImageRepForCachingDisplay(in:) and cacheDisplay(in:to:). Apple documents
that this paints a view and descendants into a bitmap; portions not drawn remain
transparent. The existing OperatorScreens.pill uses precisely this pattern
without creating a window, while the full-window fallback expressly records
selection/materials as not faithful. This is evidence of an existing code path,
not proof that arbitrary full App views render correctly while this host locks.

Primary documentation:
- https://developer.apple.com/documentation/appkit/nsview/cachedisplay(in:to:)
- https://developer.apple.com/documentation/appkit/nsview/window
- https://developer.apple.com/documentation/swiftui/imagerenderer
- https://developer.apple.com/documentation/xcuiautomation/xcuiscreenshotproviding

Proposal: a bounded standalone render executable in the existing owned ENG tree,
using ordinary reviewed V11 admission, zeobuild UID504, existing Xcode/SDK and
2CPU/12GiB/2GiB. No new tool, package, service, account, permission or grant.
First prove a no-window framework probe; then reuse actual App view components
on the frozen source and its tiny labelled SQLite fixture. Do not launch the
existing screenshot App as the probe: its Scene and OperatorScreens.run create,
activate and drive real windows. Do not instantiate its driver or shell with
ZEO_SCREENS auto-driving tasks until those paths have been explicitly separated.

The probe creates no NSWindow, WindowGroup or NSPanel, calls no open/activate/
makeKeyAndOrderFront/ScreenCaptureKit/screencapture/XCTest UI launch, and never
asks for Screen Recording, Accessibility or unlock. Before and after drawing,
assert host.window==nil and NSApp.windows.isEmpty. Fail rather than introduce a
hidden/off-screen window to get a bitmap. Set owned TMP/cache/output roots and
explicit offline fixture stores; no saved enrollment, real defaults or journal,
provider, model, live data or network. Run from the existing locked graphical
session without changing its state; retain actual lock observations, source,
command, process/claim identity, bitmap dimensions/hashes and normal cleanup.
Native invocation remains NOT_RUN at this proposal stage.

Render in fixed light/dark appearance at explicit size. Check nonempty content,
expected text and bounds; attach alpha/blank/missing-control diagnostics. Initial
actual components can cover writing labels/readonly link typography, source
heading and Preview-width control layout. Progress to populated company columns
only if their actual native containers paint without a window; unsupported or
blank regions remain explicit INCOMPLETE. No synthetic replacement control or
composed fake pixel is substituted for absent AppKit content.

Known limits: no active/key-window selection, keyboard caret, real hover,
focus/first-responder interaction, vibrancy/compositor, attached sheets, native
window chrome, GPU/Metal terminal or operator usability evidence. Do not set a
fake focused environment and label it observed. Every output must say
WINDOWLESS VIEW DRAWING / NOT A FAITHFUL WINDOW CAPTURE and identify the exact
component and fixture. Images are diagnostic additions, not replacements for
any frozen actual screenshot or the pending corrected capture acceptance.

ImageRenderer is unsuitable for the whole workspace: Apple explicitly limits
its output for AppKit-provided views and can substitute placeholders. The App's
rich editor, native lists, splits and terminal make that material. It may be
useful for a pure SwiftUI fragment, never a claim to have captured those native
controls. XCTest screenshot APIs capture current UI state; our existing hosted
UI test explicitly makes a key window and activates the App. Renaming that
route a snapshot would not remove the attendance requirement. There is no
verified locked-session faithful whole-App route established here.

Success criterion for this pilot: at least one actual App component produces
an identified nonblank layout drawing with all no-window assertions satisfied
while IOConsoleLocked remains true, or an honest reproducible unsupported
result. That advances layout diagnostics while the operator is away. SOW295's
corrected key-window/hover/visual review stays pending until attended capture.

Flow: frozen source/isolated fixture -> ordinary capacity claim -> prove no
window -> draw view -> inspect blank/alpha/text/layout -> diagnostic packet ->
normal process/claim release. Failure -> explicit INCOMPLETE, never new window
or waiver. Separately: operator returns -> fresh attendance -> exact compiled
App -> faithful own-window capture/cleanup -> Council visual review.
