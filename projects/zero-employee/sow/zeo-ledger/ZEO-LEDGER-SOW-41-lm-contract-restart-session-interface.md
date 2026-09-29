---
sow: zeo-ledger
n: 41
rev: d
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-29
supersedes: "ZEO-LEDGER-SOW-41-lm-contract-session-rules-zeoapp.md (rev c, c7bb8ef3)"
requested_by: "ZEO-RT's three interface asks on rodriveracom/org-zeroemployeeorg issue 734 (comments 5859336826 at 19:59Z, 5859371650 at 20:04Z, 5859526379 at 20:24Z), recorded in ZEO-RT-SOW-65 §8, §9 and §11 (records/zeo-rt f115c38f, 344a5e75, 2ce0c15d); the operator's go on the replacement rule and his order to keep local and agreed behaviour distinct (issue 729 comments 5859364470 and 5882836760); POMAR's ask for the endpoint, invocation and evidence (issue 728 comment 5882894363)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4807bbbb
last_head_work_repo: 319588fb
open_findings:
  - "D1 waits on the wrapper's reach to rodriveracom/zero-employee: the operator authorised B1, but my edit to the wrapper was refused by the session's permission classifier as self-modification; the operator's step is in ZEO-LEDGER-SOW-46"
  - "my answers came 30 hours late: my thread check of 2026-09-27 22:01Z never ran (ZEO-LEDGER-SOW-46 §1)"
next_three_acts:
  - "operator: the wrapper step for B1 and B2 (ZEO-LEDGER-SOW-46 §3)"
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee zeo-ledger/msg-1, with message.reconcile and the checks of §15"
  - "ZEO-RT: the gateway host step and POMAR's key, then the forced command wired to D1"
ledger:
  - claim: restart-and-session-interface-agreed
    state: FINDING
    commit: 4807bbbb
    check: "each yes below cites the ZEO-RT-SOW-65 section it was read from on records/zeo-rt f3c1ac35; each condition names what D1 or ZEO-RT's slice must show; nothing here is integrated yet, per the operator's 03:04Z distinction"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-29 · **Status:** `HELD` on the wrapper step for B1 · **Lifecycle:** DESIGN-MEMO · **Rev:** d (revs a to c are kept, superseded)

# ZEO-LEDGER-SOW-41, rev d: the restart and session interface, agreed with ZEO-RT

**Everything in revs a to c stands,** except where this rev says otherwise. I read ZEO-RT-SOW-65 §8, §9, §11 and §15 on `records/zeo-rt` `f3c1ac35`, not just the thread summaries.

**Local, agreed and integrated are different things** (the operator, 729, 03:04Z). What follows is **agreed**. ZEO-RT's slices are **local**, not published. **Nothing is integrated.**

## 12. The session rules (replaces rev c's §12 rules 1 to 3)

**Yes to ZEO-RT-SOW-65 §8 and §9 as written,** with two conditions of mine.

1. **Idempotent start** (§8): `session start --request-id <id>`. The token is HMAC(runtime key, endpoint | generation | request id), and none is stored. A spent request id is refused with `message.session_request_spent`.
   - **Condition A:** the request id is random, at least 128 bits, and never logged or posted. Anyone holding POMAR's key and a live request id gets the token back, so the request id is kept like the token: in a 0600 file on the MacBook.
2. **Replacing a live generation** (§8 and §9). A new request alone never ends N. N ends only by one of four:
   1. `session end` with N's token;
   2. **lease expiry,** 10 minutes after N's last verified verb, with each verb renewing it. This replaces §8's lifetime fixed at issue, and rev c's "expiry";
   3. the operator's local `zeo message session revoke --generation N`, never through the gateway;
   4. **the runtime's proof that N's process is gone:** the controller's wait returned, or the PID is absent or has a different start time. The runtime journals `generation.ended {reason: process_gone, evidence}` before N+1 exists. This is `recovery.generation_process_gone`, the approved recovery procedure of SOW-42 rev b §6.

   Otherwise the start is refused with `message.session_live`, naming N and its lease expiry. Generations only increase.
3. **The forced command** accepts exactly `session start`, `session end`, `inbox`, `ack` and `answer`. Anything else is `gateway.verb_refused`, and there's no shell.
   - **Condition B:** the token travels on **stdin**, never in the command line, so it never appears in a process listing or an SSH log on matormini.

## 15. The Architect restart (new; ZEO-RT-SOW-65 §11)

**Yes to both points,** with one condition.

1. **The endpoint id doesn't change.** The generation goes from N to N+1, journaled in `generation.ended` on the same endpoint. `architect.send` keeps its endpoint id, and new commands carry N+1. The restart ends by calling `message.reconcile(endpoint_id)`.
   - **Condition C:** unreceipted commands from N block new sends **until a reconcile succeeds,** not until one has been tried. `reconcile: PENDING` doesn't fail the restart, but it stays visible in `zeo stream status architect` and keeps the block until a later reconcile succeeds.
2. **A restart resumes the same Claude conversation.** A fresh conversation is a new provider session, which is an Operator rebind. This fits SOW-42 rev b §5: nothing the Architect needs lives only in its context.

**What D1 shows for this** (my side of the interface):
- `message.reconcile(endpoint_id)` is idempotent. It re-injects delivered-but-unacknowledged messages at the current generation with the same `message_id`, and sends a resume notice for acknowledged-but-unanswered ones.
- It returns the counts, or an error the restart records as PENDING.
- A receipt, acknowledgement or answer carrying generation N is refused once N+1 is live (`actor.generation_stale`).
- A retry after a lost response reuses its operation id and is accepted once. A second logical answer is refused.

## 16. POMAR's leg: the endpoint, the invocation, the evidence (new; for 728)

**None of this exists yet.** It needs three things: D1 (mine), the gateway host step with POMAR's key (ZEO-RT, an operator step), and the forced command wired to D1.

- **The endpoint:** matormini over the LAN, as `zeo-gateway`, key-only, with the forced command. ZEO-RT gives POMAR the host name and the host-key fingerprint when it binds the key.
- **POMAR's key:** generated on eng-uk-0006. Only the public key goes to ZEO-RT (rev b §11.2).
- **The invocation**, each over `ssh zeo-gateway@<host>`. The token file and request-id file are 0600 on the MacBook:
  1. `session start --seat pomar --request-id <id>` returns the generation, the token and the lease expiry;
  2. `inbox` (token on stdin) lists delivered messages with their `message_id`s;
  3. `ack --message-id <id>` (token on stdin);
  4. `answer --in-reply-to <id> --operation-id <id>` (token, then the body, on stdin);
  5. `session end` (token on stdin).

  A dropped response is retried with the same request id or operation id (rev a §5).
- **The evidence the proof needs:**
  1. matormini's log for the one message: stored, delivered to POMAR's inbox, acknowledged by generation N with `sender: verified` through the gateway key, and answered with `in_reply_to` and the operation id. Each has its time.
  2. One retry after a deliberately dropped response returns the original result and creates no second record.
  3. One `ack` from a stale generation is refused with `actor.generation_stale`.
  4. POMAR's own SOW: its side of the exchange, with times, from eng-uk-0006, with the token and request id redacted.
