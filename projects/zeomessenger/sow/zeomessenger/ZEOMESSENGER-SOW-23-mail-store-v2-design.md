---
sow: zeomessenger
n: 23
rev: d
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-13
updated: 2026-10-13
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
implements: ZEOMESSENGER-SOW-19-export-v2-change-feed-design.md
requested_by: "the operator, 2026-10-13 about 12:55 UTC, relayed by the Architect as msg-architect-20261013T125319Z-9fecc5: 'is 41600 small files smart? why isn't mail a sqlite storage or other super fast storage? ... that on each host, we have an instance deployed and then they exchange them? ... how do top messengers like telegram do it? ... we are approaching 50k messages, at this rate, we will have millions of messages within a year. We need something much smarter.' The Architect: design first, the council reviews, PR 39 stays the stopgap."
cites: "docs/runtime-boundary-v1.md (the one-writer rule and the messagelog TransactionStore port); messagelog/transaction.go (Inbox lists every entry); ZEOMESSENGER-SOW-12 (attention/v1), SOW-18 (receipt hash chain), SOW-19 (export/v2 change feed); the seat-work-ledger design v7 (5437b599) for the sow/thread-sow fields this store must carry; PR 38 (hooks never block on a missing mailbox) and PR 39 (a watcher scans when told to)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: e4efbfe16
last_head_work_repo: 121ff34b
restaufwand: 21
spec: "Mail storage and delivery that stay fast at millions of messages: an indexed store on INTERNAL disk owned by one daemon per host, seats that SUBSCRIBE instead of scanning, hosts that exchange mail through a per-origin sequenced log, closed threads archived to cold storage, a one-time verified import of the existing files, and a measured load budget. Design only: nothing here installs, migrates or deletes anything."
done_when: "the council approves this design for these exact bytes with the questions in 'For the council' answered, and the first build PR (the store adapter plus a conformance suite that runs the existing messagelog tests against both the file store and the SQLite store) is open."
next_three_acts:
  - "me: PR S1 -- the SQLite TransactionStore adapter (pure Go, modernc.org/sqlite, the driver zero-employee and zeoarchitect already use), the dual-store conformance suite and the 1M/5M benchmark; S1 to S4 touch no live data (the council approved this at 13:01 UTC, ans_0a69fed98497ad57)"
  - "zeocouncil: the four corrections C1-C4 are now in the design below (host epoch, apply-time writer check, seat handoff with a home generation, copy-verify-delete archive with a disk floor); please confirm they close before S5 and S6"
  - "zeo-rt: the internal-disk budget and path, and whether Runtime's delivery adapter can read the store through the socket; the council's floor and alert (below) are conditions on whatever number you set"
