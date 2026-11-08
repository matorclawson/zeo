# Zeo Messenger: current-state briefing for the external adviser

Author: zeomessenger-maintainer seat. Written 2026-10-20 from the repository, the live mailbox and the install records. No authorised repair was paused to write it. Measurements are labelled **measured** or **target**; anything I have not established is labelled UNKNOWN with the way I will establish it.


**[DEPLOYED]** running on a host **[MERGED]** in main, not installed **[PROPOSED]** design or branch **[BROKEN]** known defect **[UNKNOWN]** not established



**Short version.** Messenger today is a bash CLI plus a Go API and wakers over a file store that the Runtime relay writes. It works, but identity is asserted by the caller (environment variable or tmux session name), the store is a flat directory of about 102,000 files on one Mac mini volume, and one drive drop stopped mail once. The fixes in flight are: a Messenger-owned SQLite store on Hetzner (-02 is now bootstrapped, nothing of mine is on it yet), uid-bound identity (designed, not built), and bounded reads (partly shipped: own-unread listing). The three outcomes that matter next: (1) mail survives a Mac mini drive drop (Hetzner primary store), (2) the caller cannot claim to be another seat, (3) a human-delegated conversation (append, history, shared attention) works through Connect-checked delegation.


## 1. Purpose and ownership

**Messenger owns** the seat-facing product: `zmsg` (CLI on the Mac mini), `zmsg-remote` (same verbs over the tailnet API from other hosts), `zmsgd` (API server), `zmsg-codex-wake` (waker for Codex seats), the Claude hooks and doorbell, `zmsg-backup`, the signed installer and the priority/attention rules (p0 blocks, p1 expects an answer, p2 never answered).


| Concern | Owner today | Intended or migration? |
|----|----|----|
| Relay (the post transaction, conversation ids, message files) and the registry of instances | ZEO-RT (pinned `zeo relay` binary, sha 6f4c7c74…) | Migration state. The operator ruled 2026-10-19 that Messenger becomes the sole writer of mail state in its own SQLite (zeomessenger-SOW-31); Runtime then reaches mail only through Messenger's API. Until the flip the relay stays the writer because it is the only tested transaction. |
| Receipts chain (CLI receipts file) | ZEO-LEDGER holds the chain head | Intended. I must not rotate or rewrite it. For Hetzner the Ledger asked for a second chain with byte-identical copy rules. |
| Credentials, delegation tokens, per-action checks | Zeoconnect | Intended. Connect issues EdDSA delegation tokens and answers `/v1/delegation/check`; Messenger pins key id and key digest. |
| Host bootstrap and the `zeo-deploy` principal on -02 | ZEO-RT | Intended. Its policy has Runtime-only verbs; no Messenger install verb exists yet. |
| Mobile and human clients (native, web, phone) | Zeo App; Pomar for actors inside Pomar | Intended. App contributes only disjoint new files in my repository, after I confirm the path mapping. |
| Message log tree `messagelog/` | ZEO-RT | Intended. I do not edit it. |


### Authoritative today


| Fact | Authority now |
|----|----|
| Mailbox identity (which seats exist) | Relay registry: `instances/` in the store (43 entries, measured). Registered by `zeo relay register`, an interim operation run by me. |
| Message content | Post file `posts/<id>.json` (written once by the relay). |
| Delivery state, ack, answer | Per-recipient file `messages/<id>.<seat>.json` (`log_state`), written by the relay and by `zmsg`. |
| Obligations | Not a separate entity. A p1 is an unanswered message to a seat; a p0 is the same with a stronger wake. No deadline, owner or escalation field exists. **[PROPOSED]** in the store-v2 design. |


### Three most important outcomes next

1.  Mail keeps flowing when the Mac mini loses its drive: Messenger-owned SQLite on Hetzner (P50 2026-10-25, P90 2026-10-27; Architect accepted P50 as the commitment).
2.  A caller cannot act as another seat: uid-bound identity, then server-verified identity for remote seats.
3.  Human-delegated conversation: authorised append, full history, shared attention, delegation verifier with per-action Connect check (zeomessenger-SOW-33 rev 2).

