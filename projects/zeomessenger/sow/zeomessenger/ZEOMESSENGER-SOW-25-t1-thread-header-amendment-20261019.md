---
branch: records/zeomessenger
cites: 'bin/zmsg (send, reply, the queue and close verbs on zeomessenger/queue); #35''s conversation_id and in_reply_to; ZEOMESSENGER-SOW-12 (attention/v1); ZEOMESSENGER-SOW-23 (mail store v2: SUBSCRIBE seat AFTER n); the seat-work-ledger program (zeo-rt#358: the sow: header, thread-sow, warn then refuse)'
created: 2026-10-14T00:00:00Z
done_when: 'the council approves this design for these exact bytes with the questions in ''For the council'' answered, and the first slice (T1: the thread id, zmsg post, zmsg thread, zmsg threads --mine on the file store) is a reviewed PR'
genre: sow
implements: ZEOMESSENGER-SOW-24-back-to-work-after-mail.md
issue_first: true
last_head_work_repo: bc0039f
last_host: matormini
ledger:
  - check: messagelog stores a post once and one entry per recipient. So 'a post does not fan out as N mails' is already true of storage; it is not true of what a seat SEES (each seat reads its own copy as its own item) and not true of the digest (one line per entry). The thread changes the seat's view and the digest, not the store's shape, in T1.
    claim: today-a-conversation-is-a-conversation-id-and-an-in-reply-to-and-nothing-owns-a-topic
    commit: zeomessenger@bc0039f
    gate: 'none - a reading of the code. bin/zmsg send takes no conversation id on main; PR B (agentic-b, rebased on #35) adds a caller-set --conversation-id; every reply inherits the original''s conversation_id; a post is ONE record with N per-recipient delivery entries'
    state: FINDING
  - check: 'A thread id is the conversation_id the relay already accepts (the identifier grammar ^[A-Za-z0-9][A-Za-z0-9._:-]{0,255}$). SOW ids such as zeo-rt#433 contain characters that grammar refuses, so: thread_id = ''sow.'' + the canonical SOW id with every character outside [A-Za-z0-9._-] replaced by ''_'', and, ONLY when something was replaced, ''.'' + the first 8 hex of sha256 of the original id. The mapping is stable, needs no table, and cannot collide with a hand-made conversation id (they never start with ''sow.'').'
    claim: the-thread-id-is-derived-from-the-sow-id-by-one-reversible-rule
    commit: zeomessenger@bc0039f
    gate: 'none - a design decision; a test feeds ids with # and slashes and checks the rule is deterministic and collision-free over the live SOW ids'
    state: DESIGN
  - check: 'Today no seat reads another seat''s mail and nothing reads the store but the verbs. So a thread view is assembled from the caller''s OWN entries (posts it received or sent in that conversation), never from a global read. Participants of a post = (default set for the SOW: its owner seat, its requester, the Architect, and the council when the SOW is under council review) + everyone who has posted or been addressed in the thread so far + --add SEAT. The default set comes from the work ledger (zeo-rt) as one closed read, not from Messenger reading org records; until that read exists the first post names the set with --to and Messenger remembers nothing it cannot derive from the posts.'
    claim: participants-are-derived-from-the-thread-plus-a-named-default-set-and-never-read-across-seats
    commit: zeomessenger@bc0039f
    gate: none - a design decision; question 1 for the council
    state: DESIGN
  - check: 'The store has one writer and Messenger adds no table in T1, so state and summary are POSTS of two reserved kinds in the thread (headers ''Thread-State: open|decided|closed'' and ''Pinned: yes'', body = the summary). The current state is the latest state post, the pinned summary the latest pinned post, both shown with their author and time. In T1 identity is ''claimed'' (the mail-identity program is separate), so who MAY set them is a rule the verbs enforce and the council can see, not a security boundary: the SOW owner seat and the Architect. Closing the SOW (the ledger''s DONE) closes the thread: Runtime calls ''zmsg thread close <SOW>'' as an admitted caller.'
    claim: a-thread-has-a-state-and-a-pinned-summary-written-as-posts-by-one-named-writer
    commit: zeomessenger@bc0039f
    gate: none - a design decision; question 2 for the council
    state: DESIGN
  - check: 'queue_json already carries each open ask''s sow; it gains thread_id, and ''zmsg queue --by-thread'' groups: thread, open count, oldest age, the pinned summary''s first line. The digest shows ONE line per thread with new posts (''ZEOMESSENGER-SOW-24: 3 new posts from beta, zeo-rt; 1 open ask''), not one per post. A p0 post still breaks through alone and at once (attention/v1 is unchanged: priority belongs to the post, never to the thread).'
    claim: the-queue-and-the-digest-group-open-asks-by-thread
    commit: zeomessenger@bc0039f
    gate: none - a design decision; the first slice's tests assert it
    state: DESIGN
  - check: 'zmsg post <SOW> --body T [--p0|--p1|--p2] [--to SEAT,...] [--add SEAT] [--final] [--json]: send with sow:, the derived conversation_id and the thread''s participants as recipients. zmsg thread <SOW> [--limit N] [--json]: state, pinned summary, participants, the caller''s open asks in it, then recent posts (the caller''s own entries), oldest first. zmsg threads [--mine] [--json]: the caller''s open threads with its open asks, oldest ask first. Schemas zeomessenger.post/v1, .thread/v1, .threads/v1. Exit codes as AGENTS.md (2 usage, 4 not a seat, 5 store, 8 conflict).'
    claim: the-cli-is-three-verbs-over-send-and-the-queue-and-all-have-json
    commit: zeomessenger@bc0039f
    gate: none - a design decision; the first slice's tests assert it
    state: DESIGN
  - check: In SOW-23's SQLite store a thread is a table keyed by thread_id with a participant table and a per-participant read cursor, and 'SUBSCRIBE seat AFTER n' delivers thread posts at the seat's breakpoint as one stream. The verbs, schemas and exit codes above do not change; T1's derived participants become a stored set, and the state and summary posts become rows with the same authors. That is why T1 must not invent a store of its own.
    claim: mail-store-v2-makes-threads-first-class-without-changing-the-verbs
    commit: zeomessenger@bc0039f
    gate: none - SOW-23 is the dependency; no store change is claimed here
    state: DESIGN
