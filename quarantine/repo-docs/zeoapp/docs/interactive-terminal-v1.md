# Interactive terminal

Running → Terminal opens Zeo's terminal workspace. Go → Terminal (⌥⌘J) and
the command palette reach the same workspace. **New Terminal** (⌘T) starts
an actual login shell as the person currently running the app, in the selected
shell's folder or their home folder. **Open in Folder…** chooses a different
starting folder. The header identifies this Mac and account; it does not claim
that a local shell is an organisational actor.

The pinned SwiftTerm default environment supplies `TERM=xterm-256color`,
`COLORTERM=truecolor` and `LANG=en_US.UTF-8`, and copies `LOGNAME`, `USER`,
`DISPLAY`, `LC_TYPE` and `HOME` when present in the App environment. It does not
copy `PATH` or arbitrary App environment variables into the shell. The configured
shell starts with `-l`; its login startup files establish PATH (including macOS
path_helper when those files use it) and project-specific configuration. A setting
from an existing iTerm session is not automatically imported. The App does not
collect credentials or persist shell environment values.

Each shell has a real PTY. Keyboard input, normal interrupts, ANSI/Unicode output,
resize, selection, Copy/Paste, Find and scrollback use the pinned SwiftTerm engine.
Output is a continuous stream rather than repeated reset snapshots. There is no
automatic terminal transcript on disk or synchronization of private input/output.
Programs cannot use OSC52 to read or replace the clipboard; explicit user
Copy/Paste remains available. Links open only through deliberate activation of
an HTTP(S) link.

The terminal fills the work area. Tabs use native chrome, readable text and the
same canvas as the app. Navigate elsewhere, switch tabs, or close a tab to detach
its presentation: the app retains the same shell, buffer and process. **Reopen**
restores a detached session within the same app lifetime. An ended session remains
readable until its tab is closed; it never silently starts a replacement.
**End Shell…** is an explicit action on an App-created shell only. Quitting with
live shells asks whether to end them, waits for confirmed exits for up to five
seconds, and cancels quit if a child has not ended. Closing the app window does
not quit it. Terminal → Show Terminals reopens the app window and restores
the retained workspace; New Terminal also opens that window when needed.
⌘+ and ⌘− change the selected terminal's text size. This is not durable shell
restoration across an app restart.
The exit waiter uses a monotonic deadline and runs in AppKit's modal-panel mode
as well as common modes, so terminate-later does not strand a default-mode timer.

The existing SwiftTerm revision
`5d14406844143538cd8f8851d2d8a67c1fe443e5` includes optional Metal. Interactive
terminals request that renderer only after attaching to a window and retain a
compatible renderer when initialization fails. The old read-only ConsoleScreen
does not acquire input or resize authority through this feature. Limits are eight
retained sessions, 10,000 scrollback lines and an 8 MiB Kitty image cache per
session; these are not a claim about total memory usage. Upstream's bounded PTY
queue/time slices and dirty-row Metal buffers avoid turning output into one
SwiftUI update per byte. Actual frame presentation, input-to-pixel latency and
scrolling still need graphical performance qualification.

## Actor and remote attachment

The existing `pomar-terminal/v1` transport is a separate interactive-seat profile,
not managed provider stdio. Its owner pin is Pomar
`85dfabbce7b826a5b1b5a0c103f6b82b635ece75`, `cmd/pomar/attach.go`,
`cmd/pomar-agent-guest/seat.go` and `internal/seatterm/`. It requires actual
`mode=seat` and a current session/incarnation; the fixed guest tmux seat transport
is not a generic arbitrary shell relay. Runtime supplies the separate
organisational actor/host/custody binding and expiring, revocable exclusive input
ownership. At this inspected pin, all four permitted attaches are input-capable;
the route itself does not enforce exclusive input ownership. The proposed first
integration requires its guarded owner to enforce one input-capable attachment.
An upgrade-time session check is not a per-frame authority hold. The
[reviewed semantic requirements](actor-terminal-authority-proposal-v1.md) describe
the remaining owner seam; they are not an adopted wire contract or actor grant.

The App does not invent a live catalog, borrow an owner-private socket, infer actor
membership from a project label, restore historical input injection or attach to
headless Codex/Claude stdin. Ordinary shells work independently of that admission
contract. Remote/actor presentation can reuse the existing seat framing once its
actual scoped identity/transport/authority and teardown are adopted and qualified;
disconnect detaches rather than stopping or reseating an actor. Unknown input
results must not be replayed into a successor incarnation.

`PomarTerminalFrame` prepares only the existing binary framing, with bounded
fragmented reads, strict types/sizes, resize limits and truncated-stream refusal.
It creates no connection or permissions; initial resize, current binding,
per-frame authority, detach/close lifetime and unknown-write custody belong to
the eventual admitted adapter, not the codec.

## Verification

The new renderer tests use dedicated actual PTYs for Unicode input/echo, kernel
TTY size, foreground interrupt, a raw full-screen alternate-buffer application,
exit/reaping, detach/reattach and burst output.
The production exit waiter is also tested directly in the modal-panel run-loop
mode for confirmed exit and timeout; that does not replace an attended App Quit
check with an actual window and confirmation dialog.
They measure input-to-parsed-buffer round trips without claiming pixel latency.
Native execution is restricted to admitted ENG-UK-0006/zeobuild with the pinned
toolchain, two workers and ordinary installed shared lock. `make verify` skips the
existing real-window corner test; `make verify-gui` exercises it. No native, GUI,
Metal performance, actor connectivity or operator-usability pass is established
by source inspection or this document.
