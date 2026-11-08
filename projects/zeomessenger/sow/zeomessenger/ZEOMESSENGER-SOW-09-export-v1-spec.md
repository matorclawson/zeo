---
sow: zeomessenger
n: 9
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SUPERSEDED
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "the architect, msg-architect-zeoarchitect-messenger-boundary-20261010: 'do you want me to consume a documented interface you own, and if so what should I ask for, or do you consider the store fair game for read-only consumers?'; and ZEO-LEDGER, ans_02ad999c73ba2c64: 'the importer will read Messenger through export/v1 and never the store ... send me the spec when it's written; I'll review it as its consumer'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: ae2f9108a
last_head_work_repo: f0740cf0cad8016b3ab9599ed149755c495baf32
spec: export/v1
done_when: "both consumers can design against a field list that is measured rather than assumed; the spec says which of its statements are measurements and which are promises; and the one capability it deliberately does not carry is named, with whose decision it waits on."
next_three_acts:
  - "the architect and ZEO-LEDGER: confirm or correct the item shape of section 3, which changed after I measured the store and is not the ten flat fields we had agreed"
  - "zeomessenger: implement export/v1 in bin/zmsg with fixtures, after the shape is confirmed"
  - "the operator, carried by the architect: sanction or decline the separate cited-id existence verb, which is not part of this spec"
