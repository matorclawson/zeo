# Elders corrective round: source ready, actual-window proof held

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD · **Revision:** 2

This supplements the preceding dated correction note with actual-app findings. The experiment remains read-only. This is not daily-use acceptance or authorization for writes.

The initial actual Operator launch blocked before window creation in eager MeetingCapture initialization: native sample showed MeetingStore.meetingsRoot changing Documents permissions. The separately identified Operator bundle now has a console-only entry point. A subsequent LaunchServices launch reached the normal AppKit event loop; its sample no longer shows meeting initialization. The ordinary meeting app gate passes.

The actual-window harness still failed waiting for its synthetic seat. Accessibility reported no usable window tree. Neither a complete four-corner screenshot sequence nor select/pause/switch/close/reopen/paused-withdrawal through that actual window was established. Cause of the remaining window failure is UNKNOWN; neither SSH context nor permissions are declared the cause without proof. Standalone renderer XCTest proves four-corner document reachability and cursor-only movement, and the native socket smoke proves the capture-to-render path; neither substitutes for the missing Operator-window proof. This Mac mini is also not Rod's laptop.

The three versioned window scripts preserve successive launch experiments: v1 direct process launch; v2 direct launch plus activation; v3 LaunchServices with a uniquely identified test-owned process. They are opt-in diagnostics, not part of a passing gate. They create only synthetic private tmux fixtures, and cleanup terminates those fixture processes only. Do not treat their unexecuted later assertions as evidence.

Before a day trial: establish the actual Operator window on Rod's laptop; use a wide pane with four corner markers; reach all markers without source resize; select, pause, switch, close and reopen; withdraw while paused and verify the displayed frame clears. Then obtain Rod's perceptual verdict and a real working-session observation. No write stage is released by this document.

A future post-write binding mismatch must be UNCERTAIN and never replayed automatically. It cannot establish not delivered, because the effect may already have occurred. Before/after checks alone do not close the check/send race. Kernel observer identity in read responses is provenance only; the shared runtime socket still exposes other method families and is not a read-only authority boundary. Same-user processes can enumerate admissions and request their screens. A caller-bound write lease and continuously verified actor identity remain separate prerequisites.
