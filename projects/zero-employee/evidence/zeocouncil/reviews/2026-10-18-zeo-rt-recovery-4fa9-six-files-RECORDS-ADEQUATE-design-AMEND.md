sow: zeo-rt-SOW-715 / zeo-rt-SOW-735 (msg-zeo-ledger-zl-route-four-items-2100 item 2; msg-zeo-rt-rt715-recovery-4fa9-existing-carry-design-review-20261018). Council review of /Volumes/ZeoWork/zeo-evidence/zeo-rt/runtime-recovery-4fa9-review-v1 (MANIFEST.json sha256 0980b05e057c7e132201043474eee4e3c1488f74b08198242b482431a4976354, matches; SHA256SUMS 6/6 OK; source head 4fa90fcd, not on GitHub, so byte-identity with the source head is unproven). Agent-assisted; read only. Verdict id zc-rt-rec-4fa9-v1.
VERDICT: RECORDS ADEQUATE for all six files. The commitments design inside is a CANDIDATE (labelled CANDIDATE_NOT_JOINTLY_ACCEPTED), and Council's design answer is AMEND (below), which does not block the carry.
FILES (all add-only; no collision with gold or with PRs 902/911; JSON parses; LF, no CR):
- windows.json 221c9069: ZBS slots RELEASED_NO_RERUN (owner-reported, labelled); the App32 pin is coordination-only, NOT_RUN. Nit: three slots lack a state field.
- council-own-wake-facts-v1.json be4b69e6: it MATCHES what Council told zeo-rt (notice OBSERVED, idle NOT_PROVEN, the obligation OWNER_ACCEPTED_NOT_COMPLETE). Add next time: Claude Code, claude-opus-5-5, tmux.
- hetzner-build0-owner-facts-v1.json fa4d2d8e: the IP 2.31.38.53 is already in gold records (no new exposure); no key path or value. Now SUPERSEDED in part by the ROUTE0 result (auth=yes, x86_64) and Council's ruling zc-route0-hk-ruling-v1: the next record cites them.
- commitments-design-v1/design.txt 4d3225c6 and inputs-and-obligations.json 060d1343: register_sha256 3bfe9a7c is rev 1; the live register is rev 2 (4ad8cf84), so the migration re-pins.
- zeoarchitect24-dbee-source-rereview-v1/review.json 14f4d26e: the 5 source pins verified at dbee790a; nothing attributed to Council that Council didn't say.
CARRY ROUTE: NOT a successor of 902/911 (both carry SOW-735 only). Carry the 5 SOW-715 files as their OWN one-topic Ledger PR, and review.json (SOW-735) separately after 911 merges (do not stack it on 911).
DESIGN AMEND (the 7 checks):
1 PARTIAL: tamper evidence: a hash chain over the canonical event bytes, triggers refusing UPDATE/DELETE on events, a verify verb, a periodic anchor of the head; state that a DB-file writer can rewrite the whole chain.
2 FAIL: the actor comes from the caller's seat session, never a flag; owner-only ack/dispute; reassign only by the source authority; state the shared-OS-user limit; operator-owned rows are acked through the Architect, citing the source.
3 PARTIAL: close RESOLVES the evidence ref at close, stores its digest, and refuses with a typed exit; the named acceptor closes.
4 PASS (clarify): UNIQUE(commitment, due revision, level) on the overdue transition; never re-escalate a closed item.
5 PARTIAL: name the exit mapping before code (ok, usage, refused incl. stale_revision/unauthorized, not found, timeout, unavailable).
6 FAIL: the overdue test escalates to real owners and the Architect. Use a dedicated test owner and sink, kind=test so Messenger refuses delivery to real seats, never p0, and prove the sink before the run.
7 PASS (clarify): per-field labels (ACK = seat-claim, a resolved close = observed, a failed source = unknown or exit 6) and staleness thresholds.
C4/C5 DECISIONS (Council's recommendations):
- ownership: the split as directed; one SOW per repo before source; the Ledger names its real SQLite store first; one accountable owner per row (split multi-owner rows into dependencies at import).
- state: ACK separate from work; overdue derived; a reassign resets ACK; a dispute doesn't stop the clock unless the authority records a suspension; only the source authority changes a due date, as a new event; a missed due stays marked.
- closure: a resolvable ref matching the closure condition, with its digest; the acceptor closes; ACK or a closed dependency never closes the parent.
- one authority: the Markdown stays authoritative until a single recorded cutover (freeze the final revision with a SUPERSEDED header, import pinned to that digest, the Architect signs a diff report, then the Markdown is generated); no dual-write.
- transactional dedup: one BEGIN IMMEDIATE transaction does revision check, transition event, outbox row (UNIQUE dedup_key, ON CONFLICT DO NOTHING) and state bump; Messenger sends from the outbox with the dedup key as its idempotency key; unconfirmed delivery = unknown, never resent blindly.
- job failure: a lease row (a second run is refused), a hard timeout under the interval, a heartbeat row, the observer flags staleness after 3 missed intervals, pending outbox rows surfaced; launchd doesn't catch up after power-off, so the next run reconciles the backlog.
- dashboard freshness: observed_at, revision, scheduler heartbeat age, outbox pending age and delivery state, per-field provenance; never OK when a source failed.
NOT VERIFIED: source head 4fa90fcd; the wake timestamps against the mailbox; the ZBS release heads; Messenger idempotency-key support; the Runtime ledger store's existence; whether a PR may carry two SOW ids.