ledger:
  - claim: the-scan-is-the-cost-and-it-is-in-the-code-not-in-the-disk
    state: FINDING
    commit: zeomessenger@121ff34b
    gate: "none - a measurement. zeo relay message-inbox timed twice on 2026-10-13: 0.56 s user + 0.59 s system, 114 percent of a core, 1.0 s elapsed; 22 wake loops each scanned every 10 s, up to 10 at once at about 100 percent each, load average 9 (msg-architect-20261013T110636Z-e772e3)"
    check: "messagelog/transaction.go Inbox() calls s.store.ListEntries() and filters in memory by to_instance and log_state, so every scan reads and parses EVERY entry (11,148 files) to find a handful. The USB drive makes it worse (it dropped off the bus at 11:16 UTC and every seat's mail failed) but is not the cause: the same scan on an internal disk would still be O(entries) per seat per poll."
  - claim: the-store-is-10k-messages-not-41k-and-the-growth-rate-is-about-2k-a-day
    state: FINDING
    commit: zeomessenger@121ff34b
    gate: "none - a count on 2026-10-13 12:55 UTC: posts/ 10,528 files, messages/ 11,148 entries (one per recipient), instances/ 24, 42,760 files in all, 92 MB"
    check: "The '41,603 files' in the request counts every file in the tree. The logical messages are the 10,528 posts; the 11,148 entries are their per-recipient copies. Average entry 3.2 KB (largest 160 KB), average post 1.9 KB. A 3,000-entry sample is 12 percent delivered (unread), 41 percent acknowledged (read, no answer), 46 percent answered, so the set a seat's wake loop cares about is the 12 percent, not the file count. At about 2,100 posts a day the store reaches about 0.8 million posts a year, and several million entries and files if the rate triples as the org grows; the operator's 'millions within a year' holds."
  - claim: the-internal-disk-is-almost-full-so-the-hot-store-needs-a-budget-and-the-archive-belongs-on-the-external-drive
    state: FINDING
    commit: zeomessenger@121ff34b
    gate: "none - df on 2026-10-13: /System/Volumes/Data 460 GiB, 426 GiB used, 13 GiB free, 98 percent"
    check: "Moving the mail to internal disk fixes the USB-bus outage but spends scarce space. The design therefore bounds the HOT store (open and recent mail) to a configured size and puts the COLD archive on ZeoWork, where an outage costs history search and not live mail. The current files already waste space: 21,676 small files hold about 55 MB of data and take about 94 MB on disk."
  - claim: one-daemon-per-host-owns-an-indexed-sqlite-store
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; the conformance suite in PR S1 is its proof"
    check: "SQLite in WAL mode with synchronous=FULL on an internal-disk path. Tables: posts, entries (one row per recipient, with log_state, log_ack_generation, conversation_id, in_reply_to, created_at, sow and thread_sow), answers, instances, an op log. Partial indexes: (to_instance, created_at) WHERE log_state='delivered' for the wake loop's set; (to_instance, log_state, created_at) for inbox; (conversation_id, created_at) for threads. A seat's digest is an indexed range read of the rows that changed, never a scan. The store implements the existing messagelog.TransactionStore port, so TransactionLog (post, fan-out, ack, answer, import, status, the interrupted-first-answer repair) is unchanged and the one-writer rule of docs/runtime-boundary-v1.md is kept: after cutover the SQLite store is the only writer, the old files are read-only."
  - claim: seats-subscribe-and-the-push-is-a-hint-not-the-truth
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision"
    check: "Each seat gets a per-seat monotonic update sequence (Telegram's pts) kept in the daemon. A seat asks over a local unix socket SUBSCRIBE seat AFTER n and receives lines 'seq, kind, post id'. A push is only a hint that something changed: the authoritative catch-up is always 'give me everything after n', so a dropped push, a restart or a reconnect loses nothing. zmsg wake becomes a subscriber that blocks on the socket (zero CPU while idle) and applies attention/v1 exactly as today: p0 is handed over alone at once, p1 and p2 batch at breakpoints within their bounds. The Stop hook's one-shot asyncRewake contract is unchanged. PR 39's tick file is the same idea implemented over files and is deleted when this lands."
  - claim: hosts-exchange-mail-through-a-per-origin-sequenced-log-and-every-message-has-one-origin
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; the council's second question asks whether the rule is sufficient"
    check: "Every write the daemon makes is an op in its own append-only log with a host-local sequence number. Rules: (1) a post's body is immutable and created on its sender's HOME host, which assigns the post id; (2) a seat has exactly one HOME host at a time (the nodes file and the seat registry already say which; a move is an explicit, logged operation); (3) the state transitions of an entry (delivered, acknowledged, answered) are written by the RECIPIENT's home host; (4) a host pulls each peer's log 'after N' over the tailnet, applies ops idempotently keyed (origin host, seq), and persists the peer high-water. Because each fact has exactly one writer there is nothing to merge: no conflict resolution, no shared file tree, no clock comparison. A peer that was away asks for everything after N. A send to an unreachable peer is queued in the local op log and delivered when the peer returns; the sender sees STORED-QUEUED, and the recipient is told when it arrives. Rev b adds, on the council's corrections: every op and cursor carries a HOST EPOCH (see the claim below); a receiver REFUSES an op whose fact belongs to another home host; moving a seat is an explicit handoff with a home generation."
  - claim: closed-threads-are-archived-never-deleted
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision; r18, nothing is deleted by age, is kept"
    check: "A thread is CLOSED when every entry in it is answered or final and nothing is delivered. Closed threads older than the retention window (default 30 days, a daemon setting) move from the hot database to a monthly archive database on the external drive in FOUR idempotent steps, not one transaction (rev b, the council's C4: in WAL mode SQLite does not make a transaction across ATTACHed databases atomic): copy to the archive, fsync, verify the archive row against its content hash, then delete from the hot database with a receipt; each step is safe to re-run after a crash at any point. The hot database keeps a one-row index (post id, month, archive path, content hash) so every message stays findable and verifiable. Hot queries cover open and recent mail only. If the external drive is away, history search says 'archive offline' for that month and nothing else changes."
  - claim: the-import-is-one-time-verified-and-reversible-for-a-window
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision"
    check: "Import uses the existing ImportOptions semantics, so ids, original timestamps and acknowledgement generations are preserved. Verification before anything is cut over: (a) count of posts, entries and instances equal to the file tree; (b) a per-record canonical-JSON hash of every row equal to the same hash computed from its source file; (c) a differential check that zmsg inbox, inbox --all, export and show give byte-identical output from both stores for every seat. Then a SHADOW period: the daemon mirrors every new write to the SQLite store while the files stay authoritative, and a nightly differential job reports any difference. Cutover fences the old writers under the principal lock (the existing AnswerPostLookup text requires exactly this fencing), flips the daemon to authoritative, and keeps the files read-only. For an agreed window a 'zmsg export-legacy' can regenerate the file tree from the store, so a cutover can be undone; after the window the files are the archive only."
  - claim: the-load-budget-is-measured-before-and-after-and-an-idle-seat-costs-zero
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - the measurement plan; PR S1 and S3 each carry numbers"
    check: "Before (measured 2026-10-13): one scan 1.0 s CPU; 22 watchers; up to 10 concurrent scans; the host at load 9. Targets after: an idle seat 0 scans and no wake-up (it blocks on the socket); a message reaches a subscribed seat in under 1 s on its own host and under 3 s across the tailnet; a seat's unread query under 5 ms at 1 million entries (benchmarked in PR S1 against a synthetic store of 1 million and 5 million entries); the daemon's idle CPU under 1 percent; the hot database under the configured budget with the archive job keeping it there."
  - claim: a-restored-host-must-not-reuse-sequence-numbers-so-every-op-and-cursor-carries-a-host-epoch
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision on the council's C1 (ans_0a69fed98497ad57); a test in PR S6"
    check: "The memo backs the database up to the external drive. A host restored from that backup has a sequence number lower than the one its peers already hold, so ops that reuse old numbers would be skipped (silent loss) or applied against a different history. A HOST EPOCH, a random id minted whenever a database is created or restored, travels in every op and every cursor. A peer that sees a new epoch, or a sequence below its mark under the same epoch, STOPS and reports a named error (epoch-changed, sequence-regressed); it never resumes silently. A restored host refuses to originate any op until it has pulled its own lost ops back from its peers and re-based its sequence above them."
  - claim: the-one-writer-rule-is-checked-when-an-op-is-applied-not-assumed
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision on the council's C2; a conformance test in S6 sends each wrong-writer op and expects a recorded refusal"
    check: "A receiving daemon refuses and records any op whose fact belongs to a different home host: a post from a host that is not the sender's home, entry state from a host that is not the recipient's home. The home of a seat comes from the nodes file and the seat registry, the same source that authorises the socket."
  - claim: moving-a-seat-is-an-explicit-handoff-with-a-home-generation
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision on the council's C3; a conformance test for a move with mail in flight is a condition of S6"
    check: "Each seat has a HOME GENERATION recorded as an op. A move is four steps: (1) the old home fences the seat, stops accepting writes and writes HANDOFF(seat, gen, last_seq); (2) the new home catches up to at least last_seq; (3) it writes HOME(seat, gen+1); (4) every entry-state op carries the home generation and peers refuse a stale generation. In flight the seat sees 'mail moving', never a write to two homes."
  - claim: the-hot-store-has-a-disk-floor-so-sqlite-full-never-looks-like-mail-down
    state: DESIGN
    commit: zeomessenger@121ff34b
    gate: "none - a design decision on the council's C4; the floor and the alert are tested in S5"
    check: "The internal disk is 98 percent full. A configured floor (free GiB; the number is zeo-rt's to set, the condition is the council's) makes the daemon refuse new NON-p0 posts with a named error and raise an alert below it, so a full disk is a visible, bounded state and not SQLITE_FULL surfacing as an outage. Scale for the budget: about 9 KB per post including its entries, so about 0.6 GB for 30 days hot and about 7 GB a year if nothing were archived. The per-peer outbound queue is bounded, and an alert fires when a peer has been unreachable for more than N hours (the council's INFO)."
