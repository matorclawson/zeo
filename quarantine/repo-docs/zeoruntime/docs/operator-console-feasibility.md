# Operator console feasibility — 2026-09-07

This is the read-only result of issue 614's bounded feasibility commission.
It is a native app connected to the real runtime and a precisely admitted tmux
pane. It is **not** an interactive console or a release for Rod's daily use.

## Run and inspect

On an Apple Silicon Mac with the repository's existing Go/Swift toolchains and
tmux available:

```sh
make verify-console
```

The first Swift dependency resolution requires network access. The checked-in
`app/ConsoleRenderer/Package.resolved` locks the graph; builds disable automatic
resolution. SwiftTerm is pinned to v1.20.0 commit
`5d14406844143538cd8f8851d2d8a67c1fe443e5`, MIT. The target has no runtime package
dependency; its upstream CLI dependency, Apple's swift-argument-parser, resolves
to 1.8.2 and is not linked into this renderer. The upstream build plugin generates
Git build metadata. The exact upstream license is copied into the app.

The gate creates only disposable synthetic tmux sessions on explicit private
sockets. It does not contact providers, read ambient terminal contents, restart
your installed runtime, or install the app. It produces:

- `app/build/ZEOOperator.app`, independently identified and signed for local use.
- `build/console-feasibility/native.png`, rendered from the native socket client.
- A stdout receipt for the complete client → runtime → tmux → renderer path.

The normal app build remains separate. Open the experimental app, then
**Operator → Open Consoles** (Command-Shift-K). Select a runtime folder that
contains `service/zeo.sock`. An empty runtime shows no panes. Admissions live
in that runtime's `console-view/`, not in app preferences; preferences contain
only the selected runtime folder.

Only an operator who already has the relevant data entitlement may admit a
known endpoint. First establish the pane's organization from independent
evidence; its title or working directory alone is insufficient. Then use the
built Go binary with `console-view admit`. It requires the exact runtime root,
absolute tmux executable and socket, pane ID, organization, project, seat label,
organization evidence reference, entitlement reference and RFC3339 expiry
within 24 hours. Run without arguments for the complete flag list. No global
pane inventory is exposed through this app/API. The CLI captures server and
pane-process kernel identities; it does not ask the operator to author them.

Admissions are immutable identities. Removing the exact admission JSON revokes
viewing at the next request; expiry does likewise. Re-admission gets a new ID.
An expired or corrupt catalog fails closed with an explicit diagnostic. No
view operation deletes an admission, tmux session, branch, worktree or actor.

## Contract and measured limits

`console.list` returns only configured admission metadata, with access explicitly
`READ_ONLY_SNAPSHOT`. `console.snapshot` takes one opaque admission ID and returns
the screen bytes, observed geometry and capture time. The runtime validates
admission expiry and kernel process births before capture, then repeats identity,
geometry and admission checks before returning bytes. A pane respawn under the
same pane ID refuses the old admission. Moving/renaming a pane does not grant a
successor process the old identity. This does not identify a coding agent that
restarts beneath a continuing shell; no seat authority is claimed.

Capture is `tmux -N -S <socket> capture-pane -p -e -N -t <pane>`. No terminal
client is attached and no server is auto-started. It preserves the source pane
geometry, external client's focus and the actor's lifetime. Screen capture is
bounded at 256 KiB, with two-second subprocess timeouts. A slow viewer has no
subscription backlog and cannot block a provider's output stream. Snapshots are
not atomic transcripts: the screen can evolve during observation. Geometry
changes refuse that sample. The UI stops on an unavailable endpoint and clears
its content; reconnect is explicit. Canceled requests cannot display the prior
seat under the new selection. Pause retains a dated display for selection while
continuing to check entitlement/identity; failure clears it.

The native renderer is SwiftTerm's AppKit TerminalView using the default CoreText
path. Optional Metal rendering is not enabled; the wrapper does not expose it.
SwiftPM's optional shader resource is packaged under Resources, but its generated
lookup is not a supported portable Metal setup. The signed v2 build supersedes
v1, which failed because it placed that bundle at the app root.

There is no local child process, terminal input delegate, OSC clipboard access,
URL opening or resizing of the source. Selection/copy is local UI behavior.
Snapshots do not provide lossless streaming, historical scrollback, provider
state, working/idle inference, attention notifications or effect attribution.
They must not be described as a full terminal. Native layout and readability
still require Rod's perceptual verdict.

## Threat boundary

The existing runtime Unix socket admits the same OS user. The native client also
checks the server's local UID. Admissions are private operator-controlled files;
all processes acting as that user are within this feasibility build's trust
domain. This is **not** protection against a compromised same-user process,
nor proof of human intent, authenticated organization membership or verified
credential custody. Evidence/entitlement strings are references supplied by the
already-entitled operator, not cryptographic proof. Deploying to a shared or
hostile local user account is not admitted by this feasibility result.

There is deliberately no write capability: input, resize, launch, stop and
lease methods refuse. Consequently there are no experimental writable leases,
queued input or input receipts to mistake for authorized effects. Existing actor
permissions are neither changed nor certified.

## Next-stage disposition

Native rendering plus pane-scoped observation is feasible. Writable daily use
is **not demonstrated** and is not enabled by this packet. This is the explicitly
allowed read-only outcome of the feasibility budget, not a finding that
interactive attachment is impossible.

The next bounded construction must establish:

1. An organization-admitted actor binding distinct from a pane label, including
   how an unmanaged inherited shell can qualify and how its changes invalidate it.
2. A streaming bootstrap preserving terminal state without a whole-session
   content subscription. tmux control mode's default stream covers every pane in
   the session; its `no-output` flag suppresses all of them. A per-pane output
   design must handle new siblings and replacement without disclosure.
3. A final-delivery fence serialized with binding invalidation and expiry,
   including queued paste and replacement. A preflight process check followed
   by an unrelated `send-keys` command does not establish this property.
4. Native caller admission that excludes background/model callers, explicit
   treatment of same-user automation, one writable app owner, and an honest
   external-client coexistence/resize policy.

Only after those mechanisms pass the controlled fixtures does an interactive
trial make sense. A working-day trial and permanent promotion are separate
evidence stages. No test here establishes Claude/Codex interaction, sleep
recovery, accepted business outcomes or 24/7 availability.
