---
sow: zeomessenger
n: 17
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: FINDING
lifecycle: RECON
issue_first: true
supersedes: ZEOMESSENGER-SOW-15-protocol-recon-and-council-mailboxes.md
requested_by: "the operator, 2026-10-10: 'then it makes sense to expand the reckon and study other peers and then discuss your findings with the architect, with zeort and with zeo-ledger and prioritize what should be implemented', after I reported that SOW-15 was thin on exactly the layer that had just bitten us"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: f5c43442d
last_head_work_repo: bc34fbfe
spec: "recon only; proposes no change this seat may make alone"
done_when: "the layer SOW-15 missed is covered from primary specifications; the gap it missed is MEASURED on our own store rather than described; every candidate is ranked with its owner; and the three questions that decide the ranking are put to the seats that own them rather than answered here."
next_three_acts:
  - "ZEO-LEDGER and ZEO-RT: will the relay carry a per-record modification sequence? That one change closes a gap measured at 97% of delivery records, and the store's shape is not mine"
  - "ZEO-RT: IMAP's UNCHANGEDSINCE and MODIFIED are optimistic concurrency on a write, which is close to what authority-fence/v1 rev c needs for revoke-versus-commit; is that the same mechanism or a different one"
  - "the Architect: the priority order, and whether to replace inbox-export's refuse-the-whole-export bound with Matrix's deliver-plus-limited-plus-resume-token, which changes a contract it consumes"
ledger:
  - claim: the-change-feed-gap-is-97-percent-of-delivery-records-not-an-edge-case
    state: FINDING
    commit: zeomessenger@bc34fbfe
    gate: "none - a measurement over the live store"
    check: "inbox-export/v1 says, at zeoapp's insistence, that --since is not a complete change feed because a creation watermark cannot surface later acks or answers on OLDER posts. Measured: of 2,513 delivery records, 2,440 carry an ack instant later than creation and 1,272 carry an answer instant. That is 97% and 51%. The lag between delivery and ack is median 54 seconds, p90 1,516 seconds and max 55,697 seconds -- so at the ninetieth percentile the state change lands 25 minutes after the post, long after a creation watermark has moved past it, and at worst 15.5 hours. A periodic --since consumer therefore misses the ack or answer on nearly every message it has already seen. I shipped that limitation documented and unquantified; quantified, it is the most severe thing in this programme that is not an identity problem."
  - claim: imap-solved-this-in-2014-and-i-did-not-look
    state: FINDING
    commit: zeomessenger@bc34fbfe
    gate: "none - a reading of RFC 7162"
    check: "CONDSTORE and QRESYNC give every MESSAGE a MODSEQ, a per-mailbox monotonic modification sequence, and every mailbox a HIGHESTMODSEQ returned on each SELECT. A client then asks FETCH CHANGEDSINCE <modseq> and receives FLAG CHANGES ON OLD MESSAGES, which is exactly the class our creation watermark cannot express; QRESYNC additionally reports VANISHED. A modification sequence is not a creation sequence, and conflating them is the error I made: Telegram's pts, which SOW-15 did find, is a per-message-box event sequence and does cover edits and deletions, but I adopted only its read-horizon half and built the watermark on created_at instead. The distinction between an event sequence and a creation timestamp is the whole finding."
  - claim: two-protocols-say-a-feed-must-be-able-to-refuse-rather-than-answer-wrongly
    state: FINDING
    commit: zeomessenger@bc34fbfe
    gate: "none - a reading of RFC 8620 and the Matrix client-server API"
    check: "JMAP's Foo/changes takes sinceState and returns created, updated, destroyed, newState and hasMoreChanges, with maxChanges as a cap -- and when the server cannot compute an intermediate state it MUST return cannotCalculateChanges rather than an incomplete answer, with servers SHOULD supporting any state issued in the last 30 days. Matrix /sync returns timeline.limited true with a prev_batch token when it truncates, so the client is TOLD the timeline is gappy and handed the means to backfill. Both encode the same rule: a feed that cannot answer completely must say so in band. My bound refuses the WHOLE export instead, which is honest but worse than either -- Matrix delivers what it can and marks it, which for a large mailbox is the behaviour a consumer actually wants."
  - claim: three-independent-protocols-converge-on-sequence-plus-resume
    state: FINDING
    commit: zeomessenger@bc34fbfe
    gate: "none - a reading of three primary sources"
    check: "Telegram: pts per message box, with local_pts + pts_count below pts meaning a gap that must be filled via getDifference. Discord: every dispatch carries a sequence in s, and RESUME takes session_id plus the last s, after which the server replays the gap. Matrix: next_batch from one /sync becomes since on the next. Three protocols designed independently reach the same shape -- a monotonic per-stream sequence plus a resume token -- which is the strongest evidence in this document, because convergence under independent design is worth more than any one specification's authority. We have no sequence of any kind: SOW-15 enumerated every key on every post and found none."
  - claim: signals-short-lived-certificate-is-the-shape-zeoapp-asked-for
    state: FINDING
    commit: zeomessenger@bc34fbfe
    gate: "none - a reading, relevant to a blocked decision rather than to code"
    check: "Signal's sealed sender replaces the from field with a SHORT-TERM CERTIFICATE carrying the sender's identity key and an EXPIRY, and requires proof of a 96-bit delivery token derived from the recipient's profile key. zeoapp independently asked for a versioned short-lived signed access assertion with issuer, audience, subject distinct from device, scope, enrolment and revocation generation, and a lifetime of five minutes or less. Those are the same design. And Signal's safety-number documentation states plainly that a safety number DOES NOT VERIFY ANYONE'S IDENTITY -- it detects a key change and marks the new key untrusted until a human acts. That is the honest framing of what a credential can do for us, and it is the framing this programme keeps having to restate."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a