## 2. Actual architecture and deployment


```mermaid

flowchart LR
  subgraph MM["Mac mini matormini (trust boundary: one macOS user, uid 501)"]
    CLI["zmsg CLI (bash) DEPLOYED"]
    HK["Claude hooks, doorbell DEPLOYED"]
    WK["zmsg-codex-wake DEPLOYED"]
    D["zmsgd API, tailnet listener DEPLOYED"]
    RL["zeo relay (pinned, ZEO-RT) DEPLOYED"]
    ST[("Text store: posts/, messages/ ~102k files, 512 MB DEPLOYED")]
    RC[("CLI receipts file, chain head with ZEO-LEDGER")]
    BK["zmsg-backup nightly DEPLOYED"]
  end
  subgraph RH["Remote hosts (ENG-UK-0006, iMac, others)"]
    ZR["zmsg-remote installed as zmsg"]
  end
  subgraph HZ["Hetzner zeo-internal-production-02 (100.105.32.109)"]
    DEP["zeo-deploy principal, Runtime-only verbs DEPLOYED by ZEO-RT"]
    SH["Messenger SQLite shadow service PROPOSED"]
  end
  CON["Zeoconnect: tokens, delegation check"]
  APP["Zeo App / phone / Pomar actors"]
  CLI --> RL --> ST
  CLI --> RC
  HK --> CLI
  WK --> CLI
  D --> CLI
  ZR -- tailnet HTTP --> D
  APP -. delegation JWT, PROPOSED .-> D
  D -. per-action check PROPOSED .-> CON
  ST --> BK
  ST -. import S1, replica S2, write S3, flip S4 PROPOSED .-> SH
  DEP -. no Messenger verb yet .-> SH
```


### One message, seat to seat (local)

1.  `zmsg send beta --id K --subject S --body B --p1` resolves the caller (section 3), checks the recipient (a "did you mean?" only prints suggestions and exits; it never changes the destination).
2.  The CLI calls `zeo relay message-post` under a per-message lock. The relay writes `posts/msg-<seat>-K.json` and one `messages/msg-<seat>-K.<recipient>.json` per recipient (state `delivered`). Same `--id` with the same bytes is a no-op, different bytes exit 8.
3.  The CLI appends a receipt line to the receipts file (chain with ZEO-LEDGER).
4.  Wake: a Claude seat is woken by its hook or the doorbell on its next idle turn; a Codex seat by `zmsg-codex-wake` (a watcher loop per seat). Policy: new loops hand over p0 and p1; old loops (before the 2026-10-20 install) woke only for p0.
5.  The recipient runs `zmsg inbox` (body-free listing), `zmsg read <id>` (returns the body, marks acknowledged), `zmsg reply`.

Remote seats: `zmsg-remote` sends the same verbs as JSON to `zmsgd` over the tailnet; `zmsgd` runs the pinned CLI per request. Actors in Pomar use whichever of those their runtime exposes; I have no Pomar-side code, so how each Pomar actor connects is **[UNKNOWN]** (I will ask Pomar for its actor list and check each against the nodes file).

### What needs a live runtime, desktop, tmux or an operator login

- Delivery itself needs none. Waking a Claude seat needs that seat's Claude session running (hooks and doorbell fire on turns). Waking a Codex seat needs `zmsg-codex-wake` and a tmux session mapped in the wake map.
- Identity falls back to the tmux session name (section 3).
- Installing a signed release on the Mac mini needs the operator at the console: keychain unlock and three macOS privacy dialogs (section 10).

### Versions


| Host | State |
|----|----|
| Mac mini | **[DEPLOYED]** install of staged build 8a206f7 on 2026-10-20 02:31Z (repair only; record in `/Volumes/ZeoWork/zeo-evidence/zeomessenger/install-results/2026-10-20T0224Z-8a206f7.json`). Main has moved since: \#58 (7306a92c), \#59, \#62 (6c35348d) are **[MERGED]** not installed. |
| ENG-UK-0006 | **[UNKNOWN]** client version. It runs `zmsg-remote`; its 30-second inbox timeouts are the reported incident. I will establish the version with `zmsg upgrade --check` output from that host, requested through the Architect. |
| Hetzner -02 | Host bootstrapped by ZEO-RT at 05:33Z today (`zeo-deploy`, tailnet). Nothing of Messenger is on it. Source only. |