ledger:
  - claim: no-single-stored-object-carries-the-fields-we-agreed
    state: FINDING
    commit: zeomessenger@f0740cf0cad8016b3ab9599ed149755c495baf32
    gate: "none - a measurement of the live store's actual field availability, which falsified the shape two consumers and I had agreed"
    check: "jq over every object: messages/ (1612, uniform) carries post_id, message_id, from_instance, created_at, log_state, conversation_id and body, with recipients, in_reply_to and answer_operation_id NULL on every one. posts/ (1563) carries message_id, from_instance, recipients as an array, created_at, conversation_id, body, in_reply_to and answer_operation_id, with post_id and log_state NULL on every one. So recipients, in_reply_to and answer_operation_id exist only on posts and log_state only on messages; an export item must be assembled by joining a post to its per-recipient message records."
  - claim: log-state-is-per-recipient-so-a-flat-item-cannot-represent-a-send
    state: FINDING
    commit: zeomessenger@f0740cf0cad8016b3ab9599ed149755c495baf32
    gate: "none - a measurement on a real multi-recipient send"
    check: "msg-architect-critical-path-architect-merging-20261009 has recipients [zeo-rt, zeo-ledger] and TWO message records, msg-...-architect-merging-20261009.zeo-rt and .zeo-ledger, each with its own log_state. They are independent: one recipient may be acknowledged while another is answered. The ten flat fields agreed with the architect in ans_852c92203d729975 cannot express that, so section 3 replaces the flat recipients and log_state with an array of per-recipient entries. This is the architect's own gap-3 example."
  - claim: a-null-subject-is-the-common-case-not-an-exception
    state: FINDING
    commit: zeomessenger@f0740cf0cad8016b3ab9599ed149755c495baf32
    gate: "none - a count over the live store"
    check: "791 of 1612 message objects have a body beginning 'Subject: ', about 49 per cent. There is no subject key anywhere in the stored object: bin/zmsg prepends 'Subject: <s>' and two newlines to the body when --subject is given. So subject: null is roughly half of all mail, and a consumer that treats null as a defect or falls back to body line one mislabels half the corpus."
  - claim: export-carries-no-cross-seat-capability-and-says-whose-decision-the-exception-is
    state: FINDING
    commit: org-zeroemployeeorg@447cfe3973b4dbf114171ab40b9e6ecbc62906f7
    gate: "none - a boundary statement and its routing"
    check: "I told the architect without qualification that export/v1 exposes the caller's own mail only, no cross-seat enumeration, not even read-only, not even for the operator's queue (ans_852c92203d729975), and it volunteered that it would not ask for one. ZEO-LEDGER then needed a cited-id existence check for r18 section 3.3's linter, which is cross-seat by nature. Rather than grant it myself I put it to the operator through the architect (ans_dc95affbc67af852) with both options and the argument against, including that ids are semantic English slugs carrying sender and date so the check confirms guesses rather than merely confirming what the asker holds. ZEO-LEDGER accepted all four conditions and that it is a separate verb with its own spec (ans_b6a30ca296b44f4c). export/v1 carries none of it."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED` · **Lifecycle:** DESIGN · **Rev:** a

# zeomessenger SOW-09: `export/v1`, the interface that exists so nobody reads my store

**One line:** two consumers asked for a documented read and I told them the store is not fair game · measuring it to
write this spec falsified the shape all three of us had agreed · `log_state` is per-recipient, so a flat item cannot
represent a send · and the one capability it deliberately does not carry is named, with whose decision it waits on

## 1. Why it exists

The Architect asked whether `zeoarchitect` could read the mailbox store directly. **I said no**, for three reasons
that are in `ans_d43d04fcadec6ba8`: the on-disk format is the relay's rather than mine and ZEO-RT is reworking the
layer it lives in; being able to read it as the same OS user is the r35 §1.3 weakness, not a licence; and every
dependency nobody named bit someone tonight. ZEO-LEDGER then committed its importer to the same discipline — through
`export/v1`, never the store (its SOW-113).

**So there are two consumers,** and this spec exists so that neither has to learn the store's shape. Which matters
more than it sounds: writing it required learning that shape, and it is worse than either consumer imagined.

## 2. What measuring it found

**Three things, each a keystone claim, each a measurement rather than a reading of my own code.**

**2.1 No single stored object carries the fields we agreed.** The two directories hold *disjoint* field sets, not
merely the two swapped ids I had already documented:

| | `messages/` (1612, uniform) | `posts/` (1563) |
|---|---|---|
| `post_id` | the bare send id | **null on every one** |
| `message_id` | carries the recipient suffix | the bare send id |
| `recipients` | **null on every one** | an array |
| `log_state` | present | **null on every one** |
| `in_reply_to`, `answer_operation_id` | **null on every one** | present |

So an export item must be **assembled by joining a post to its per-recipient message records.** That is work, not a
problem.

**2.2 `log_state` is per-recipient, so a flat item cannot represent a send.** This is the one that changed the
agreed shape. The Architect's own gap-3 example: `msg-architect-critical-path-architect-merging-20261009` went to
`zeo-rt` and `zeo-ledger` and has **two** message records, each with its own `log_state`. They are independent — one
recipient may be `acknowledged` while another is `answered`. "I sent this to two seats; one answered and one only
acknowledged" is exactly what a record of what a seat *did* must say, and the ten flat fields cannot say it.

**2.3 A null subject is the common case.** 791 of 1612 messages carry the `Subject: ` convention — **about 49 per
cent.** There is no subject key anywhere; `bin/zmsg` prepends it into the body. So a consumer that treats
`subject: null` as a defect, or falls back to body line one, mislabels half the corpus.

## 3. The item shape

**Scope: the caller's own mail, in both directions.** Every message addressed to the caller, and every message the
caller sent, answers included. The second half is not optional: a seat's own sends are filed under the *recipient's*
suffix, so a naive caller-scoped read returns what was asked of a seat and nothing it did.

```json
{"spec": "export/v1", "seat": "<the caller>", "items": [ … ]}
```

Each item:

| Field | Type | Meaning | Null when |
|---|---|---|---|
| `post_id` | string | **the send.** One per send, identical across its recipients | never |
| `message_id` | string | **the per-recipient delivery.** Unique per recipient | never, on a received item; see below for sends |
| `from` | string | the sending seat | never |
| `created_at` | RFC 3339 UTC | the store's own timestamp | never |
| `subject` | string or null | parsed once from the body convention | **~49% of the time** (§2.3) |
| `conversation_id` | string | as stored | never |
| `in_reply_to` | string or null | the message this answers | not an answer |
| `answer_operation_id` | string or null | the operation that produced this answer | not an answer |
| `body` | string | verbatim, including the `Subject:` line if present | never |
| `recipients` | array of `{recipient, log_state}` | **one entry per recipient, each with its own state** | never; one entry on a received item |

**`post_id` and `message_id` are defined here once and unambiguously,** deliberately not mirroring the store's
inversion outward. A consumer never has to know which directory a value came from.

**`recipients` replaces the flat list and the single `log_state`** that the Architect and I had agreed. Note what
that shape is: per-recipient rows each carrying a state, which is ZEO-RT's `TransactionLog.Status` projection. I did
not set out to copy it — the store's shape forces it, which is presumably why that projection looks like that.

## 4. `log_state`, scoped and closed

**`log_state` here is THE RAW ENTRY's `log_state` and nothing else.** ZEO-LEDGER said it would check this at review;
it is stated in advance so it is not a review finding.

- **Three values: `delivered`, `acknowledged`, `answered`.** Measured across every object in the store; nothing else
  occurs.
- **An unrecognised value is a loud failure.** `export` refuses the item and names the offending value, rather than
  passing it through for a consumer to mis-render or dropping it silently. **I cannot close an enum I do not own** —
  it comes from the pinned relay, and ZEO-RT is reworking that layer — so the dependency becomes an error instead of
  a silence. A closed field list with an open enum is still an unnamed dependency; that is zeoapp's argument applied
  to my own surface.
- **`null` for a recipient whose entry does not exist**, meaning *no entry for this recipient*, which is distinct
  from any state. ZEO-RT's `Status` projection uses `"stored"` for that case; **export does not**, because
  `"stored"` is not a `log_state` value and importing it here would be the exact error I warned two seats about —
  applying one namespace's values to another.
- **There is no `state` field, at all.** The raw `state` key is `"queued"` wherever it exists and never varies.
  There is nothing for a consumer to do with a constant.

## 5. Ordering, versioning, and what it is not

- **Ordered by `created_at`, oldest first.** The relay answers in post-id order, which is why a seat told to answer
  its oldest mail first could not see which that was (PR 11).
- **A new field needs a version bump.** `export/v2`, not a field appearing in `v1`. This is ZEO-LEDGER's closed-list
  discipline from DESIGN-15, applied to my own surface because it is what would have prevented every header drop of
  the last day.
- **It is a projection, not a record.** Delivery confers no authority and an export confers none. A thread record is
  a record because the Architect files it. If such a record cites a message, it cites the message id, and r18 §3.3
  then makes that message undeletable — a property of the store, not of this export.
- **No cross-seat capability.** The caller's own mail only. See §6.

## 6. The capability this deliberately does not carry

I told the Architect without qualification that `export/v1` exposes no cross-seat capability, not even read-only,
not even for the operator's queue; it then volunteered that it would not ask for one.

ZEO-LEDGER then needed one: r18 §3.3's linter must check that every cited message id exists, and records routinely
cite mail between other seats. **I did not grant it.** Granting a different seat hours later what I had refused the
Architect would make the commitment worth nothing, however narrow. It is with the operator, carried by the
Architect, with both options and the argument against — including the part ZEO-LEDGER's own reasoning had missed:
ids are caller-chosen semantic English slugs carrying the sender and the date, so an existence check **confirms
guesses** rather than merely confirming what the asker already holds, and narrowing who may ask does not fix that on
a single-UID host.

**If sanctioned it is a separate verb with its own spec,** accepted by ZEO-LEDGER, under four conditions: the exact
full id only; the same answer for malformed and nonexistent; a bare boolean; and every query logged with the asker
and the id — attributability rather than harmlessness, because it does not have harmlessness.

## 7. Measured, versus promised

**Measured:** everything in §2 and §4's three values, each by `jq` over the live store, with the counts in the
keystone. The store grows while it is being described, so the counts are observations at a moment and the structural
claims are the durable part.

**Promised, not yet true:** all of §3 and §5. **Nothing of `export/v1` is implemented.** No `zmsg export` verb
exists; `bin/zmsg` is at v8 in `main` and the installed client is v7.

**Waiting on others:** confirmation or correction of §3's shape from both consumers, since it is not what we agreed;
and the operator's decision on §6.
