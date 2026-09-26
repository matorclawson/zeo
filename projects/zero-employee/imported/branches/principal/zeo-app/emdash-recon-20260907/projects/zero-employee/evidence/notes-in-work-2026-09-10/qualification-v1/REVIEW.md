# Notes editor qualification — retained failures

Created 2026-09-10. Source base9fba2da with uncommitted notes implementation. This is engineering qualification, not a signed release or acceptance claim.

The actual AppKit/SwiftUI writing adapter accepts native keyboard text and bold, shows autosave, and reopens an acknowledged synthetic body after its harness process is killed. These captures are the isolated qualification window, not the full application task route. macOS26.6.2, arm64; minimum target14.0 preserved. The TextKit probe preserves four table cells through RTF and Japanese marked text; it does not claim an actual macOS14 runtime was available.

First checklist entry selected its prefix, so subsequent typing replaced the visible checkbox. Corrected by preserving a caret after insertion. Second click trial found a trailing empty paragraph inherited list metadata and added another marker. Corrected by treating the terminal empty paragraph separately.

A deeper saved-content check then found visible checklist text omitted from the saved semantic document after clicking the checkbox. Focused probev1 reproduces NSTextView.insertText attributed insertion spreading the first marker attribute across the line. Probev2 replaces attributed characters through textStorage after shouldChangeText and retains the separate marker/content runs. This cause is directly reproduced; the fix still needs production adapter wiring, undo and native reopen proof. The test fixture history retains failures; no operator material was used.

Native buildv1 failed because the editor source changed while swiftc compiled it. This is an invalidated build, not a product compile diagnosis. Buildv2 runs against stable files; no binary delivery is claimed here.
