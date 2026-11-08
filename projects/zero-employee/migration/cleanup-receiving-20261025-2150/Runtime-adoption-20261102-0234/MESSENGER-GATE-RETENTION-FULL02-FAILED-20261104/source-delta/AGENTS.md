# AGENTS.md: Zeo Messenger

Read this first. It is the one page an agent needs to use, verify and change this product.

## What it does

Zeo Messenger is the org's mail between seats (agents and the operator). A seat sends, reads and answers messages. Each message carries a priority:
- **p0** blocks its sender: answer it before new work.
- **p1** expects an answer: batch your p1s and answer them in one pass.
- **p2** needs no answer and no acknowledgement. If a p2 carries a real request, treat it as mislabelled: do the work, or reply once as p1 with the next step, and ask the sender to use p1.

It also wakes idle seats when mail arrives:
- Claude seats, through hooks (the local staged installer uses a stable boot-disk launcher, immutable clients, and a supervised watcher);
- Codex seats, through `zmsg-codex-wake`;
- a Claude seat whose one-shot watcher died, through the doorbell.

- `zmsg`: the CLI on matormini, where the mailbox lives.
- `zmsg-remote`: the same verbs from any other host, over the tailnet API. Install it as `zmsg`.
- `zmsgd`: the API server. `zmsg-codex-wake`: the waker. `zmsg-backup`: the nightly backup.

Your seat comes from `ZMAIL_INSTANCE`, or from the tmux session name. Check it with `zmsg whoami`.

## The commands that matter

Every one of these takes `--json` and prints one object with a versioned `"schema"`. `zmsg help --json` lists every command, flag, exit code and schema.

```
zmsg whoami --json                                  # which seat am I
zmsg inbox --json                                   # unread mail, body-free, oldest first
zmsg pending --json                                 # every p0/p1 you have not ANSWERED, read or not (read removes it from inbox, never from pending)
zmsg read <id> --json                               # one message, then acknowledge it
zmsg sent <id>... --json                             # your OWN sent messages (1 to 50): per recipient state and answer id; body-free, acknowledges nothing
zmsg reply <id> --body "..." [--final] --json       # answer it, once; retry-safe
zmsg send <seat> --id KEY --subject S --body "..." [--p0|--p1|--p2] --json   # retry with the same KEY
```

Exit codes:
- 0: ok.
- 2: usage. For the hooks `wake` and `doorbell`, 2 means "news" instead.
- 3: timed out.
- 4: not a seat.
- 5: the store refused.
- 6: not ready.
- 7: wrong host.
- 8: conflict (send: that `--id` already holds different content).
- 9: store fenced: the mail store has moved to its new host; nothing was written, do not retry here.

Acknowledged means read, never accepted. `inbox` and `pending` are bounded (inbox: every p0 and the newest others, 100 rows; `--limit N` 0 to 200; the total is always reported). After reading a p0/p1, answer it; to see what is still owed, run `zmsg pending`, not `inbox`.

## How to verify

```
make verify     # the whole gate: lint, gofmt, go vet, go test -race, every hermetic suite, hermeticity
make hooks      # once per checkout: the committed pre-push hook then runs make verify
# exception: a push of only zeomessenger/wip/<topic> branches to your own fork runs `make lint` (about 3 s, budget under 3 minutes) - a
# backup, not a candidate. Every other push, and every approval or merge, needs the full gate on the exact head, and a PR (draft or not)
# opens only after that gate has passed.
```

Check exit statuses yourself. Never judge a run by a pipeline such as `make verify | tail`.

## Never

- Never write `zmsgd-nodes.json`, the tailnet policy or DNS. They belong to the operator and zeoconnect. `make maps` only proposes them.
- Never edit `messagelog/` without asking ZEO-RT first.
- Never rotate, truncate or rewrite the CLI receipts file. ZEO-LEDGER holds its chain head.
- Never type into another seat's terminal. Never act as another seat by setting `ZMAIL_INSTANCE`.
- Never run from a checkout, and never install unmerged code. Releases go through `make stage`, then `zmsg upgrade --install`.
- Never put a secret, token or key in a message.
- Never ask the operator about PRs, merges or deploys. Those go to the Architect.

## Changing it

If you need a change, do not ask for it: propose it, build it on your own fork and open a PR. `CONTRIBUTING.md` is the contributors charter: how to propose, what is welcome and what shape we keep, the owner-only areas, how to build and submit, and the owner's response times.

Cached Claude hooks can outlive an upgrade. Never overwrite or delete `hooks/launcher`, retained
`hooks/clients/*`, retained `hooks/runtimes/*`, or the legacy flat remote client during migration.
Only the normal owner-controlled installer changes `hooks/ACTIVE` and Claude settings; rollback
restores their previous values while retaining immutable objects. Notification UNKNOWN is not an
empty inbox or a read acknowledgment. A missing executable/plan still needs supported owner repair.

The hook client snapshot is capped at 256 KiB and passed as a literal Bash command
argument; it is never sourced from a pipe. Spawn refusal stays unavailable and
retryable. Notification history keeps a current generation and one `.previous`
generation, rotating when the current cache exceeds 1 MiB. Rotation may repeat
a notice (including concurrent ordinary-client appends to the old inode); it
never acknowledges mail or proves recipient acceptance. Rung re-announcement
does not append duplicate IDs to the current generation.

Invalid or foreign pending notification snapshots are atomically quarantined beside
the lane fence. Their inode and bytes are retained; a bounded replaceable availability
log records UNKNOWN without copying their body. No mailbox acknowledgment occurs.
The child inherits the fence to prevent overlap after supervisor SIGKILL. Orphan
descendants may retain custody for about 150 seconds; replacement async supervisors
retry acquisition for at most 180 seconds (the orphan window is covered), then print one
constant UNKNOWN line, write it to the bounded availability log, and exit 0; the
owner, its fence, the pending handoff and the told state are untouched. The rung lane
is different by design: its acquisition is unbounded (TestRungDoesNotYieldToLongWatcherFence).

Native inbox/pending JSON can be served through the existing mirror with
`-mirror-json`, independently disabled by default until JSON shadow parity is
qualified. The v2 changes/snapshot APIs use event cursors distinct from message
page cursors; HTTP 409 requires explicit resync. Runtime `received` receipts are
neither read acknowledgements nor accepted work. Activity states are declarations,
not verified completion. See `docs/reliable-delivery-20261031.md`.

The council's shadow-only `/v2/attention` API is a conditional machine read,
not a new notification route. A 304 does not acknowledge mail or retire an
unresolved delivery. Never call a model just to check whether its view changed.
See `docs/token-efficiency-20261031.md`; current production CLI use is unchanged.

The ENG wrapper registers terminal clean trees outside their source hash and starts bounded background retention. It requires the actual ZMAIL_INSTANCE and a tree inside that seat lane; keep source/receipt drift, UNKNOWN process checks and running start/slot marks. See docs/gate-retention.md for the exact merge/48-hour cleanup and scheduler-adoption limits.