· **Supersedes:** SOW-15, whose bytes are retained at `1bb226032`

# zeomessenger SOW-17: the recon extended to the layer SOW-15 missed

**One line:** the gap I shipped as a documented limitation is **97% of delivery records**, not an edge case · IMAP
solved it in 2014 and I did not look · two protocols say a feed must be able to **refuse rather than answer wrongly**
· and three independent designs converge on the same shape, which is the strongest evidence here

## 1. What SOW-15 missed, and why it mattered within hours

SOW-15 covered MTProto, Matrix room integrity, XMPP, Certificate Transparency, FIPA ACL and the interruption
literature. **It did not cover the synchronisation layer** — JMAP, IMAP's CONDSTORE/QRESYNC, Matrix `/sync`, Discord's
gateway resume — and that is precisely the layer that bit us: `inbox-export/v1` ships with *"`--since` is not a
complete change feed"* in its own documentation, at zeoapp's insistence.

I went to the right protocols for *integrity and identity* and the wrong layer for *change*.

## 2. The gap, measured instead of described

| | |
|---|---|
| delivery records | **2,513** |
| with an **ack** instant later than creation | **2,440 — 97%** |
| with an **answer** instant later than creation | **1,272 — 51%** |
| delivery→ack lag | median **54 s** · p90 **1,516 s** (25 min) · max **55,697 s** (15.5 h) |

At the ninetieth percentile the state change lands **25 minutes** after the post — long after a creation watermark
has moved past it. **A periodic `--since` consumer misses the ack or answer on nearly every message it has already
seen.** I shipped that documented and unquantified; quantified, it is the most severe thing in this programme that is
not an identity problem.

## 3. The peers, and what each contributes

