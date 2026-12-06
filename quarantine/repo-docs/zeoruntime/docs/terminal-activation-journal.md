# Launcher activation journal

`internal/terminalactivation` owns an append-only local activation journal, separate
from lifecycle endpoints and organization bindings. Every record fixes authority
to `NONE`. It is not a provider startup or admission API on its own.

An intent reserves a target and workspace identity exclusively across store instances.
Its spec/profile digests and nonce hash are immutable. The raw nonce is returned to
the caller once and is never journaled. Each transition creates a new canonical file
linked to the previous record's SHA-256. A process-shared flock covers inspection and
append; single-use redemption and the resulting state are one record commit.

The journal directory must already exist, be canonical, private and owned by the
current user. Files are accessed through an open directory handle, with no-follow
reads and private-mode checks. A renamed/replaced root is refused. New records use
exclusive temporary files, file fsync, an exclusive hard link and directory fsync.
Existing event bytes are never replaced. Missing or altered chain records fail closed.

Transitions are INTENDED → TARGET_RESERVED → CHILD_STARTED → ACTIVATED →
PROVIDER_STARTED. The reservation must precede external creation. The exact
server/pane/child binding is recorded before redemption. Unresolved creation may
transition to RECOVERY_REQUIRED and cannot automatically return to a spawnable state.
STOPPED also does not release the reservation for reuse: explicit resource transfer
and release remains a separate operation.

Redemption requires the nonce, pinned profile digest, current controller-observed
target binding and a kernel-authenticated Unix-socket peer matching the recorded
child. Neither peer nor current binding is accepted from client JSON. Replay is
refused even by the same peer after a coordinator restart. If the acknowledgement
is lost after commit, that child must not interpret a refused retry as permission to
exec; the outcome must be reconciled.

`internal/processidentity` reads Darwin kernel process birth with microsecond
precision and boot-session UUID, or Linux start ticks with boot ID. It observes the
kernel executable path and UID and authenticates the Unix peer via LOCAL_PEERPID /
LOCAL_PEERCRED on Darwin or SO_PEERCRED on Linux. This is distinct from the
second-precision, non-authoritative ps evidence used for inherited terminal inventory.
Unsupported platforms fail closed. Darwin behavior has real process/socket tests;
Linux uses the same tests in Linux CI.

The API wiring must independently revalidate profile/workspace, current terminal
generation, kernel process identity and any required organizational binding before
redeeming. It must scrub the nonce before exec, establish provider startup separately
from activation, and use the existing admission/incarnation contracts for authority.
These requirements are not satisfied merely by importing this store.