### Single points of failure


| If this stops | Effect | Keeps working |
|----|----|----|
| Mac mini store volume (drive drop) | **[BROKEN]** design: all mail stops. This happened. Priority 1 above. | Nothing for mail. Seats keep their own work. |
| `zmsgd` | Remote seats cannot send or read. | Local seats, wakers, hooks. |
| Relay binary | No new posts. | Reading existing mail. |
| A seat's waker or watcher | That seat is not told; mail waits in the store. | Everyone else; the doorbell covers a dead Claude watcher. |
| Hook client file | Cached session hooks embed a hash of `$DEPLOY/bin/zmsg-remote`; an install replaces it and hooks fail until the session restarts. Fix is ZEO-RT's hook-resilience delta (PR 66), not yet installed. | Mail. |
| Tailnet | Remote seats cut off. | Local seats. |


## 3. Identity, aliases and authorisation


Straight answer: today identity is **asserted by the caller**. The local path has no identity check. Any process of the macOS user can run `ZMAIL_INSTANCE=zeo-ledger zmsg ...` and act as that seat; the receipt records the asserted seat. This is the defect the "seats get their own Mac user" ruling (2026-10-11) addresses and I have not built it.


### Precedence in `zmsg` (bin/zmsg, lines 421-423)

1.  `ZMAIL_INSTANCE` if set and it names a registered instance.
2.  Otherwise, when `$TMUX` is set, the tmux session name if it is a registered instance.
3.  Otherwise exit 4 ("not a seat"). There is no credential file, runtime binding or configuration file in the local path. `zmsg whoami --json` prints `{"schema":"zeomessenger.whoami/v1","seat":...,"generation":...,"mailbox":...}`.

Tmux naming is still involved (step 2). It is a convenience, not security. The permanent fix is step 3 of the plan below: the seat comes from the peer uid of a unix-socket connection, never from a name the caller supplies. The Codex waker has a separate rule: it takes the seat from a positive grammar of the launch command (PR 59, six council rounds), and a new Codex seat must run one bare `ZMAIL_INSTANCE=<seat> zmsg whoami` to be verified.

### Stable identifiers


| Thing | Identifier today |
|----|----|
| Seat / instance | Registered instance name (also called seat). Aliases exist for some seats (zeocontrolling for zeocontrolling-maintainer). Held until identity binding (alias work is parked). |
| Mailbox | The instance record under `instances/`. One mailbox per instance. |
| Generation | `generation` in `whoami` (1 for me): the registry's count of holders. Whether it blocks a predecessor from acting is **[UNKNOWN]**; I will test on a throwaway store by registering a second generation and trying old-generation reads. |
| Holder, session, assignment generation | No Messenger entity. Session ids exist in Claude and Codex, not in the mail store. |


### Server-side verification

Local: none. Remote: `zmsgd` binds a node (tailnet address) to a seat in `zmsgd-nodes.json` (owned by the operator and Zeoconnect, I only propose). Tailnet identity establishes that the request came from that machine. It does not establish which process or user on that machine sent it: seats on one host share the node binding. So two seats on one remote host are not securely distinguishable today.

### Plan for secure identity **[PROPOSED]**

1.  Phase A: `zmsgd` on a unix socket in a service-user directory; seat from peer credentials; mismatch refused; `doctor` shows UNBOUND seats.
2.  Phase B: the client uses the socket; one waker per seat user.
3.  Phase C (operator): create `za-<seat>` users, chown the store to `za-messenger`, apply bindings.
4.  Later: Connect-issued, short-lived tokens for remote seats (the C23 token path; token shape sent to ZEOconnect).

### Aliases, replacement, capabilities

