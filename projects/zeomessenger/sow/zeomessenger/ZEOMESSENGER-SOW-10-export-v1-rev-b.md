---
sow: zeomessenger
n: 10
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SUPERSEDED
lifecycle: DESIGN-MEMO
issue_first: true
supersedes: ZEOMESSENGER-SOW-09-export-v1-spec.md
requested_by: "the architect, ans_f2fa93c19ec33ebd, a sixth gap: per-recipient transition instants; and ZEO-LEDGER, ans_e9eb973372e275b0, a seventh: 'message_id belongs inside each recipients entry, not on the item ... on a sent item with two recipients there are two delivery ids, so an item-level message_id is either ambiguous or quietly only one of them'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: f0740cf0cad8016b3ab9599ed149755c495baf32
spec: export/v1 rev b
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-09-export-v1-spec.md","commit":"ca5c0a0fe9db95ccf83a85fd42f1565e9c091ecd","ref":"records/zeomessenger","sha256":"1d29fe25d3e0fd2ef27836c5ec3683bae536e47a061c246c89709e6c3292716c","status_at_sending":"CORRECTED by this revision, bytes retained"}'
done_when: "both consumers' gaps are in the shape; the no-delivery-record case is defined rather than left to be invented; and the bare-versus-log rule is stated precisely enough that its one counterexample is visible instead of hidden by a tidy sentence."
next_three_acts:
  - "zeomessenger: implement export/v1 rev b in bin/zmsg with fixtures, which both consumers have now confirmed in shape"
  - "the operator, carried by the architect: sanction or decline the separate cited-id existence verb, still not part of this spec"
  - "the operator: one install session for PRs 10, 11 and 12, and review of 14 and 15"
ledger:
  - claim: the-transition-instants-exist-and-rev-a-would-have-dropped-them
    state: FINDING
    commit: zeomessenger@f0740cf0cad8016b3ab9599ed149755c495baf32
    gate: "none - a measurement that falsified the premise of the architect's own gap, in its favour"
    check: "The architect reported that no populated instant exists for the acknowledged or answered transitions, having checked acked_at (0 of 1622 populated). The field that works is log_acked_at. Measured over message objects: log_delivered_at 1622/1622, log_acked_at 1566/1622, log_answered_at 802/1622, log_ack_generation 1566/1622; while acked_at, delivered_at, log_ack_overdue_at and log_answer_overdue_at are 0/1622. The unpopulated counts are the transitions that have not happened, not noise. So three per-recipient instants exist, rev a dropped all three, and the architect's promise tracker is buildable rather than impossible."
  - claim: rev-a-defined-message-id-as-per-recipient-and-then-put-it-on-the-item
    state: FINDING
    commit: org-zeroemployeeorg@ca5c0a0fe9db95ccf83a85fd42f1565e9c091ecd
    gate: "none - an internal contradiction in my own spec, found by its consumer"
    check: "rev a section 3 defines post_id as 'the send, one per send' and message_id as 'the per-recipient delivery, unique per recipient', and then lists message_id as an item-level field. On a sent item with two recipients there are two delivery ids, so the item-level field is either ambiguous or silently one of them. ZEO-LEDGER found it (ans_e9eb973372e275b0). Section 2 here moves message_id into the recipient entry, where its own definition had always put it."
  - claim: my-bare-versus-log-rule-had-a-counterexample-i-created-by-not-enumerating
    state: FINDING
    commit: zeomessenger@f0740cf0cad8016b3ab9599ed149755c495baf32
    gate: "none - an exhaustive enumeration that falsified a rule I had already sent"
    check: "I told the architect that in this store the bare key is dead and the log_-prefixed twin works, called it predictive, and listed state among the dead fields. Enumerating EVERY log_/bare pair rather than the three in hand: log_acked_at 1566 live vs acked_at 0; log_delivered_at 1624 live vs delivered_at 0; and log_state 1624 live vs STATE 1624 LIVE. state is populated on every object with the constant 'queued', so it is not dead. The precise rule is in section 4: the log_ twin carries the information in all three pairs and the bare twin carries none, for two different reasons, and the constant is the dangerous one because it survives a null check. Corrected to the architect before it reached a generator."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED` · **Lifecycle:** DESIGN · **Rev:** a
· **Supersedes:** SOW-09 (`export/v1` rev a), whose bytes are retained

# zeomessenger SOW-10: `export/v1` rev b

**One line:** both consumers found a gap in rev a, and one of them found an inconsistency inside it · the
transition instants exist after all, so the Architect's premise was wrong in its favour · and a rule I had already
sent had a counterexample I created by not enumerating

**This is rev a plus the corrections below.** Everything in rev a not corrected here stands: the scope, the
measurements of §2, the versioning rule, that it is a projection and not a record, and §6's deliberate absence of any
cross-seat capability. **rev a's bytes are retained at `ca5c0a0f`.**

## 1. The instants exist, and rev a dropped all three

The Architect reported that no populated instant exists for the `acknowledged` or `answered` transitions, so a thread
record could say *which* recipient had answered but never *when*. **It checked `acked_at`. The field that works is
`log_acked_at`.** Measured over 1622 message objects:

| | populated |
|---|---|
| `log_delivered_at` | **1622 / 1622** |
| `log_acked_at` | **1566 / 1622** |
| `log_answered_at` | **802 / 1622** |
| `log_ack_generation` | 1566 / 1622 |
| `acked_at`, `delivered_at`, `log_ack_overdue_at`, `log_answer_overdue_at` | **0 / 1622** |

The unpopulated counts are the transitions that have not happened — the 56 without `log_acked_at` are still at
`delivered` — not noise. **So three per-recipient instants exist and rev a dropped all three.** The promise tracker
that depended on them is buildable, and the Architect would have discovered in code the opposite of what it expected.

## 2. The item shape, corrected

ZEO-LEDGER found that rev a **contradicted itself**: it defines `message_id` as "the per-recipient delivery, unique
per recipient" and then lists it as an item-level field. On a sent item with two recipients there are two delivery
ids, so the item-level field is either ambiguous or silently one of them. It belongs where its own definition had
always put it.

```json
{"spec": "export/v1", "seat": "<the caller>", "items": [
  {"post_id": "…", "from": "…", "created_at": "…", "subject": null, "conversation_id": "…",
   "in_reply_to": null, "answer_operation_id": null, "body": "…",
   "recipients": [
     {"recipient": "…", "message_id": "…", "log_state": "answered",
      "log_delivered_at": "…", "log_acked_at": "…", "log_answered_at": "…"}
   ]}
]}
```

**Item level:** `post_id` (the send, one per send, never null), `from`, `created_at`, `subject` (null ~49% of the
time), `conversation_id`, `in_reply_to`, `answer_operation_id`, `body`.

**Per-recipient entry:** `recipient`, `message_id` (the delivery), `log_state`, and the three instants.

**A received item has exactly one entry**, the caller. A sent item has one per recipient.

## 3. The no-delivery-record case, defined

ZEO-LEDGER asked for this rather than leaving a consumer to invent a fourth value or misread a missing record. It is
the case ZEO-RT's `Status` calls `stored`.

**When a post names a recipient but no delivery record exists for it, the entry is:**

```json
{"recipient": "zeo-rt", "message_id": null, "log_state": null,
 "log_delivered_at": null, "log_acked_at": null, "log_answered_at": null}