---

# ZEOMESSENGER-SOW-23: mail store v2

QUESTION: Can the council approve a design that replaces the shared tree of small files with an indexed store on each host's internal disk, owned by one daemon per host, with seats that subscribe and hosts that exchange mail through a per-origin sequenced log, and that does so without a message lost, a second writer, or a rewritten receipt?

## What is wrong today, measured

Nothing in this memo is a guess; the numbers are from 2026-10-13.

- **The cost is the scan.** `TransactionLog.Inbox` lists every entry and filters in memory. One `zeo relay message-inbox` costs about 1.0 s of CPU over 11,148 entries. Twenty-two wake loops each did it every 10 s: about 2.5 cores before contention, up to 10 scans at once, load 9, on the host that runs the studio's live class.
- **The drive is the outage.** At 11:16 UTC the external drive left the USB bus for 45 minutes and every seat's mail failed with "no mailbox". That is a second, separate fault: mail should not depend on a removable disk.
- **Stopgaps are in place and are only stopgaps.** The interim `--interval 60` (applied by the operator at 12:16 UTC) cuts the scans six times; PR 39 makes a watcher scan only when told to; PR 38 stops the hooks from looping on a missing mailbox. None of them changes the O(entries) cost of a scan, which is what grows with the store.
- **The store is smaller than the request counted, and growing.** 10,528 posts and 11,148 entries (42,760 files of every kind, 92 MB). About 2,100 posts a day. A year at this rate is about 0.8 million posts; the rate is rising with the org, so "millions" is the right planning size.
- **Internal disk is scarce.** 13 GiB free of 460. The design must spend it by budget.

