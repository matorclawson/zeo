# RT bootstrap recovery, 2026-10-03

This is an Operator-authorized bootstrap takeover, not runtime admission. Rod
exited Claude session `674a48d0-3799-4979-a5a0-4640538543f4` and withdrew its
write authority. Recorded PID 2488 (October 1, 11:25:41) was absent on repeated
inspection. Its terminal shell 1622 was idle; the RT process and open-file scan
found no surviving associated writer or gate/test job. The independent recovery
workspace is owned by Codex. LEDGER's separate session and original worktrees
retain their ownership. No original checkout or sealed backup is modified.

## Reconciled evidence

The sealed preservation set is
`/Volumes/AIPEMedia1/code/zeo-recovery-20261003/backups/20261003T034740Z`.
RT's initial recovery head is `51bb677e8a3a8e4fec48411ed442bc1c5168fb21`.
It already contains LEDGER's message-log commits through
`660d8667025bd9a010b150200bc07e53bc2a78fd`. The remaining four commits through
`63aff313f0effc4d8683889b73a31ec9da572d4e` supply the bound CLI/socket route,
runtime locator and revised recovery contract/test. They are integrated from
preserved Git objects. The two Operator-channel commits through
`cfd88d337d4acc6f095a6b1b006ab9cadb0c2f16` are also integrated; conflict
resolution retains RT's launched-Architect relay locator while removing the
superseded Operator act from zeo.sock.

Read-only remote ref readback on October 3 established:

| Runtime ref | Remote head | Retained gate evidence |
|---|---|---|
| main | `d7589a71d05c85da9b16605b59a98e88311372ce` | verified comparison base, not new candidate qualification |
| principal/operator-channel-acts-20261002 | `cfd88d337d4acc6f095a6b1b006ab9cadb0c2f16` | full gate 0; local publication receipt and remote readback |
| zeo-ledger/msg-4 | `660d8667025bd9a010b150200bc07e53bc2a78fd` | full gate 2, after Go tests passed |
| zeo-ledger/msg-5 | `63aff313f0effc4d8683889b73a31ec9da572d4e` | full gate 2, after Go tests passed |

RT's retained amsock gate tested `0654c6389a21d2f6b809c91a289587fbba9ad39c`,
despite its directory name, and does not qualify the later `51bb677e` comment
commit or this combined candidate. LEDGER's records-repository integration gate
passed at `c0ea040b82b97539c92a3b41b9b463232081a962`; that is a different
repository and does not qualify runtime changes. A provider usage limit and
the outer gate-chain exit 0 are neither completion nor release evidence.

## Gate repair

The preserved v5 runner initialized an empty checkout and fetched only the
candidate commit. The default release comparison `origin/main` did not exist,
so Git returned 128 and make returned 2. The Go tests preceding that failure
did not make either LEDGER release gate green.

`scripts/run-recovery-gate-v1.sh` makes an independent exact-head local copy,
requires the separately verified main object and ancestor relationship, and
runs the unchanged complete `gmake verify` with `RELEASE_BASE` pinned to
`d7589a71d05c85da9b16605b59a98e88311372ce`. This pin agrees with both preserved
RT/LEDGER refs and the current remote readback. It never substitutes candidate
HEAD or skips the fragment check. A regression proves that a missing ref fails,
an explicit valid base still rejects a public change without a fragment, and
the fragment restores success. Logs retain actual exit and tested head.

Heavy verification requires the shared
`dt-host-lock@3dee9416a9a89f4e74ca8157ea98e432b9c6cd1d` bundle, SHA-256
`17b22d88d9577306d41e0911f918b6cc6f363aaed8402c14a7e1752e9162a2c4`, with
five-minute admission load 0.67 per core and its existing default shared lock.
There is no lock skip or alternate lock directory. Execution files and Go cache
use `/Volumes/ZeoWork/tmp/`; candidate copies and reports use the external code
volume. The runner performs no network fetch or original-worktree writes.

## Small integration

The supervisor connects the existing durable relay inbox to lifecycle managed
turns. Command identity includes organization, endpoint, generation, holder and
post. The first command persists its deadlines; retries retain it, even if its
provider result is held, expired or uncertain. Admission and first injection
independently verify the current authoritative Architect, named message context,
bound holder, pending obligation and completed recovery. Message bodies remain
untrusted data. No unrelated command completion is required to queue a message.

Provider acceptance is separate from message acknowledgement and response.
The actor reads, acknowledges and answers through existing authenticated
`architect.message.*` socket methods; the CLI never falls back to relay writes
for a bound actor. A supervisor sweep records an overdue acknowledgement after
the retained ten-minute deadline for delivered work, or an overdue answer after
thirty minutes for any outstanding work, in the message's durable status. It
does not reinject an accepted turn or restart a silent live actor. These are
bounded initial observation deadlines, not a full business-disposition policy.

The existing enrolled Operator restart capability or process-gone recovery
proof remains the authority to replace a generation. Reconciliation preserves
open obligations before permitting a new generation's command. Retired process
trees cannot read, post, acknowledge or answer as their successor. Answer
operation identities prevent duplicate logical responses. Tests exercise real
managed subprocess delivery through the Unix socket, persisted ack and answer,
reopening the command store, silent actor observation, capability-authorized
replacement and a surviving predecessor child that is fenced from every method.

This candidate is for review and local verification. Publication, merge,
deployment, production restart and runtime admission require separate authority.

A request interrupted after `Store.PutCommand` but before its first event is
visible as `REQUEST_RECORDED`, with no invented journal event or delivery claim.
Normal command supervision re-enters the existing admission path, preserving
its identity and deadlines and rechecking current authority before dispatch.
Only an empty journal or its sole recorded-request event can qualify, with no
provider evidence or unknown command artifacts. Broken journals and contradictory
evidence remain unresolved. A possibly injected `CONTROL_DISPATCHING` command
retains the existing hold behavior; missing injection evidence is never retry
authority. Census failures are reported by the message supervisor.

The follow-up regression reopens both stores and runs the normal bounded
message/command supervisor tasks. It checks interrupted and later inbox requests
alongside an already admitted independent command. Another test reopens the
overdue store with a later clock and verifies that repeated observations retain
their first timestamps. A controlled scheduling test pauses dispatch after its
runtime authority check, then acknowledges, restarts and answers through the
successor: the real driver's generation fence refuses the paused stale dispatch,
and reply retries retain one logical response.

Admission proof inspects the complete journal directory, including entries the
ordinary event reader ignores. Only regular canonical event files qualify;
unknown files, directories in place of events and redirected journals remain
unresolved. If a recorded-state cache exists beside the sole first event, it must
be readable and agree with that event's schema, command, state and timestamp.
A missing cache after the durable first event is a valid interrupted projection
write; a present but unreadable or contradictory cache is not absence of evidence.
No cached dispatch state, missing injection receipt or damaged journal authorizes
a provider retry.