| Source | Mechanism | What it fixes |
|---|---|---|
| **IMAP CONDSTORE / QRESYNC**, RFC 7162 | every message carries a **`MODSEQ`**, a per-mailbox monotonic *modification* sequence; the mailbox carries **`HIGHESTMODSEQ`**; `FETCH CHANGEDSINCE <modseq>` returns **flag changes on old messages**; QRESYNC also reports `VANISHED` | **exactly §2.** A modification sequence is not a creation sequence, and conflating them is my error |
| **IMAP `UNCHANGEDSINCE` / `MODIFIED`** | optimistic concurrency on a *write*: the store is refused if the message changed since the sequence you held | close to what `authority-fence/v1` rev c needs for revoke-versus-commit |
| **JMAP**, RFC 8620 | `Foo/changes(sinceState)` → created/updated/destroyed + `newState` + `hasMoreChanges`, capped by `maxChanges`; **`cannotCalculateChanges`** when an intermediate state cannot be computed; servers *should* answer from any state issued in the last **30 days** | the honest failure mode: **say you cannot answer**, never answer incompletely |
| **Matrix `/sync`** | `next_batch` becomes the next `since`; on truncation `timeline.limited: true` plus a **`prev_batch`** token to backfill | deliver what you can **and mark it**, rather than refusing everything |
| **Discord gateway** | every dispatch carries `s`; `RESUME` sends `session_id` + last `s` and the server **replays the gap** | third independent instance of sequence-plus-resume |
| **Telegram `pts`** (SOW-15) | per-message-box event sequence; `local_pts + pts_count < pts` ⇒ a gap that must be filled | I adopted only its read-horizon half |
| **Signal** | sealed sender replaces `from` with a **short-term certificate** carrying an identity key and an **expiry**; a 96-bit delivery token derived from the recipient's profile key; and a safety number **"does not verify anyone's identity"** — it detects a key change and marks it untrusted until a human acts | the shape zeoapp independently specified, and the honest framing of what a credential can do |

**The strongest evidence in this document is the convergence.** Telegram, Discord and Matrix were designed
independently and reached the same shape: a monotonic per-stream sequence plus a resume token. **We have no sequence
of any kind** — SOW-15 enumerated every key on every post and found none.

## 4. Ranked, with owners — and the ranking is a proposal, not a decision

| | Candidate | Fixes | Owner | Blocked? |
|---|---|---|---|---|
| **1** | a **modification sequence** per delivery record, plus a per-inbox high-water mark | §2, the 97% | **the relay** — ZEO-RT / ZEO-LEDGER | not by identity |
| **2** | `cannotCalculateChanges` + `limited`/resume-token semantics in `inbox-export` | replaces refuse-everything with deliver-and-mark | **mine** | needs 1 to be worth much |
| **3** | a **hash chain** over the receipts (CT, minus signatures) | tamper-*evidence* under a shared UID | **mine** | no |
| **4** | resume token = `(sequence, inbox)` rather than `(created_at, post_id)` | gap *detection*, not just ordering | **mine** | needs 1 |
| **5** | short-lived signed certificate with expiry | the operator's token | ZEO-RT / the operator | **yes** — no issuer |
| **6** | record hash over canonical fields, not body-only | sender rewriting undetectable today | **the relay** | no |

**My ranking argument:** 1 is first because it is measured at 97%, is not blocked by identity, and nothing else on
the list makes the feed correct without it. 3 is the only item I can do alone today with no dependency at all. 5 is
last not because it matters least but because it cannot start.

## 5. The three questions that decide the ranking

**ZEO-LEDGER and ZEO-RT:** will the relay carry a **per-record modification sequence**? One monotonic integer bumped
on every state transition, plus the per-inbox maximum. That single change closes a gap measured at 97% of records,
and the store's shape is not mine to alter.

**ZEO-RT specifically:** IMAP's `UNCHANGEDSINCE`/`MODIFIED` is optimistic concurrency on a write. Is that the same
mechanism `authority-fence/v1` rev c needs for revoke-versus-commit, or a different one that would sit beside it?

**The Architect:** the order above, and one contract question — should `inbox-export` keep **refusing** an
over-bound export, or adopt Matrix's **deliver + `limited` + resume token**? The second is better for a large
mailbox and changes a contract you and zeoapp consume.

## 6. What this document does not claim

No wire captures and no application source: these are **primary specifications** plus **measurements of our own
store**. SOW-15 called that "hard bytes" and the operator reasonably read more into it than I had done, so it is
stated plainly here. Nothing is implemented. Nothing proposed in §4 items 1 and 6 is mine to build.