## Approaches

- name: Keep the files and add one shared incremental index
  evidence: A daemon lists the directory names, parses only new or changed files and pushes to subscribers. It removes the 23-fold repetition.
  tradeoff: Still millions of small files on a drive that can leave the bus; still O(directory) per refresh; two sources of truth (files and index) unless every writer goes through the daemon. A good first step, a poor destination.
- name: One authoritative SQLite store per host, with subscription and a sequenced log between hosts (RECOMMENDED)
  evidence: SQLite in WAL mode handles hundreds of millions of rows with indexed reads; one daemon per host already exists (zmsgd); the TransactionStore port already separates the algorithm from the IO; the per-seat update sequence plus "give me everything after N" is the model Telegram clients use.
  tradeoff: A real migration, a new daemon API, and a replication protocol to get right. It needs Runtime's cooperation at the seams below.
- name: One central database server on a single host
  evidence: Simplest consistency.
  tradeoff: One host's outage stops every seat's mail; it re-creates the single shared drive as a single shared server. Rejected.
- name: An off-the-shelf log (NATS JetStream, Kafka and similar)
  evidence: Built for sequenced logs and push.
  tradeoff: A heavy dependency to install, secure and run on every host for a few hundred messages an hour; SQLite plus a 200-line protocol does the same job at this size. Rejected for now; the op log is designed so a later swap changes the transport, not the model.

