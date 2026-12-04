# Existing Core CLI path; no duplicate credential store

Core p1 ans_4a4907385246041b was read and replied to in
ans_b8a53717a219bfdd. Owner source facts: v0.21.0, cli_protocol1 subprocess,
JSON-lines output; login [--profile P] [--device-name N], whoami, connections,
invoke, logout, doctor. The initial App proposal uses only explicit login plus
identity/connection reads; it does not add provider invocation or ambient
logout/refresh/retry as a discovery step. It will reuse the CLI's behavior,
including any documented session renewal, only after exact contract/admission
review; a command labelled read-only does not excuse unreviewed credential
side effects.

Tokens are SecretStr/excluded from serialization/repr per Core source report.
Existing KeychainSecureSessionStore is the only writer. ZeoApp need not read a
Keychain item or receive tokens directly; do not build another vault. No Swift
library, socket/daemon door, App-specific principal or actual native ACL
acceptance is supplied by this answer.

Independently read gold tag zeroemployeeorg/zeocore:v0.21.0 as commit
ee2f0a5a81e74a8540f45088982912c807565fde. GitHub release API for that tag
returned404. This proves a source tag and one unavailable release page, not
that all distribution routes are absent. No installed/qualified Core CLI
artifact/path/profile has been verified for the actual operator-App account.
No Core command, Keychain read, login, pairing, token or provider operation
was run by this seat. An ambient/sharedrodbot profile cannot be borrowed.

First App source slice, after Architect accepts the dependency/pilot route:
use the exact qualified CLI with an explicitly named App-owned profile/device,
bounded strict JSON-lines and a fixed command whitelist. Show the human's
pairing event in the reviewed App flow; keep authorization secrets solely in
the owner tool. Identity/connection status must remain unavailable until the
owner-approved device/allowlist contract actually admits a new private read.
Cancellation of an owned login process is not a server revocation receipt.
Keep authority, tenant/account context, capability and freshness tied to the
verified session; do not infer an org from a public health indicator.

Runtime646 received these new interface facts through
msg-zeoapp-zeoapp-sow294-core-cli-reuse-source-return-rt646-20261015-v1,
FYI/final, actual return STORED. It is source-supported subprocess reuse, not
an installed Runtime door/principal receipt. Existing1.4 policy/source gap is
not used as an exemption.

SOW294 remains BLOCKED on the governing pilot/device/custody/admission route
and actual qualified tool composition, with no authenticated App handshake.
The supported reuse path is now concrete; new App auth/custody implementation
or dependency activation awaits the required owner/Architect agreement.
Studio remains LIVE and UNTOUCHED.