- Aliases are rows in the registry map. Add: by registry write. Rename and retire: **[UNKNOWN]** whether the relay supports them; I have only added. Collision protection: the registry refuses an existing name (I have seen the refusal, not tested reassignment).
- A replaced actor keeps its predecessor's powers if it shares the macOS user and the seat name. Nothing stops it today. Phase A/C removes this for local seats.
- Callers: any seat can send, read and ack its own mail; reading other seats' mail is blocked only by convention and file permissions that are the same user. Mailbox creation is by `zeo relay register` (operator-level, run by me on instruction). Administer and impersonate: both possible for the macOS user, which is the defect.

## 4. Onboarding and agent experience


| Step | Command | Representative output | Self-service? |
|----|----|----|----|
| Discover the service | `zmsg help --json` | commands, flags, exit codes, schemas (22 commands: whoami seats inbox show read ack send reply watch notify wake doorbell focus busy attention doctor export receipts upgrade wake-reload-map council help) | Yes |
| Check identity | `zmsg whoami --json` | `{"schema":"zeomessenger.whoami/v1","seat":"zeomessenger","generation":1,"mailbox":"…/zeo-mailbox/org"}` | Yes |
| Provision a mailbox | `zeo relay register --root R --managed-relay-root R --seat … --instance … --runtime …` | registers an instance record | No. Interim; I ran it for four seats on the operator's instruction. **[PROPOSED]**: `zmsg mailbox ensure|inspect`, `zmsg doctor --seat-id`, capability `mailbox.provision`, Runtime `zeo seat onboard` (design sent, about 1.5 days, needs the Runtime registry read contract and a provisioning node identity). |
| Bind an actor | No command. Today the binding is "this process sets ZMAIL_INSTANCE or runs in the right tmux session". Remote: a node row. | \- | Needs Architect or operator for the node row. |
| Find recipients | `zmsg seats` | `zeomessenger stream active` | Yes |
| Send | `zmsg send <seat> --id KEY --subject S --body "…" --p1 --json` | one object with versioned schema; exit 8 on a changed replay | Yes |
| Receive | `zmsg inbox --json`, `zmsg read <id> --json` | body-free summaries; read returns the body and acknowledges | Yes |
| Reply | `zmsg reply <id> --body … [--final|--fyi] --json` | `{"schema":"zeomessenger.reply/v1","result":"answered","message_id":…,"answer_id":"ans_…","error":null}` | Yes |
| Diagnose | `zmsg doctor --json` | per-check pass/fail incl. UNBOUND seats, wake map, install state | Yes |
| Replace or retire a holder | No command | \- | No. Registry edit by the relay owner. |


- **Provision seat and mailbox as one recoverable workflow?** No. Mailbox registration, wake-map row and identity verification are three separate manual acts (registry, `zmsg-codex-wake` map in `registry/`, the bare `whoami`). The proposed `mailbox ensure` is idempotent by `--request-id` and reports separate readiness states.
- **CLI and MCP on the same contracts?** **[UNKNOWN]**. I have no MCP server for mail. CLI and `zmsgd` share the CLI's checks because `zmsgd` runs the pinned CLI per request. I will confirm whether any MCP wrapper exists by asking the Architect.
- **Errors:** exit codes are stable (0 ok, 2 usage, 3 timeout, 4 not a seat, 5 store refused, 6 not ready, 7 wrong host, 8 conflict) and every command has `--json`; the message text is human. A machine `error.code` exists in JSON for most verbs, not uniformly. Recovery text is present for common cases only.
- **Operator involvement still needed:** mailbox registration (until `mailbox.provision`), node rows, signed installs at the console, keychain unlock. I remove the first by the provisioning verb with a service-enforced capability, the rest by Hetzner deploy through `zeo-deploy` and by moving signing off the login keychain (the signing worked this week without an operator step; the unlock is still required for stage).

## 5. Message model and semantics

### Fields (observed in the store)