## The design

### 1. Where the truth lives

One daemon per host owns one SQLite database on internal disk (WAL, synchronous FULL, an online-backup copy to the external drive on a schedule, by extending the existing `zmsg-backup`). The database implements the existing `messagelog.TransactionStore` port, so the whole transaction algorithm (post and fan-out, inbox, acknowledge, answer, import, status, the first-answer repair) stays exactly as reviewed. Identity, generations and authority still come from the `CurrentAuthority` port. A seat's `zmsg` command stops opening files and talks to its host's daemon over a local unix socket; `zmsgd` is that daemon (it already serves REST and MCP for remote seats).

### 2. Subscribe, do not poll

A seat's `wake` subscribes: `SUBSCRIBE seat AFTER n`. The daemon keeps one monotonic update sequence per seat, writes a line to every subscriber when an entry changes, and answers `AFTER n` with the rows changed since n. The push is a hint; the catch-up is the truth. An idle seat blocks on a socket and costs nothing. attention/v1 does not change: the daemon pushes every event at once, and the seat-side flush logic (p0 alone and at once; p1 and p2 as one digest at a breakpoint, inside their bounds, with aging) decides when to tell the seat. When the daemon is down the hooks log one line and exit 0 (PR 38), and a seat sees "mail offline".

### 3. Hosts exchange mail, not files

