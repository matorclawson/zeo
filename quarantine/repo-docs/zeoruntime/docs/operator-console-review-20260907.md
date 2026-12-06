# Operator console postmerge review

Created: 2026-09-07. Status: implementation review. Supersedes no historical evidence; supplements operator-console-feasibility.md and merged PR 90.

Admission is trusted local operator configuration. Evidence and entitlement are nonempty bounded text, not typed or resolved authority references. This read-only experiment establishes process continuity using OS birth identities, not seat authority, GitHub identity or protection against another process running as the same user. Only explicit admissions appear; expiry and withdrawal remove ordinary rows within the next three-second roster refresh. Selection is never transferred to another row automatically. Malformed files still report repair required.

Only the selected pane is captured, once per second after completion. No background capture occurs for other admitted rows. A roster refresh reads admission files every three seconds. Changed geometry clears the old image, says the pane is resizing, and retries after one second with full identity/admission checks. Other refusals clear the image and require reconnection. These UI branches require Rod's perceptual verdict.

Capture uses an exact absolute socket and numeric pane ID. Moving the same pane process between tmux sessions preserves admission; session/window names are not its authority boundary. A server replacement at the same socket, even reusing the pane number, refuses. Pane-root process replacement also refuses. Same-user admission-file mutation is outside this experiment's security boundary.

The 256 KiB subprocess cap now wraps a private bytes.Buffer rather than embedding it. Embedding promoted ReadFrom, which allowed os/exec's io.Copy fast path to bypass Write; a real subprocess emitting 768 KiB demonstrated the defect. New tests fail against merged PR 90 and pass with this fix. The two-second subprocess timeout is separately exercised with a stalled helper. Each capture uses up to three subprocesses; this is not an end-to-end two-second deadline. The native socket has three-second per-I/O timeouts, not a total transaction deadline against a malicious same-user server.

SwiftTerm callback tests use real OSC 52, DSR and bell bytes and a positive-control delegate. Production rendering leaves clipboard changeCount unchanged and returns nil for clipboard reads. Reply, link, bell and iTerm delegates have no external action implementations. The test exercises these callbacks; it does not instrument the whole operating system to prove absence of every possible side effect. No PTY, process-terminal or input writer exists in this wrapper.

The real read harness requires exactly one already-configured admission ID, renders ten snapshots and writes a private PNG. It never admits arbitrary panes, sends input or terminates actors. This proof and synthetic tests do not establish lossless streaming, spinner fidelity, deliberate input, sleep recovery or daily-use acceptance.
