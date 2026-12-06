# Explicit console geometry ownership

**Created:** 2026-09-09 · **Status:** implemented; native graphical qualification pending

An admitted read-only console keeps its existing tmux grid. The Operator client
offers **Fit window** only when host configuration includes a separate geometry
grant for that admission. The operator must select the control; discovery never
resizes anything. Input remains read-only. The renderer reports its available cell
dimensions at the existing readable font size; the runtime performs and confirms
the source resize. Existing split-pane windows cannot receive this grant.

The host command is:

```sh
zeo console-view geometry-grant --runtime-root /absolute/runtime \
  --id view_ADMISSION_ID --evidence 'Authority to manage this exclusive window'
```

Use the actual admission ID issued by `console-view admit`. This command requires
an existing admission, exact process and server births, one pane, one unlinked
window and no attached client. It creates a separate immutable grant bound to the
admission, session and window IDs. Its evidence reference is a configured authority
record, not inferred seat or credential identity. It does not launch, adopt, split,
move or terminate actors. A window-local marker prevents a second runtime root
from granting itself the same window. A failed or uncertain grant must be inspected
or explicitly revoked; do not assume that a failed reply means nothing was written.

`console.geometry.claim`, `.resize` and `.release` use the existing Unix socket's
kernel process identity. No caller-supplied PID is accepted. One app process owns a
15-second lease. Reconnect by the same live process retains its generation and
sequence; a released, expired or dead owner requires a new generation. The app
renews through a confirmed resize every three seconds, and releases when the view
closes or changes seats. A second live owner is refused. Lease state is private,
serialized and durable before source mutation. A lost resize reply can replay the
same sequence with the same dimensions. Older, skipped or differently interpreted
sequences refuse.

Before resizing, the runtime checks admission expiry/withdrawal and exact process
births. The tmux command queue checks pane, process, server, session, window,
exclusivity and ownership again immediately before the resize. The runtime then
rechecks endpoint identity and reads back the actual pane dimensions. A successful
command exit alone is insufficient. The [tmux format contract](https://github.com/tmux/tmux/blob/master/tmux.1)
defines the window-link, pane-count and attached-client fields used by the fence.

Revocation is explicit and does not stop execution:

```sh
zeo console-view geometry-revoke --runtime-root /absolute/runtime \
  --id geometry_GRANT_ID
```

The durable revocation marker blocks reuse before best-effort cleanup of this
grant's tmux metadata. The last source size remains available for external-terminal
recovery. Keyboard-input permission, organizational authority and actor lifetime
remain separate. This local same-user boundary does not defend against a malicious
administrator directly rewriting tmux or private runtime files.

`ZEO_RUN_CONSOLE_VIEW_TEST=1 go test -race -count=1 ./internal/consolegeometry`
creates only dedicated test servers. The source shell's WINCH handler independently
reads its PTY size, establishing application redraw geometry as well as metadata.
Tests cover reconnect, competing owners and runtime roots, replay, old generations,
sequence conflicts, expiry, process replacement, admission withdrawal, linked and
split windows, and actor survival. Native pointer/keyboard sizing and its rendered
result remain a separate graphical qualification.