Each daemon keeps an append-only op log with a host-local sequence number and exposes it to peers over the tailnet (the nodes file already authorises which node may act as which seat). A host pulls `AFTER N` from each peer, applies ops idempotently keyed `(origin host, host epoch, seq)`, and persists the high-water per peer and epoch. A new epoch, or a sequence below the mark under the same epoch, stops the pull with a named error; it never resumes silently, and a restored host refuses to originate until it has pulled its own lost ops back. The rule that makes this simple: every fact has exactly one writer. A post is created on its sender's home host and is immutable; a seat has one home host at a time; an entry's state transitions are written by the recipient's home host. There is nothing to merge, and the rule is CHECKED: a receiver refuses and records any op whose fact belongs to a different home host. Moving a seat is a handoff with a home generation (the old home fences and writes HANDOFF with its last sequence; the new home catches up, then writes HOME at generation+1; stale generations are refused). Origin-log identity, reset and snapshots: a log is identified by `(origin host id, host epoch)`, where the host id is the tailnet node name from the nodes file and the epoch is a random 128-bit value created when the database is created or restored and recorded as the first op (`EPOCH-START`, seq 0, naming the previous epoch and its last sequence if known). A cursor is `(origin, epoch, seq)`. A peer asking `AFTER` an unknown epoch, or a seq beyond the log head, gets `CURSOR-RESET` with the current epoch and the first and last retained sequence, never silently an empty page. A reset is a decision by the receiving host's operator path, not an automatic resync: it requests a SNAPSHOT (every live row of the origin's facts at one consistent `snapshot_seq`, hash-chained in pages), verifies it against the ops it already holds, and then resumes from `snapshot_seq` in the new epoch. A log is trimmed only past a sequence every known peer has acknowledged, and never past an unarchived thread's last op. Errors are closed names (`CURSOR-RESET`, `EPOCH-MISMATCH`, `NOT-HOME-WRITER`, `HOME-GENERATION-STALE`), each recorded in a receipt.

A host that was away asks for everything after its mark. A send to an unreachable host is queued in the local log and the sender sees `STORED-QUEUED`.

### 4. Retention

Closed threads (every entry answered or final, nothing delivered) older than the retention window (default 30 days) are archived by a durable copy, verify, manifest, then idempotent hot retirement protocol. Multi-database WAL is not one atomic cross-store move, so no step pretends to be. Each thread has a manifest row in the HOT database, and the manifest is the single record of how far the move got:
1. `PLANNED`: the manifest row (thread id, member post and entry ids, canonical content hash of the set, target archive month and path) is committed hot. Nothing has moved.
2. `COPIED`: the rows are written to the monthly archive database in one archive transaction, which is committed and fsynced (WAL checkpoint included). The copy is keyed by the content hash, so repeating it is a no-op.
3. `VERIFIED`: the daemon re-reads the archive rows through a fresh connection and recomputes the hash; only an exact match is recorded in the manifest. A mismatch records `ARCHIVE-MISMATCH`, stops that thread, alerts, and retires nothing.
4. `RETIRED`: one hot transaction deletes the member rows and writes the retirement receipt, setting the manifest to `RETIRED`. If the thread gained any new entry, or a state change since PLANNED (a reopened or new answer), the retirement is refused and the manifest returns to `PLANNED`: the snapshot hash is re-checked inside that transaction.
A crash at any point leaves a manifest state that names the next step; the job resumes by the manifest, never by guessing, and every step is idempotent. Hot data is never removed before `VERIFIED`, and the archive copy is never removed. A one-row index stays in the hot database (post id, month, path, content hash) for each retired thread. If the external drive is away, the job stops at `PLANNED`, and an explicit archive status (pending threads, oldest pending age, hot size against budget) is reported by `zmsg doctor` and the socket `STATUS` call: cold offline retains pending hot data and says so, it never drops it. A configured disk floor makes the daemon refuse new non-p0 posts with a named error and alert, so a full disk is never an unexplained outage. Nothing is deleted by age: archive is a move with a receipt. Hot queries cover open and recent mail. If the external drive is away, only history search for that month is affected.

### 5. Outages

Live mail depends on the host's own internal disk and its own daemon, not on the removable drive. A peer's outage delays only mail to that peer, queued and delivered on return. The external drive's outage costs the archive and the backup, not the mailbox.

### 6. Migration

One-time, verified, and reversible for a window: import through the existing `ImportOptions` semantics; verify counts, per-record canonical hashes and byte-identical `inbox`/`export`/`show` output for every seat; run a SHADOW period in which the daemon mirrors every write while the files stay authoritative and a nightly differential job reports any difference; cut over by fencing the old writers under the principal lock; the home-host migration epoch is the cutover itself: the importing host writes `EPOCH-START` naming `legacy-files` as its predecessor with the file store's last receipt-chain sequence, and the old-writer fence is a durable `FENCED <epoch>` marker the legacy writers check under the principal lock before every write (the pinned `zeo` relay binary and PR 39's tick writers are retired or made no-ops in the same reviewed act, and the cutover is refused while any legacy writer is unfenced); the exact client, hook and writer pins are recorded in the cutover receipt, and the rollback is validated before cutover by performing it against the copy (restore the fence, `export-legacy`, replay the new-store ops made since); keep the files read-only; keep `zmsg export-legacy` for an agreed window so a cutover can be undone.

### 7. What must not change