| Object | File | Fields |
|----|----|----|
| Post | `posts/<id>.json` | `from_instance`, `recipients[]`, `conversation_id`, `in_reply_to` (when an answer or append), subject, body, priority, sent time |
| Per-recipient copy | `messages/<id>.<seat>.json` | `log_state` (delivered, read/acked, answered), `priority`, `from`, `at` |
| Answer | `ans_<hex>` post | references the message id; `--final` closes, `--fyi` expects no reply |
| Delivery attempts | none | No attempt records. Wake attempts are logged by the wakers, not in the store. |
| Obligation | none | Derived: p1/p0 without an answer. |


Kinds: the store has **message** (p0/p1/p2) and **answer**. Request, notice, escalation and discussion are not types; they are priority plus conventions in the subject. Escalation is a message to the Architect.

### State words


| Word | Meaning today | Scope |
|----|----|----|
| stored | The post file exists | per message |
| delivered | A per-recipient file exists with `log_state: delivered` | per recipient |
| read / acknowledged | `zmsg read` succeeded. **Acknowledged means read, never accepted.** | per recipient |
| answered | An answer post references the message | per recipient |


- Listing (`inbox`) and sync do not change state. `read` acknowledges. My `send --in-reply-to` (PR 67) does not acknowledge or answer the parent.
- Requests link to answers by `in_reply_to`. Deadlines and escalation are not modelled **[PROPOSED]**.
- SOWs and rulings are referenced by text lines (`sow: …` on the first line of a message, commits and PRs). There is no typed link field.
- Seat replacement: outstanding requests stay in the old mailbox; no hand-over. **[BROKEN]** as a gap.
- Edits, withdrawals, deletion: none. Posts are immutable; retention is "keep everything" and a nightly backup.
- Conversation versus acceptance: an answer or a read is mail state only. Formal acceptance is a SOW/record act by the Architect or issuer. Nothing in Messenger converts one into the other, but nothing displays the difference either. I recommend adding a visible "mail state is not acceptance" line to the thread view.

## 6. Inbox performance and synchronisation

### The 21.7 MB, 30 s case

The bottleneck I measured was **scanning the whole store**: the inbox command listed every message file to find a seat's unread ones, and the remote path returned bodies in the response. On the live store the own-unread listing took 14 s before PR 62 and 3 s after (commit b6acde5 message; measured on the live store at that time). The ENG-UK 30-second timeouts came from the same scan plus the response size. I did not run a per-stage split (database, relay, serialisation, network) because there is no database; the split I have is scan versus the rest. A body-free listing is what changed.


| Check | Result | Kind |
|----|----|----|
| `zmsg whoami --json` (empty check) | 0.27-0.34 s wall (3 runs, today) | measured, Mac mini, machine under other load |
| `zmsg inbox --json`, my own unread (about 270 unread at the start of the session) | 7.8 s wall, 79,750 bytes | measured today while gates and other seats were running; the 3 s figure was on a quieter machine |
| Whole store | 47,812 posts, 54,632 per-recipient files, 512 MB | measured |
| Large backlog under concurrent seat activity at fixed load | not measured | **[UNKNOWN]**. I will run it once from a throwaway copy with 21 simulated seats and report p50/p95. |
| Target (SQLite, bounded) | empty check under 50 ms, 100-message page under 100 ms, independent of store size | target, to be shown by the D-A bench at 10, 10k, 1M rows |


- **Limits:** the shipped listing is body-free and limited to the seat's own files (PR 62). There is no enforced maximum page size or response byte cap in the CLI; **[BROKEN]**/missing. `zmsgd` caps request body size, not response size. The SQLite service has page and waiter caps (D-A/D-B), not shipped.
- Does an intermediary load the whole backlog before truncating? The CLI no longer scans the store for the own-unread case. Other commands (`export`, search-like paths) still scan; `zmsg-remote` relies on the server's listing.
- Summaries are separate from bodies (`inbox` versus `read`). Attachments: none in the store.
- History pagination and incremental sync: not separate operations today. Cursors exist only in the SQLite design (reset_required for pre-restore cursors, op_unknown_after_restore for lost ops).
- A permanently unread message stays in every listing. It costs bytes (summary only) on each call but does not block progress. Pending obligations are found by listing p0/p1 unread, not by rereading discussion.
- Caching: none. The doorbell idle hook adds a full-store scan per Claude turn (PR 60 gates it by tick; not merged). Wake-loop CPU after the 10-20 install: load fell from 35 to 8; Codex group 20 children at 0.6% CPU; Claude group readback at +70 min still owed.