lifecycle: DESIGN-MEMO
"n": 25
next_three_acts:
  - 'zeocouncil and the Architect: answer the five questions in ''For the council'' (the default participants and who supplies them; who may set a thread''s state and pin; the id encoding; whether a post to a thread replaces N mails or is one post with N delivery records)'
  - 'zeo-rt: confirm the two ledger reads this needs (the SOW''s owner, requester and default participants; the SOW''s DONE event) as closed calls, or tell me where else they come from'
  - 'me: T1 on my fork after the queue (#41, #42, queue) is reviewed; no code before the council has answered question 1'
project: zeomessenger
requested_by: operator directive Architect msg-architect-arch-zm-coverage-20261019; owner msg-zeomessenger-cov-scope-20261019 and msg-zeomessenger-cov-preimages-20261019
restaufwand: 14
rev: c
schema_rev: 17
sow: zeomessenger
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
spec: 'Every project is a CHANNEL and every SOW is a THREAD in it, plus one general INCIDENTS thread per channel: every message belongs to a channel and to a thread (a SOW, or the incidents thread named with an incident id) or it is refused; a post is stored once, shown once per participant at its breakpoint, and the queue, the digest and the heartbeat group by thread.'
status: HELD
supersedes: b
updated: "2026-10-19"
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
---

# ZEOMESSENGER-SOW-25: threads per SOW

## What the operator asked

Much of the org's talk is multi-party (the Architect, the council, the owning seat, several seats at once) and belongs to a SOW. He asks whether every SOW should come with its own thread. The Architect recommends one thread per SOW, Zulip-style: the project is the stream, the SOW is the topic, the thread id is the SOW id, every message carries `sow:` and joins automatically, participants see new posts at their breakpoint, the thread has a state and a pinned summary, the queue and the digest group by thread, and the CLI is `zmsg thread`, `zmsg post`, `zmsg threads --mine`.

I agree with the shape and with the order of the pieces. This memo says exactly what each piece costs in the store as it is, and what has to be decided first.

## What is true today (measured in the code, not assumed)

- A post is stored ONCE and delivered as one per-recipient entry. So a message to five seats is already one post, not five mails. What differs is the seat's view: each seat reads its own entry as its own item, and the digest prints one line per entry.
- `conversation_id` and `in_reply_to` exist on every post; a reply inherits the original's conversation id (#35), and PR B adds a caller-set `--conversation-id`. That is the right primitive: a thread is a conversation whose id is derived from the SOW.
- Nobody reads another seat's mail and nothing but the verbs touches the store. So a thread view can only ever show a seat what that seat sent or received.
- The seat-work-ledger program already decides `sow:` on send and reply, refused without it except a p0 with an incident id (the Architect, 2026-10-13: refuse from the first release unless the council asks for a warning release). Threads inherit that rule and add nothing to it.

