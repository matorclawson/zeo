# Actual Operator window proof — final verification

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

This supplements operator-console-window-proof-20260908.md with final measurements and the corrected v9 fixture. Earlier versioned harnesses and notes remain historical records. The Make target now invokes test-operator-window-v9.py.

The final signed-app run at 2026-09-08T18:55:42Z used the final runtime source and the actual signed ZEOOperator.app. Selected admission view_62aa78772ea3deadb005b1d8a46ce28f showed PANEONE; view_840fc398aeb4468aeeb6efe6b53383db showed PANETWO. Display counter advanced 2 to 4, held 4 while the source reached 12, and resumed at 13. After runtime restart, the same selected admission showed AFTERRESTART89e97413 and observation time advanced from 18:55:48.671956Z to 18:55:50.766687Z. Closing and reopening the actual app retained the runtime/admission mapping. Withdrawal while paused cleared the frame and retained the other row. Both source identities and dimensions were unchanged: 51042:240:60 and 51047:240:60. All source content was synthetic.

The old producer printed a newline on its final row and scrolled away the top corner markers. v9 suppresses that final newline; direct real tmux capture independently verifies all four source corners. This corrects the fixture and does not substitute for an actual-window screenshot or Rod's readability verdict.

The final make verify passed, including the full Go race suite. make verify-app passed. The renderer Accessibility tests passed, including old-frame removal and denial of the AX value setter. Both deliberate mutations were rejected: dropping the uncertain publication ID and removing the pipe cleanup deadline. Cold metadata-adapter setup is warmed separately under a ten-second fixture deadline; observation deadlines and runtime behavior are unchanged.

To reproduce signed-window interaction after building the console, run python3 app/ZEOPlayground/test-operator-window-v9.py. The complete make verify-operator-window target additionally requires actual-window screenshots. It exits HELD when the authenticated GUI is locked, Accessibility is unavailable, or required Screen Recording is denied. These are distinct from a product failure. On this Mac the current tool session still reports Screen Recording denied; interaction-only success explicitly records screenshot-unavailable and readability_accepted=false. No screenshot, laptop readability or daily-use verdict has been asserted.

One request per Unix socket connection remains the console transport contract. Observer kernel identity establishes process provenance, not human intent or write authority. Admission publication uncertainty returns a recoverable ID and may already have taken effect; it never authorizes automatic replay. Input and actor lifecycle writes remain outside this read-only increment.