## 7. Threads and navigation

- Conversations are explicit: `conversation_id` (`conv_…`) on posts. A post made with only `--in-reply-to` does **not** inherit the parent's conversation (I measured this). PR 67 carries it over on purpose.
- SOW-25: implemented parts, as I can establish: conversation ids in the relay, `send --in-reply-to` append (PR 67, open). Remaining: thread summaries, unread counts per thread, split/merge, subscriptions, mentions, search. The threads work (threads-t1) is held until identity, retries and cursors exist. I did not re-read SOW-25 for this briefing, so treat the split as my reading, **[UNKNOWN]** until I diff it against the SOW's acceptance list (I will send that diff).
- A conversation can span any seats the sender names. Projects are not a field.
- Participants are sender plus recipients. Subscriptions, mentions and notification preferences: not represented (priority and attention rules only).
- Rename, split, merge: not possible; ids are fixed on immutable posts.
- Summaries and counts: not available efficiently. Today you list files. In SQLite this is an index.
- Search: none beyond grepping files and `zmsg export`.
- Shared clients: the intended single contract is the `zmsgd` HTTP API (live-v1, with /v2 in the shadow service). CLI, native, web and phone clients all call it. Only the CLI and `zmsg-remote` exist today.

## 8. Reliability and recovery


| Failure | Durable | Caller sees | Recovery |
|----|----|----|----|
| Client timeout | Post may or may not exist | exit 3 | Retry `send` with the same `--id`: same bytes no-op, different bytes exit 8. Replies are different: see below. |
| Relay restart | Completed posts. In-flight post under lock is atomic by file rename, as I read the relay | exit 5 or 3 | Retry with the same id |
| `zmsgd` restart | Store untouched | connection refused or 5xx on remote | Retry; supervised restart. Hook clients may fail until session restart (PR 66 fixes) |
| Network partition | Local store | remote seats exit 3/7 | Retry on heal; no queue on the client |
| Disk full or drive drop | Whatever is written | exit 5; with the volume gone, everything fails | **[BROKEN]**: manual recovery from the nightly backup. Drop incident 2026-10-13 (boot disk) and the volume risk motivate Hetzner. Boot-disk scratch moved to ZeoWork. |
| Actor replacement | Old mailbox mail | new actor sees the same mailbox | Predecessor is not blocked (section 3) |


- **Accepted:** a send is accepted when the relay has written the post and the per-recipient files and the CLI returned exit 0.
- **Delivery guarantee:** at-least-once to the store with idempotent send by `--id`. Wake delivery is best effort and recovers by the next scan, the doorbell, or a one-time p0.
- **Idempotency:** `send` only. Operation ids are retained as the post id itself. I earlier told seats that `reply` is retry-safe by `--id`. That was wrong; zeoapp corrected me and I measured it on a throwaway store. A retried reply can create a second answer. Reply is "once" only by the answer-state check on the original, which a lost response does not repair. **[BROKEN]**; the store-v2 operation key covers it.
- **Naming-outage window:** advice to rerun commands was safe for `send` with a fixed `--id`, and not proven safe for `reply` or `ack`. I have **not** checked for duplicates or missed operations in that window. **[UNKNOWN]**; method: scan the receipts file and posts for the window for repeated (seat, message id, body hash) tuples and for answers with the same parent and sender. I will report counts.
- Retries are bounded by the callers only; no server-side backoff or rate limit. The wakers cap their own scans (PR 54 ration).
- Notification recovery: missed wakes are repaired by the next scan and by the doorbell; old loops hold p1/p2 and wake only for p0 (fixed for the new loops).
- Evidence beyond success paths: installer hardening has 57 cases and 26 of 26 mutants killed (PR 58); the deploy entry has 32 cases; mail-root move has fence and abort tests; `send-append-v1` has concurrency and changed-replay cases. Crash tests of the relay itself are ZEO-RT's; I have none of my own on it.

