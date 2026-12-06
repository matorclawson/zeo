# Actual Operator window screenshots

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

This supplements the window-proof notes after the Operator granted macOS Screen Recording. Native preflight changed to screen_capture_allowed=true with an unlocked desktop and trusted Accessibility. No permission bypass or security-setting automation was used.

The first authorized screenshot was a 1920-by-30 black strip. The compositor inventory directly explained it: the Operator PID owned several offscreen layer-zero menu-strip windows as well as the visible 1100-by-720 Operator consoles window. The screenshot probe had selected the first layer-zero entry. The corrected selector requires the exact process, title, onscreen state and a unique matching window; ambiguity or denied capture returns a diagnostic error. The failed strip and OCR refusal are preserved as instrument evidence. No product renderer change was needed.

The corrected strict v9 run at 2026-09-08T19:14:12Z passed all four captured corner markers through Vision OCR in the actual signed app: TOPLEFT, TOPRIGHT, BOTTOMLEFT and BOTTOMRIGHT. The PNGs contain the actual window and its native scrollers. The same run passed distinct-seat selection, display counter 1 to 3, pause at 3 while the source reached 10, resume at 11, new AFTERRESTARTae8a7621 marker and a new observation timestamp on the same admission, viewer close/relaunch and paused withdrawal. Source process/dimension tuples 34936:240:60 and 34941:240:60 remained unchanged. All sources were private synthetic fixtures.

The screenshot authorization checkpoint is resolved. OCR and captured pixels establish actual-window corner reachability; Rod's laptop readability and working-session verdict remain distinct. The Principal requested that visual verdict with the captured artifacts. No daily-use or writable-operation acceptance is inferred from this test.

The combined make verify-operator-window target rebuilds the signed console, runs component/socket/policy tests, then executes this same strict screenshot sequence. The current harness remains test-operator-window-v9.py; only its native window selector required correction. Prior failed and successful runs remain versioned evidence.
