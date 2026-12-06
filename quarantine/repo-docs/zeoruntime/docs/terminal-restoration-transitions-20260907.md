# Terminal restoration transitions — 2026-09-07

Status: ACTIVE design, not implemented restoration evidence. Supplements
terminal-restoration-design-20260907.md after the two design reviews in org issue
602, comments 5570911400 and 5570959714. Both reviews were relayed by the Operator;
neither claims to have inspected the implementation. Their approval is not an
exact-code review or a production admission receipt.

## Authority and trust

Pane tags are metadata. A private journal is not by itself authenticated child
identity: redemption requires a Unix-socket peer PID/UID and kernel process birth
identity matching the intended launcher, plus a single-use nonce consumed under
the coordinator fence. The nonce is scrubbed before exec. Provider startup must
not precede successful redemption. Organizational binding/incarnation admission
remains a separate operation in the existing lifecycle controller.

The old production endpoint list was empty, but bindings/reservations still require
reconciliation. No existing Principal pane, process, binding, worktree or credentials
may be replaced during the canary or Master/Sparring restoration work.

## Per-operation transitions

| Operation | Prerequisite and authority | Durable record before effect | External effect and completion evidence | Crash recovery |
| --- | --- | --- | --- | --- |
| Reserve target | Operator-commissioned launch; explicit repo/worktree/profile; no conflicting reservation | Unique target and workspace reservation under the runtime fence, with snapshot and spec digest | None; journal receipt is completion | Replay identical intent; refuse different intent for same reservation |
| Provision terminal | Current reservation and selected server generation; use a runtime-owned new target when existing-pane replacement cannot be atomic | TARGET_RESERVED with exact topology and owner token | Create selected target with inert launcher; authenticated child discovery supplies server/pane identity | Missing completion never means no child; discover authenticated redemption or remain RECOVERY_REQUIRED, with no blind respawn |
| Activate launcher | Peer UID/PID and kernel birth match expected launcher; profile/workspace/executable revalidated | Atomic single-use redemption bound to intent, server generation, pane, process birth, profile digest and workspace identity | Nonce removed; child receives activation acknowledgement | Replayed redemption cannot authorize another provider, including after restart |
| Start provider | Activated launcher and valid current admission requirements | Provider-start intent bound to that activation and existing provider allocation | Launcher exec preserves PID; provider protocol/session and observed executable establish successful start | Failure before exec is unresolved until process/protocol evidence establishes disposition; never infer startup from activation alone |
| Admit actor | Existing lifecycle reservation, binding, capsule, incarnation, external subject and allocation checks | Existing admission journal, not a terminal record | Existing admission applies and supplies its receipt | Existing lifecycle recovery rules; terminal record cannot bypass revocation |
| Retire bridge | Accepted parity/canary/cutover and no unresolved intents | Exclusive ownership transfer record; predecessor future-launch fence | Disable legacy launch path after verifying affected providers and Principal preservation | Restore only after successor launch ownership is fenced and running/unresolved work is reconciled |
| Roll back | Explicit ownership and exact live resources match recorded generation | Scoped rollback intent and fenced launch paths | Reverse only owned resources with verified completion | Ambiguity preserves resources and remains RECOVERY_REQUIRED; no global tmux kill or automatic worktree pruning |

An idle shell observation does not make replacing that shell atomic. The first
controlled launch should use newly created runtime-owned targets on a dedicated
socket, preserving inherited panes. Name collision never authorizes reclamation.
A future existing-pane cutover requires an independently evidenced stop/transfer.
Closing/detaching a client must preserve its server-backed processes. Losing the
tmux server or machine is a recovery event, not a promise that its processes survive.

## Workspace identity

Launch reservations bind canonical repository common directory, registered worktree
Git directory and filesystem identity, canonical checkout path, branch, HEAD and
porcelain-status digest. A pathname alone is insufficient. A replacement repository
at the same path must fail. Moves require explicit remapping from preserved Git
registration evidence; no automatic prune, reset, clean or branch switching.
Dirty or detached adoption requires an explicit recorded exception; launch defaults
refuse both. Another reservation or live use of the workspace prevents automatic
assignment to a different seat.

## Credentials and effective configuration

The current profile verifier retains the real HOME for provider-owned credential
and Keychain discovery. It drops inherited token, agent, tracing, proxy, shell and
Git configuration variables; fixes Git system/global config to /dev/null; checks
local/worktree config without includes; uses a pinned SSH key with IdentitiesOnly
and no SSH agent; and pins executable and store bytes. These are initial checks,
not yet a complete long-lived action boundary. Explicit git -c options, signing
configuration, transport overrides, provider discovery and push-time verification
must also be governed before full restoration acceptance.

API account, SSH account, HTTPS transport account, author/committer/signing,
repository permission, independent review and organizational authority are separate
columns. gh api user alone never proves the HTTPS Git transport used that identity.
A second account does not establish a separate reviewer: reviewer provenance must
be explicit. Diagnostics and durable receipts allowlist fields instead of persisting
raw subprocess output. Existing provider-owned plaintext storage is not described
as Keychain custody.

Filesystem checks bracket reads and pin content and identities, but checking a
path and later executing it is not atomic against a concurrent writer. Production
launch must either hold a proven immutable resolution or refuse where substitution
cannot be excluded. Same-user ambient processes are not made hostile-proof by a
private file or nonce alone. The launch design must establish its actual peer and
process fence before marking VERIFIED_ACTIVE.

## New live finding and validation

The recovered inspector used tmux pane_created, which tmux 3.7b returns empty.
The first actual CLI inspection refused before journaling. The repair uses OS
process-start observation, brackets metadata/process reads and emits v2 rather
than relabeling old evidence. Its ps timestamp is second precision and is unsuitable
as the sole activation fence above. The real canary runs on its own socket; it
must also cover daemon death at every transition, server replacement, process death,
nonce replay/wrong-peer attempts and Principal non-interference before restoration.
Executable provenance means clean Go VCS revision plus available/unmodified build
metadata. Credential executables additionally have pinned SHA-256 bytes.
