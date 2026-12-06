# Operator console launch — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. This increments terminal restoration; it does
not close TMUX-ID-A SOW-01 or authorize legacy bridge retirement. It implements
the Operator's attach-first product direction without bypassing managed admission.
The full restoration acceptance remains outstanding until the host canary,
action-time Git controls and effective transport matrix have been evidenced.

An operator console provides a live terminal with a configured credential profile.
Its status always reports authority NONE. It creates no ActorEndpoint, binding,
incarnation, production admission or work acceptance record. The current Principal
and inherited tmux server are outside its launch targets. The initial console
launcher uses a dedicated runtime socket and only creates new sessions; collisions
or ambiguous creation never authorize respawn, send-keys, kill or worktree cleanup.

## State and challenge

INTENDED -> TARGET_RESERVED -> CHILD_STARTED -> ACTIVATED -> PROVIDER_STARTED.
The first two transitions are durable before tmux is invoked. Child binding comes
from tmux server/pane metadata and kernel process birth, executable, UID and parent.
The authenticated child obtains its random challenge exactly once via the runtime
Unix socket. Raw nonce bytes never enter tmux argv, pane_start_command, environment
or the journal. They exist transiently in coordinator/child memory and socket data.
A lost challenge reply or coordinator death before delivery prevents activation;
there is no reconstructed challenge or blind re-launch. Redemption is single-use
and atomic. The receipt binds profile, spec, runtime revision and process identity.
The child validates the receipt and final workspace identity, enters its directory
through a checked descriptor, and execs the provider without passing the nonce.

Activation is not proof that exec completed. Status observes the same process birth
with the pinned provider image before recording PROVIDER_STARTED, including after
a coordinator restart. This observation can occur after launch expiry: the earlier
activation had to be timely, and reconciliation cannot execute anything. Provider
absence or replacement is displayed separately. Credential evidence expires; a
running process never refreshes account evidence by itself. A reserved intent with
no conclusively recorded child remains unresolved and cannot automatically respawn.

## Interface

`zeo terminal prepare-console` requires explicit profile, workspace, branch,
provider, tmux, launch ID, session and new output path. It checks clean Git state,
registered worktree/common-directory filesystem identities and actual API/SSH
accounts before writing a private spec. Trailing arguments configure the provider.
`zeo terminal launch --runtime-root ROOT --spec FILE` requests the coordinator.
`zeo terminal console-status --runtime-root ROOT --id ID` reconciles and reports
process, credential and authority evidence separately. A repeated launch of the
same spec returns recorded status; a different spec for the ID is refused.

A closed client leaves tmux-backed execution running. A lost tmux server or machine
does not have that guarantee. Automatic replacement and bridge cutover are absent.

## Trust and remaining acceptance

Private host manifests reference existing provider-owned stores without copying
secrets into the organization corpus. API account and SSH greeting are verified;
HTTPS Git transport, repository permissions, push-time checks, signing and reviewer
independence require their own proof. Provider execution is not an OS sandbox.
Same-UID writers with access to these private resources remain in the host trust
boundary; path/hash checks do not make mutable files immutable against that actor.
An organizational authority boundary requires existing managed admission and stronger
credential custody, not a terminal receipt. No VERIFIED_ACTIVE authority label is
issued. Production bridge retirement and unattended actor restoration remain gated
by the full charter's separate parity and ownership-transfer proof.
