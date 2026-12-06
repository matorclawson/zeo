# Service-account reservation core

`internal/accountprep` prepares metadata decisions and a durable reservation for
`zs-zeomerger` or `zs-zeocouncil`. It creates no native accounts, selects no IDs,
imports no key, starts no service and grants no access. No operator installation
or native-account CLI is qualified by this increment.

An admitted caller supplies the authenticated host/incarnation/authority, the
fixed account manifest and complete current metadata. Both local and search
user/group namespaces are required. Aliases, user primary groups and GUIDs in
both namespaces participate in collisions. Every adopted ownership root needs
a fresh complete zero-match scan. The historical view includes retired and
older actor allocations outside today's service range. It must be explicitly
complete and content-bound; missing history never means an empty history.

The journal takes an already-admitted private directory descriptor. Its safe
ancestors, actual authority and root custody are the caller's responsibility.
Scratch tests run as their own user and do not establish production custody.
Initialization requires an explicit adopted history genesis. A change in that
external history requires reconciliation and a separately qualified migration;
this core never silently replaces the genesis. New reservations are exclusive,
locked and durable. Replay keeps the original occurrence and stage history.
Interrupted staging, malformed storage, symlinks, hardlinks and special files
hold readiness without cleanup or PID-based lock reclamation.

Reservation and receipt methods are not a privileged account-creation guard.
Before native effects, the later qualified adapter must keep exclusive writer
custody across fresh checks, the bounded effect and its original readback. Two
callers replaying the same reservation must never both run native creation.
Native stages need their exact original account/group GUIDs and home inode;
JSON digests cannot establish identity, existence or isolation on their own.

Required next qualification includes the native DirectoryServices metadata and
attribute-key-only reader, the complete ownership scanner, group/SSH/sharing
policy, disabled/ShadowHash/SecureToken/FileVault checks, exact kernel UID/GID
and protected-path denial proofs. Never read actual credentials or trigger
external-volume consent to complete these checks. Signed tool/release, actual
allocation and the single attended administrator packet remain prerequisites.