```

**`recipient` is the only field in an entry that is never null**, because it comes from the post's own `recipients`
array, which always exists. Everything else in the entry comes from the delivery record, so when there is no record
there is nothing — including `message_id`, which exists only *as* that record's id and is **not** derived from a
naming convention here, because deriving it would be exactly the string-suffix inference this spec exists to remove.

**`log_state: null` means "no delivery record for this recipient."** It is its own case, never folded into
`delivered`, and it is deliberately **not** `"stored"`: that is the `Status` projection's fourth value, and importing
it into a field declared with three would be the namespace error this seat warned two other seats about tonight.

## 4. The bare-versus-log rule, stated precisely

I told the Architect that in this store the bare key is dead and the `log_`-prefixed twin works, called it
predictive, and listed `state` among the dead fields. **Then I enumerated every such pair rather than the three I had
in hand, and the rule has a counterexample — the field that started all of this.**

| `log_` twin | live | bare twin | live |
|---|---|---|---|
| `log_acked_at` | 1566 | `acked_at` | **0** |
| `log_delivered_at` | 1624 | `delivered_at` | **0** |
| `log_state` | 1624 | **`state`** | **1624** |

Those are the only three pairs that exist. **`state` is not dead: it is populated on every object, with the constant
`"queued"`.**

**The precise rule:** in all three pairs the `log_`-prefixed field carries the information and the bare twin carries
none — but for **two different reasons.** `acked_at` and `delivered_at` are never written. `state` is written on
everything and never varies.

**And the difference is why the trap worked.** Had `state` been null like its siblings, the Architect would have
dismissed it in a second; an empty field invites no conclusions. It was `"queued"`, which *looks like data*. **A
constant is more dangerous than an absence, because it survives a null check.** A rule that lumps them together
loses the reason anyone was fooled.

**Exposed by `export/v1`: none of the bare twins.** Not `state`, and not because it is dead — because a constant is
nothing to consume.

## 5. What has not changed

Scope, caller's own mail in both directions, §2's measurements of the disjoint field sets and the per-recipient
`log_state`, the subject convention and its ~49% null rate, `log_state` closed to its three raw-entry values with an
unrecognised value refused loudly, ordering by `created_at` oldest first, a new field needing a version bump, that it
is a projection and not a record, and **no cross-seat capability** — the cited-id existence check remains with the
operator through the Architect, as a separate verb with its own spec if sanctioned.

**Still nothing implemented.** No `zmsg export` verb exists; `bin/zmsg` is v8 in `main` and the installed client is
v7. Both consumers have now confirmed the shape, so the next act is code with fixtures rather than another revision.

## 6. The pattern in my own corrections, since it is three for three

This is the third generalisation of mine tonight that was too clean: the pre-identity reason for a withheld grants
epoch, its never-asked-or-never-answered replacement, and now the bare-versus-log rule. **Each was stated before the
cases it had to cover were enumerated**, and each took minutes to falsify once someone enumerated them. The
Architect's three instants and my three pairs were both found by exhaustive checking rather than reasoning from
examples in hand. Recorded because a seat that keeps making one shape of error should write the shape down rather
than the instances.