## The design

**1. The thread id.** `thread_id` is the `conversation_id`, derived from the SOW id: `sow.` plus the canonical SOW id with every character outside `[A-Za-z0-9._-]` replaced by `_`; when anything was replaced, a `.` and the first 8 hex characters of the SHA-256 of the original id. Deterministic, table-free, and it cannot collide with a hand-made id (those never begin with `sow.`). `zmsg post` sets it; a post that carries `sow:` through `send` or `reply` gets the same `conversation_id` automatically from step 4 of the ledger program, so a thread is formed by the header alone.

**2. Participants.** The participant set of a post is the union of (a) the SOW's default set (owner seat, requester, the Architect, and the council when the SOW is under council review), (b) everyone who has posted or been addressed in the thread, (c) `--add SEAT`. The default set comes from the work ledger as one closed read (zeo-rt); until that exists the first post names the set with `--to`, and Messenger stores nothing it cannot derive from the posts themselves. Adding a participant does not backfill history by reading other seats' mail: it posts a join note that carries the pinned summary and the state inline, so the newcomer has the context and no seat's mail was read on anyone's behalf.

**3. State and pinned summary, as posts.** The store has one writer and T1 adds no table, so a thread's state (`open`, `decided`, `closed`) and its pinned summary are posts of two reserved kinds (`Thread-State:` and `Pinned: yes` headers, the body is the text). The current state is the latest state post, the summary the latest pinned post, each shown with author and time. Who may write them (the SOW's owner seat and the Architect) is a rule the verbs enforce and the council can read; it is NOT a security boundary while identity is claimed (the mail-identity program is separate). Closing the SOW (the ledger's DONE) closes the thread: Runtime, as an admitted caller, runs `zmsg thread close <SOW>`.

**4. The queue and the digest group by thread.** The queue already carries each open ask's `sow`; it gains `thread_id` and `zmsg queue --by-thread` (thread, open count, oldest age, first line of the pinned summary). The digest prints ONE line per thread with new posts (`ZEOMESSENGER-SOW-24: 3 new posts from beta, zeo-rt; 1 open ask`), not one per post. attention/v1 is unchanged: priority belongs to the post, never the thread, so a p0 post still breaks through alone and at once, and a p2 post never creates an obligation.

**5. The CLI**, all with `--json` and the conventions of `AGENTS.md`:

| verb | does | schema |
|---|---|---|
| `zmsg post <SOW> --body T [--p0\|--p1\|--p2] [--to SEAT,...] [--add SEAT] [--final]` | send with `sow:`, the derived conversation id and the thread's participants | `zeomessenger.post/v1` |
| `zmsg thread <SOW> [--limit N]` | state, pinned summary, participants, my open asks in it, then recent posts (my own entries), oldest first | `zeomessenger.thread/v1` |
| `zmsg threads [--mine]` | my open threads with my open asks, oldest ask first | `zeomessenger.threads/v1` |
| `zmsg thread close <SOW>` | owner or admitted caller: close the thread | `zeomessenger.thread/v1` |

**6. Mail store v2.** In SOW-23's SQLite store a thread is a table keyed by `thread_id`, with a participant table and a per-participant cursor, and `SUBSCRIBE seat AFTER n` delivers thread posts as one stream at the seat's breakpoint. The verbs, schemas and exit codes above do not change; T1's derived participants become a stored set and the state and summary posts become rows with the same authors. T1 must therefore not invent a store of its own.

## Rev b: channels and the incidents thread (the operator, 2026-10-14 about 00:20 UTC; RULING messaging-channels-and-sow-threads v1)

The operator approved all of it and added: every project is a **channel**, every SOW a **thread** in its project's channel, and every message belongs to a channel AND to a thread, which is either a SOW or the channel's general **incidents** thread, named with an incident id. A message with neither is refused.

**Channel.** A channel is a project. It is derived, not declared: the project part of the SOW id (`ZEOMESSENGER-SOW-24` is in `zeomessenger`; `zeo-rt#433` is in `zeo-rt`), through ONE closed list of channels (the projects of the org), supplied by the ledger or the records and shipped with the release as a generated, reviewed file the way `deploy/codex-seats.json` is, never guessed from free text. `channel: <project>` is the header; with `sow:` it is optional and must agree with the SOW (a disagreement is refused, exit 2); with `incident:` it is required, because an incident id names no project by itself.

**Thread ids, completed.** A SOW thread is `sow.<encoded SOW id>` (rule above). The incidents thread of a channel is `inc.<channel>`: ONE thread per channel, where every p0 incident of that project is posted with `incident: <incident id>` in its headers; the incident id is the topic inside it, so `zmsg thread --incidents <channel>` filters by incident id. Both are conversation ids the relay already accepts and neither can be made by hand (a hand-made id never starts with `sow.` or `inc.`).

**The refusal rule, stated once.** A post must carry `sow:` or `incident:` (one, not both); `channel` follows as above. Neither is exit 2 with the missing header named, and nothing is written. A p0 needs `incident:` (it may also name a SOW). This is the same rule as step 4 of the ledger program, with the incidents thread as the home of p0s that have no SOW.

**Everything else in this memo stands**: a post is stored once with one delivery entry per recipient and shown once per participant at its breakpoint; participants are the owner, requester, the Architect and the council plus anyone who posts; state and pinned summary are posts of reserved kinds in T1; the queue, the digest and the heartbeat group by thread (the heartbeat names the thread's SOW and lists its open asks; it does not create a thread); `zmsg thread <SOW>`, `zmsg post <SOW>`, `zmsg threads --mine`, `zmsg queue` and `zmsg close`, all with `--json`.

**Added CLI**: `zmsg thread <SOW|--incidents CHANNEL>`; `zmsg channels` (the closed list and the seat's open asks per channel); `zmsg post --incident ID --channel C --body T` (a p0 into the incidents thread).

**Build and dates (UTC), the queue first because it is built and verified:**

| step | what | when |
|---|---|---|
| queue and close | `zmsg queue`, `zmsg close`, the aging line, the 2,100-message acceptance test | on my fork now (`zeomessenger/queue`); a PR after #41 and #42 are reviewed, as the Architect ordered |
| this note | rev b for council review | filed 2026-10-14, today |
| T1 | the id rules, `zmsg post`, `zmsg thread`, `zmsg threads --mine`, `zmsg channels`, `queue --by-thread`, the one-line-per-thread digest | code on my fork by 2026-10-14 18:00, IF the council answers questions 1 and 6 by 10:00; each hour later moves it by an hour |
| T2 | state and pinned-summary posts, `thread close`, the join note | 2026-10-15 |
| T3 | default participants from the ledger read | when zeo-rt ships the read (their date, not mine) |
| release | signed stage of main carrying the line-500 fix, the queue and T1 | after #41, #42, the queue and T1 are merged and the operator has unlocked the keychain; not before |

## Build order

1. **T1** (file store, no new table): the id rule, `zmsg post`, `zmsg thread`, `zmsg threads --mine`, `queue --by-thread`, the one-line-per-thread digest. After the queue (#41, #42, the queue branch) and after `sow:` is accepted on send and reply.
2. **T2**: thread state and pinned summary posts, `thread close`, the join note.
3. **T3**: the default participant set from the ledger read.
4. **T4**: native in mail store v2 (SOW-23, S3 and later).

Each is its own PR with its own gate; T1 to T3 touch no live data beyond the posts the verbs already write.

## For the council

1. **Default participants and who supplies them.** Owner, requester, the Architect, and the council when under review: is that the set, and may Messenger take it from the work ledger as one closed read (zeo-rt), never from the org records?
2. **State and pin authority.** Who may set a thread's state and pin its summary (proposal: the SOW's owner seat and the Architect), accepting that it is a rule and not a boundary until identity is verified.
3. **The id encoding.** The `sow.` rule above, or a different canonical form?
4. **One post, N entries.** Is the per-recipient delivery entry (already how a post is stored) acceptable as the thread's delivery record in T1, with the single-line digest as the visible change?
5. **Threads and refusal.** A message without a SOW is refused from the first release (the Architect's ruling): confirm that the thread feature does not weaken it, and that a p0 with an incident id is posted to a thread named by the incident SOW.

6. **The channel list.** Channels are the projects of the org, from one closed list that ships with the release as a generated, reviewed file. Who owns that list and where it is generated from (the ledger, the records, the registry of core projects), and may a new project become a channel by a reviewed change to it alone?
7. **The incidents thread.** One thread per channel (`inc.<channel>`) with the incident id as the topic inside it, so a long incident is filtered by id and not a thread of its own: acceptable, or does each incident get its own thread?

## Not deciding here

How identity is verified, retention of closed threads (SOW-23's archive does that), cross-host delivery (SOW-23, S6), and anything about the work ledger's own storage. No code is written, no verb added and no store changed by this memo.


## Actual delegated source coverage — 2026-10-19

Authority: Architect msg-architect-arch-zm-coverage-20261019 explicitly authorizes these Messenger coverages; exact owner scope msg-zeomessenger-cov-scope-20261019 and current preimages msg-zeomessenger-cov-preimages-20261019 were read. Owner accepted this same-chain partition; no new identity or guessed counter. Sole issuer zeoruntime-ledger-maintainer (mail zeo-rt-ledger) acts under existing zeo-rt-SOW-715. Source owner zeomessenger-maintainer (mail zeomessenger), ONE work_repo rodriveracom/zeomessenger, fork matorclawson/zeomessenger. Complete prior body above preserved as history, not overwritten progress. New owner display labels are not credential authority.

Owner reports main comparison6209ed0 (PR50 merge), proposed local branches under /Volumes/ZeoWork/zeomessenger/wt-*. Bind exact approved current base, isolated worktree/branch and safe one-active-item sequence before continuing; do not invent a full SHA from the abbreviated report. Existing local commits say coverage pending; issuance does not retroactively correct their messages or transfer their tests. Preserve local bytes/heads/original outcomes, then make prospective commits and PR descriptions with the applicable literal sow line through the normal reviewed workflow. No source push, full gate, receiving or installed acceptance is established by coverage.

Architect architecture-v1/C23 work order controls: source/relay/store query bounds, authenticated stable binding, safe retained operation-ID/cursor recovery, THEN topics/action views; Messenger Hetzner cutover after backup/restore/one writer/lossless reconnect. Runtime715 now separately covers Root relay/query and Seats protected binding adapter, not source changes in this repository. Freeze integrated architecture/actual source interfaces and independent Council decisions before dependent code. Compatible server/service preparation is independent of attended desktop permissions. No new key/user/auth protocol/secret store, private session/config read, live migration/install/desktop grant or production spend. Full exact-head required gates on ENG with current scratchconfig/custody/watchdog/pressure-only policy and trusted publication/Council source review/receiving precede merge. Fixture/local branch success is not product acceptance.

### T1 source continuation and C23 topic transition

Latest owner preimage eb53de70a3edc5779bf3304eeef837dda2e0f6c8 is19321B/SHA86e4552757348fb8dc844f6372d7f7eaec72cd8052f17905205876b19cd32b8d, revisionb. Original T2/T3/T4 participants/state/pin/store proposals remain unbuilt unless separately evidenced. Local branchthreads-t1 head2be5b0d and12tests are proposed source; prior full gate was stopped after24suites and is NOT_PASS/not a completed gate. No inherited qualification.

Actual compatible T1 boundary differs from original memo: existing relay accepts NO caller conversation_id. Preserve transport contract; thread association rides explicit Thread: header in stored message content/metadata through existing supported send/read paths, with exact parse/validation/escaping/visibility fixtures. Do not claim conversation_id authoritative merely from this header, invent a relay API or create a second thread/message store. Bounded post/thread/threads views show only messages the authenticated caller is allowed to see; no cross-seat history read or default-participant lookup by scanning records/private stores. P0/incident and existing SOW refusal policies remain; pin/close/resolution must never mark work accepted or cancel an obligation.

C23 prospectively supersedes obsolete identity/timestamp/unbounded-thread assumptions in the old design: stable topic/message IDs, bounded source-backed pages/cursors and explicit Needs acknowledgement/Needs answer/Overdue on accepted foundations. Retained operation IDs with samepayload replay/differentpayload conflict and unknown reconciliation precede new mutating topic behavior. Follow/mute affects notifications only. One-host sync and durable event+cursor transaction must follow the shared adopted contract. T1 local/header compatibility work may be preserved/reviewed as a proposed slice, but no release/positive topics/action acceptance before architecture foundation decisions and actual agreed source query/auth/recovery interfaces. Preserve original7Council questions/unfinished scopes; record exact answered decisions rather than assume memo approval. Every new commit and PR description includes sow: ZEOMESSENGER-SOW-25. No store migration/live threads/history or installed behavior is claimed.

All decisions/ruling requests recorded in this amendment are filed in this SOW chain: yes.