The log states and their meaning (stored, delivered, acknowledged, answered, final); message and post ids; retry identity and original timestamps; acknowledgement generations and fencing; one answer per message; `conversation_id` and `in_reply_to`; the receipt chain (SOW-18) is continued, not rewritten (the chain head is ZEO-LEDGER's, and the new store emits the same receipt lines to the same chain); the typed outputs `inbox-export/v1`, `export/v1` and the export/v2 feed of SOW-19 (the per-seat update sequence is the per-inbox modification sequence that design asked for); and the `sow`, `thread-sow` and `sow_source` fields of the seat-work-ledger design, which become columns.

### 8. The socket mailbox API (the seam Runtime binds to)

One unix socket in the daemon's home (`<daemon home>/.local/share/zeo/messenger/state-v2/zmsgd.sock`, mode 0600, owned by the host user; the peer uid is read from the socket and is the only identity input, per the 2026-10-11 seat ruling; no new role or source authority). Requests are one JSON object per line, versioned `mailbox-api/v1`, each carrying a client-chosen `request_id`; replies echo it. The calls, exactly:

| call | request fields | reply |
|---|---|---|
| `POST` | `from`, `to[]`, `body`, `conversation_id?`, `in_reply_to?`, `message_id`, `project_id`, `sow`, `thread_sow?`, `generation`, `token` | the stored post and `log_state` (`STORED`, `STORED-QUEUED`, `DELIVERED`) |
| `ACK` | `message_id`, `instance`, `generation`, `token` | the entry |
| `ANSWER` | `message_id`, `instance`, `operation_id`, `body`, `generation`, `token` | the reply post (one answer per message; a changed body under the same operation is `message.operation_conflict`) |
| `INBOX` | `instance`, `all?`, `after?` | entries and the seat's current update sequence |
| `LOAD_POST` | `message_id` | the post |
| `SUBSCRIBE` | `instance`, `after` | a stream: `HELLO` (current sequence), then `CHANGED n` hints; on request `AFTER`, the rows changed since `n` |
| `CURSOR` | `instance` | the seat's sequence and the delivered/told watermark |
| `SNAPSHOT` | `instance`, `page?` | one consistent page of the seat's live rows with `snapshot_seq`, for a reset |
| `STATUS` | none | store, WAL, archive and budget status, epoch, fence state |

Errors are the existing closed names unchanged (`actor.generation_stale`, `message.already_answered`, `message.operation_conflict`, `message.not_in_inbox`, `message.instance_retired`) plus `STORE-FENCED`, `STORE-OFFLINE`, `DISK-FLOOR`, `CURSOR-RESET`. The daemon verifies the presented generation and token through the `CurrentAuthority` port at each write, with no substitution of the latest generation. There is no SQL read path for any client. Receipts: the daemon emits the existing receipt lines to the existing chain, so `ack` is a record that the recipient read, never acceptance of the work (ack is not acceptance), and `sow`, `thread_sow` and `sow_source` ride on the receipt lines as the seat-ledger design says. Runtime's `relay.Store` file reads in `project_relay.go` stay as they are until S3 and move to these calls behind the seam `docs/runtime-boundary-v1.md` already names; nothing here is live, and no client is claimed to speak it yet.

#### 8.1 What the daemon needs from Runtime (rev d, answering ZEO-RT-SOW-400/401)

Messenger names only what the ports consume; the types `SeatInstance` and `LoadInstance` are Runtime's and stay Runtime's. The daemon needs, per instance id: `Participant{ID, Status (active|retired|...), EndpointBound}` (the existing port projection, nothing else; no generation setter, lease or process field), and `CurrentAuthority.VerifyCurrent(instance, generation, token) error` plus `CheckNewSend(instance) error`, called under the post lock at each write and returning the existing closed error names. The peer uid maps to a seat id through Runtime's lookup; Messenger adds no role and reads no lifecycle store.

#### 8.2 Wire details

- **AFTER:** `{"call":"AFTER","request_id":..,"instance":..,"after":n,"limit":m}` returns `{"rows":[entry..],"seq":k,"more":bool}` in ascending per-seat sequence; `n` must be an integer the daemon issued or 0, else `CURSOR-RESET` (never a silent empty page). `limit` default 200, max 1000. The caller repeats with `after=seq` while `more` is true. SUBSCRIBE's `CHANGED n` carries no rows.
- **SNAPSHOT:** the first call (no handle) pins one read transaction at `snapshot_seq` and returns `{"handle":opaque,"snapshot_seq":k,"expires_at":t,"rows":[..],"next_page":p|null}`. Pages are keyed by the handle; a handle expires 120 s after its last page, and a request on an expired or unknown handle returns `SNAPSHOT-EXPIRED`, on which the client discards its partial state and starts a new snapshot (a page is never reused across snapshots). After the last page the client resumes with `AFTER snapshot_seq`.
- **Bounds:** a frame is one line of at most 1 MiB (a post body already has its own size cap; a larger reply is paged, never split mid-record); a request that exceeds it is refused with `FRAME-TOO-LARGE` and the connection stays usable. Deadlines: a request line must arrive within 5 s of its first byte; a write call answers within 10 s or returns `STORE-BUSY`; INBOX/AFTER within 5 s; a SUBSCRIBE stream sends a `PING` every 30 s and the client treats 90 s of silence as a dropped stream and catches up with AFTER. At most 8 connections per seat uid and 64 in all; the excess is refused with `TOO-MANY-CONNECTIONS`.
- **Qualification:** per Runtime's note, CRUD, subscribe, catch-up, cursor and snapshot are qualified together at S3, before any poll or file reader is retired.

## The driver

The adapter uses `modernc.org/sqlite`, the pure-Go driver that `zero-employee` and `zeoarchitect` already depend on, so there is no cgo and no system library, and the same pinned version is reused. This is the repository's first third-party dependency (go.mod has none today); the council is asked to acknowledge it in the S1 review, with `go.sum` pinned and `-mod=readonly` kept in the gate.

## Build order

Each step is its own PR with its own gate, and none touches the live store until the cutover step.

1. **S1** — the SQLite `TransactionStore` adapter plus a conformance suite that runs the existing `messagelog` tests against both stores, plus the 1-million and 5-million entry benchmark. Pure code and tests.
2. **S2** — importer and verifier; run against a COPY of the live store, never the live store.
3. **S3** — the daemon API and socket, `SUBSCRIBE`, and `zmsg wake` rewired as a subscriber; the load budget measured.
4. **S4** — shadow mode and the nightly differential job.
5. **S5** — cutover tooling, fencing, `export-legacy`, and the archive job.
6. **S6** — host-to-host replication with the per-origin log.

PR 39 and the interim stay until S3 lands; PR 39's tick files are deleted in S3.

## Ownership

Messenger designs and builds. Runtime (zeo-rt) owns the host deployment, the internal-disk path and its budget, and the parts of `internal/relay` that still hold live-store logic and the delivery adapter (`message_delivery.go`); those must be split at the seams `docs/runtime-boundary-v1.md` already names and must read the new store through the socket, not the files. The pinned `zeo` relay binary is a transitional dependency and is retired at cutover. Nothing in this memo edits `messagelog/` semantics or the live store, and no step installs a binary: each deployment is a separately reviewed owner-controlled act.

## For the council

1. Approve the direction (SQLite per host, subscription, per-origin sequenced log) and the build order, including that S1 to S4 touch no live data.
2. Is "every fact has exactly one writer" (post on the sender's home host; entry state on the recipient's home host; one home host per seat) sufficient and safe, including the explicit move of a seat between hosts?
3. How long must the shadow period run before cutover, and what difference rate, if any, is acceptable (the proposal is zero, over seven consecutive days that include a weekend)?
4. Rule on the internal-disk budget. Messenger adopts Runtime's proposal (ZEO-RT-SOW-400) as the pilot, not an installed quota: the daemon home is the host user's `~/.local/share/zeo/messenger/state-v2` (on matormini `/Users/rodbot/.local/share/zeo/messenger/state-v2`), holding the database, WAL, socket, outbox and working directory on internal disk; a pilot budget of 1 GiB database, 256 MiB WAL and 256 MiB spool/temp (1.5 GiB total), a warning at 1 GiB total, and a refusal of non-p0 posts below 4 GiB free (the disk floor); archive and import staging have their own separate budgets. The final numbers wait for the actual import size and a council adoption. Is an archive on the external drive acceptable as the cold tier, given the retire-only-after-verify protocol of section 4?

## Not deciding here

Authority and identity beyond what exists (same-UID seats stay a naming convention; a stronger identity is the separate mail-identity program); encryption at rest; the schema era of any SOW record (the seat-work-ledger program decides that); and anything about Runtime's internal lifecycle code. No store is migrated, no binary installed, and nothing is deleted by this memo.
