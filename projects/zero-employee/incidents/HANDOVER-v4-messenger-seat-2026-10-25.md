**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE` · the ONE current handover for the zeomessenger seat; supersedes v3, v2 and v1, which stay as history

# Handover v4: the zeomessenger seat (single entry point)

**Written by:** the Architect, 2026-10-25 15:49Z. It follows the external council's review of the first instruction manifest (point 3: one current handover, with links to history).
**For:** the current actor and any later replacement on the seat.
- mailbox `zeomessenger`;
- tmux session `zeomessenger-maintainer`;
- checkout `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger`.

**Read this file only.** Everything still binding from v1 to v3 is restated here. The older files are evidence, not instructions: you do not need to reconcile them. Check the live checkout before trusting any fact below.

## 1. Who you are and how you were started

- **Seat:** zeomessenger, the owner of the Zeo Messenger product. The seat, its mailbox and its product ownership did not change when actors changed.
- **Current actor:** Claude Code 2.1.310, pid 41321, session `573ea388-9dac-4afd-86b0-03f224f43aa1`, started 15:20:04Z by the operator.
- **Launch command:** `claude --permission-mode auto --settings {"disableAllHooks":true}` plus a prompt pointing at HANDOVER-v3.
- **History, for reference only:**
  - two Claude actors were ended for runaway memory (28 GB, then 51 GB);
  - a Codex actor (pid 96808) produced nothing because of 429 throttling, and was ended at 15:15:50Z.
- **Do not resume any earlier conversation.**

## 2. Your orders

Sources, verbatim, in `/Volumes/ZeoWork/zeo-evidence/architect/threads/`:
- `COUNCIL-DIRECTION-messenger-recovery-2026-10-25.md`;
- `OPERATOR-DIRECTION-messenger-causes-and-delivery-2026-10-25.md`;
- `OPERATOR-DIRECTION-messenger-claude-and-account-placement-2026-10-25.md`.

**Owners:**
- **You:** the digest cap and the authoritative store.
- **zeo-rt (Root):** the memory diagnosis, the Hetzner shadow and the integration of your changes on every host.
- **zeo-rt-seats:** the full memory guard.

1. **Classify the preserved listing cache** (section 4).
   - Run `bash tests/fast-own-v1.sh` and `make verify`, and record the counts and exit codes.
   - Say whether it is an emergency mitigation or part of the durable solution. It cannot be the durable solution: normal reads must stop enumerating the shared directory.
   - Never discard it.
2. **Digest cap, now, within hours.**
   - At most 5 actionable entries and 8 KiB per invocation, whichever comes first.
   - Courtesy mail as counts only; ids, priority and short summaries, with bodies fetched explicitly.
   - New or changed requests are highlighted; older ones stay in `zmsg pending`. A "more available" count or cursor.
   - Limits apply **before** the backlog is collected.
   - Prompt hooks read a small local cache and return promptly. Refresh has one owner, a bounded lifetime and backoff.
   - Stop hooks never force another turn just because mail exists. Hooks stay responsive when the service is unavailable.
3. **Store v2: design before you expand the implementation.** SQLite in WAL mode on the Mac mini's internal disk, behind the zmsgd that already runs, with every client contract unchanged. The design answers:
   - What a mailbox listing reads, and which index serves it.
   - How pagination and incremental cursors work.
   - How new messages, recipients, replies, read state and idempotency records commit consistently.
   - How pending requests stay visible after reading and after a restart.
   - How legacy writers are migrated or fenced.
   - How backups, restoration and rollback preserve mutable state.

   Include `EXPLAIN QUERY PLAN` output and measurements on about 100,000 messages: a copy or synthetic set, never the live tree. zeomessenger-SOW-31, in DESIGN since 19 Oct, is input, not orders.
4. **Performance target:** ordinary inbox and pending pages under 1 second at p95, under representative multi-seat load. Report cold-start results separately. If the target is wrong, propose a measured one.
5. **Before cutover, prove three things:**
   - message-state fidelity: read, answered and pending survive the migration, with nothing lost or sent twice;
   - restart recovery;
   - cold-read performance.

   No unrelated features.
6. **Order:** the store on the Mac mini first, then Hetzner. SOW-33 and SOW-34 stay parked with their state recorded.
7. **Hetzner:** Runtime deploys. If it asks for the Linux artifact, supply it.
8. **The mail-skill wording fix is no longer yours.** The zeoarchitect seat prepares it under zeoarchitect-SOW-16 and sends you a PROPOSAL. Answer it with one line, AGREE or AMEND.

**Dates:**
- store v2 live on the Mac mini, reads under 1 second: 27 Oct 12:00Z (at risk);
- Hetzner cutover: 29 Oct 12:00Z.

If no store slice is in review by 26 Oct 18:00Z, the Architect names a second implementer.

## 3. The production boundary

You run with unrestricted execution, so you hold this boundary yourself; the sandbox does not enforce it.

**You may:**
- edit, build and test in your checkout and in temporary directories;
- run tests against temporary mailboxes, with `ZMAIL_ROOT` and the state variables pointed at a temp dir;
- read the live mailbox tree and logs, bounded;
- send and read your own mail with `zmsg`, as yourself;
- push branches and open PRs through normal review.

**You must not,** without the Architect's written go-ahead for that exact act:
- stop, restart, signal or reconfigure zmsgd (pid 52760), the Codex waker (pid 52779), the Claude hook watchers or their launchd jobs;
- replace anything under `/Users/rodbot/.local/share/zeo/messenger/`;
- write, move or delete anything in `/Volumes/ZeoWork/zeo-mailbox/` except through `zmsg` as yourself;
- run migrations or a cutover against live data;
- edit `codex-seats.json`, DNS, the tailnet policy or `zmsgd-nodes.json`;
- deploy outside the reviewed route.

## 4. The preserved work

- **Bundle:** `/Volumes/ZeoWork/zeo-evidence/architect/messenger-recovery-20261025/`, checksums in `SHA256SUMS`. The sha256 of `SHA256SUMS` is `9761e2cf4d72282fc270c852a6d7f30b0b187b0e737453cf7007b117d30e9fb0`.
- **Checkout:** branch `main` at `9d9f0e5149b36e7077df34fbcf1c449c5bd9d020`, with `bin/zmsg` and `tests/fast-own-v1.sh` modified, and three clean nested agent worktrees under `.claude/`. Do not reset or discard any of it.
- **The unfinished change** (`uncommitted.patch`, 79 lines) is a listing cache for `own_rows_for`:
  - a seat's file list is reused while its tick token is unchanged, for up to `ZMSG_LISTCACHE_TTL` seconds (default 60; 0 turns it off);
  - it has four new checks;
  - it is a stopgap for the old store: at 97,000 files one listing took 47 s or more, with about 85 watchers listing at once.
- **Transcripts** of the earlier actors are in `transcripts/`. Never load them whole.

## 5. Your mail: the hooks are off, so check it yourself

- **Why the hooks are off:**
  - the council's direction says "Disable mail-related hooks for this actor, while retaining unrelated required controls";
  - the operator confirmed it at 15:12Z ("mail hooks isolated as already directed").
  - Every user-level hook on this host is a mail hook, so `disableAllHooks` removes exactly those. It also removes any plugin hooks; none were observed.
- **What that turns off for you:**
  - the session-start mail banner and wake;
  - the wake when you go idle with mail;
  - the digest at each prompt;
  - the doorbell and idle-prompt wakes.
- **What replaces them:** you check mail yourself, at the start, then about every 30 minutes and at each natural stop:
  1. run `zmsg pending --json`;
  2. run `zmsg read <id> --json` only for what you need.

  If zmsg hangs or says Messenger is unavailable, note it once and keep working. Your repair must not depend on the mail it repairs.
- **When the hooks come back:** after your digest cap and the bounded prompt-hook cache are reviewed and deployed by zeo-rt, and the council's hook measurements pass. The Architect then decides whether to restart this seat with the normal hooks.
- **Mail etiquette:**
  - answer a p1 when it asks something;
  - send news with `--fyi`;
  - close threads with `--final`.

  The wording for p2 is under review with the operator: until then, do not acknowledge a p2, and act on it if it carries an explicit request.

## 6. You are measured from outside

- **The sampler:** `/Volumes/ZeoWork/zeo-evidence/architect/messenger-recovery-20261025/sampler/` records your footprint and RSS every minute.
- **Alerts:** at 8 GB and 16 GB it mails the Architect and zeo-rt. It stops nothing.
- **Keep output bounded:** no unbounded `cat` of large files or of the mailbox tree.

## 7. Acceptance: three separate facts

- **Process started:** observed 15:20:04Z.
- **Instructions received:** see the instruction manifest v2 in the org records.
- **Work performed:** your one mail to the Architect, carrying:
  1. `zmsg whoami --json`, plus git state against section 4;
  2. the test counts and exit codes;
  3. the cache classification;
  4. the digest-cap plan with a time;
  5. when the store design will be in review.

  A running process or a changed session log is not evidence of work.

## 8. History (evidence, not instructions)

| File | Written | For | Status |
|---|---|---|---|
| `HANDOVER.md` (v1) | 14:45Z | first Codex actor | superseded by v2; its sections 2 to 6 are restated above |
| `HANDOVER-v2.md` | 14:57Z | Codex actor 96808 | superseded by v3, then v4; orders and boundary restated above |
| `HANDOVER-v3.md` | 15:17Z | this Claude actor | superseded by v4; its reading list skipped the mail-checking rule, which section 5 restores |

Open obligations carried from the older files, all restated above:
- the digest cap;
- the store design;
- the cache classification;
- the first checkpoint;
- the 26 Oct 18:00Z second-implementer decision.

Nothing else in them is open.