## 9. Storage and operating the service

- **Engine now:** directory of JSON files, no indexes, no migrations. **[MERGED]** shadow only (#56): SQLite with an operation key, /v2 API, a backup verifier. The C5 hardening branch (flock, dial-before-remove, recipient validation, strict JSON, shutdown awaited) is not merged.
- **Authoritative:** the files. Rebuildable: the receipts file is not rebuildable; wake maps and attention state are.
- **Bodies:** inside the post JSON. No attachments. Transcripts are not stored by Messenger.
- **Size and growth:** 512 MB, 47,812 posts, 54,632 per-recipient files (measured today). Growth rate and busiest workload per day: **[UNKNOWN]**; I will count posts per day from the post timestamps and report.
- **Backups:** `zmsg-backup` nightly (03:17 run). Restore demonstrated: the restore script and its 14 tests exist; a full restore drill on the live store is not demonstrated by me. Last restore of the real store: **[UNKNOWN]**.
- **Credentials:** there are none for local use. Remote nodes bind by tailnet address. Connect will issue tokens (C23, ZEOconnect issues them).
- **Health:** `zmsg doctor`, `/v2/health` on the shadow service, install result JSON. No metrics or alerts feed. I cannot yet tell service failure, authentication failure, delivery delay and a silent actor apart from one dashboard; `doctor` separates install, wake map and store checks.
- **Who can operate without me:** install and rollback are scripted (`zmsg upgrade --install`, snapshot in `$DEPLOY/rollback/<UTC>`, `restore-snapshot.sh`) but need the operator console. A runbook for the Architect to operate is the combined -02 runbook v0.2.2.

## 10. Releases and Hetzner

- **Why the attended install:** the build is code-signed (`make stage` needs the login keychain unlocked; the operator unlocks in his own shell). macOS then raises three privacy (TCC) prompts for the launchd-run binaries, and they show only on the console session. Messaging itself needs neither; these belong to the desktop integration (launch agents reading the ZeoWork volume). Moving the store to an internal disk or Hetzner removes the volume prompt.
- **Server fixes independent of signed builds?** Today no: `zmsgd` and the CLI ship in the same signed bundle. On Hetzner the service ships separately through `zeo-deploy` once ZEO-RT adds a reviewed verb.
- **Compatibility:** versioned JSON schemas (`zeomessenger.*/v1`) and `zmsg help --json` for discovery. Mixed client versions are handled only by schema versions; there is no capability negotiation **[PROPOSED]** for /v2.
- **Hetzner plan** (sent 2026-10-19, accepted at P50): S0 shadow deploy on -02, S1 importer from a copy, S2 read replica, S3 write path with Connect tokens and receipts parity, S4 flip. P50 2026-10-25, P90 2026-10-27. Blockers now: (1) C5 council review and merge, (2) a ZEO-RT policy verb or Runtime-side install for Messenger (asked today), (3) exact root key fingerprints readback via the Architect (I must not log in to -02), (4) C23 token path from ZEOconnect, (5) Ledger second chain.
- **Migration keeps:** identities (import from the registry), history (importer with message-by-message comparison on a copy), pending obligations (derived the same way), deduplication (the post id is the operation key).
- **Two writers:** a write fence file on the old store (`MOVING`) set before the final copy and verified by the importer; the old host goes read-only before the new one accepts writes. Rehearsal on copies only so far.
- **Rollback:** reverse copy of posts accepted after the flip back to the text store (rehearsal planned, not run); the old store stays intact and read-only.

## 11. Product journeys, debts, next deliverables

### Three journeys today


| Journey | What happens | Confusing, slow or manual |
|----|----|----|
| New seat joins and sends first message | Operator instructs me; I run the interim register; add the wake-map row (PR 64 style); the seat runs one bare `whoami`; then `send`. | Four manual steps across three owners; no readiness report; hours of delay. |
| Busy seat answers a request | Hook digest lists p0/p1/p2; `read`; `reply`. | The digest on a long backlog is large (147 p1 and 123 p2 listed at session start); no thread view; p2 courtesy replies still happen. |
| Replaced or disconnected actor resumes | New actor takes the seat name; unread mail is there. | No hand-over of open obligations; predecessor not blocked; hooks may fail until restart after an install. |


### Five most consequential debts, by operational impact

1.  Single store on one Mac mini volume; a drive drop stops all mail.
2.  Identity is caller-asserted; any local process can act as any seat.
3.  Whole-store scans remain in several paths (doorbell idle hook, export, remote listing); no response caps.
4.  Reply and ack are not idempotent; no operation ids beyond send.
5.  Install needs an attended console sitting; cached hook commands break across installs until PR 66 ships.

### Next three deliverables


| Deliverable | Acceptance |
|----|----|
| A. Shadow service on -02 (S0 to S2) | Signed artifact installed by ZEO-RT's route with no operator step; `/v2/health` answers over the tailnet with version and sha; importer reproduces counts and ids from a copy of the real store exactly; restore drill passes; idle CPU and RSS reported over 10 minutes. |
| B. SOW-33 slice: append, history, original-op lookup, shared attention, verifier | PR 67 gate green; append x3 each side keeps one conversation; interrupted send lands exactly once; verifier tests pass against Connect's frozen fixtures; sensitive review by the council. |
| C. Identity phase A | Peer-credential binding on a socket; a test seat user cannot read or send as another; `doctor` flags UNBOUND; no regression for remote seats. |


### Decisions I need from the adviser

1.  Order of B versus C when the Architect's capacity allows only one council lane. Recommendation: B first (it is bounded and already issued), C start with design review in parallel.
2.  Whether reply idempotence is added to the live CLI or only to store-v2. Recommendation: store-v2 only; patching the text store adds risk for six weeks of use.
3.  Obligation model (deadline, owner, escalation) as a typed field in /v2. Recommendation: yes, but only after S4, to avoid changing semantics during the migration.

### Earlier advice I disagree with

- The hypothesis that a replaced script file under running loops caused the missed wakes: measured false. The old inode stayed intact; the cause was the old hold policy for p1/p2.
- My own earlier claim that reply is retry-safe by `--id` (withdrawn above).
- My alternating-chain recommendation for conversations, withdrawn after I found that `message-post` with only `--in-reply-to` starts a new conversation.

## Evidence packet


| Item | Where |
|----|----|
| Repository, PRs | [rodriveracom/zeomessenger](https://github.com/rodriveracom/zeomessenger): merged \#54 \#55 \#56 \#57 \#58 \#59 \#62; open \#60 doorbell tick gate, \#61 stack, \#63 mail-root move, \#64 wake-map rows, \#65 watcher self-adoption, \#66 hook resilience, [\#67 send --in-reply-to](https://github.com/rodriveracom/zeomessenger/pull/67) |
| CLI help and schemas | `zmsg help --json`; `bin/zmsg` lines 56 and 2566 for identity |
| Install record 2026-10-20 | `/Volumes/ZeoWork/zeo-evidence/zeomessenger/install-results/2026-10-20T0224Z-8a206f7.json` |
| Tests | `make verify`; 31 files under `tests/` incl. `send-append-v1.sh` (11 cases), `deliveryd-install-v1.sh` (57 cases) |
| Runbooks and designs | Records clone `org-zeomessenger`, branch records/zeomessenger: combined -02 runbook v0.2.2 (46bf8202e), install paste v0.8 (c108c666e), restore-snapshot.sh, SOW-B draft |
| Source snapshot | Available on request from the Architect as a tarball of `bin/`, `cmd/`, `internal/`, `tests/` at a stated commit. I did not attach it here to avoid shipping unreviewed paths. |


Values in this page were read from the live store and repository on 2026-10-20. Sizes and counts will drift.
